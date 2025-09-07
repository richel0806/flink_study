package com.imooc.RiskCtrlSys.service.actions;

/**
 * author: Imooc
 * description: 发送邮件动作
 * date: 2023
 */

public class EmailAction implements Action {
    //执行动作
    @java.lang.Override
    public void doAction() {
        System.out.print("发送邮件");
    }
}
