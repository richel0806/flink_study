package com.imooc.RiskCtrlSys.flink.job.aviator;

import com.googlecode.aviator.runtime.function.AbstractFunction;
import com.googlecode.aviator.runtime.type.AviatorObject;

/**
 * author: Imooc
 * description: Aviator 自定义函数 (从Redis获取指标值)
 * date: 2023
 */

public class MetricRedisFunction extends AbstractFunction {

    private String fieldName;

    public MetricRedisFunction(String fieldName) {
        this.fieldName = fieldName;
    }

    @Override
    public AviatorObject call() throws Exception {

        return super.call();

    }

    /**
     * author: Imooc
     * description: 方法名
     * @param :
     * @return java.lang.String
     */
    @Override
    public String getName() {
        return "metricRedis";
    }
}
