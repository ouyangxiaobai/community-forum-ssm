CREATE TABLE `admininfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `adminname` varchar(255) DEFAULT NULL COMMENT '管理员用户名',
  `admineamil` varchar(255) DEFAULT NULL COMMENT '管理员邮箱',
  `adminpassword` varchar(255) DEFAULT NULL COMMENT '管理员密码',
  `adminphone` varchar(255) DEFAULT NULL COMMENT '管理员电话',
  `createtime` datetime DEFAULT NULL COMMENT '添加时间',
  `status` int(11) DEFAULT '0' COMMENT '状态0为可用 1位不可用',
  `role` varchar(255) DEFAULT NULL COMMENT '角色类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `article` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `outline` varchar(255) DEFAULT NULL COMMENT '大纲',
  `picurl` varchar(255) DEFAULT NULL COMMENT '文章主图',
  `type` varchar(255) DEFAULT NULL COMMENT '文章分类',
  `content` longtext COMMENT '文章内容',
  `author` varchar(255) DEFAULT NULL COMMENT '文章作者',
  `hits` int(11) DEFAULT NULL COMMENT '点击数',
  `state` varchar(255) DEFAULT NULL COMMENT '文章状态',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `inform` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `title` varchar(255) DEFAULT NULL COMMENT '通知标题',
  `content` varchar(20000) DEFAULT NULL COMMENT '通知内容',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `picurl` varchar(255) DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `linkurl` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `url` varchar(255) DEFAULT NULL COMMENT '地址',
  `picurl` varchar(255) DEFAULT NULL COMMENT '图片',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `liuyan` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `fid` int(11) DEFAULT NULL COMMENT '父ID',
  `level` int(11) DEFAULT NULL COMMENT '层级',
  `username` varchar(255) DEFAULT NULL COMMENT '用户名',
  `content` varchar(255) DEFAULT NULL COMMENT '留言内容',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `picurl` varchar(255) DEFAULT NULL COMMENT '图片',
  `score` int(11) DEFAULT NULL COMMENT '评分',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='留言表';

CREATE TABLE `sorttype` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `sortname` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `intro` varchar(255) DEFAULT NULL COMMENT '分类描述',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `userinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) DEFAULT NULL COMMENT '姓名',
  `phone` varchar(255) DEFAULT NULL COMMENT '电话',
  `picurl` varchar(255) DEFAULT NULL COMMENT '头像',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `role` varchar(255) DEFAULT NULL COMMENT '角色',
  `money` varchar(255) DEFAULT NULL COMMENT '金额',
  `sex` varchar(255) DEFAULT NULL COMMENT '性别',
  `password` varchar(255) DEFAULT NULL COMMENT '密码',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `videoinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `picurl` varchar(255) DEFAULT NULL COMMENT '封面图',
  `fid` int(11) DEFAULT NULL COMMENT '上级ID',
  `videourl` varchar(255) DEFAULT NULL COMMENT '视频路径',
  `content` varchar(255) DEFAULT NULL COMMENT '介绍',
  `intro` varchar(255) DEFAULT NULL COMMENT '备注',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `wenjuan` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(100) DEFAULT NULL COMMENT '题目',
  `daan` varchar(100) DEFAULT NULL COMMENT '答案',
  `fenshu` varchar(10) DEFAULT NULL COMMENT '分数',
  `xuanxiang` varchar(100) DEFAULT NULL COMMENT '选项',
  `t_id` int(11) DEFAULT NULL COMMENT '所属id',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

CREATE TABLE `wenjuanjieguo` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(255) DEFAULT NULL COMMENT '用户名',
  `a1` varchar(255) DEFAULT NULL COMMENT '答案1',
  `a2` varchar(255) DEFAULT NULL COMMENT '答案2',
  `a3` varchar(255) DEFAULT NULL COMMENT '答案3',
  `a4` varchar(255) DEFAULT NULL COMMENT '答案4',
  `a5` varchar(255) DEFAULT NULL COMMENT '答案5',
  `a6` varchar(255) DEFAULT NULL COMMENT '答案6',
  `a7` varchar(255) DEFAULT NULL COMMENT '答案7',
  `a8` varchar(255) DEFAULT NULL COMMENT '答案8',
  `a9` varchar(255) DEFAULT NULL COMMENT '答案9',
  `a10` varchar(255) DEFAULT NULL COMMENT '答案10',
  `score` int(11) DEFAULT NULL COMMENT '分数',
  `createtime` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;