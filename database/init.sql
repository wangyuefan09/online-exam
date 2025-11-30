-- 在线考试系统数据库初始化脚本

CREATE DATABASE IF NOT EXISTS online_exam DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE online_exam;

-- 表4-10 用户表
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `student_id` VARCHAR(200) NOT NULL COMMENT '学号',
  `password` VARCHAR(200) NOT NULL COMMENT '密码',
  `name` VARCHAR(200) NOT NULL COMMENT '姓名',
  `gender` TINYINT(1) DEFAULT NULL COMMENT '性别(1:男 2:女)',
  `college` VARCHAR(200) DEFAULT NULL COMMENT '学院',
  `major` VARCHAR(200) DEFAULT NULL COMMENT '专业',
  `classs` VARCHAR(200) DEFAULT NULL COMMENT '班级',
  `phone_number` VARCHAR(11) DEFAULT NULL COMMENT '手机号',
  `id_card` VARCHAR(18) DEFAULT NULL COMMENT '身份证号',
  `avator` VARCHAR(200) DEFAULT NULL COMMENT '头像照片',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student_id` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 表4-8 管理员表
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `user_name` VARCHAR(100) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码',
  `role` VARCHAR(100) DEFAULT '管理员' COMMENT '角色',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_name` (`user_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员表';

-- 表4-1 试卷表
DROP TABLE IF EXISTS `papers`;
CREATE TABLE `papers` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` VARCHAR(200) NOT NULL COMMENT '试卷名称',
  `time` INT(11) NOT NULL COMMENT '考试时长(分钟)',
  `status` INT(11) NOT NULL DEFAULT 0 COMMENT '试卷状态(0:开启 1:关闭)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='试卷表';

-- 表4-2 试题表
DROP TABLE IF EXISTS `questions`;
CREATE TABLE `questions` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `paper_id` BIGINT(20) NOT NULL COMMENT '所属试卷id',
  `question_name` VARCHAR(200) NOT NULL COMMENT '试题名称',
  `options` JSON DEFAULT NULL COMMENT '选项，json字符串',
  `score` BIGINT(20) DEFAULT 0 COMMENT '分值',
  `answer` VARCHAR(200) DEFAULT NULL COMMENT '正确答案',
  `analysis` LONGTEXT COMMENT '答案解析',
  `type` TINYINT(1) DEFAULT 0 COMMENT '试题类型(0单选 1多选 2判断 3填空)',
  `sequence` INT(11) DEFAULT 100 COMMENT '排序，越大越靠前',
  PRIMARY KEY (`id`),
  KEY `idx_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='试题表';

-- 表4-3 考试记录表
DROP TABLE IF EXISTS `exam_records`;
CREATE TABLE `exam_records` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `user_id` BIGINT(20) NOT NULL COMMENT '用户id',
  `user_name` VARCHAR(200) DEFAULT NULL COMMENT '用户名',
  `paper_id` BIGINT(20) NOT NULL COMMENT '试卷id',
  `question_id` BIGINT(20) NOT NULL COMMENT '试题id',
  `options` LONGTEXT COMMENT '选项json',
  `score` BIGINT(20) DEFAULT 0 COMMENT '试题分值',
  `answer` VARCHAR(200) DEFAULT NULL COMMENT '正确答案',
  `analysis` LONGTEXT COMMENT '答案解析',
  `my_score` INT(11) NOT NULL DEFAULT 0 COMMENT '用户得分',
  `my_answer` VARCHAR(200) DEFAULT NULL COMMENT '用户答案',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_paper_id` (`paper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试记录';

-- 表4-4 考试规则
DROP TABLE IF EXISTS `exam_rules`;
CREATE TABLE `exam_rules` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `rule` LONGTEXT COMMENT '规则',
  `image` VARCHAR(200) DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试规则';

-- 表4-5 考试评分
DROP TABLE IF EXISTS `exam_scores`;
CREATE TABLE `exam_scores` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `subject` VARCHAR(200) DEFAULT NULL COMMENT '科目',
  `paper` VARCHAR(200) DEFAULT NULL COMMENT '试卷',
  `score` INT(11) DEFAULT NULL COMMENT '评分',
  `student_id` VARCHAR(200) DEFAULT NULL COMMENT '学号',
  `student_name` VARCHAR(200) DEFAULT NULL COMMENT '姓名',
  `student_class` VARCHAR(200) DEFAULT NULL COMMENT '班级',
  PRIMARY KEY (`id`),
  KEY `idx_student_id` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试评分';

-- 表4-6 考试统计
DROP TABLE IF EXISTS `exam_statistics`;
CREATE TABLE `exam_statistics` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `subject` VARCHAR(200) DEFAULT NULL COMMENT '科目',
  `paper` VARCHAR(200) DEFAULT NULL COMMENT '试卷',
  `question` VARCHAR(200) DEFAULT NULL COMMENT '题目',
  `pass_rate` VARCHAR(200) DEFAULT NULL COMMENT '通过率',
  `exam_count` VARCHAR(200) DEFAULT NULL COMMENT '考试次数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试统计';

-- 表4-7 考试资讯
DROP TABLE IF EXISTS `exam_info`;
CREATE TABLE `exam_info` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` VARCHAR(200) NOT NULL COMMENT '标题',
  `introduction` LONGTEXT COMMENT '简介',
  `image` VARCHAR(200) NOT NULL COMMENT '图片',
  `content` LONGTEXT NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试资讯';

-- 表4-9 忘记密码登记
DROP TABLE IF EXISTS `forgot_password`;
CREATE TABLE `forgot_password` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `student_id` VARCHAR(200) DEFAULT NULL COMMENT '学号',
  `new_password` VARCHAR(200) DEFAULT NULL COMMENT '新密码',
  `updated_at` DATETIME DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='忘记密码人员登记';

-- 表4-11 专业列表
DROP TABLE IF EXISTS `majors`;
CREATE TABLE `majors` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `major_name` VARCHAR(200) DEFAULT NULL COMMENT '专业名称',
  `describe` TEXT COMMENT '描述',
  `type` VARCHAR(200) DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='专业列表';

-- 插入初始数据
INSERT INTO `sys_user` (`username`, `password`, `real_name`, `email`, `phone`, `role`, `status`) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '系统管理员', 'admin@exam.com', '13823888001', 'ADMIN', 1),
('teacher1', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '张老师', 'teacher1@exam.com', '13823888002', 'TEACHER', 1),
('teacher2', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '李老师', 'teacher2@exam.com', '13823888003', 'TEACHER', 1),
('student1', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '学生1', 'student1@exam.com', '13823888101', 'STUDENT', 1),
('student2', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '学生2', 'student2@exam.com', '13823888102', 'STUDENT', 1),
('student3', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '学生3', 'student3@exam.com', '13823888103', 'STUDENT', 1),
('student4', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '学生4', 'student4@exam.com', '13823888104', 'STUDENT', 1),
('student5', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '学生5', 'student5@exam.com', '13823888105', 'STUDENT', 1);

INSERT INTO `question_category` (`name`, `parent_id`) VALUES
('Java基础', 0),
('数据库', 0),
('前端开发', 0),
('算法', 0),
('网络', 0);

INSERT INTO `question` (`category_id`, `type`, `title`, `options`, `answer`, `analysis`, `score`, `difficulty`, `creator_id`) VALUES
(1, 'SINGLE', 'Java中String类是否可以被继承？', '["A. 可以", "B. 不可以", "C. 看情况", "D. 不确定"]', 'B', 'String类被final修饰，不能被继承', 2, 1, 1),
(1, 'MULTIPLE', '以下哪些是Java的基本数据类型？', '["A. int", "B. String", "C. boolean", "D. double"]', 'A,C,D', 'Java有8种基本数据类型，String是引用类型', 3, 2, 1),
(1, 'JUDGE', 'Java是纯面向对象语言', '[]', '错误', 'Java不是纯面向对象语言，因为有基本数据类型', 2, 1, 1),
(2, 'SINGLE', 'SQL语句中，用于查询的关键字是？', '["A. INSERT", "B. SELECT", "C. UPDATE", "D. DELETE"]', 'B', 'SELECT用于查询数据', 2, 1, 1),
(2, 'FILL', 'MySQL中用于开启事务的命令是____', '[]', 'START TRANSACTION', '或者使用BEGIN', 3, 2, 1),
(3, 'SINGLE', 'Vue3中使用的响应式API是？', '["A. ref", "B. data", "C. state", "D. reactive"]', 'A', 'Vue3推荐使用ref和reactive', 2, 2, 1),
(3, 'ESSAY', '请简述Vue的生命周期', '[]', 'Vue生命周期包括：创建前后、挂载前后、更新前后、销毁前后等阶段', '考察对Vue生命周期的理解', 10, 3, 1);

INSERT INTO `exam_paper` (`title`, `description`, `total_score`, `pass_score`, `duration`, `status`, `creator_id`) VALUES
('Java基础测试卷', '测试Java基础知识掌握情况', 100, 60, 60, 1, 1),
('数据库综合测试', '测试数据库相关知识', 100, 60, 90, 1, 1),
('前端开发能力测试', '测试前端开发技能', 100, 60, 120, 1, 1);

INSERT INTO `paper_question` (`paper_id`, `question_id`, `sort`, `score`) VALUES
(1, 1, 1, 10),
(1, 2, 2, 15),
(1, 3, 3, 10),
(2, 4, 1, 10),
(2, 5, 2, 15),
(3, 6, 1, 10),
(3, 7, 2, 20);

INSERT INTO `exam` (`paper_id`, `title`, `start_time`, `end_time`, `duration`, `status`, `creator_id`) VALUES
(1, 'Java基础考试-第一期', '2024-01-01 09:00:00', '2024-12-31 18:00:00', 60, 1, 1),
(2, '数据库期中考试', '2024-01-01 09:00:00', '2024-12-31 18:00:00', 90, 1, 1),
(3, '前端开发期末考试', '2024-01-01 09:00:00', '2024-12-31 18:00:00', 120, 1, 1);

INSERT INTO `news` (`title`, `content`, `type`, `creator_id`) VALUES
('欢迎使用在线考试系统', '本系统提供完整的在线考试功能，包括题库管理、试卷管理、在线考试、成绩查询等功能。祝您使用愉快！', 'NOTICE', 1),
('系统维护通知', '系统将于本周六凌晨2:00-4:00进行维护升级，期间无法访问，请提前安排考试时间。', 'NOTICE', 1),
('新功能上线', '系统新增了错题本功能，学生可以查看历史错题并重新练习。', 'NEWS', 1);


-- 插入初始数据

-- 插入管理员数据
INSERT INTO `admins` (`user_name`, `password`, `role`) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '管理员'),
('teacher', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '教师');

