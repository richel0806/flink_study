#### 时间格式


|类别| 格式 | 举例 
| -- | -- | -- |
| 日期分钟秒 | yyyy-MM-dd HH:mm:ss | ```2023-01-02 15:03:00``` |
| 时间戳 | 精确到毫秒 | ```1672644600000``` |
| Flink 窗口 | 秒 | 
| Flink CheckPoint | 秒 | 
| Flink 数据延迟 | 毫秒 | 



#### Kafka消息数据格式 (json)

```json

 {  
   "event_id": "gb997",
   "user_id_str": "5lKbTXeNdF",
   "user_id_int": 238019,
   "event_behavior_id": 587,
   "event_behavior_name": "CLICK",
   "event_target_name": "CATALOG:PHONE:XIAOMI",
   "event_target_id": 8649,
   "event_type": "LOGIN",
   "event_level": "NORMAL",
   "event_name": "login_success",
   "event_source": "USER Middle Platform",
   "event_time": "2023-01-02 15:03:00",
   "event_context": {
      "device":{
         "ip": "14.119.104.189",
         "province": "广东",
         "city": "深圳",
         "area": "南山区",
         "imei": "868540050954128",
         "imsi": "460080585306741"
      },
      "profile":{
         "grade": "L1"
      },
      "product":{
         "id": "S372c",
         "price": "26.0",
         "category": "Clothing"
      }
   }
}

```

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| event_source | 事件接入来源 |String |
| event_name | 事件名称 |String |
| event_id | 事件唯一标识符 |String |
| event_type | 事件类型 |String |
| event_time | 事件时间 |String |
| event_level | 事件等级 |String |
| user_id_str | 用户id(字符串) |String |
| user_id_int | 用户id(数字型) |Integer |
| event_behavior_id | 事件动作id |Integer |
| event_behavior_name | 事件动作名称 |String |
| event_target_id | 事件目标id |Integer |
| event_target_name | 事件目标名称 |String |以:分隔,无固定格式,课程格式是 目标类型:类目:品牌
| event_context | 事件上下文信息 | Construct |自定义, 无固定格式, 课程指定了3个上下文信息:设备信息,用户信息,商品信息



#### mysql 

##### 数据库：imooc


1. **`rule ( 原子规则表 )`**

字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| auto_id | 自增id | int |
| rule_code | 规则唯一编码 | varchar |规则唯一标识
| version | 规则版本 | varchar |
| rule_name | 规则名称 | varchar |
| rule_type | 规则类型 | varchar | 
| scene | 风控场景 (单个) | varchar | 限定规则只适配单个风控场景
| event_name | 行为事件 (多个) | varchar |以,隔开
| is_enable | 规则是否开启 | varchar |值：true|false
| is_groovy | 是否使用Groovy模板 | varchar |值：true|false
| expression | 条件表达式 | varchar |格式：主维度|运算符和阈值 (限定单一条件)
| time_arrange | 指标值时间范围(分钟) | varchar | 例: arrange|3 表示 3分钟之内
| metric_source | 指标值获取途径 | varchar 
| target_user | 适用对象 | varchar 



2. **`metric_attr (风控指标属性表)`**

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| metric_id | 自增id | int |
| rule_code | 规则唯一编码 | varchar |
| metric_name | 指标名称 | varchar |
| metric_code | 指标编码 | varchar |指标唯一标识
| metric_agg_type | 计算引擎类型 | varchar |用于筛选需要flink计算的指标
| metric_store | 指标值存储路径 | varchar |redis,clickhouse
| scene | 风控场景 | varchar |
| event | 行为事件 | varchar |以,隔开
| main_dim | 主维度 | varchar | 以,隔开
| aggregation | 聚合计算 | varchar
| is_enable | 指标是否开启 | varchar |
| datasource | 指标数据源 | varchar |
| window_size | flink窗口大小 | varchar |
| window_step | flink窗口步长 | varchar |
| window_type | flink窗口类型 | varchar |
| flink_filter | flink筛选 | varchar |
| flink_keyby | flink分组 | varchar |
| flink_watermark | flink水印 | varchar |


3. **`metric_field ( 指标字段映射表 )`**

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| field_id | 自增id | int |
| field_name | 字段名称 | varchar |
| mapping_name | 字段映射名 | varchar |topic:层级1:层级2:映射名
| mapping_type | 映射类型 | varchar |Kafka,Mysql


4. **`rule_set ( 规则组表 )`**

字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| auto_id | 自增id | int |
| set_code | 规则组唯一编码 | varchar |规则组唯一标识
| rule_code | 规则唯一编码 | varchar |多个规则以逗号隔开 例：a,b,c
| rule_set_name | 规则组名称 | varchar |
| activation_object_name | 策略类名 | varchar
| rules_expression | 规则组逻辑表达式 | varchar | 例：a&&(b||c)


