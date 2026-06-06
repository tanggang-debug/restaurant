/*
 Navicat Premium Data Transfer

 Source Server         : 本地数据库
 Source Server Type    : MySQL
 Source Server Version : 80013
 Source Host           : localhost:3306
 Source Schema         : restaurant

 Target Server Type    : MySQL
 Target Server Version : 80013
 File Encoding         : 65001

 Date: 14/09/2022 09:09:35
*/
drop database if exists restaurant;
create database restaurant;
use restaurant;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `aid` int(10) NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `aname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL UNIQUE,
  `apwd` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '管理员密码',
  PRIMARY KEY (`aid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
-- 添加管理员记录（密码使用纯数字示例）
INSERT INTO `admin` (`aid`, `aname`, `apwd`) VALUES (1, 'admin', 'admin');
-- ----------------------------
-- Table structure for car
-- ----------------------------
DROP TABLE IF EXISTS `car`;
CREATE TABLE `car`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `fid` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of car
-- ----------------------------


-- ----------------------------
-- Table structure for cuisine
-- ----------------------------
DROP TABLE IF EXISTS `cuisine`;
CREATE TABLE `cuisine`  (
  `cid` int(11) NOT NULL AUTO_INCREMENT COMMENT '菜系ID',
  `cname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜系名称' UNIQUE,
  `rid` int(11) NULL DEFAULT NULL COMMENT '餐厅ID',
  PRIMARY KEY (`cid`) USING BTREE,
  INDEX `rid`(`rid`) USING BTREE,
  CONSTRAINT `rid` FOREIGN KEY (`rid`) REFERENCES `restaurant` (`rid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cuisine
-- ----------------------------
INSERT INTO `cuisine` (`cid`, `cname`, `rid`) VALUES (1, '广州菜', 4);
INSERT INTO `cuisine` (`cid`, `cname`, `rid`) VALUES (2, '潮州菜', 4);
INSERT INTO `cuisine` (`cid`, `cname`, `rid`) VALUES (3, '居酒屋料理', 3);
INSERT INTO `cuisine` (`cid`, `cname`, `rid`) VALUES (4, '法式菜系', 1);
INSERT INTO `cuisine` (`cid`, `cname`, `rid`) VALUES (5, '上河帮川菜', 2);

-- ----------------------------
-- Table structure for food
-- ----------------------------
DROP TABLE IF EXISTS `food`;
CREATE TABLE `food`  (
  `fid` int(11) NOT NULL AUTO_INCREMENT COMMENT '菜品ID',
  `cid` int(11) NULL DEFAULT NULL COMMENT '菜系ID',
  `fname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品名称' UNIQUE,
  `fprice` double(10, 2) NULL DEFAULT NULL COMMENT '菜品价格',
  `fintroduce` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品介绍',
  `fimg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品图片',
  PRIMARY KEY (`fid`) USING BTREE,
  INDEX `cid`(`cid`) USING BTREE,
  CONSTRAINT `cid` FOREIGN KEY (`cid`) REFERENCES `cuisine` (`cid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of food
-- ----------------------------
-- 添加菜品记录（示例数据）
INSERT INTO `food` (`fid`, `cid`, `fname`, `fprice`, `fintroduce`, `fimg`) VALUES (1, 1, '白斩鸡', 15.00, '白切鸡：被誉为 “粤菜第一鸡”，选用 120 天左右的清远走地鸡，以 “虾眼水”（约 90℃）浸煮 25 分钟左右，期间反复提吊使鸡皮紧致，出锅后迅速冰镇，形成 “金黄油亮” 的琥珀色表皮与 “骨中带血” 的鲜嫩肉质，搭配姜葱茸或沙姜酱油，鲜味层次分明。', 'uploads/foods/baizhanji.webp');
INSERT INTO `food` (`fid`, `cid`, `fname`, `fprice`, `fintroduce`, `fimg`) VALUES (2, 2, '护国菜', 25.00, '护国菜：以番薯叶为主料，经焯水、打碎等工序，加入火腿末、鸡汤等配料，慢火炖煮而成，菜品呈羹状，口感细腻，清香润滑，营养丰富。', 'uploads/foods/huguocai.webp');
INSERT INTO `food` (`fid`, `cid`, `fname`, `fprice`, `fintroduce`, `fimg`) VALUES (3, 3, '炸猪排', 45.00, '猪里脊裹上面包糠炸至外酥里嫩，搭配研磨芝麻和猪排酱，配菜有高丽菜丝和味增汤，常配白米饭食用，是治愈系美食。', 'uploads/foods/zhazhupai.webp');
INSERT INTO `food` (`fid`, `cid`, `fname`, `fprice`, `fintroduce`, `fimg`) VALUES (4, 4, '红酒烩牛肉', 452.00, '选用牛肋条肉，用红酒长时间炖煮，加入洋葱、胡萝卜、蘑菇等蔬菜，以及培根增添风味。牛肉软烂入味，汤汁醇厚，带有浓郁的红酒香气，是法式家常菜中的代表。', 'uploads/foods/hongjiuhuiniurou.webp');
INSERT INTO `food` (`fid`, `cid`, `fname`, `fprice`, `fintroduce`, `fimg`) VALUES (5, 5, '开水白菜', 21.00, '看似朴素却工艺复杂的经典名菜。选用嫩白菜心，以顶级清汤（用老母鸡、火腿、干贝等吊制数小时）慢炖，汤清如水却鲜香浓郁，白菜软嫩入味，体现 “以汤为魂” 的川菜精髓。', 'uploads/foods/kaishuibaicai.webp');


-- ----------------------------
-- Table structure for order
-- ----------------------------
DROP TABLE IF EXISTS `order`;
CREATE TABLE `order`  (
  `oid` int(11) NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `otime` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单时间',
  `uid` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  `onum` int(11) NULL DEFAULT NULL COMMENT '菜品数量',
  `ototal` double(10, 2) NULL DEFAULT NULL COMMENT '总价格',
  PRIMARY KEY (`oid`) USING BTREE,
  INDEX `uid`(`uid`) USING BTREE,
  CONSTRAINT `uid` FOREIGN KEY (`uid`) REFERENCES `user` (`uid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1005 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order
-- ----------------------------
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (1, '2025-06-17 17:14:49', 1, 1, 45.00);
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (2, '2025-06-17 17:14:57', 1, 1, 45.00);
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (3, '2025-06-17 17:17:42', 1, 1, 45.00);
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (4, '2025-06-17 17:17:54', 1, 1, 45.00);
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (5, '2025-06-17 17:38:04', 1, 1, 45.00);
INSERT INTO `order` (`oid`, `otime`, `uid`, `onum`, `ototal`) VALUES (6, '2025-06-17 17:41:48', 1, 1, 45.00);


-- ----------------------------
-- Table structure for restaurant
-- ----------------------------
DROP TABLE IF EXISTS `restaurant`;
CREATE TABLE `restaurant`  (
  `rid` int(10) NOT NULL AUTO_INCREMENT COMMENT '餐厅ID',
  `rname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅名称' UNIQUE,
  `rimg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅图片',
  `rintroduce` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐厅介绍',
  PRIMARY KEY (`rid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of restaurant
-- ----------------------------
INSERT INTO `restaurant` (`rid`, `rname`, `rimg`, `rintroduce`) VALUES (1, '蓝调西餐厅', 'uploads/restaurants/xicanting.webp', '正宗意大利风味，环境优雅，适合约会和家庭聚餐。');
INSERT INTO `restaurant` (`rid`, `rname`, `rimg`, `rintroduce`) VALUES (2, '川味居', 'uploads/restaurants/chuancaiguan.webp', '地道川菜，麻辣鲜香，满足您的味蕾刺激需求。');
INSERT INTO `restaurant` (`rid`, `rname`, `rimg`, `rintroduce`) VALUES (3, '日料馆', 'uploads/restaurants/riliaoguan.webp', '新鲜的海鲜和精致的料理，展现日本美食的精髓。');
INSERT INTO `restaurant` (`rid`, `rname`, `rimg`, `rintroduce`) VALUES (4, '粤菜馆', 'uploads/restaurants/yuecaiguan.webp', '精致粤菜，讲究食材本味，适合商务宴请和家庭聚餐。');


-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `uid` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `uname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名' UNIQUE,
  `upwd` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `adress` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` (`uid`, `uname`, `upwd`, `adress`, `phone`) VALUES (1, 'user', '123456', '重庆市涪陵区', '000000');

SET FOREIGN_KEY_CHECKS = 1;
