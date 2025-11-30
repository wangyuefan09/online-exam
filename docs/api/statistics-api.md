# 考试统计API文档

## 基础信息

- **Base URL**: `http://localhost:8080/api/statistics`
- **数据表**: `exam_statistics`
- **认证**: 无需认证（已在SecurityConfig中配置）

## 数据模型

### ExamStatistics 实体

```json
{
  "id": 1,
  "subject": "Java程序设计",
  "paper": "Java基础知识测试",
  "question": "Java中哪个关键字用于定义常量？",
  "passRate": "75%",
  "examCount": "120",
  "createdAt": "2024-11-30 10:00:00"
}
```

### 字段说明

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | Long | 否 | 主键ID（自增） |
| subject | String | 是 | 科目名称 |
| paper | String | 是 | 试卷名称 |
| question | String | 是 | 题目内容 |
| passRate | String | 是 | 通过率（如：75%） |
| examCount | String | 是 | 考试人数 |
| createdAt | DateTime | 否 | 创建时间（自动填充） |

## API接口

### 1. 分页查询统计数据

**接口**: `GET /api/statistics/page`

**请求参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| current | Integer | 否 | 当前页码，默认1 |
| size | Integer | 否 | 每页数量，默认10 |
| subject | String | 否 | 科目（模糊查询） |
| paper | String | 否 | 试卷名称（模糊查询） |

**请求示例**:
```
GET /api/statistics/page?current=1&size=10&subject=Java
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "records": [
      {
        "id": 1,
        "subject": "Java程序设计",
        "paper": "Java基础知识测试",
        "question": "Java中哪个关键字用于定义常量？",
        "passRate": "75%",
        "examCount": "120",
        "createdAt": "2024-11-30 10:00:00"
      }
    ],
    "total": 7,
    "size": 10,
    "current": 1,
    "pages": 1
  }
}
```

### 2. 获取统计列表（不分页）

**接口**: `GET /api/statistics/list`

**请求参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject | String | 否 | 科目（模糊查询） |
| paper | String | 否 | 试卷名称（模糊查询） |

**请求示例**:
```
GET /api/statistics/list?subject=Java
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": [
    {
      "id": 1,
      "subject": "Java程序设计",
      "paper": "Java基础知识测试",
      "question": "Java中哪个关键字用于定义常量？",
      "passRate": "75%",
      "examCount": "120",
      "createdAt": "2024-11-30 10:00:00"
    }
  ]
}
```

### 3. 获取统计详情

**接口**: `GET /api/statistics/{id}`

**路径参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | Long | 是 | 统计ID |

**请求示例**:
```
GET /api/statistics/1
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "id": 1,
    "subject": "Java程序设计",
    "paper": "Java基础知识测试",
    "question": "Java中哪个关键字用于定义常量？",
    "passRate": "75%",
    "examCount": "120",
    "createdAt": "2024-11-30 10:00:00"
  }
}
```

### 4. 新增统计数据

**接口**: `POST /api/statistics`

**请求体**:
```json
{
  "subject": "Java程序设计",
  "paper": "Java基础知识测试",
  "question": "Java中哪个关键字用于定义常量？",
  "passRate": "75%",
  "examCount": "120"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "id": 8,
    "subject": "Java程序设计",
    "paper": "Java基础知识测试",
    "question": "Java中哪个关键字用于定义常量？",
    "passRate": "75%",
    "examCount": "120",
    "createdAt": "2024-11-30 15:30:00"
  }
}
```

### 5. 更新统计数据

**接口**: `PUT /api/statistics`

**请求体**:
```json
{
  "id": 1,
  "subject": "Java程序设计",
  "paper": "Java基础知识测试",
  "question": "Java中哪个关键字用于定义常量？",
  "passRate": "80%",
  "examCount": "150"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "id": 1,
    "subject": "Java程序设计",
    "paper": "Java基础知识测试",
    "question": "Java中哪个关键字用于定义常量？",
    "passRate": "80%",
    "examCount": "150",
    "createdAt": "2024-11-30 10:00:00"
  }
}
```

