package com.imooc.RiskCtrlSys.flink.job.map;

import com.imooc.RiskCtrlSys.flink.utils.RedisKeyUtil;
import com.imooc.RiskCtrlSys.model.EventPO;
import org.apache.flink.api.common.functions.RichMapFunction;
import org.apache.flink.api.common.state.ValueState;
import org.apache.flink.api.common.state.ValueStateDescriptor;
import org.apache.flink.api.java.tuple.Tuple2;

/**
 * author: Imooc
 * description: 组装 Redis Key
 * date: 2023
 */

public class MetricMapForRedisKey extends
        RichMapFunction<
                Tuple2<EventPO, Double>,
                Tuple2<String, String>> {

    //redis编号
    private ValueState<Integer> redis_key_num_state;
    /**
     * author: Imooc
     * description: 将输出类型转换为 Tuple2<String,String>
     * @param in:
     * @return org.apache.flink.api.java.tuple.Tuple2<java.lang.String,java.lang.String>
     */
    @Override
    public Tuple2<String, String> map(Tuple2<EventPO,Double> in) throws Exception {

        //获取状态的存储
        ValueStateDescriptor<Integer> stateDescriptor = new ValueStateDescriptor<>("redis_key_num_state", Integer.class);
        redis_key_num_state = getRuntimeContext().getState(stateDescriptor);

        //编号计算
        int old = redis_key_num_state.value();
        EventPO eventPO = in.f0;

        //10个为一组
        if (old == 10) {
            old = 0;
        }else {
            old++;
        }
        int num = old;
        //更新状态
        redis_key_num_state.update(num);


        //组装Redis Key
        String key = RedisKeyUtil.redisKeyFormatForMetric(in.f0,num);
        //组装输出格式
        Tuple2<String, String> tuple2 = new Tuple2<>();
        tuple2.f0 = key;
        tuple2.f1 = String.valueOf(in.f1);
        return tuple2;
    }
}
