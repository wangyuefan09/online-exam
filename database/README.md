# 数据库初始化说明

## 1. 创建数据库和表结构

首先执行 `schema.sql` 创建数据库和所有表：

```bash
mysql -u root -p < schema.sql
```

## 2. 插入测试数据

然后执行 `test_data.sql` 插入测试数据：

```bash
mysql -u root -p < test_data.sql
```

## 3. 验证数据

登录MySQL查看数据：

```sql
USE online_exam;

-- 查看资讯数据
SELECT * FROM exam_info;

-- 查看用户数据
SELECT * FROM users;

-- 查看管理员数据
SELECT * FROM admins;
```

## 4. 默认账号

### 管理员账号
- 用户名: admin
- 密码: 123456

### 学生账号
- 学号: 2021001
- 密码: 123456

## 5. 资讯管理API测试

### 获取资讯列表
```
GET http://localhost:8080/api/news/page?current=1&size=10
```

### 新增资讯
```
POST http://localhost:8080/api/news
Content-Type: application/json

{
  "title": "测试资讯",
  "introduction": "这是一条测试资讯",
  "image": "http://example.com/image.jpg",
  "content": "资讯详细内容"
}
```

### 更新资讯
```
PUT http://localhost:8080/api/news
Content-Type: application/json

{
  "id": 1,
  "title": "更新后的标题",
  "introduction": "更新后的简介",
  "image": "http://example.com/new-image.jpg",
  "content": "更新后的内容"
}
```

### 删除资讯
```
DELETE http://localhost:8080/api/news/1
```

### 查询资讯详情
```
GET http://localhost:8080/api/news/1
```

### 按标题搜索
```
GET http://localhost:8080/api/news/page?current=1&size=10&title=考试
```
