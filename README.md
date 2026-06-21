# Tlias 智能教学管理系统

> 第12组课程设计项目

## 项目结构

```
├── backend/    # 后端 - Spring Boot 3.2 + MyBatis + MySQL
└── frontend/   # 前端 - Vue 3 + Vite + Element Plus
```

## 技术栈

### 后端
- **Java 17** + **Spring Boot 3.2.10**
- **MyBatis** 数据持久层
- **MySQL 8.0** 数据库
- **JWT** 用户认证
- **PageHelper** 分页
- **AOP** 权限控制 + 操作日志

### 前端
- **Vue 3** + **Vite**
- **Vue Router** 路由管理
- **Pinia** 状态管理
- **Element Plus** UI 组件库
- **Axios** HTTP 请求

## 快速启动

### 后端
```bash
cd backend
# 配置 application.yml 中的数据库连接
mvn clean install
mvn -pl tlias-web-management spring-boot:run
```

### 前端
```bash
cd frontend
npm install
npm run dev
```

## 功能模块

- 员工管理 (部门、员工CRUD)
- 班级管理
- 学生管理 (违规处理、公开查询)
- 课程管理 (选课、变更日志)
- 考勤管理 (扫码签到、批量签到、统计)
- 请假审批流程
- 数据报表 (图表展示)
- RBAC 权限控制
- 操作日志审计

## 数据库

导入 `backend/tlias.sql` 初始化数据库。

## 许可证

课程设计项目，仅供学习参考。
