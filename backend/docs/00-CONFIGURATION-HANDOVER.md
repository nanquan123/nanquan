# 00-CONFIGURATION-HANDOVER

## 目的

本文件用于交代项目启动前必须修改的个人配置，避免组员因为直接复用他人配置导致启动失败。

## 必改项 1: MySQL 配置（每个人都要改成自己的）

配置文件位置: `tlias-web-management/src/main/resources/application.yml`

必须检查并修改以下字段:

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`

示例:

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/tlias
    username: root
    password: "你的密码"
```

说明:

- `username` 与 `password` 必须同时正确，否则会出现数据库连接错误。
- 每个组员本机 MySQL 账号不同，不能照搬他人配置。

## 必改项 2: OSS 配置（每个人都要改成自己的）

配置文件位置: `tlias-web-management/src/main/resources/application.yml`

必须检查并修改以下字段:

- `aliyun.oss.endpoint`
- `aliyun.oss.bucketName`
- `aliyun.oss.region`

示例:

```yaml
aliyun:
  oss:
    endpoint: https://oss-cn-beijing.aliyuncs.com
    bucketName: your-bucket
    region: cn-beijing
```

说明:

- OSS 配置必须使用自己的存储桶和区域。
- 个人密钥信息禁止提交到仓库。

## 交接结论

组员拿到代码后第一件事不是改业务，而是先完成 MySQL 与 OSS 的个人化配置。