5. **`groovy_pattern ( groovy脚本模板表 )`**

字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| auto_id | 自增id | int |
| groovy_id | 脚本ID | varchar |脚本唯一标识
| groovy_name | 脚本名称 | varchar |
| path | 脚本路径 | varchar |
| type | 脚本分类 | varchar |值：cep


6. **`scene ( 风控场景表 )`**

| 字段名 | 字段含义 | 字段类型 
| -- | -- | -- |
| scene_id | 自增id | int |
| scene_name_cn | 场景名称 | varchar |
| scene_code | 场景编码 | varchar |

7. **`event (行为事件表)`**

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| event_id | 自增id | int |
| event_name_cn | 行为事件名称(cn) | varchar |
| event_code | 行为事件名称(en) | varchar |
| event_type | 行为事件类型 | varchar |

8. **`scene_event (风控场景-行为事件-多对多映射表)`**

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| auto_id | 自增id | int |
| scene_name_cn | 风控场景名称 | varchar |
| event_name_cn | 行为事件名称 | varchar |




#### clickhouse

##### 数据库：rods (存放直接从Kafka同步的数据)
##### 数据库：rows (存放经过Flink预计算后的数据)


##### 1. rods.dwd_analytics_event_from_kafka_sync (Kafka用户行为数据同步中间表)

| 字段名 | 字段含义 | 字段类型 
| -- | -- | -- |
| userId | 用户id | UInt64 |
| eventName | 事件名称 | String |
| eventTarget | 事件目标 | String |
| eventTime | 事件时间 | DateTime |


##### 2. rods.dwd_analytics_event_from_kafka_res (Kafka用户行为数据存放表)

| 字段名 | 字段含义 | 字段类型 
| -- | -- | -- |
| userId | 用户id | UInt64 |
| eventName | 事件名称 | String |
| eventTarget | 事件目标 | String |
| eventTime | 事件时间 | DateTime |

##### 3. rods.dwd_analytics_event_from_kafka_mv (Kafka用户行为数据同步物化视图表)

| 字段名 | 字段含义 | 字段类型 
| -- | -- | -- |
| userId | 用户id | UInt64 |
| eventName | 事件名称 | String |
| eventTarget | 事件目标 | String |
| eventTime | 事件时间 | DateTime |


##### 4. rows.dwb_analytics_event_sequence_groupby_uid_eventTime_from_script (用户行为序列轻度聚合表)

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| userId | 用户id | UInt64 |
| eventSequence | 行为序列 | 例子: Array(Tuple(UInt64,Tuple(String,DateTime,UInt32,String))) | [(uid,('行为1','2023-01-01 09:01:01',20230101090101,'登录页面'))]
| windowTime | 窗口时间段 | DateTime | 以天作为窗口时间段


##### 5. rows.dwb_analytics_eventindex_groupby_uid_event_from_flink (事件行为维度指标轻度聚合表)

| 字段名 | 字段含义 | 字段类型 | 备注
| -- | -- | -- | -- |
| userId | 用户id | UInt64 |
| eventName | 事件行为名称 | String | 如：'登录行为'
| event_priv_factor_index | 事件维度指标 | Array(Map(String, Array(String))) | 维度指标名对应Map的key,以` `` `作为分割<br />维度指标值对应Map的value<br />`[{'设备屏幕``设备品牌``设备系统':['800*64``1060*70','小米','Android``ios'],'登录次数``登录平均频率':['12','0.2/天']}] `
| event_priv_factor | 事件维度 | Array(String) | 事件维度对应多个事件维度指标<br />通过事件维度的Array下标，<br />可以找到对应的事件维度指标所在的Array的位置<br />如：['登录设备维度','登录时间维度','登录地区维度']
| event_comm_attr | 事件公有属性 | Map(String, String) | 最新保留的不变的公有属性,如：事件渠道，事件行为目标
| windowTime | 窗口时间段 | DateTime | 可以周,月,季度



##### 6. default.ch_imooc_test ( imooc 测试表 )

字段名 | 字段含义 | 字段类型 
| -- | -- | -- |
| name | 名称 | String |



#### kafka topic

1. imoocevent  (行为事件 topic)

2. imooctest (测试 topic)


#### redis

* 风险指标 key 格式 = 指标ID:主维度1:主维度2:时间间隔
* 时间间隔 = 当前时间戳 - 指标最后更新时间戳 
* 主维度 = 行为事件id

#### hbase

1. riskengine_metrices (风控指标)