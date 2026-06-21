# TLias Project03 - Team Handover Starter

本仓库是 TLias 教学项目的后端工程，用于团队协作开发与系统架构交接。

## Project Overview

- 技术栈: Spring Boot 3.2.x, MyBatis, MySQL, Maven
- 运行环境: JDK 17+（IDE Java 扩展建议 JDK 21+）
- 模块结构:
  - `tlias-parent`: 父工程与依赖管理
  - `tlias-pojo`: 实体与通用对象
  - `tlias-utils`: 工具类
  - `tlias-web-management`: Web 主服务

## Quick Start

1. 安装 JDK、Maven、MySQL
2. 创建并导入数据库 `tlias`
3. 配置 `tlias-web-management/src/main/resources/application.yml`
4. 在仓库根目录执行:

```bash
mvn -f tlias-parent/pom.xml clean install
mvn -pl tlias-web-management spring-boot:run
```

5. 服务默认地址: `http://localhost:8080`

## Team Handover Docs

交接请优先阅读 `docs` 目录:

- `docs/ARCHITECTURE.md`
- `docs/API_SPEC.md`
- `docs/DB_DESIGN.md`
- `docs/DEPLOYMENT.md`
- `docs/HANDOVER.md`

## Notes

- 本仓库若用于课程答辩，请在交付前补全文档中的 TODO 项。
- 禁止将真实生产密码直接提交到公开仓库。
