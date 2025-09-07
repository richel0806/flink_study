package com.imooc.RiskCtrlSys.service.activity;

import com.imooc.RiskCtrlSys.service.actions.InclusionAction;

/**
 * author: Imooc
 * description: 名单策略
 * date: 2023
 */

public class InclusionActivity implements Activity {

    //执行策略动作
    public void action() {
        InclusionAction actions =  new InclusionAction();
        actions.doAction();
    }
}
