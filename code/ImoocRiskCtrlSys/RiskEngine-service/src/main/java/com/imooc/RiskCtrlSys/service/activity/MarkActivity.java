package com.imooc.RiskCtrlSys.service.activity;

import com.imooc.RiskCtrlSys.service.actions.MarkAction;

/**
 * author: Imooc
 * description: 标注策略
 * date: 2023
 */

public class MarkActivity implements Activity {

    //执行策略动作
    public void action() {
        MarkAction action = new MarkAction();
        action.doAction();
    }
}
