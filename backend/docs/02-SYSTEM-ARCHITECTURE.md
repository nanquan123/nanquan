# 02-SYSTEM-ARCHITECTURE

## 目标

交代系统分层、每层职责和调用关系，确保组员理解系统整体工作方式。

## 分层架构图

```text
[前端层 Vue + ElementUI]
          |
          v
[网关/控制层 Controller]
          |
          v
[业务层 Service]
          |
          v
[数据访问层 Dao/Mapper]
          |
          v
[数据库层 MySQL]
```

## 各层职责

- 前端层
  - 负责页面交互、请求后端 API、处理 token。
- 控制层（Controller）
  - 负责接收 HTTP 请求、参数绑定、返回统一响应。
- 业务层（Service）
  - 负责业务规则、事务控制、业务编排。
- 数据访问层（Mapper/Dao）
  - 负责 SQL 执行与结果映射。
- 数据库层（MySQL）
  - 负责存储与查询业务数据。

## 调用关系

- 标准调用链: `前端 -> Controller -> Service -> Mapper -> MySQL`
- 依赖方向单向向下，不允许跨层直接调用数据库。
- 鉴权与异常处理作为横切能力作用于控制层和业务层。

## 交接结论

每个组员开发时只需要关注自己所在层，遵循调用链，避免层间职责混乱。
