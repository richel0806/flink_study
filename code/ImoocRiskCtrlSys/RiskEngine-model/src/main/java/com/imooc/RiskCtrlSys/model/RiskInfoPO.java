package com.imooc.RiskCtrlSys.model;

import lombok.Data;

/**
 * author: Imooc
 * description: 风险信息POJO
 * date: 2023
 */

@Data
public class RiskInfoPO {

    /**
     * uid
     */
    private String user_id_int;
    /**
     * 规则命中原因
     */
    private String hit_reason;

    /**
     * 已执行的风控策略
     */
    private String activity;
}