-- 插入用户数据
INSERT INTO `users` (`student_id`, `password`, `name`, `gender`, `college`, `major`, `classs`, `phone_number`, `id_card`) VALUES
('20210001', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '张三', 1, '计算机学院', '软件工程', '软件2101', '13812345678', '440300200101011234'),
('20210002', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '李四', 2, '计算机学院', '软件工程', '软件2101', '13812345679', '440300200101021234'),
('20210003', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '王五', 1, '计算机学院', '计算机科学与技术', '计科2101', '13812345680', '440300200101031234'),
('20210004', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '赵六', 2, '信息学院', '信息管理', '信管2101', '13812345681', '440300200101041234'),
('20210005', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '钱七', 1, '信息学院', '电子商务', '电商2101', '13812345682', '440300200101051234');

-- 插入专业数据
INSERT INTO `majors` (`major_name`, `describe`, `type`) VALUES
('软件工程', '培养软件开发与工程管理人才', '工学'),
('计算机科学与技术', '培养计算机科学研究与应用人才', '工学'),
('信息管理与信息系统', '培养信息管理与系统开发人才', '管理学'),
('电子商务', '培养电子商务运营与管理人才', '管理学'),
('数据科学与大数据技术', '培养大数据分析与应用人才', '工学');

-- 插入试卷数据
INSERT INTO `papers` (`name`, `time`, `status`) VALUES
('Java程序设计期末考试', 120, 0),
('数据库原理与应用测试', 90, 0),
('Web前端开发综合测试', 100, 0),
('操作系统原理考试', 120, 0);

