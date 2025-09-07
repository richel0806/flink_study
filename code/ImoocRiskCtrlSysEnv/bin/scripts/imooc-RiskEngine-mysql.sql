-- MySQL dump 10.13  Distrib 5.7.25, for Linux (x86_64)
--
-- Host: localhost    Database: imooc
-- ------------------------------------------------------
-- Server version	5.7.25-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


--
-- Current Database: `imooc`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `imooc` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `imooc`;





--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event` (
  `event_id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `event_name_cn` varchar(100) NOT NULL COMMENT '行为事件名称(cn)',
  `event_code` varchar(100) NOT NULL COMMENT '行为事件名称(en)',
  `event_type` varchar(100) NOT NULL COMMENT '行为事件类型',
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8 COMMENT='行为事件表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'登录成功事件','login_success','LOGIN'),(2,'登录失败事件','login_fail','LOGIN'),(3,'下单事件','order','SHOPPING'),(4,'支付事件','pay','PAY'),(5,'用户信息修改事件','user_profile_modify','ACCOUNT'),(6,'优惠券领取事件','coupons_receive','COUPON'),(7,'优惠券使用事件','coupons_use','COUPON'),(8,'发表评论事件','comment','SHOPPING'),(9,'商品收藏事件','favorites','SHOPPING'),(10,'浏览事件','browse','SHOPPING'),(11,'加入购物车事件','cart_add','SHOPPING'),(12,'注册事件','register','LOGIN');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `groovy_pattern`
--

