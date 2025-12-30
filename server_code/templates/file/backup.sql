-- MySQL dump 10.13  Distrib 5.7.44, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: cl869373194
-- ------------------------------------------------------
-- Server version	5.7.44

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
-- Table structure for table `baomingxinxi`
--

DROP TABLE IF EXISTS `baomingxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `baomingxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动名称',
  `huodongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动类型',
  `baomingfei` int(11) DEFAULT NULL COMMENT '报名费/人',
  `huodongdidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `baomingshijian` datetime DEFAULT NULL COMMENT '报名时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='报名信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `baomingxinxi`
--

LOCK TABLES `baomingxinxi` WRITE;
/*!40000 ALTER TABLE `baomingxinxi` DISABLE KEYS */;
INSERT INTO `baomingxinxi` VALUES (1,'2025-04-09 02:01:36','活动名称1','活动类型1',1,'活动地点1','2025-04-09 10:01:36','账号1','姓名1','是','','未支付'),(2,'2025-04-09 02:01:36','活动名称2','活动类型2',2,'活动地点2','2025-04-09 10:01:36','账号2','姓名2','是','','未支付'),(3,'2025-04-09 02:01:36','活动名称3','活动类型3',3,'活动地点3','2025-04-09 10:01:36','账号3','姓名3','是','','未支付'),(4,'2025-04-09 02:01:36','活动名称4','活动类型4',4,'活动地点4','2025-04-09 10:01:36','账号4','姓名4','是','','未支付'),(5,'2025-04-09 02:01:36','活动名称5','活动类型5',5,'活动地点5','2025-04-09 10:01:36','账号5','姓名5','是','','未支付'),(6,'2025-04-09 02:01:36','活动名称6','活动类型6',6,'活动地点6','2025-04-09 10:01:36','账号6','姓名6','是','','未支付'),(7,'2025-04-09 02:01:36','活动名称7','活动类型7',7,'活动地点7','2025-04-09 10:01:36','账号7','姓名7','是','','未支付'),(8,'2025-04-09 02:01:36','活动名称8','活动类型8',8,'活动地点8','2025-04-09 10:01:36','账号8','姓名8','是','','未支付'),(9,'2025-04-09 02:01:36','活动名称9','活动类型9',9,'活动地点9','2025-04-09 10:01:36','账号9','姓名9','是','','未支付'),(10,'2025-04-09 02:01:36','活动名称10','活动类型10',10,'活动地点10','2025-04-09 10:01:36','账号10','姓名10','是','','未支付'),(11,'2025-04-09 02:09:35','活动名称1','活动类型1',88,'活动地点1','2025-04-09 10:09:34','111','小胡','是','通过','已支付');
/*!40000 ALTER TABLE `baomingxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `value` longtext COLLATE utf8mb4_unicode_ci COMMENT '值',
  `url` longtext COLLATE utf8mb4_unicode_ci COMMENT '链接',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'2025-04-09 02:01:36','swiper1','file/swiperPicture1.jpg',NULL),(2,'2025-04-09 02:01:36','swiper2','file/swiperPicture2.jpg',NULL),(3,'2025-04-09 02:01:36','swiper3','file/swiperPicture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussyumaoqiuchangdi`
--

DROP TABLE IF EXISTS `discussyumaoqiuchangdi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussyumaoqiuchangdi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='羽毛球场地评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussyumaoqiuchangdi`
--

LOCK TABLES `discussyumaoqiuchangdi` WRITE;
/*!40000 ALTER TABLE `discussyumaoqiuchangdi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussyumaoqiuchangdi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `is_top` int(11) DEFAULT '0' COMMENT '是否置顶',
  `top_time` datetime DEFAULT NULL COMMENT '置顶时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='球友圈';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2025-04-09 02:01:35','帖子标题1','帖子内容1',0,1,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',0,'2025-04-09 10:01:35'),(2,'2025-04-09 02:01:35','帖子标题2','帖子内容2',0,2,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',0,'2025-04-09 10:01:35'),(3,'2025-04-09 02:01:35','帖子标题3','帖子内容3',0,3,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',0,'2025-04-09 10:01:35'),(4,'2025-04-09 02:01:35','帖子标题4','帖子内容4',0,4,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',0,'2025-04-09 10:01:35'),(5,'2025-04-09 02:01:35','帖子标题5','帖子内容5',0,5,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',0,'2025-04-09 10:01:35'),(6,'2025-04-09 02:01:35','帖子标题6','帖子内容6',0,6,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',0,'2025-04-09 10:01:35'),(7,'2025-04-09 02:01:35','帖子标题7','帖子内容7',0,7,'用户名7','file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg,file/forumAvatarurl9.jpg','开放',0,'2025-04-09 10:01:35'),(8,'2025-04-09 02:01:35','帖子标题8','帖子内容8',0,8,'用户名8','file/forumAvatarurl8.jpg,file/forumAvatarurl9.jpg,file/forumAvatarurl10.jpg','开放',0,'2025-04-09 10:01:35'),(9,'2025-04-09 02:01:35','帖子标题9','帖子内容9',0,9,'用户名9','file/forumAvatarurl9.jpg,file/forumAvatarurl10.jpg,file/forumAvatarurl11.jpg','开放',0,'2025-04-09 10:01:35'),(10,'2025-04-09 02:01:35','帖子标题10','帖子内容10',0,10,'用户名10','file/forumAvatarurl10.jpg,file/forumAvatarurl11.jpg,file/forumAvatarurl12.jpg','开放',0,'2025-04-09 10:01:35'),(11,'2025-04-09 02:09:52','悲伤的故事母公司两个人是','<p>悲伤的故事母公司两个人是</p>',0,1744164515749,'111','file/1744164506901.jpg','开放',1,'2025-04-09 10:09:52');
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huiyuan`
--

DROP TABLE IF EXISTS `huiyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huiyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1744164515750 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huiyuan`
--

LOCK TABLES `huiyuan` WRITE;
/*!40000 ALTER TABLE `huiyuan` DISABLE KEYS */;
INSERT INTO `huiyuan` VALUES (81,'2025-04-09 02:01:35','账号1','123456','姓名1','file/huiyuanTouxiang1.jpg','男',1,'19819881111'),(82,'2025-04-09 02:01:35','账号2','123456','姓名2','file/huiyuanTouxiang2.jpg','男',2,'19819881112'),(83,'2025-04-09 02:01:35','账号3','123456','姓名3','file/huiyuanTouxiang3.jpg','男',3,'19819881113'),(84,'2025-04-09 02:01:35','账号4','123456','姓名4','file/huiyuanTouxiang4.jpg','男',4,'19819881114'),(85,'2025-04-09 02:01:35','账号5','123456','姓名5','file/huiyuanTouxiang5.jpg','男',5,'19819881115'),(86,'2025-04-09 02:01:35','账号6','123456','姓名6','file/huiyuanTouxiang6.jpg','男',6,'19819881116'),(87,'2025-04-09 02:01:35','账号7','123456','姓名7','file/huiyuanTouxiang7.jpg','男',7,'19819881117'),(88,'2025-04-09 02:01:35','账号8','123456','姓名8','file/huiyuanTouxiang8.jpg','男',8,'19819881118'),(89,'2025-04-09 02:01:36','账号9','123456','姓名9','file/huiyuanTouxiang9.jpg','男',9,'19819881119'),(90,'2025-04-09 02:01:36','账号10','123456','姓名10','file/huiyuanTouxiang10.jpg','男',10,'198198811110'),(1744164515749,'2025-04-09 02:08:36','111','111','小胡','file/1744164506901.jpg','女',24,'13953221122');
/*!40000 ALTER TABLE `huiyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huodongleixing`
--

DROP TABLE IF EXISTS `huodongleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huodongleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='活动类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huodongleixing`
--

LOCK TABLES `huodongleixing` WRITE;
/*!40000 ALTER TABLE `huodongleixing` DISABLE KEYS */;
INSERT INTO `huodongleixing` VALUES (1,'2025-04-09 02:01:36','活动类型1'),(2,'2025-04-09 02:01:36','活动类型2'),(3,'2025-04-09 02:01:36','活动类型3'),(4,'2025-04-09 02:01:36','活动类型4'),(5,'2025-04-09 02:01:36','活动类型5'),(6,'2025-04-09 02:01:36','活动类型6'),(7,'2025-04-09 02:01:36','活动类型7'),(8,'2025-04-09 02:01:36','活动类型8'),(9,'2025-04-09 02:01:36','活动类型9'),(10,'2025-04-09 02:01:36','活动类型10'),(11,'2025-04-09 02:13:20','友谊赛');
/*!40000 ALTER TABLE `huodongleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2025-04-09 02:01:36','[{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"huiyuan\",\"menu\":\"会员\",\"menuJump\":\"列表\",\"tableName\":\"huiyuan\"}],\"fontClass\":\"icon-user3\",\"menu\":\"会员管理\",\"unicode\":\"&#xef99;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"qiuchangleixing\",\"menu\":\"球场类型\",\"menuJump\":\"列表\",\"tableName\":\"qiuchangleixing\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\",\"线上预约\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"yumaoqiuchangdi\",\"menu\":\"羽毛球场地\",\"menuJump\":\"列表\",\"tableName\":\"yumaoqiuchangdi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"支付\",\"预约取消\"],\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"yuyuexinxi\",\"menu\":\"预约信息\",\"menuJump\":\"列表\",\"tableName\":\"yuyuexinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"quxiaoyuyue\",\"menu\":\"取消预约\",\"menuJump\":\"列表\",\"tableName\":\"quxiaoyuyue\"}],\"fontClass\":\"icon-common22\",\"menu\":\"羽毛球场地管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"huodongleixing\",\"menu\":\"活动类型\",\"menuJump\":\"列表\",\"tableName\":\"huodongleixing\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"在线报名\"],\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"saishihuodong\",\"menu\":\"赛事活动\",\"menuJump\":\"列表\",\"tableName\":\"saishihuodong\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"支付\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"classname\":\"baomingxinxi\",\"menu\":\"报名信息\",\"menuJump\":\"列表\",\"tableName\":\"baomingxinxi\"}],\"fontClass\":\"icon-common4\",\"menu\":\"赛事活动管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\"],\"classname\":\"forum\",\"menu\":\"球友圈\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common34\",\"menu\":\"球友圈管理\",\"unicode\":\"&#xee85;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"news\",\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common44\",\"menu\":\"新闻资讯管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"修改\"],\"classname\":\"systemintro\",\"menu\":\"网站介绍\",\"menuJump\":\"列表\",\"tableName\":\"systemintro\"}],\"fontClass\":\"icon-common50\",\"menu\":\"网站介绍管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\",\"删除\"],\"classname\":\"syslog\",\"menu\":\"操作日志\",\"menuJump\":\"列表\",\"tableName\":\"syslog\"}],\"fontClass\":\"icon-common29\",\"menu\":\"操作日志管理\",\"unicode\":\"&#xee2e;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"线上预约\"],\"classname\":\"yumaoqiuchangdi\",\"menu\":\"羽毛球场地\",\"menuJump\":\"列表\",\"tableName\":\"yumaoqiuchangdi\"}],\"menu\":\"羽毛球场地管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"在线报名\"],\"classname\":\"saishihuodong\",\"menu\":\"赛事活动\",\"menuJump\":\"列表\",\"tableName\":\"saishihuodong\"}],\"menu\":\"志愿活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\"],\"classname\":\"forum\",\"menu\":\"球友圈\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"pathName\":\"users\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"支付\",\"预约取消\"],\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"修改\",\"支付\",\"预约取消\"],\"classname\":\"yuyuexinxi\",\"menu\":\"预约信息\",\"menuJump\":\"列表\",\"tableName\":\"yuyuexinxi\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"查看\",\"修改\"],\"classname\":\"quxiaoyuyue\",\"menu\":\"取消预约\",\"menuJump\":\"列表\",\"tableName\":\"quxiaoyuyue\"}],\"fontClass\":\"icon-common22\",\"menu\":\"羽毛球场地管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\",\"支付\"],\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"支付\"],\"classname\":\"baomingxinxi\",\"menu\":\"报名信息\",\"menuJump\":\"列表\",\"tableName\":\"baomingxinxi\"}],\"fontClass\":\"icon-common4\",\"menu\":\"赛事活动管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"classname\":\"forum\",\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common34\",\"menu\":\"球友圈管理\",\"unicode\":\"&#xee85;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common44\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xef28;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"线上预约\"],\"classname\":\"yumaoqiuchangdi\",\"menu\":\"羽毛球场地\",\"menuJump\":\"列表\",\"tableName\":\"yumaoqiuchangdi\"}],\"menu\":\"羽毛球场地管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"classname\":\"news\",\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"在线报名\"],\"classname\":\"saishihuodong\",\"menu\":\"赛事活动\",\"menuJump\":\"列表\",\"tableName\":\"saishihuodong\"}],\"menu\":\"志愿活动管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\"],\"classname\":\"forum\",\"menu\":\"球友圈\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"huiyuan\",\"roleName\":\"会员\",\"tableName\":\"huiyuan\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='新闻资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2025-04-09 02:01:35','余生，愿你活出自己的精彩','曾几何时，为了让自己显得合群，选择去做自己不喜欢的事;为了讨好喜欢的人，一次次地委屈自己;甚至，为了陌生人的一个眼神，就陷入了深深的自我怀疑。','file/newsPicture1.jpg','可是，这样小心翼翼的你，一定很累吧。你以为照顾了所有人的想法，就能得到他们的喜欢;你以为逼着自己合群，就能真的合群。直到后来才发现，在日复一日对自己的为难中，你逐渐弄丢了真实的自己.\n殊不知，人生在世，最不值得的事情，就是在别人的眼光中，迷失自己。其实，正如世界上没有十全十美的人，你也同样无法做到让每个人满意。\n世上没有不快乐的人，只有不肯让自己快乐的心。有一句话说:\n如果一段关系让你变得卑微，你可以选择抽身离去;如果一个人总是让你悲伤哭泣，你要学会放手。\n始终相信，每个人最初的样子，都是最美好的。真正喜欢你的人，会喜欢你原来的样子:真正爱你的从来不需要你的委曲求全。\n后半生，请把身上的枷锁，全部解除。去做喜欢的事，去听自己内心的声音。你会发现，这世上没有什么事情比活出自己更加幸福。\n要相信，真实的自己亦是一道风景线。你若盛开，清风自来。愿你此生尽兴，不负韶华，'),(2,'2025-04-09 02:01:35','岁月无常，好好珍惜','常听到这样的话，如果一切可以重新开始，我一定改掉任性，学会坚持，如果有下辈子，我一定好好珍惜，不会再弄丢原本属于自己的幸福。','file/newsPicture2.jpg','然而，世上有很多事情没有再来一次的机会，一旦错失就意味着无法弥补，正如人与人之间，有的只是一世的缘分，一旦转身，就意味着再无可能。\n这一生只活一次，有些人也只爱一回。\n所以，在拥有时就好好把握，对于来世，可以适当憧憬，但不要一昧去幻想，活着，唯有珍惜身边做好眼前事，才能让明天少一些遗憾。人，\n既然有幸来到这个世上，那就要努力把这辈子活好。岁月其实远没有想象中的那么漫长，若是能爱就好好爱，别让说好相伴一生的人，中途散走;若是当下能相知相守，就别去等待虚无缥缈的未来。\n就像一位网友留言说的:我从来不去期待下辈子，我要的只有今生，世事无常，来世是怎样的光景，谁都无法预知。对我来说，在有限的时光里，善待爱自己及自己爱的人，用心珍惜相聚的每一时刻，努力过好当下就足够了。\n时光匆匆，韶华似水，每个人都只有这短暂的一生。\n有些事，如果喜欢就坚定努力的去做，有些人，如果爱就真诚用心地去爱，别幻想着重来，别总是寄希望于下辈子。\n下辈子，彼此也许再也不会遇见，就算遇见了，谁还会记得谁，今生相互承诺的两个人，来生也许相见不相识。\n想起之前看过的一句话:人生没有假如，我们没有来世，下辈子，你我也许只是大千世界里互不相识的两个陌生人。\n的确，生命只有一次，今生有幸相遇的人，下辈子不一定能遇见，就算能遇见，谁能把谁陪伴，谁又是谁的谁?\n余生不长，趁着岁月未老，好好珍惜这辈子的缘分吧，别等到失去了才悔不该当初。'),(3,'2025-04-09 02:01:35','与其背着烦恼活，不如带着美好过','一直觉得，感情里，无疾而终并不可怕，可怕的是结束后，你还抱着回忆不肯放;岁月中，失去并不可怕，可怕的是失去后，你还揪着曾经不肯忘。\n有些事，明知道不应该继续，却始终没有转身的勇气;有些人，明知道已经成为过去，却还是舍不得放手;有时候，明知道纠缠于往事旧人只会徒增伤悲，却仍然执着的去回忆，去留恋。','file/newsPicture3.jpg','人生短短几十年，为什么要蹉跎浪费在无可挽回的失去上，为什么不酒脱一点，看开一点，活得轻松快乐一点。\n这世间，没有谁的人生是十全十美的，总要面对一些离别，总要经历一些失去，如果总对身边的一切执念太深，只会越活越累。\n时间不停向前，人也不可避免的要向前看。面对一些不如意、不顺心的事，该放的就放，该忘的就忘，别总把自己困在失败的悲伤中。\n生而为人，放不是无能，而是一种洒脱，忘更不是懦弱，而是一种智慧。\n在来去匆匆，聚散不定的现实里，放下不属于自己的感情，才能有新的开始，忘记心中的烦恼，才能收获愉快的心情。\n所以，有些离开的人，该放就放下吧，一直念念不忘，伤害的是自己，有些烦心事，该忘就忘了吧一直耿耿于怀，痛苦的是自己。\n-辈子本就不长，何必让自己活得那么累，过去的情就让它过去，别再留恋，想不通的事就算了，别再纠结。\n人生的旅途，总有些事让人烦，总有些情让人伤。只有学会忘记过往的不如意，忘记一些不必要的烦恼，以轻盈的身心重新出发，才不会被旧人旧事所累。\n记得，每个人心灵的空间都是有限的，当装多了纠结与伤感，就装不下自在与欢快了。要想日子过得简单轻松一点，就要懂得放下执念，忘掉痛苦，清除伤。'),(4,'2025-04-09 02:01:35','理想很丰满，现实很骨感','游戏里的你帅气无比，乘风御剑，通关杀敌无所不能，你满足于那其中的成就感，你满足于通关的畅快淋漓。','file/newsPicture4.jpg','年轻人，可那毕竟不是现实，理想很丰满，现实很骨感这不是玩笑，你不走出来，怎么会知\n你真的想等到某天喜欢上一个姑娘时，才去纠结咖啡钱电影钱你要如何与爸妈张口，才去苦恼为她买礼物你要怎样省吃俭用节衣缩食?\n你没有挥金如土的.魄力，没有殷实的家境，没有既定的光芒锦绣的前程，二十出头的年纪，你不努力，你想拿什么报答那个在你身边用最好的青春陪伴你的姑娘?你又拿什么报答含辛茹苦养育你这么多年的父母?\n生活不是游戏，不会给你那么多反复再来的机会，青春年少风华正茂，年轻人，你不努力，你想指望什么?\n年轻人，走出来奋斗吧!累也好苦也罢。如果你现在对自己各种放纵，你指望以后你用什么条件来放松?\n年轻人，你要努力赚钱，为了自己，也为了你爸妈。为了他们在以后逛商场的时候，可以给自己买东西像给你买东西一样毫不犹豫。为了他们可以在同老友谈起你时可以一脸安详，而不是想着，这个月，儿子交了房租还有钱吃饭么。我们这个年龄的人，已经像吸血鬼一样巴着父母活了二十多年了，还真的要继续吸着他们的血活下去么?\n年轻人，停止期望凡事简单容易。如果总是挑简单的事情做，那你永远成不了大器，生活总会在始料不及时考验你，所以你必须挑战困难，保持坚强，世上任何值得拥有的东西都需要付诸努力，勤奋与自律，倘若自甘平庸，那你就会变得庸碌无为。\n年轻人，与我们一起，挑战一下自己，拥抱一下梦想。你想要的生活，跳起来，一定够得到!'),(5,'2025-04-09 02:01:35','理想是一种精神上的追求','如果前方是一片黑暗，理想是否会黯淡?黑暗终究不能限制理想的步伐，只是需要时间。','file/newsPicture5.jpg','是否会撕裂黑暗的结界?给理想一点时间，是否会完成理想的目标?太多时候，黑给黑暗一缕曙光，暗限制了理想的脚步，时间成了撕裂黑暗的曙光。社会的压抑，未知的迷茫，甚至是事实的打击，都成了所谓的黑暗。\n理想应该是一种精神上的追求，一种我们内心深处的渴望。也许理想的种类太多，不一样的人也有不一样的理想。但唯一的共同点就是我们在追求，追求自己精神上亦或是心中的目标。但总是不尽人意，一来存在太多不确定因素，二来时间还不够。理想并不是一而就的空话。\n想过放弃，因为理想与现实的差距。但又不想放弃，因为理想是精神上的追求心中的渴望。纠结了太多，却是否想过在纠结的时候，已经选择了错过。被刻意选择的错过是什么?是路过。我们在不经意间路过了多少理想，只是因为纠结。如果坚定自己的理想，用时间去行动，是否会少几次刻意的错过:-次，与一位朋友谈到如何乐观，然后追求理想。朋友想了一会儿，给我的回答是正能量与时间。他说，想要乐观就要不断给自己正能量。事物有阴阳两面，如果阳代表乐观，那在我们看待一件事时要看阳面千万别看阴面。这样自己不会消极，某种程度上来说就是一种正能量。想要追求理想，务必要花费时间。正如没有风平浪静的大海，想要追求理想，要时间。给理想一点时间，让自己去追求，不顾切的追求。\n点点滴滴的小事构成了我们的生活，点点滴滴的努力给理想铺平了路。每一次小成功都为理想迈进了一步。每一次失败，都告诉我们一些教训，反方向来说为下一次成功提供了经验。不要觉得失败是可怕的，长远来看，正是失败才有了成功。\n时间在流逝。如果安于现状，就会乐不思。理想需要时间不代表我们可以挥霍，我们能做的是珍惜时间，去为理想拼搏。\n间接意义上讲，理想的时间是我们的努力。\n如果正在路上，一直任性向前走，忘记时间不回头。'),(6,'2025-04-09 02:01:35','人生如梦，梦想是帆','人生如梦，梦想是帆，每个人都有一个只属于自己的梦，但我们同属一个国家，所以每个人的梦又与国家的兴衰荣辱紧密相连。先哲顾炎武曾说:天下兴亡，匹夫有责。只有国家好，大家才能好。','file/newsPicture6.jpg','我依然清楚的记得:\n当甲午战争战败，日寇无礼踏破中国的门户;当八国联军侵入北京，无情掠夺中国的财产:当七七事变发生，中国的老人、妇孺被残忍杀害的时候，我在想那时中国的梦是怎样的!\n我虽不曾亲眼看到，但那却是铁一般的事实。因为从老人们那深邃的眼神中可以感到无尽的愤懑;从他们干瘪的脸颊可以看到深情的泪水，从他们嘹亮的军歌中可以想到那奋勇杀敌时的豪迈;从他们激昂话语中听到那誓要捍卫家园振兴中华的誓言。作为新一代青年的我们难道不应该树立远大的理想，付之以踏实的行动，去继承先辈们的使命。去实现中华民族的伟大崛起和复兴吗?\n有梦才能使中国繁荣!\n在改革开放以来中国取得了一系列的可以载入中国史册的成就。香港、澳门的回归，经济特区的建立，使中国成为发展国家中的经济大国，科技先进国和军事强国。当中国成功举办奥运的时候，当神九飞天的时候，当蛟龙入海的时候，当航母下水的时候，当莫言荣获诺贝尔文学奖的时候。我相信每个人都感觉到了无比的自豪。但是现在的中国与其他发达国家还有很大差距。作为新一代的我们，难道不应该志存高远吗?\n我想有的人会说，我们的力量是有限的。的确个人的力量很渺小，但是中国梦就是因一个个微不足道的个人的梦一直汇集、汇集，然后凝聚成的一个巨大的梦。冯至在《十四行诗》中写道，我们准备着，深深领受，那些意想不到的奇迹，在漫长的岁月里，忽然有彗星的出现，狂风乍起。\n梦想是美丽的，它是美的期望;梦想是阳光的，它使人由浮躁走向踏实;梦想是充满力量的，它可以激发人身体里无限的潜能。我们期盼的是国泰民安、经济发展、政治清明、文化繁荣、社会和谐、生态良\n好、公平正义。这才是中国人伟大的梦'),(7,'2025-04-09 02:01:35','若月亮没来-王宇宙Leto，乔浚丞','《若月亮没来(若是月亮还没来)》是王宇宙Leto，乔浚丞演唱的歌曲，于2024年1月22日上线发行。','file/newsPicture7.jpg','风吹过山 船靠了岸  风光呀 一点点看  我走向北 你去往南\n故事呀 一篇篇翻  好烦 又加班到很晚  你搭上空荡的 地铁已是末班\n好烦 很爱却要分开  恋爱谈不明白  好烦 接近理想好难 却又还很不甘\n如何拥抱平淡  如果 最难得到圆满  不如选择坦然 若是月亮还没来\n路灯也可照窗台  照着白色的山茶花微微开  若是晨风还没来\n晚风也可吹入怀  吹着那一地树影温柔摇摆  你总以为你不够好\n不够苗条和美貌  可是完美谁能达到  做你自己就很好\n烦恼烦恼拥有太少  没有房车没有钞票  可爱你的人永远会 \n把你当做心尖珍宝  我也懂大多数的时候  你只想逃离这世界\n我也懂太多的情绪在  一个人失眠的深夜 你可以是悲伤或者埋怨\n但请不要放弃明天  这一直灰暗的世界  我想看见你的笑脸\n若是月亮还没来  路灯也可照窗台  照着白色的山茶花微微开\n若是晨风还没来  晚风也可吹入怀  吹着那一地树影温柔摇摆\n若是月亮还没来  路灯也可照窗台  照着白色的山茶花微微开\n若是晨风还没来  晚风也可吹入怀  吹着那一地树影温柔摇摆\n李哲今年1月份创作了《若月亮没来》这首歌。随着歌曲的热度不断上升，约他写歌的人越来越多，他的工作变得更加繁忙。\n近年来，李哲凭借对音乐的热爱和不懈的努力，创作了几百首音乐作品，其中不乏广为人知的佳作，例如王栎鑫的《一个人》、何赛飞与叶炫清在央视演唱的《木兰诗》等歌曲，都是由李哲作曲。\n如今，李哲的音乐才华和努力得到了业界的广泛认可，他的音乐作品多次登上各大音乐平台的热歌榜，成为备受瞩目的新生代音乐人。现在，走在街头、坐在车里，经常会听到自己的作品。看到自己的音乐作品受到如此广泛的喜爱和认可，我感到非常有成就感。李哲笑着说，他会努力创作更多优秀音乐作品，为家乡争光。'),(8,'2025-04-09 02:01:35','-米阳光传递一份温暖','黑暗中跌倒，坚强里苦笑。只是因为青春还在，所以梦想一直在路上。当年华未曾老去，青春没有散场，留给幽暗的岁月，还有几分值得珍藏?孤独无助时、伤心难过时总爱恣意挥霍愤怒。伤了、痛了原本以为就都结束了;可是心里还不甘愿放弃，就只为一个理由，有梦想的人永不孤单。','file/newsPicture8.jpg','放进去了的青春，走不出来的悲伤却总是给年少时的我们留下太多无法割舍的情怀。记录岁月的足迹，聆听时光的故事。然轻吟浅唱出，青春嘉年华。\n故事里总会有，那些太多感慨于时间的无情，太多对往事的追忆，太多的太多，而今刻在了心里也停泻在了流年里。一段无法抹去的回忆，也只不过是一场烟火燃放的瞬间，却也一辈子在脑海里兜兜转转。很是怀念那些相遇的日子，邂逅了幸福也留在了时间轨迹里。时而想起，那些曾肩并肩奋斗的日子，那些写满感动与快乐的岁月。\n如今，我们似乎渐行渐远，彼此奋斗着青春的轮回。渐渐的，我们都长大了，时间改变了我们时刻分享彼此快乐与不快乐的习惯，青春的渐逝，岁月的更迭让我们变得都不再联系，身边的朋友也越来越少;那些欢笑，那些幸福的流年也随着我们的陌生而变得更加奢侈。也许多年以后，我们都有了自己的朋友，有了自己关心的人。那时，我们再细数那些癫狂在你生命里一辈子的记忆故事，蓦然发现一切都停留在了回忆里。'),(9,'2025-04-09 02:01:35','自己的路自己走，自己的心自己懂','岛上书店》中有句话:每个人的生命里，都有最艰难的那一年，将人生变得美好而辽阔。\n你有没有经历过那么一年，在走过的岁月中跋涉得异常艰难困苦，却仍无法灭前行的勇气。哪怕所有人都极力劝阻，也要不甘心地试一试;哪怕前方已没有道路，却还在坚定前行;哪怕再看不到任何希望，也要竭尽全力地为自己争取一个机会。','file/newsPicture9.jpg','你开始不动声色的扮演着一个大人，经历着生活日复一日的打。\n每天醒在天还没亮的五六点，挤过早高峰的地下铁，面对成山的工作，加班到深夜倒下就睡更成为了日常，还要应付各色的人际关系，逐渐开始接受努力也不一定有回报的道理。\n这段日子也许很长，但你没有放弃对生活的信心，始终相信人生总会变得一帆风顺，更坚信每件事的最后都会有一个好的结局，如果不是，说明还没到最后。\n于是你树立新的目标，让这一年的奔波更有方向。\n虽然永远无法预料明天是晴是雨，也无法预知你在乎的人是否还在身边，你一直以来的坚持究竟能换来什么。\n但你能决定的是，今天有没有备好雨伞，有没有好好爱人以及是否为自己追求的理想拼尽全力。\n永远不要只看见前方路途遥远而忘了从前的自己坚持了多久才走到了这里，\n今天拼尽全力虽然艰辛万分，在未来都将成为落在你身上的礼物。'),(10,'2025-04-09 02:01:35','愿你有明天可奔赴，有过往可回头','此去经年，用一张离家的车票，换一段有故事可说的人生。\n大概就是那时候怀揣着梦想，背上了行囊，一腔热血决定远行的你。独自拎着一只行李箱，背着双肩包在深夜抵达一个陌生的城市，站在人潮涌动的车站出口，望着宽敞公路上车水马龙的喧嚣，城市里亮如白昼的繁华。','file/newsPicture10.jpg','这世界上的人们都活的匆匆忙忙，每个人看起来都很焦虑，每个人都有自己的苦楚，却往往找不到人可以诉说。也许你的倾诉，对别人来说是一种打扰，而且别人没经历过你的经历，所以无法体会你的心情。我们总是在心情不好的时候拿着手机，翻翻通讯录，然后再默默放下手机，压住心中那股想要找人说说话的想法。\n等到低落的情绪慢慢有些好转，才开始明白，人这一生，无论是什么样的路，都是自己的选择，冲动也好，深思熟虑也罢，自己选的路，不管多难，都要自己走下去。心中的感受，不管是复杂还是简单，都只能自己来懂，别人帮不了你，也安慰不了你，顶多给你一些无济于事的劝告，最后还得靠自己想开。你选的幸福，你自己享受;你选的眼泪，你自己来流，生活就是如此，自己的路，自己走;自己的心，自己懂。'),(11,'2025-04-09 02:14:05','这里发布新闻资讯','这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯','file/1744164843544.webp','<p>这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qiuchangleixing`
--

DROP TABLE IF EXISTS `qiuchangleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qiuchangleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qiuchangleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '球场类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qiuchangleixing` (`qiuchangleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='球场类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qiuchangleixing`
--

LOCK TABLES `qiuchangleixing` WRITE;
/*!40000 ALTER TABLE `qiuchangleixing` DISABLE KEYS */;
INSERT INTO `qiuchangleixing` VALUES (1,'2025-04-09 02:01:36','球场类型1'),(2,'2025-04-09 02:01:36','球场类型2'),(3,'2025-04-09 02:01:36','球场类型3'),(4,'2025-04-09 02:01:36','球场类型4'),(5,'2025-04-09 02:01:36','球场类型5'),(6,'2025-04-09 02:01:36','球场类型6'),(7,'2025-04-09 02:01:36','球场类型7'),(8,'2025-04-09 02:01:36','球场类型8'),(9,'2025-04-09 02:01:36','球场类型9'),(10,'2025-04-09 02:01:36','球场类型10'),(11,'2025-04-09 02:12:20','橡胶地板球馆');
/*!40000 ALTER TABLE `qiuchangleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quxiaoyuyue`
--

DROP TABLE IF EXISTS `quxiaoyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quxiaoyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changguanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆编号',
  `changguanmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆名称',
  `qiuchangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '球场类型',
  `changdifeiyong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场地费用(h)',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `shiyongshizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '使用时长',
  `yuyuejine` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预约金额',
  `quxiaoyuanyin` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '取消原因',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='取消预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quxiaoyuyue`
--

LOCK TABLES `quxiaoyuyue` WRITE;
/*!40000 ALTER TABLE `quxiaoyuyue` DISABLE KEYS */;
INSERT INTO `quxiaoyuyue` VALUES (1,'2025-04-09 02:01:36','场馆编号1','场馆名称1','球场类型1','场地费用(h)1','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长1','预约金额1','取消原因1','账号1','姓名1','是',''),(2,'2025-04-09 02:01:36','场馆编号2','场馆名称2','球场类型2','场地费用(h)2','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长2','预约金额2','取消原因2','账号2','姓名2','是',''),(3,'2025-04-09 02:01:36','场馆编号3','场馆名称3','球场类型3','场地费用(h)3','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长3','预约金额3','取消原因3','账号3','姓名3','是',''),(4,'2025-04-09 02:01:36','场馆编号4','场馆名称4','球场类型4','场地费用(h)4','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长4','预约金额4','取消原因4','账号4','姓名4','是',''),(5,'2025-04-09 02:01:36','场馆编号5','场馆名称5','球场类型5','场地费用(h)5','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长5','预约金额5','取消原因5','账号5','姓名5','是',''),(6,'2025-04-09 02:01:36','场馆编号6','场馆名称6','球场类型6','场地费用(h)6','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长6','预约金额6','取消原因6','账号6','姓名6','是',''),(7,'2025-04-09 02:01:36','场馆编号7','场馆名称7','球场类型7','场地费用(h)7','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长7','预约金额7','取消原因7','账号7','姓名7','是',''),(8,'2025-04-09 02:01:36','场馆编号8','场馆名称8','球场类型8','场地费用(h)8','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长8','预约金额8','取消原因8','账号8','姓名8','是',''),(9,'2025-04-09 02:01:36','场馆编号9','场馆名称9','球场类型9','场地费用(h)9','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长9','预约金额9','取消原因9','账号9','姓名9','是',''),(10,'2025-04-09 02:01:36','场馆编号10','场馆名称10','球场类型10','场地费用(h)10','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长10','预约金额10','取消原因10','账号10','姓名10','是',''),(11,'2025-04-09 02:11:21','2222222222','场馆名称2','球场类型2','2','2025-04-09 10:10:01','2025-04-09 12:10:01','2','4','AA ','111','小胡','是','通过');
/*!40000 ALTER TABLE `quxiaoyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saishihuodong`
--

DROP TABLE IF EXISTS `saishihuodong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `saishihuodong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动名称',
  `huodongleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动类型',
  `huodongtupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '活动图片',
  `baomingfei` int(11) DEFAULT NULL COMMENT '报名费/人',
  `huodongshijian` datetime DEFAULT NULL COMMENT '活动时间',
  `huodongdidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `zhuyishixiang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '注意事项',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='赛事活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saishihuodong`
--

LOCK TABLES `saishihuodong` WRITE;
/*!40000 ALTER TABLE `saishihuodong` DISABLE KEYS */;
INSERT INTO `saishihuodong` VALUES (1,'2025-04-09 02:01:36','活动名称1','活动类型1','file/saishihuodongHuodongtupian1.jpg,file/saishihuodongHuodongtupian2.jpg,file/saishihuodongHuodongtupian3.jpg',88,'2025-04-09 10:01:36','活动地点1','注意事项1'),(2,'2025-04-09 02:01:36','活动名称2','活动类型2','file/saishihuodongHuodongtupian2.jpg,file/saishihuodongHuodongtupian3.jpg,file/saishihuodongHuodongtupian4.jpg',2,'2025-04-09 10:01:36','活动地点2','注意事项2'),(3,'2025-04-09 02:01:36','活动名称3','活动类型3','file/saishihuodongHuodongtupian3.jpg,file/saishihuodongHuodongtupian4.jpg,file/saishihuodongHuodongtupian5.jpg',3,'2025-04-09 10:01:36','活动地点3','注意事项3'),(4,'2025-04-09 02:01:36','活动名称4','活动类型4','file/saishihuodongHuodongtupian4.jpg,file/saishihuodongHuodongtupian5.jpg,file/saishihuodongHuodongtupian6.jpg',4,'2025-04-09 10:01:36','活动地点4','注意事项4'),(5,'2025-04-09 02:01:36','活动名称5','活动类型5','file/saishihuodongHuodongtupian5.jpg,file/saishihuodongHuodongtupian6.jpg,file/saishihuodongHuodongtupian7.jpg',5,'2025-04-09 10:01:36','活动地点5','注意事项5'),(6,'2025-04-09 02:01:36','活动名称6','活动类型6','file/saishihuodongHuodongtupian6.jpg,file/saishihuodongHuodongtupian7.jpg,file/saishihuodongHuodongtupian8.jpg',6,'2025-04-09 10:01:36','活动地点6','注意事项6'),(7,'2025-04-09 02:01:36','活动名称7','活动类型7','file/saishihuodongHuodongtupian7.jpg,file/saishihuodongHuodongtupian8.jpg,file/saishihuodongHuodongtupian9.jpg',7,'2025-04-09 10:01:36','活动地点7','注意事项7'),(8,'2025-04-09 02:01:36','活动名称8','活动类型8','file/saishihuodongHuodongtupian8.jpg,file/saishihuodongHuodongtupian9.jpg,file/saishihuodongHuodongtupian10.jpg',8,'2025-04-09 10:01:36','活动地点8','注意事项8'),(9,'2025-04-09 02:01:36','活动名称9','活动类型9','file/saishihuodongHuodongtupian9.jpg,file/saishihuodongHuodongtupian10.jpg,file/saishihuodongHuodongtupian11.jpg',9,'2025-04-09 10:01:36','活动地点9','注意事项9'),(10,'2025-04-09 02:01:36','活动名称10','活动类型10','file/saishihuodongHuodongtupian10.jpg,file/saishihuodongHuodongtupian11.jpg,file/saishihuodongHuodongtupian12.jpg',10,'2025-04-09 10:01:36','活动地点10','注意事项10'),(11,'2025-04-09 02:13:38','AA','友谊赛','file/1744164806602.webp',50,'2025-04-12 00:00:00','AFA ','FA FA');
/*!40000 ALTER TABLE `saishihuodong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-04-09 02:08:56',1,'yumaoqiuchangdi','场馆名称1','file/yumaoqiuchangdiChangguantupian1.jpg','1',NULL,NULL,1744164515749);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ip地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
INSERT INTO `syslog` VALUES (1,'2025-04-09 02:07:16','admin','更新羽毛球场地','main.Yumaoqiuchangdi_v.yumaoqiuchangdi_update','{\"id\":1,\"addtime\":\"2025-04-09T10:01:36\",\"changguanbianhao\":\"1111111111\",\"changguanmingcheng\":\"场馆名称1\",\"qiuchangleixing\":\"球场类型1\",\"changguantupian\":\"file/yumaoqiuchangdiChangguantupian1.jpg,file/yumaoqiuchangdiChangguantupian2.jpg,file/yumaoqiuchangdiChangguantupian3.jpg\",\"keyueshijian\":\"2025-4-9下午1点至晚上10点\",\"changguanshebei\":\"场馆设备1\",\"changdifeiyong\":25,\"changguanrongliang\":\"场馆容量1\",\"changguanweizhi\":\"场馆位置1\",\"shifoukaifang\":\"已开放\",\"changguanxiangqing\":\"<p>场馆详情1</p>\",\"storeupNumber\":1,\"discussNumber\":1}',6,'218.15.154.252'),(2,'2025-04-09 02:07:25','admin','更新赛事活动','main.Saishihuodong_v.saishihuodong_update','{\"id\":1,\"addtime\":\"2025-04-09T10:01:36\",\"huodongmingcheng\":\"活动名称1\",\"huodongleixing\":\"活动类型1\",\"huodongtupian\":\"file/saishihuodongHuodongtupian1.jpg,file/saishihuodongHuodongtupian2.jpg,file/saishihuodongHuodongtupian3.jpg\",\"baomingfei\":88,\"huodongshijian\":\"2025-04-09T10:01:36\",\"huodongdidian\":\"活动地点1\",\"zhuyishixiang\":\"注意事项1\"}',4,'218.15.154.252'),(3,'2025-04-09 02:08:56','111','新增我的收藏','main.Storeup_v.storeup_add','{\"name\":\"场馆名称1\",\"picture\":\"file/yumaoqiuchangdiChangguantupian1.jpg\",\"refid\":1,\"type\":1,\"tablename\":\"yumaoqiuchangdi\",\"userid\":\"1744164515749\"}',3,'218.15.154.252'),(4,'2025-04-09 02:08:56','111','更新羽毛球场地','main.Yumaoqiuchangdi_v.yumaoqiuchangdi_update','{\"id\":1,\"addtime\":\"2025-04-09 10:01:36\",\"changguanbianhao\":\"1111111111\",\"changguanmingcheng\":\"场馆名称1\",\"qiuchangleixing\":\"球场类型1\",\"changguantupian\":\"file/yumaoqiuchangdiChangguantupian1.jpg,file/yumaoqiuchangdiChangguantupian2.jpg,file/yumaoqiuchangdiChangguantupian3.jpg\",\"keyueshijian\":\"2025-4-9下午1点至晚上10点\",\"changguanshebei\":\"场馆设备1\",\"changdifeiyong\":25,\"changguanrongliang\":\"场馆容量1\",\"changguanweizhi\":\"场馆位置1\",\"shifoukaifang\":\"已开放\",\"changguanxiangqing\":\"<p>场馆详情1</p>\",\"storeupNumber\":2,\"discussNumber\":1}',10,'218.15.154.252'),(5,'2025-04-09 02:09:23','111','新增预约信息','main.Yuyuexinxi_v.yuyuexinxi_save','{\"changguanbianhao\":\"1111111111\",\"changguanmingcheng\":\"场馆名称1\",\"qiuchangleixing\":\"球场类型1\",\"changdifeiyong\":25,\"kaishishijian\":\"2025-04-09 13:00:00\",\"jieshushijian\":\"2025-04-09 15:00:00\",\"shiyongshizhang\":2,\"yuyuejine\":50,\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"shhf\":\"\",\"crossuserid\":\"1744164515749\",\"crossrefid\":1}',4,'218.15.154.252'),(6,'2025-04-09 02:09:35','111','新增报名信息','main.Baomingxinxi_v.baomingxinxi_save','{\"huodongmingcheng\":\"活动名称1\",\"huodongleixing\":\"活动类型1\",\"baomingfei\":88,\"huodongdidian\":\"活动地点1\",\"baomingshijian\":\"2025-04-09 10:09:34\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"shhf\":\"\"}',6,'218.15.154.252'),(7,'2025-04-09 02:09:52','111','新增球友圈','main.Forum_v.forum_add','{\"title\":\"悲伤的故事母公司两个人是\",\"isdone\":\"开放\",\"content\":\"<p>悲伤的故事母公司两个人是</p>\",\"parentid\":0,\"userid\":\"1744164515749\",\"username\":\"111\",\"avatarurl\":\"file/1744164506901.jpg\"}',22,'218.15.154.252'),(8,'2025-04-09 02:10:10','111','新增预约信息','main.Yuyuexinxi_v.yuyuexinxi_save','{\"changguanbianhao\":\"2222222222\",\"changguanmingcheng\":\"场馆名称2\",\"qiuchangleixing\":\"球场类型2\",\"changdifeiyong\":2,\"kaishishijian\":\"2025-04-09 10:10:1\",\"jieshushijian\":\"2025-04-09 12:10:01\",\"shiyongshizhang\":2,\"yuyuejine\":4,\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"shhf\":\"\",\"crossuserid\":\"1744164515749\",\"crossrefid\":2}',366,'218.15.154.252'),(9,'2025-04-09 02:10:38','admin','更新预约信息','main.Yuyuexinxi_v.yuyuexinxi_update','{\"id\":11,\"changguanbianhao\":\"1111111111\",\"changguanmingcheng\":\"场馆名称1\",\"qiuchangleixing\":\"球场类型1\",\"changdifeiyong\":\"25\",\"kaishishijian\":\"2025-04-09 13:00:00\",\"jieshushijian\":\"2025-04-09 15:00:00\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"50\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"未支付\",\"crossuserid\":1744164515749,\"crossrefid\":1}',6,'218.15.154.252'),(10,'2025-04-09 02:10:44','admin','更新预约信息','main.Yuyuexinxi_v.yuyuexinxi_update','{\"id\":12,\"changguanbianhao\":\"2222222222\",\"changguanmingcheng\":\"场馆名称2\",\"qiuchangleixing\":\"球场类型2\",\"changdifeiyong\":\"2\",\"kaishishijian\":\"2025-04-09 10:10:01\",\"jieshushijian\":\"2025-04-09 12:10:01\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"4\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"未支付\",\"crossuserid\":1744164515749,\"crossrefid\":2}',5,'218.15.154.252'),(11,'2025-04-09 02:10:51','admin','更新报名信息','main.Baomingxinxi_v.baomingxinxi_update','{\"id\":11,\"huodongmingcheng\":\"活动名称1\",\"huodongleixing\":\"活动类型1\",\"baomingfei\":88,\"huodongdidian\":\"活动地点1\",\"baomingshijian\":\"2025-04-09 10:09:34\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"未支付\"}',5,'218.15.154.252'),(12,'2025-04-09 02:11:04','111','更新预约信息','main.Yuyuexinxi_v.yuyuexinxi_update','{\"id\":11,\"addtime\":\"2025-04-09 10:09:23\",\"changguanbianhao\":\"1111111111\",\"changguanmingcheng\":\"场馆名称1\",\"qiuchangleixing\":\"球场类型1\",\"changdifeiyong\":\"25\",\"kaishishijian\":\"2025-04-09 13:00:00\",\"jieshushijian\":\"2025-04-09 15:00:00\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"50\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"已支付\",\"crossuserid\":1744164515749,\"crossrefid\":1}',4,'218.15.154.252'),(13,'2025-04-09 02:11:10','111','更新预约信息','main.Yuyuexinxi_v.yuyuexinxi_update','{\"id\":12,\"addtime\":\"2025-04-09 10:10:09\",\"changguanbianhao\":\"2222222222\",\"changguanmingcheng\":\"场馆名称2\",\"qiuchangleixing\":\"球场类型2\",\"changdifeiyong\":\"2\",\"kaishishijian\":\"2025-04-09 10:10:01\",\"jieshushijian\":\"2025-04-09 12:10:01\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"4\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"已支付\",\"crossuserid\":1744164515749,\"crossrefid\":2}',5,'218.15.154.252'),(14,'2025-04-09 02:11:21','111','新增取消预约','main.Quxiaoyuyue_v.quxiaoyuyue_save','{\"changguanbianhao\":\"2222222222\",\"changguanmingcheng\":\"场馆名称2\",\"qiuchangleixing\":\"球场类型2\",\"changdifeiyong\":\"2\",\"kaishishijian\":\"2025-04-09T10:10:01\",\"jieshushijian\":\"2025-04-09T12:10:01\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"4\",\"quxiaoyuanyin\":\"AA \",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"\",\"shhf\":\"\"}',5,'218.15.154.252'),(15,'2025-04-09 02:11:28','111','更新报名信息','main.Baomingxinxi_v.baomingxinxi_update','{\"id\":11,\"addtime\":\"2025-04-09 10:09:35\",\"huodongmingcheng\":\"活动名称1\",\"huodongleixing\":\"活动类型1\",\"baomingfei\":88,\"huodongdidian\":\"活动地点1\",\"baomingshijian\":\"2025-04-09T10:09:34\",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\",\"ispay\":\"已支付\"}',5,'218.15.154.252'),(16,'2025-04-09 02:12:20','admin','新增球场类型','main.Qiuchangleixing_v.qiuchangleixing_save','{\"qiuchangleixing\":\"橡胶地板球馆\"}',4,'218.15.154.252'),(17,'2025-04-09 02:13:02','admin','新增羽毛球场地','main.Yumaoqiuchangdi_v.yumaoqiuchangdi_save','{\"changguanbianhao\":1744164740903,\"changguanmingcheng\":\"AA\",\"qiuchangleixing\":\"橡胶地板球馆\",\"changguantupian\":\"file/1744164765446.webp\",\"keyueshijian\":\"全天可约\",\"changguanshebei\":\"嗷嗷嗷啊\",\"changdifeiyong\":20,\"changguanrongliang\":\"嗷嗷嗷\",\"changguanweizhi\":\"安安\",\"shifoukaifang\":\"未开发\",\"changguanxiangqing\":\"<p>嗷嗷嗷</p>\",\"storeupNumber\":\"\",\"discussNumber\":\"\"}',24,'218.15.154.252'),(18,'2025-04-09 02:13:08','admin','更新取消预约','main.Quxiaoyuyue_v.quxiaoyuyue_update','{\"id\":11,\"changguanbianhao\":\"2222222222\",\"changguanmingcheng\":\"场馆名称2\",\"qiuchangleixing\":\"球场类型2\",\"changdifeiyong\":\"2\",\"kaishishijian\":\"2025-04-09 10:10:01\",\"jieshushijian\":\"2025-04-09 12:10:01\",\"shiyongshizhang\":\"2\",\"yuyuejine\":\"4\",\"quxiaoyuanyin\":\"AA \",\"zhanghao\":\"111\",\"xingming\":\"小胡\",\"sfsh\":\"是\",\"shhf\":\"通过\"}',5,'218.15.154.252'),(19,'2025-04-09 02:13:20','admin','新增活动类型','main.Huodongleixing_v.huodongleixing_save','{\"huodongleixing\":\"友谊赛\"}',3,'218.15.154.252'),(20,'2025-04-09 02:13:38','admin','新增赛事活动','main.Saishihuodong_v.saishihuodong_save','{\"huodongmingcheng\":\"AA\",\"huodongleixing\":\"友谊赛\",\"huodongtupian\":\"file/1744164806602.webp\",\"baomingfei\":50,\"huodongshijian\":\"2025-04-12 00:00:00\",\"huodongdidian\":\"AFA \",\"zhuyishixiang\":\"FA FA\"}',4,'218.15.154.252'),(21,'2025-04-09 02:13:46','admin','更新球友圈','main.Forum_v.forum_update','{\"id\":11,\"addtime\":\"2025-04-09 10:09:52\",\"title\":\"悲伤的故事母公司两个人是\",\"content\":\"<p>悲伤的故事母公司两个人是</p>\",\"parentid\":0,\"userid\":1744164515749,\"username\":\"111\",\"avatarurl\":\"file/1744164506901.jpg\",\"isdone\":\"开放\",\"isTop\":1,\"topTime\":\"2025-04-09 10:09:52\"}',5,'218.15.154.252'),(22,'2025-04-09 02:14:05','admin','新增新闻资讯','main.News_v.news_save','{\"title\":\"这里发布新闻资讯\",\"introduction\":\"这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯\",\"picture\":\"file/1744164843544.webp\",\"content\":\"<p>这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯这里发布新闻资讯</p>\"}',3,'218.15.154.252'),(23,'2025-04-09 02:14:14','admin','更新网站介绍','main.Systemintro_v.systemintro_update','{\"id\":1,\"addtime\":\"2025-04-09T10:01:35\",\"title\":\"网站介绍\",\"subtitle\":\"WEBSITE INTRODUCTION\",\"content\":\"<p>山川湖海，风雨雷电，花鸟虫鱼，这些都是大自然的奇妙造物，也是我们生命中最美好的遇见。在万籁俱寂的雪夜里，深邃&gt;的星空映入眼帘，让我感受到生命的无限广阔与深沉；在烈日炎炎的夏日里，那炽热的阳光照射在身上，让我感受到生命的多彩与活力。</p>\",\"picture1\":\"file/1744164852737.webp\",\"picture2\":\"file/systemintroPicture2.jpg\",\"picture3\":\"file/systemintroPicture3.jpg\"}',7,'218.15.154.252');
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='网站介绍';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2025-04-09 02:01:35','网站介绍','WEBSITE INTRODUCTION','<p>山川湖海，风雨雷电，花鸟虫鱼，这些都是大自然的奇妙造物，也是我们生命中最美好的遇见。在万籁俱寂的雪夜里，深邃&gt;的星空映入眼帘，让我感受到生命的无限广阔与深沉；在烈日炎炎的夏日里，那炽热的阳光照射在身上，让我感受到生命的多彩与活力。</p>','file/1744164852737.webp','file/systemintroPicture2.jpg','file/systemintroPicture3.jpg');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2025-04-09 02:01:36','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yumaoqiuchangdi`
--

DROP TABLE IF EXISTS `yumaoqiuchangdi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yumaoqiuchangdi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changguanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆编号',
  `changguanmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆名称',
  `qiuchangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '球场类型',
  `changguantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '场馆图片',
  `keyueshijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可约时间',
  `changguanshebei` longtext COLLATE utf8mb4_unicode_ci COMMENT '场馆设备',
  `changdifeiyong` int(11) DEFAULT NULL COMMENT '场地费用/元',
  `changguanrongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆容量',
  `changguanweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆位置',
  `shifoukaifang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否开放',
  `changguanxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '场馆详情',
  `storeup_number` int(11) DEFAULT NULL COMMENT '收藏数',
  `discuss_number` int(11) DEFAULT NULL COMMENT '评论数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `changguanbianhao` (`changguanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='羽毛球场地';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yumaoqiuchangdi`
--

LOCK TABLES `yumaoqiuchangdi` WRITE;
/*!40000 ALTER TABLE `yumaoqiuchangdi` DISABLE KEYS */;
INSERT INTO `yumaoqiuchangdi` VALUES (1,'2025-04-09 02:01:36','1111111111','场馆名称1','球场类型1','file/yumaoqiuchangdiChangguantupian1.jpg,file/yumaoqiuchangdiChangguantupian2.jpg,file/yumaoqiuchangdiChangguantupian3.jpg','2025-4-9下午1点至晚上10点','场馆设备1',25,'场馆容量1','场馆位置1','已开放','<p>场馆详情1</p>',2,1),(2,'2025-04-09 02:01:36','2222222222','场馆名称2','球场类型2','file/yumaoqiuchangdiChangguantupian2.jpg,file/yumaoqiuchangdiChangguantupian3.jpg,file/yumaoqiuchangdiChangguantupian4.jpg','可约时间2','场馆设备2',2,'场馆容量2','场馆位置2','已开放','场馆详情2',2,2),(3,'2025-04-09 02:01:36','3333333333','场馆名称3','球场类型3','file/yumaoqiuchangdiChangguantupian3.jpg,file/yumaoqiuchangdiChangguantupian4.jpg,file/yumaoqiuchangdiChangguantupian5.jpg','可约时间3','场馆设备3',3,'场馆容量3','场馆位置3','已开放','场馆详情3',3,3),(4,'2025-04-09 02:01:36','4444444444','场馆名称4','球场类型4','file/yumaoqiuchangdiChangguantupian4.jpg,file/yumaoqiuchangdiChangguantupian5.jpg,file/yumaoqiuchangdiChangguantupian6.jpg','可约时间4','场馆设备4',4,'场馆容量4','场馆位置4','已开放','场馆详情4',4,4),(5,'2025-04-09 02:01:36','5555555555','场馆名称5','球场类型5','file/yumaoqiuchangdiChangguantupian5.jpg,file/yumaoqiuchangdiChangguantupian6.jpg,file/yumaoqiuchangdiChangguantupian7.jpg','可约时间5','场馆设备5',5,'场馆容量5','场馆位置5','已开放','场馆详情5',5,5),(6,'2025-04-09 02:01:36','6666666666','场馆名称6','球场类型6','file/yumaoqiuchangdiChangguantupian6.jpg,file/yumaoqiuchangdiChangguantupian7.jpg,file/yumaoqiuchangdiChangguantupian8.jpg','可约时间6','场馆设备6',6,'场馆容量6','场馆位置6','已开放','场馆详情6',6,6),(7,'2025-04-09 02:01:36','7777777777','场馆名称7','球场类型7','file/yumaoqiuchangdiChangguantupian7.jpg,file/yumaoqiuchangdiChangguantupian8.jpg,file/yumaoqiuchangdiChangguantupian9.jpg','可约时间7','场馆设备7',7,'场馆容量7','场馆位置7','已开放','场馆详情7',7,7),(8,'2025-04-09 02:01:36','8888888888','场馆名称8','球场类型8','file/yumaoqiuchangdiChangguantupian8.jpg,file/yumaoqiuchangdiChangguantupian9.jpg,file/yumaoqiuchangdiChangguantupian10.jpg','可约时间8','场馆设备8',8,'场馆容量8','场馆位置8','已开放','场馆详情8',8,8),(9,'2025-04-09 02:01:36','9999999999','场馆名称9','球场类型9','file/yumaoqiuchangdiChangguantupian9.jpg,file/yumaoqiuchangdiChangguantupian10.jpg,file/yumaoqiuchangdiChangguantupian11.jpg','可约时间9','场馆设备9',9,'场馆容量9','场馆位置9','已开放','场馆详情9',9,9),(10,'2025-04-09 02:01:36','11111111110','场馆名称10','球场类型10','file/yumaoqiuchangdiChangguantupian10.jpg,file/yumaoqiuchangdiChangguantupian11.jpg,file/yumaoqiuchangdiChangguantupian12.jpg','可约时间10','场馆设备10',10,'场馆容量10','场馆位置10','已开放','场馆详情10',10,10),(11,'2025-04-09 02:13:02','1744164740903','AA','橡胶地板球馆','file/1744164765446.webp','全天可约','嗷嗷嗷啊',20,'嗷嗷嗷','安安','未开发','<p>嗷嗷嗷</p>',0,0);
/*!40000 ALTER TABLE `yumaoqiuchangdi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyuexinxi`
--

DROP TABLE IF EXISTS `yuyuexinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyuexinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changguanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆编号',
  `changguanmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场馆名称',
  `qiuchangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '球场类型',
  `changdifeiyong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '场地费用(h)',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `shiyongshizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '使用时长',
  `yuyuejine` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预约金额',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预约信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyuexinxi`
--

LOCK TABLES `yuyuexinxi` WRITE;
/*!40000 ALTER TABLE `yuyuexinxi` DISABLE KEYS */;
INSERT INTO `yuyuexinxi` VALUES (1,'2025-04-09 02:01:36','场馆编号1','场馆名称1','球场类型1','场地费用(h)1','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长1','预约金额1','账号1','姓名1','是','','未支付',1,1),(2,'2025-04-09 02:01:36','场馆编号2','场馆名称2','球场类型2','场地费用(h)2','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长2','预约金额2','账号2','姓名2','是','','未支付',2,2),(3,'2025-04-09 02:01:36','场馆编号3','场馆名称3','球场类型3','场地费用(h)3','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长3','预约金额3','账号3','姓名3','是','','未支付',3,3),(4,'2025-04-09 02:01:36','场馆编号4','场馆名称4','球场类型4','场地费用(h)4','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长4','预约金额4','账号4','姓名4','是','','未支付',4,4),(5,'2025-04-09 02:01:36','场馆编号5','场馆名称5','球场类型5','场地费用(h)5','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长5','预约金额5','账号5','姓名5','是','','未支付',5,5),(6,'2025-04-09 02:01:36','场馆编号6','场馆名称6','球场类型6','场地费用(h)6','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长6','预约金额6','账号6','姓名6','是','','未支付',6,6),(7,'2025-04-09 02:01:36','场馆编号7','场馆名称7','球场类型7','场地费用(h)7','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长7','预约金额7','账号7','姓名7','是','','未支付',7,7),(8,'2025-04-09 02:01:36','场馆编号8','场馆名称8','球场类型8','场地费用(h)8','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长8','预约金额8','账号8','姓名8','是','','未支付',8,8),(9,'2025-04-09 02:01:36','场馆编号9','场馆名称9','球场类型9','场地费用(h)9','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长9','预约金额9','账号9','姓名9','是','','未支付',9,9),(10,'2025-04-09 02:01:36','场馆编号10','场馆名称10','球场类型10','场地费用(h)10','2025-04-09 10:01:36','2025-04-09 10:01:36','使用时长10','预约金额10','账号10','姓名10','是','','未支付',10,10),(11,'2025-04-09 02:09:23','1111111111','场馆名称1','球场类型1','25','2025-04-09 13:00:00','2025-04-09 15:00:00','2','50','111','小胡','是','通过','已支付',1744164515749,1),(12,'2025-04-09 02:10:09','2222222222','场馆名称2','球场类型2','2','2025-04-09 10:10:01','2025-04-09 12:10:01','2','4','111','小胡','是','通过','已支付',1744164515749,2);
/*!40000 ALTER TABLE `yuyuexinxi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-09 10:14:19
