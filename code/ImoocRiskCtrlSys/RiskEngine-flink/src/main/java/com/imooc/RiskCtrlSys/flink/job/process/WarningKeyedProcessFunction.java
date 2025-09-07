package com.imooc.RiskCtrlSys.flink.job.process;

import com.imooc.RiskCtrlSys.flink.utils.AviatorUtil;
import com.imooc.RiskCtrlSys.flink.utils.RedisKeyUtil;
import com.imooc.RiskCtrlSys.model.EventPO;
import com.imooc.RiskCtrlSys.model.RiskInfoPO;
import com.imooc.RiskCtrlSys.model.RulesPO;
import com.imooc.RiskCtrlSys.model.SingleRulePO;
import com.imooc.RiskCtrlSys.service.activity.Activity;
import com.imooc.RiskCtrlSys.utils.redis.RedisUtil;
import org.apache.flink.streaming.api.functions.KeyedProcessFunction;
import org.apache.flink.util.Collector;


/**
 * author: Imooc
 * description: 规则判断
 * date: 2023
 */

public class WarningKeyedProcessFunction extends KeyedProcessFunction<Integer, EventPO, RiskInfoPO> {
    /**
     * author: Imooc
     * description: 业务逻辑 (输出的是规则命中后的动作)
     * @param eventPO:
     * @param context:
     * @param collector:
     * @return void
     */
    @Override
    public void processElement(EventPO eventPO, KeyedProcessFunction<Integer, EventPO, RiskInfoPO>.Context context, Collector<RiskInfoPO> collector) throws Exception {

        //取出规则组
        RulesPO rules = eventPO.getRules();
        //事件名
        String event_name = eventPO.getEvent_name();
        //记录命中信息
        RiskInfoPO riskInfoPO = new RiskInfoPO();
        //命中用户
        String user_id_int = "";
        //命中原因
        String hit_reason = "";

        //规则是否命中
        Boolean judge = false;


        //记录每条规则是否命中
        String[] rule_code_list = rules.getRule_code().split(",");
        String[] rule_judge = new String[rule_code_list.length];
        int rule_code_list_n = 0;

        //遍历规则组
        //规则组全部规则都命中才执行策略
        for(SingleRulePO rule:rules.getRules()) {
            //取出规则
            String is_enable = rule.getIs_enable();

            //判断规则是否启用
            if(is_enable.equals("true")) {

                //根据 event_name 匹配对应的规则判断
                String[] eventNames = rule.getEvent_name().split(",");
                for(String eventName:eventNames) {

                    //风控规则所属事件匹对
                    if (eventName.equals(event_name)) {

                        //取出规则的表达式
                        String expression = rule.getExpression();

                        //判断指标值是否从redis获取 (这里只考虑redis的情况)
                        if(rule.getMetric_source() == "redis") {

                            RedisUtil redisUtil = new RedisUtil();
                            //采样计算公式： (指定时间-采样窗口) ÷ 采样间隔 = 采样次数
                            //指定时间 (单位是分钟)
                            int time_arrange = rule.getTime_arrange();
                            //采样窗口 (和运营约定1分钟)
                            int time_window = 1;
                            //采样间隔 (和运营约定1分钟)
                            int time_interval = 1;
                            //采样次数
                            int n = (time_arrange - time_window) / 1;

                            //10个一组的取

                            //有多少个10
                            double _for_each = Math.ceil(n / 10);
                            //循环次数
                            int for_each = (int) _for_each;

                            int n2 = n;


                            //项目不涉及Double类型的场景
                            int metric_value_sum = 0;
                            for (int i = 0; i < for_each; i++) {

                                //n2不能大于10
                                while (n2 > 10) {
                                    n2 -= 10;
                                }


                                //n2不能大于10

                                for (int i2 = 0; i < n2; i2++) {

                                    eventPO.setSingleRule(rule);
                                    //获取指标值
                                    String key = RedisKeyUtil.getRedisKeyForMetric(eventPO, i2, time_arrange);

                                    int metric_value = 0;
                                    if (redisUtil.keyExists(key)) {
                                        metric_value = (int) redisUtil.stringGet(key);
                                    } else {
                                        metric_value = 0;
                                    }
                                    //指标值累计计算
                                    metric_value_sum += metric_value;
                                    n--;
                                }

                                n -= n2;
                                n2 = n;

                            }

                            String metric_value_sum_str = String.valueOf(metric_value_sum);
//
                            //指标值和关系运算符,阈值组装得到条件关系表达式
                            String exp = metric_value_sum + expression;

                            /* **********************
                             *
                             * 使用aviator对表达式进行解析
                             *
                             * *********************/
                            //Aviator解析这个关系表达式, 返回true/false
                            judge = (boolean) AviatorUtil.execute(exp);
                        }

                        rule_judge[rule_code_list_n] = judge.toString();
                        //规则命中
                        if(judge) {
                            user_id_int += eventPO.getUser_id_int()+",";
                            hit_reason += rule.getRule_name()+",";
                            riskInfoPO.setUser_id_int(user_id_int);
                            riskInfoPO.setHit_reason(hit_reason);
                        }
                    }
                }
            }

            rule_code_list_n++;
        }

        //遍历替换规则组表达式
        String rules_expression = rules.getRules_expression();
        for (int i = 0; i < rule_code_list.length; i++) {
            //表达式替换
            rules_expression = rules_expression.replace(rule_code_list[i],rule_judge[i]);
        }

        //规则组命中
        boolean rules_judge = (boolean) AviatorUtil.execute(rules_expression);
        if (rules_judge) {

            //执行策略类名
            String activity = rules.getActivation_object_name();

            //反射获取策略对象
            Class<?> clazz = Class.forName(activity);
            Activity actions = (Activity) clazz.newInstance();
            // (这个可以放到rabbitmq异步执行,课程只是单纯打印)
            actions.action();

            
            riskInfoPO.setActivity(activity);

        }

        //输出命中信息
        collector.collect(riskInfoPO);

    }
}