DROP TABLE IF EXISTS `groovy_pattern`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `groovy_pattern` (
  `auto_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `groovy_id` varchar(100) NOT NULL COMMENT '脚本ID',
  `groovy_name` varchar(100) NOT NULL COMMENT '脚本名称',
  `path` varchar(100) NOT NULL COMMENT '脚本路径',
  `type` varchar(100) NOT NULL COMMENT '脚本分类',
  PRIMARY KEY (`auto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='groovy脚本模板表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groovy_pattern`
--

LOCK TABLES `groovy_pattern` WRITE;
/*!40000 ALTER TABLE `groovy_pattern` DISABLE KEYS */;
/*!40000 ALTER TABLE `groovy_pattern` ENABLE KEYS */;
UNLOCK TABLES;



--
-- Table structure for table `metric_attr`
--

DROP TABLE IF EXISTS `metric_attr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `metric_attr` (
  `metric_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `metric_name` varchar(100) NOT NULL COMMENT '指标名称',
  `metric_sign` varchar(100) NOT NULL COMMENT ' 指标标识 ',
  `scene` varchar(100) NOT NULL COMMENT '风控场景',
  `event` varchar(100) NOT NULL COMMENT '行为事件类型',
  `main_dim` varchar(100) NOT NULL COMMENT '主维度',
  `aggregation` varchar(100) NOT NULL COMMENT '聚合计算',
  `rule_id` int(10) unsigned NOT NULL COMMENT '规则id',
  `metric_code` varchar(100) NOT NULL COMMENT '指标编码',
  `metric_agg_type` varchar(100) NOT NULL COMMENT '计算引擎类型',
  `metric_store` varchar(100) NOT NULL COMMENT '指标值存储路径',
  `is_enable` varchar(100) NOT NULL COMMENT '指标是否开启',
  `datasource` varchar(100) NOT NULL COMMENT '指标数据源',
  `window_size` varchar(100) NOT NULL COMMENT 'flink窗口大小',
  `window_step` varchar(100) NOT NULL COMMENT 'flink窗口步长',
  `window_type` varchar(100) NOT NULL COMMENT 'flink窗口类型',
  `flink_filter` varchar(100) NOT NULL COMMENT 'flink筛选',
  `flink_keyby` varchar(100) NOT NULL COMMENT 'flink分组',
  `flink_watermark` varchar(100) NOT NULL COMMENT 'flink水印',
  PRIMARY KEY (`metric_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='风控指标属性表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metric_attr`
--

LOCK TABLES `metric_attr` WRITE;
/*!40000 ALTER TABLE `metric_attr` DISABLE KEYS */;
/*!40000 ALTER TABLE `metric_attr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metric_fields`
--

DROP TABLE IF EXISTS `metric_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `metric_fields` (
  `field_id` int(10) unsigned NOT NULL COMMENT '自增id',
  `field_name` varchar(100) NOT NULL COMMENT '字段名',
  `mapping_name` varchar(100) NOT NULL COMMENT '字段映射名',
  `mapping_type` varchar(100) NOT NULL COMMENT '映射类型',
  PRIMARY KEY (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='风控字段表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metric_fields`
--

LOCK TABLES `metric_fields` WRITE;
/*!40000 ALTER TABLE `metric_fields` DISABLE KEYS */;
INSERT INTO `metric_fields` VALUES (1,'profile_grade','event:profile:grade','kafka'),(2,'user_id_int','event:user_id_int','kafka'),(3,'event_time','event:event_time','kafka'),(4,'device_area','event:event_context:device:area','kafka'),(5,'device_ip','event:event_context:device:ip','kafka'),(6,'product_id','event:event_context:product:id','kafka'),(7,'product_price','event:event_context:product:price','kafka'),(8,'device_city','event:event_context:device:city','kafka'),(9,'event_type','event:event_type','kafka'),(10,'event_name','event:event_name','kafka'),(11,'product_category','event:event_context:product:category','kafka');
/*!40000 ALTER TABLE `metric_fields` ENABLE KEYS */;
UNLOCK TABLES;



--
-- Table structure for table `rule`
--

DROP TABLE IF EXISTS `rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rule` (
  `auto_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(100) NOT NULL COMMENT '规则版本',
  `rule_name` varchar(100) NOT NULL COMMENT '规则名称',
  `event_name` varchar(100) NOT NULL COMMENT '行为事件',
  `scene` varchar(100) NOT NULL COMMENT '风控场景',
  `is_enable` varchar(100) NOT NULL COMMENT '规则是否开启',
  `rule_code` varchar(100) NOT NULL COMMENT '规则编码',
  `rule_type` varchar(100) NOT NULL COMMENT '规则类型',
  `is_groovy` varchar(100) NOT NULL COMMENT '是否需要实时调整规则条件',
  `expression` varchar(100) DEFAULT NULL COMMENT '条件表达式',
  `metric_source` varchar(100) DEFAULT NULL COMMENT '指标值提取途径',
  `time_arrange` varchar(100) DEFAULT NULL COMMENT '指标值时间范围(分钟)',
  `target_user` varchar(100) DEFAULT NULL COMMENT '适用对象',
  PRIMARY KEY (`auto_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COMMENT='原子规则表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rule`
--

LOCK TABLES `rule` WRITE;
/*!40000 ALTER TABLE `rule` DISABLE KEYS */;
INSERT INTO `rule` VALUES (1,'v1','同一地区的IP在最近3小时内注册账号数超过50次','register','优惠券场景','true','RULE_1','统计规则','是','','groovy','arrange|180','all'),(2,'v1','账号在最近3分钟内登录次数超过5次','login_success','优惠券场景','true','RULE_2','统计规则','是','','groovy','arrange|3','all'),(3,'v1','账号在最近15分钟内IP更换次数超过3次','user_profile_modify','优惠券场景','true','RULE_3','统计规则','是','','groovy','arrange|15','all'),(4,'v1','用户在最近3天内修改过手机号码且其他非登录的行为事件数量少于3','user_profile_modify,order,pay,coupons_receive,coupons_use,comment,favorites,browse,cart_add','优惠券场景','true','RULE_4','行为规则','否','<3','redis','arrange|72','all'),(5,'v1','最近10天无登录且促销活动有登录','login_success,coupons_receive','优惠券场景','true','RULE_5','统计规则','否','>1','redis','arrange|240','all'),(6,'v1','用户没有使用常用IP下单','order','优惠券场景','true','RULE_6','静态规则','否','>1','redis',NULL,'all'),(7,'v1','账号券领取的数量超过50张','coupons_receive','优惠券场景','true','RULE_7','统计规则','否','>50','redis',NULL,'all'),(8,'v1','券领取的用户在最近1个月的IP更换次数超过5次','any','优惠券场景','true','RULE_8','统计规则','否','>5','clickhouse','arrange|720','all'),(9,'v1','用户在15分钟内的行为路径是\'登录-领券-下单\'','any','优惠券场景','true','RULE_9','行为规则','是',NULL,'groovy','arrange|15','all'),(10,'v1','购买商品类目数量小于3','any','优惠券场景','true','RULE_10','统计规则','否','<3','clickhouse',NULL,'all'),(11,'v1','商品交易时间间隔低于15分钟','pay,order','优惠券场景','true','RULE_11','统计规则','否','<15','redis',NULL,'all'),(12,'v1','优惠券领取账户是注册时间少于30分钟','coupons_receive,register','优惠券场景','true','RULE_12','统计规则','是','','groovy',NULL,'all'),(13,'v1','账号等级为L2以上的用户各行为之间时间间隔平均少于3分钟','browse','优惠券场景','true','RULE_13','行为规则','是','','groovy',NULL,'L2');
/*!40000 ALTER TABLE `rule` ENABLE KEYS */;
UNLOCK TABLES;



--
-- Table structure for table `rule_set`
--

DROP TABLE IF EXISTS `rule_set`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rule_set` (
  `auto_id` int(10) unsigned NOT NULL COMMENT '自增id',
  `rule_code` varchar(100) NOT NULL COMMENT '规则编码',
  `rule_set_name` varchar(100) NOT NULL COMMENT '规则组名称',
  `set_code` varchar(100) NOT NULL COMMENT '规则组编码',
  `activation_object_name` varchar(100) DEFAULT NULL COMMENT '策略类名',
  `rules_expression` varchar(100) DEFAULT NULL COMMENT '规则组逻辑表达式',
  PRIMARY KEY (`auto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='规则组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rule_set`
--

LOCK TABLES `rule_set` WRITE;
/*!40000 ALTER TABLE `rule_set` DISABLE KEYS */;
INSERT INTO `rule_set` VALUES (1,'RULE_10','规则组1','RULES_1','com.imooc.RiskCtrlSys.service.activity.InclusionActivity','RULE_10'),(2,'RULE_7,RULE_11','规则组2','RULES_2','com.imooc.RiskCtrlSys.service.activity.InclusionActivity','RULE_7&&RULE_11'),(4,'RULE_6,RULE_8,RULE_4,RULE_5','规则组3','RULES_3','com.imooc.RiskCtrlSys.service.activity.MarkActivity','RULE_6&&RULE_8&&(RULE_4||RULE_5)');
/*!40000 ALTER TABLE `rule_set` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scene`
--

DROP TABLE IF EXISTS `scene`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scene` (
  `scene_id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `scene_name_cn` varchar(100) NOT NULL COMMENT '场景名称',
  `scene_code` varchar(100) NOT NULL COMMENT '场景编码',
  PRIMARY KEY (`scene_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='风控事件场景表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scene`
--

LOCK TABLES `scene` WRITE;
/*!40000 ALTER TABLE `scene` DISABLE KEYS */;
INSERT INTO `scene` VALUES (1,'账号场景','SCEN_ACCOUNT'),(2,'登录场景','SCEN_LOGIN'),(3,'购物场景','SCEN_SHOPPING'),(4,'支付场景','SCEN_PAY'),(5,'优惠券场景','SCEN_COUPON');
/*!40000 ALTER TABLE `scene` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scene_event`
--

DROP TABLE IF EXISTS `scene_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scene_event` (
  `auto_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `scene_name_cn` varchar(100) NOT NULL COMMENT '场景名称',
  `event_name_cn` varchar(100) NOT NULL COMMENT '行为事件名称',
  PRIMARY KEY (`auto_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8 COMMENT='风控场景-行为事件-多对多映射表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scene_event`
--

LOCK TABLES `scene_event` WRITE;
/*!40000 ALTER TABLE `scene_event` DISABLE KEYS */;
INSERT INTO `scene_event` VALUES (1,'优惠券场景','优惠券领取事件'),(2,'优惠券场景','优惠券使用事件'),(3,'优惠券场景','浏览事件'),(4,'优惠券场景','用户信息修改事件'),(5,'优惠券场景','发表评论事件'),(6,'优惠券场景','商品收藏事件'),(7,'优惠券场景','加入购物车事件'),(8,'优惠券场景','下单事件'),(9,'优惠券场景','登录成功事件'),(10,'优惠券场景','登录失败事件'),(11,'优惠券场景','注册事件'),(12,'支付场景','支付事件'),(13,'账号场景','用户信息修改事件'),(14,'购物场景','发表评论事件'),(15,'购物场景','商品收藏事件'),(16,'购物场景','浏览事件'),(17,'购物场景','加入购物车事件'),(18,'购物场景','下单事件'),(19,'登录场景','登录成功事件'),(20,'登录场景','登录失败事件'),(21,'登录场景','注册事件');
/*!40000 ALTER TABLE `scene_event` ENABLE KEYS */;
UNLOCK TABLES;



/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-23  9:08:06