### 6. 删除统计数据

**接口**: `DELETE /api/statistics/{id}`

**路径参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| id | Long | 是 | 统计ID |

**请求示例**:
```
DELETE /api/statistics/1
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": null
}
```

### 7. 按科目统计

**接口**: `GET /api/statistics/by-subject`

**请求参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| subject | String | 是 | 科目名称 |

**请求示例**:
```
GET /api/statistics/by-subject?subject=Java程序设计
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": [
    {
      "id": 1,
      "subject": "Java程序设计",
      "paper": "Java基础知识测试",
      "question": "Java中哪个关键字用于定义常量？",
      "passRate": "75%",
      "examCount": "120",
      "createdAt": "2024-11-30 10:00:00"
    }
  ]
}
```

### 8. 按试卷统计

**接口**: `GET /api/statistics/by-paper`

**请求参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| paper | String | 是 | 试卷名称 |

**请求示例**:
```
GET /api/statistics/by-paper?paper=Java基础知识测试
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": [
    {
      "id": 1,
      "subject": "Java程序设计",
      "paper": "Java基础知识测试",
      "question": "Java中哪个关键字用于定义常量？",
      "passRate": "75%",
      "examCount": "120",
      "createdAt": "2024-11-30 10:00:00"
    }
  ]
}
```

### 9. 批量删除

**接口**: `DELETE /api/statistics/batch`

**请求体**:
```json
[1, 2, 3]
```

**响应示例**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": null
}
```

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 200 | 成功 |
| 400 | 请求参数错误 |
| 500 | 服务器内部错误 |

## 错误响应示例

```json
{
  "code": 500,
  "message": "科目不能为空",
  "data": null
}
```

## 使用示例

### cURL示例

```bash
# 1. 获取统计列表
curl -X GET "http://localhost:8080/api/statistics/page?current=1&size=10"

# 2. 新增统计
curl -X POST "http://localhost:8080/api/statistics" \
  -H "Content-Type: application/json" \
  -d '{
    "subject": "Java程序设计",
    "paper": "Java基础知识测试",
    "question": "Java中哪个关键字用于定义常量？",
    "passRate": "75%",
    "examCount": "120"
  }'

# 3. 更新统计
curl -X PUT "http://localhost:8080/api/statistics" \
  -H "Content-Type: application/json" \
  -d '{
    "id": 1,
    "subject": "Java程序设计",
    "paper": "Java基础知识测试",
    "question": "Java中哪个关键字用于定义常量？",
    "passRate": "80%",
    "examCount": "150"
  }'

# 4. 删除统计
curl -X DELETE "http://localhost:8080/api/statistics/1"

# 5. 按科目查询
curl -X GET "http://localhost:8080/api/statistics/by-subject?subject=Java程序设计"
```

### JavaScript示例

```javascript
// 使用Axios
import axios from 'axios'

const API_BASE = 'http://localhost:8080/api/statistics'

// 获取统计列表
const getStatistics = async () => {
  const response = await axios.get(`${API_BASE}/page`, {
    params: { current: 1, size: 10 }
  })
  return response.data
}

// 新增统计
const addStatistics = async (data) => {
  const response = await axios.post(API_BASE, data)
  return response.data
}

// 更新统计
const updateStatistics = async (data) => {
  const response = await axios.put(API_BASE, data)
  return response.data
}

// 删除统计
const deleteStatistics = async (id) => {
  const response = await axios.delete(`${API_BASE}/${id}`)
  return response.data
}
```

## 注意事项

1. **通过率格式**: 必须包含百分号，如 "75%"
2. **考试人数**: 虽然字段类型是String，但建议输入数字
3. **时间字段**: createdAt由后端自动填充，无需前端传递
4. **分页查询**: 默认按创建时间倒序排列
5. **模糊查询**: subject和paper参数支持模糊匹配
6. **批量删除**: 传递ID数组，至少包含一个ID