-- 插入试题数据
INSERT INTO `questions` (`paper_id`, `question_name`, `options`, `score`, `answer`, `analysis`, `type`, `sequence`) VALUES
(1, 'Java中String类是否可以被继承？', '["A. 可以", "B. 不可以", "C. 看情况", "D. 不确定"]', 5, 'B', 'String类被final修饰，因此不能被继承', 0, 100),
(1, '以下哪些是Java的基本数据类型？', '["A. int", "B. String", "C. boolean", "D. double"]', 10, 'A,C,D', 'Java有8种基本数据类型：byte、short、int、long、float、double、char、boolean。String是引用类型', 1, 99),
(1, 'Java是纯面向对象语言', '["A. 正确", "B. 错误"]', 5, 'B', 'Java不是纯面向对象语言，因为存在基本数据类型', 2, 98),
(1, 'JDK的全称是____', '[]', 5, 'Java Development Kit', 'JDK是Java开发工具包', 3, 97),
(2, 'SQL语句中，用于查询的关键字是？', '["A. INSERT", "B. SELECT", "C. UPDATE", "D. DELETE"]', 5, 'B', 'SELECT用于查询数据', 0, 100),
(2, 'MySQL中用于开启事务的命令是____', '[]', 5, 'START TRANSACTION', '也可以使用BEGIN命令', 3, 99),
(2, '以下哪些是SQL的聚合函数？', '["A. COUNT", "B. SUM", "C. AVG", "D. MAX"]', 10, 'A,B,C,D', '这些都是常用的聚合函数', 1, 98),
(3, 'Vue3中使用的响应式API是？', '["A. ref", "B. data", "C. state", "D. reactive"]', 5, 'A', 'Vue3推荐使用ref和reactive', 0, 100),
(3, 'HTML5新增了哪些语义化标签？', '["A. header", "B. footer", "C. article", "D. section"]', 10, 'A,B,C,D', '这些都是HTML5新增的语义化标签', 1, 99);

