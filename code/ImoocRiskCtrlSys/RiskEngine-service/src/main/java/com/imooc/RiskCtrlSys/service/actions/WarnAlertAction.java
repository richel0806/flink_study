package com.imooc.RiskCtrlSys.service.actions;

/**
 * author: Imooc
 * description: 风险告警动作
 * date: 2023
 */

public class WarnAlertAction implements Action {
    //执行动作
    @java.lang.Override
    public void doAction() {
        System.out.print("风险告警");
    }
}
