package com.imooc.RiskCtrlSys.flink.utils;

import com.imooc.RiskCtrlSys.model.EventPO;
import com.imooc.RiskCtrlSys.model.MetricsConfPO;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * author: Imooc
 * description: Redis 键名工具类
 * date: 2023
 */

public class RedisKeyUtil {

    /**
     * author: Imooc
     * description: 指标 Redis Key组装
     * @return java.lang.String
     */
    public static String redisKeyFormatForMetric(EventPO eventPO,int redis_key_num) {

        /* **********************
         *
         * a.
         * Redis Key格式: 指标id:分组:指标主维度:计算方式:指标版本号:编号:年月日小时分
         * (这个Redis Key格式可以根据自己的业务实际情况设计)
         * (这里的时间戳是指标计算时候的时间戳, 不是写入Redis时候的时间戳)
         *
         * b.
         * Redis Key格式设计思路：
         * 1. 能够快速获取到规则对应的指标值 (根据指标id和分组)
         * 2. 能够快速获取到指定的最近时间段的指标值 (根据编号)
         * 3. 能够快速将单位指标值进行计算 (因为Redis存放的只是单位指标值, 根据指标主纬度和计算方式)
         * 4. 能够快速获取到最新(更新后)的指标值 (根据版本号)
         *
         * c.
         * 难点是根据编号获取到指定的最近时间段的指标值,
         * 根据编号获取到指定的最近时间段的指标值 算法思路：
         * 例如要获取最近10分钟的指标值:
         * 1. 假设指标计算是以1分钟窗口大小计算指标,每1分钟计算1次, 并将指标值存入Redis,
         *    所以10分钟内Redis就是有10个1分钟的指标值,
         *    (最近10分钟的指标值, 就是将最近10个1分钟的指标值进行相加)
         * 2. 那么问题就是要获取到最近10分钟的指标值, 就是根据编号往上取10个指标值就可以了
         * 3. Redis的每个key的存储是有个时间戳的,
         *    采样窗口 = 当前时间戳 - 指标最后的单位指标值存储的时间戳,
         *    如果采样窗口的时间大于 10 分钟, 那么表明最近10分钟没有新指标值, 无需获取,
         *    如果采样窗口的时间小于 10 分钟, 那么表明最近10分钟有新指标值, 需要获取,
         * 4. 那么问题就转化为要获取多少个单位指标值, 才符合最近的10分钟内
         *    采样计算公式： (指定时间-采样窗口) ÷ 采样间隔 = 采样次数
         *    指定时间：10分钟
         *    采样间隔：1分钟
         *    采样次数：要获取的单位指标值数量
         *
         * *********************/
        String key = "";


        //规则id
        String rule_id = eventPO.getSingleRule().getRule_code();
        //指标
        MetricsConfPO metricsConfPO = eventPO.getMetrics_conf();
        //指标id
        String metric_id = String.valueOf(metricsConfPO.getMetric_id());
        //分组
        String flink_keyby = metricsConfPO.getFlink_keyby();
        //主纬度
        String main_dim = metricsConfPO.getMain_dim();
        //计算方式
        String aggregation = metricsConfPO.getAggregation();
        //版本号
        String version =metricsConfPO.getVersion();

        //编号
        String num = String.valueOf(redis_key_num);

        //年月日小时分
        String localDateTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMdHHmm"));


        //指标的Redis Key组装
        //规则id:指标id:分组:指标主维度:计算方式:指标版本号:编号:时间戳
        key= rule_id+":"+metric_id+":"+flink_keyby+":"+main_dim+":"+aggregation+":"+version+":"+num+":"+localDateTime;

        //Redis Key 键名大写
        return key.toUpperCase();
    }

    /**
     * author: Imooc
     * description: 获取指标Redis Key
     * @param eventPO:
     * @param redis_key_num: Redis编号
     * @param time_arrange:  前n分钟
     * @return java.lang.String
     */
    public static String getRedisKeyForMetric(EventPO eventPO,int redis_key_num,int time_arrange) {

        String key = "";


        //规则id
        String rule_id = eventPO.getSingleRule().getRule_code();
        //指标
        MetricsConfPO metricsConfPO = eventPO.getMetrics_conf();
        //指标id
        String metric_id = String.valueOf(metricsConfPO.getMetric_id());
        //分组
        String flink_keyby = metricsConfPO.getFlink_keyby();
        //主纬度
        String main_dim = metricsConfPO.getMain_dim();
        //计算方式
        String aggregation = metricsConfPO.getAggregation();
        //版本号
        String version =metricsConfPO.getVersion();

        //编号
        String num = String.valueOf(redis_key_num);

        LocalDateTime now = LocalDateTime.now();
        //获取前n分钟的时间
        String dateTime = now.minusMinutes(Long.valueOf(time_arrange)).format(DateTimeFormatter.ofPattern("yyyyMdHH"));

        //计算分钟
        String minute = String.valueOf(now.getMinute()-redis_key_num);


        //指标的Redis Key组装
        //规则id:指标id:分组:指标主维度:计算方式:指标版本号:编号:时间戳
        key= rule_id+":"+metric_id+":"+flink_keyby+":"+main_dim+":"+aggregation+":"+version+":"+num+":"+dateTime+minute;


        //Redis Key 键名大写
        return key.toUpperCase();
    }


}