-- 插入考试资讯
INSERT INTO `exam_info` (`title`, `introduction`, `image`, `content`) VALUES
('2024年春季学期期末考试安排通知', '关于2024年春季学期期末考试的相关安排', '/images/exam1.jpg', '各位同学：\n\n2024年春季学期期末考试将于6月15日开始，请各位同学做好复习准备。具体考试安排如下：\n\n1. 考试时间：6月15日-6月30日\n2. 考试方式：在线考试\n3. 考试要求：请提前30分钟登录系统，确保网络畅通\n\n祝各位同学考试顺利！'),
('在线考试系统使用指南', '详细介绍在线考试系统的使用方法', '/images/guide.jpg', '在线考试系统使用指南：\n\n1. 登录系统：使用学号和密码登录\n2. 选择考试：在考试列表中选择要参加的考试\n3. 开始答题：点击"开始考试"按钮\n4. 提交试卷：答题完成后点击"提交"按钮\n\n注意事项：\n- 考试过程中请勿刷新页面\n- 考试时间到后系统将自动提交\n- 每场考试只有一次机会'),
('考试诚信承诺书', '关于考试诚信的重要提醒', '/images/integrity.jpg', '各位同学：\n\n考试是检验学习成果的重要方式，请各位同学遵守考试纪律，诚信考试。\n\n承诺内容：\n1. 独立完成考试，不抄袭、不作弊\n2. 不使用任何违规工具\n3. 遵守考试时间安排\n4. 服从监考老师管理\n\n违反考试纪律者将按照学校规定严肃处理。');

-- 插入考试规则
INSERT INTO `exam_rules` (`rule`, `image`) VALUES
('1. 考试开始前请仔细阅读考试说明\n2. 考试过程中不得使用任何参考资料\n3. 考试时间到后系统将自动提交试卷\n4. 每场考试只有一次机会，请认真对待\n5. 如遇技术问题请及时联系管理员', '/images/rules.jpg');
