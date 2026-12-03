/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.5.29-MariaDB, for Linux (x86_64)
--
-- Host: 172.16.100.151    Database: xq
-- ------------------------------------------------------
-- Server version	5.7.35-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `xq`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `xq` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `xq`;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最近一次访问时间',
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '平台名称，默认为微信',
  `role_id` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的roleId',
  `uid` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的userId',
  `client_id` varchar(200) NOT NULL DEFAULT '' COMMENT '客户端ID',
  `wss_addr` varchar(200) NOT NULL DEFAULT '' COMMENT 'websocket服务器地址',
  `ip` varchar(40) NOT NULL DEFAULT '' COMMENT '用户来源IP地址',
  `author_code` varchar(500) NOT NULL DEFAULT '' COMMENT '用户授权码',
  `user_agent` varchar(500) NOT NULL DEFAULT '' COMMENT '用户UA',
  `server_id` int(11) NOT NULL DEFAULT '0' COMMENT '所在区服',
  `user_name` varchar(128) NOT NULL DEFAULT '' COMMENT '用户名称',
  `nick` varchar(128) NOT NULL DEFAULT '' COMMENT '用户昵称',
  PRIMARY KEY (`id`),
  KEY `index_name` (`platform`,`uid`),
  KEY `proxy_user_update_time_ip_index` (`update_time`,`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=19903 DEFAULT CHARSET=utf8mb4 COMMENT='app侦测的信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cloud`
--

DROP TABLE IF EXISTS `cloud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cloud` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '首次创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `platform` varchar(50) NOT NULL DEFAULT '',
  `uid` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在胡莱的id',
  `role_id` varchar(40) NOT NULL DEFAULT '' COMMENT '在用户表中的Id',
  `state` int(11) NOT NULL DEFAULT '0' COMMENT '0.停止状态 1.正在工作',
  `user_info` varchar(5000) NOT NULL DEFAULT '' COMMENT '用户登录信息',
  `config_info` varchar(5000) NOT NULL DEFAULT '' COMMENT '用户配置',
  `sub_info` mediumblob COMMENT '压缩之后的用户属臣库',
  `user_info_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '用户信息上传的时间',
  `user_info_err` varchar(100) NOT NULL DEFAULT '' COMMENT '用户信息失效的原因',
  `work_time` timestamp NOT NULL DEFAULT '2019-12-31 16:00:00' COMMENT '该用户被工作节点接管的时间',
  `work_ip` varchar(50) NOT NULL DEFAULT '' COMMENT '当前工作所在的IP地址',
  `logs` varchar(5000) NOT NULL DEFAULT '' COMMENT '最近日志信息',
  `update_timestamp` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cloud_platform_role_id_uindex` (`platform`,`role_id`),
  UNIQUE KEY `cloud_update_timestamp_uindex` (`update_timestamp`),
  KEY `idx_state` (`state`),
  KEY `cloud_state_work_time_index` (`state`,`work_time`),
  KEY `cloud_platform_role_id_state_index` (`platform`,`role_id`,`state`),
  KEY `cloud_create_time_index` (`create_time`),
  KEY `cloud_work_time_index` (`work_time`)
) ENGINE=InnoDB AUTO_INCREMENT=82608 DEFAULT CHARSET=utf8mb4 COMMENT='云';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cmd`
--

DROP TABLE IF EXISTS `cmd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cmd` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(40) NOT NULL DEFAULT '' COMMENT '设备码',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(40) NOT NULL DEFAULT '' COMMENT '最近一次命令的名称',
  `tk` bigint(20) NOT NULL DEFAULT '0' COMMENT '命令上传携带的时间戳',
  `act_count` int(11) NOT NULL DEFAULT '1' COMMENT 'code, name, count相同的命令出现的次数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_code` (`code`,`name`,`tk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户命令表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `code`
--

DROP TABLE IF EXISTS `code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `code` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最近一次访问时间',
  `ip` varchar(50) NOT NULL DEFAULT '' COMMENT '请求者IP',
  `machine_id` varchar(50) NOT NULL DEFAULT '' COMMENT '设备号',
  `tick_count` varchar(50) NOT NULL DEFAULT '' COMMENT '系统TickCount，用于识别是否重复请求',
  `code` varchar(40) NOT NULL DEFAULT '' COMMENT '设备码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_code` (`code`),
  KEY `idx_ip` (`ip`),
  KEY `idx_machine_id` (`machine_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17842023 DEFAULT CHARSET=utf8mb4 COMMENT='软件启动码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `once_work`
--

DROP TABLE IF EXISTS `once_work`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `once_work` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最近一次访问时间',
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '平台名称，默认为微信',
  `role_id` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的roleId',
  `work_info` varchar(5000) NOT NULL DEFAULT '' COMMENT '一次性任务具体内容',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_platform_role_id_uindex` (`platform`,`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29475 DEFAULT CHARSET=utf8mb4 COMMENT='一次性任务';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `player`
--

DROP TABLE IF EXISTS `player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '渠道名称，为空表示是微信小程序',
  `partition_id` int(11) NOT NULL DEFAULT '0' COMMENT '大区',
  `uid` varchar(40) NOT NULL DEFAULT '' COMMENT '玩家的用户Id',
  `level` int(11) NOT NULL DEFAULT '0' COMMENT '玩家等级',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_uid` (`platform`,`uid`),
  KEY `idx_level` (`level`),
  KEY `player_channel_partition_id_index` (`platform`,`partition_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='玩家信息总表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `price`
--

DROP TABLE IF EXISTS `price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `price` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` varchar(40) NOT NULL COMMENT '商品Id',
  `money` int(11) NOT NULL COMMENT '价格（人民币）：分',
  `money_inner` int(11) NOT NULL COMMENT '内部价格（人民币）：分',
  `vip_time` int(11) NOT NULL COMMENT 'VIP时间：天',
  `product_info` varchar(100) NOT NULL COMMENT '商品描述',
  `max_day_count` int(11) NOT NULL DEFAULT '0' COMMENT '每天的限购数量',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='商品价格表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `proxy_user`
--

DROP TABLE IF EXISTS `proxy_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proxy_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最近一次访问时间',
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '平台名称，默认为微信',
  `role_id` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的roleId',
  `uid` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的userId',
  `client_id` varchar(200) NOT NULL DEFAULT '' COMMENT '客户端ID',
  `wss_addr` varchar(200) NOT NULL DEFAULT '' COMMENT 'websocket服务器地址',
  `ip` varchar(40) NOT NULL DEFAULT '' COMMENT '用户来源IP地址',
  `author_code` varchar(500) NOT NULL DEFAULT '' COMMENT '用户授权码',
  `user_agent` varchar(500) NOT NULL DEFAULT '' COMMENT '用户UA',
  PRIMARY KEY (`id`),
  KEY `index_name` (`platform`,`uid`),
  KEY `proxy_user_update_time_ip_index` (`update_time`,`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=11178 DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sn`
--

DROP TABLE IF EXISTS `sn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sn` varchar(50) NOT NULL COMMENT '注册码',
  `wx_user_id` int(11) NOT NULL COMMENT '创建者在wx_user表中的Id',
  `record_id` int(11) NOT NULL DEFAULT '0' COMMENT '在wx_record表中的Id号',
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '渠道名称，为空表示微信渠道',
  `role_id` varchar(50) NOT NULL DEFAULT '' COMMENT '使用者的游戏角色Id，如果为0表示还没有被使用过',
  `total_time` int(11) NOT NULL DEFAULT '0' COMMENT '该注册码包含的VIP时间：天',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `use_time` varchar(50) NOT NULL DEFAULT '' COMMENT '使用时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_sn` (`sn`),
  KEY `idx_wx_user_id` (`wx_user_id`),
  KEY `idx_record_id` (`record_id`),
  KEY `idx_role_id` (`platform`,`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=136195 DEFAULT CHARSET=utf8mb4 COMMENT='注册码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最近一次访问时间',
  `code` varchar(40) NOT NULL DEFAULT '' COMMENT '最近一次访问的设备码',
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '平台名称，默认为微信',
  `role_id` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的roleId',
  `uid` varchar(40) NOT NULL DEFAULT '' COMMENT '用户在平台的userId',
  `server_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户所在的区',
  `partition_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户所在的大区',
  `user_name` varchar(128) NOT NULL DEFAULT '' COMMENT '微信授权的用户名称',
  `nick` varchar(128) NOT NULL DEFAULT '' COMMENT '用户游戏昵称',
  `vip_level` int(11) NOT NULL DEFAULT '0' COMMENT '用户的vip等级 0.免费用户 1.付费用户 2.超级付费用户 3.内部用户',
  `tower_count` int(11) NOT NULL DEFAULT '0' COMMENT '今天已经爬塔的次数',
  `tower_date` date NOT NULL COMMENT '爬塔计数的日期',
  `chest_count` int(11) NOT NULL DEFAULT '0' COMMENT '今天已经挖矿的次数',
  `chest_date` date NOT NULL COMMENT '挖矿计数的日期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_platform_role_id_uindex` (`platform`,`role_id`),
  KEY `user_platform_uid_index` (`platform`,`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=217698 DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vip`
--

DROP TABLE IF EXISTS `vip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `vip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `platform` varchar(50) NOT NULL DEFAULT '' COMMENT '平台名称，默认为微信',
  `role_id` varchar(50) NOT NULL COMMENT '用户的游戏角色Id',
  `vip_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '用户的VIP截止时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `vip_platform_role_id_uindex` (`platform`,`role_id`),
  KEY `idx_vip_time` (`vip_time`)
) ENGINE=InnoDB AUTO_INCREMENT=60744 DEFAULT CHARSET=utf8mb4 COMMENT='用户的VIP信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wx_record`
--

DROP TABLE IF EXISTS `wx_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wx_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '首次创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `channel` varchar(20) NOT NULL DEFAULT '' COMMENT '用户下单时候的渠道名称',
  `record_id` varchar(32) DEFAULT NULL COMMENT '订单号',
  `product_id` varchar(40) NOT NULL COMMENT '商品Id',
  `total_time` int(11) NOT NULL COMMENT '该注册码包含的VIP时间：秒',
  `price` int(11) NOT NULL COMMENT '商品价格',
  `count` int(11) NOT NULL COMMENT '商品数量',
  `state` int(11) NOT NULL COMMENT '订单状态： 0.待支付 1.已支付',
  `wx_user_id` int(11) NOT NULL COMMENT '用户在wx_user表中的Id',
  `bank_type` varchar(32) NOT NULL DEFAULT '' COMMENT '付款银行',
  `wx_transaction_id` varchar(32) NOT NULL DEFAULT '' COMMENT '微信支付订单号',
  `time_end` varchar(30) NOT NULL DEFAULT '' COMMENT '支付完成时间：格式为yyyyMMddHHmmss',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_record_id` (`record_id`),
  KEY `idx_state` (`state`),
  KEY `idx_wx_user_id` (`wx_user_id`),
  KEY `wx_record_wx_user_id_state_create_time_index` (`wx_user_id`,`state`,`create_time`),
  KEY `wx_record_wx_user_id_product_id_state_create_time_index` (`wx_user_id`,`product_id`,`state`,`create_time`),
  KEY `wx_record_product_id_state_price_create_time_index` (`product_id`,`state`,`price`,`create_time`),
  KEY `wx_record_price_index` (`price`),
  KEY `wx_record_create_time_index` (`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=378726 DEFAULT CHARSET=utf8mb4 COMMENT='微信支付订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wx_user`
--

DROP TABLE IF EXISTS `wx_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wx_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(50) DEFAULT NULL,
  `user_type` int(11) NOT NULL DEFAULT '0' COMMENT '用户类型 0.普通用户 1.系统管理员',
  `channel` varchar(20) DEFAULT NULL COMMENT '每个用户的唯一渠道名称',
  `nick` varchar(50) DEFAULT NULL COMMENT '昵称',
  `open_id` varchar(128) NOT NULL COMMENT 'openId',
  `avatar` varchar(2000) NOT NULL COMMENT '头像',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '首次创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_open_id` (`open_id`),
  UNIQUE KEY `idx_token` (`token`),
  UNIQUE KEY `wx_user_channel_uindex` (`channel`)
) ENGINE=InnoDB AUTO_INCREMENT=37879 DEFAULT CHARSET=utf8mb4 COMMENT='微信用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'xq'
--

--
-- Dumping routines for database 'xq'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 14:01:08
