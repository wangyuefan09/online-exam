-- ==============================
-- 在线考试系统数据库表结构
-- ==============================

CREATE DATABASE IF NOT EXISTS `online_exam` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `online_exam`;

-- ----------------------------
-- 表4-7: 考试资讯表 (exam_info)
-- ----------------------------
DROP TABLE IF EXISTS `exam_info`;
CREATE TABLE `exam_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '资讯ID',
  `title` varchar(200) NOT NULL COMMENT '资讯标题',
  `introduction` varchar(500) DEFAULT NULL COMMENT '资讯简介',
  `image` varchar(500) DEFAULT NULL COMMENT '封面图片URL',
  `content` text COMMENT '资讯内容',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试资讯表';

-- ----------------------------
-- 表4-8: 管理员表 (admins)
-- ----------------------------
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `user_name` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `role` varchar(20) NOT NULL COMMENT '角色',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_name` (`user_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员表';

-- ----------------------------
-- 表4-10: 用户表 (users)
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `student_id` varchar(50) NOT NULL COMMENT '学号',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `name` varchar(50) NOT NULL COMMENT '姓名',
  `gender` tinyint NOT NULL COMMENT '性别：1-男，2-女',
  `college` varchar(100) DEFAULT NULL COMMENT '学院',
  `major` varchar(100) DEFAULT NULL COMMENT '专业',
  `classs` varchar(50) DEFAULT NULL COMMENT '班级',
  `phone_number` varchar(20) DEFAULT NULL COMMENT '手机号',
  `id_card` varchar(18) DEFAULT NULL COMMENT '身份证号',
  `avator` varchar(500) DEFAULT NULL COMMENT '头像URL',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_id` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ----------------------------
-- 表4-11: 专业列表表 (majors)
-- ----------------------------
DROP TABLE IF EXISTS `majors`;
CREATE TABLE `majors` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '专业ID',
  `major_name` varchar(100) NOT NULL COMMENT '专业名称',
  `describe` varchar(500) DEFAULT NULL COMMENT '专业描述',
  `type` varchar(50) DEFAULT NULL COMMENT '专业类型',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='专业列表表';

-- ----------------------------
-- 表4-1: 试卷表 (papers)
-- ----------------------------
DROP TABLE IF EXISTS `papers`;
CREATE TABLE `papers` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '试卷ID',
  `name` varchar(200) NOT NULL COMMENT '试卷名称',
  `time` int NOT NULL COMMENT '考试时长（分钟）',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0-开启，1-关闭',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试卷表';

-- ----------------------------
-- 表4-2: 试题表 (questions)
-- ----------------------------
DROP TABLE IF EXISTS `questions`;
CREATE TABLE `questions` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '试题ID',
  `paper_id` bigint NOT NULL COMMENT '试卷ID',
  `question_name` text NOT NULL COMMENT '题目内容',
  `options` text COMMENT '选项（JSON格式）',
  `score` int NOT NULL COMMENT '分值',
  `answer` text NOT NULL COMMENT '答案',
  `analysis` text COMMENT '解析',
  `type` tinyint NOT NULL COMMENT '题型：0-单选，1-多选，2-判断，3-填空',
  `sequence` int DEFAULT '100' COMMENT '排序序号',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试题表';

-- ----------------------------
-- 表4-3: 考试记录表 (exam_records)
-- ----------------------------
DROP TABLE IF EXISTS `exam_records`;
CREATE TABLE `exam_records` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(50) NOT NULL COMMENT '用户姓名',
  `paper_id` bigint NOT NULL COMMENT '试卷ID',
  `question_id` bigint NOT NULL COMMENT '试题ID',
  `options` text COMMENT '选项',
  `score` int NOT NULL COMMENT '题目分值',
  `answer` text NOT NULL COMMENT '正确答案',
  `analysis` text COMMENT '解析',
  `my_score` int DEFAULT '0' COMMENT '得分',
  `my_answer` text COMMENT '我的答案',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试记录表';

-- ----------------------------
-- 表4-4: 考试规则表 (exam_rules)
-- ----------------------------
DROP TABLE IF EXISTS `exam_rules`;
CREATE TABLE `exam_rules` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '规则ID',
  `rule` text NOT NULL COMMENT '规则内容',
  `image` varchar(500) DEFAULT NULL COMMENT '规则图片',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试规则表';

-- ----------------------------
-- 表4-5: 考试评分表 (exam_scores)
-- ----------------------------
DROP TABLE IF EXISTS `exam_scores`;
CREATE TABLE `exam_scores` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评分ID',
  `subject` varchar(100) NOT NULL COMMENT '科目',
  `paper` varchar(200) NOT NULL COMMENT '试卷名称',
  `score` int NOT NULL COMMENT '得分',
  `student_id` varchar(50) NOT NULL COMMENT '学号',
  `student_name` varchar(50) NOT NULL COMMENT '学生姓名',
  `student_class` varchar(50) DEFAULT NULL COMMENT '班级',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试评分表';

-- ----------------------------
-- 表4-6: 考试统计表 (exam_statistics)
-- ----------------------------
DROP TABLE IF EXISTS `exam_statistics`;
CREATE TABLE `exam_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '统计ID',
  `subject` varchar(100) NOT NULL COMMENT '科目',
  `paper` varchar(200) NOT NULL COMMENT '试卷名称',
  `question` text NOT NULL COMMENT '题目',
  `pass_rate` varchar(20) NOT NULL COMMENT '通过率',
  `exam_count` varchar(20) NOT NULL COMMENT '考试人数',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='考试统计表';

-- ----------------------------
-- 表4-9: 忘记密码表 (forgot_password)
-- ----------------------------
DROP TABLE IF EXISTS `forgot_password`;
CREATE TABLE `forgot_password` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `student_id` varchar(50) NOT NULL COMMENT '学号',
  `new_password` varchar(100) NOT NULL COMMENT '新密码',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='忘记密码表';
