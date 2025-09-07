#### @ Imooc/Flink-RiskControlSystem
* doc：开发文档
* driver：连接驱动
* env：风控引擎运行环境 <br />
&emsp;|- amis.tar.gz：amis依赖包 ( 前端 ) <br />
&emsp;|- nodejs.tar.gz：http-server依赖包 ( 前端 ) <br />
&emsp;|- docker-compose.tar.gz：docker-compose执行文件 ( docker ) <br />
&emsp;|- clickhouse-common-static_21.1.9.41_amd64.deb：clickhouse依赖包 ( crontab ) <br />
&emsp;|- clickhouse-client_21.1.9.41_all.deb：clickhouse依赖包 ( crontab ) <br />
&emsp;|- flink-shaded-hadoop-2-uber-2.8.3-10.0.jar：flink on yarn依赖包 ( yarn ) <br />
&emsp;|- ImoocRiskCtrlSysEnv.tar.gz：docker环境运行压缩包 <br />
&emsp;|- jar：风控引擎模块 <br />
&emsp;&emsp;|- dataSet：事件行为日志 <br />
&emsp;&emsp;|- crontab: 定时任务脚本 <br />
&emsp;&emsp;|- jars: Flink任务jar包 <br />

* code：项目源码 <br />
&emsp;|- ImoocRiskCtrlSys：风控引擎源码 <br />
&emsp;|- ImoocRiskCtrlSysMgt：风控引擎运营后台源码 <br />
&emsp;|- ImoocFlinkStreamingDemo：Demo源码 <br />
&emsp;|- ImoocRiskCtrlSysEnv：风控系统docker环境源码
