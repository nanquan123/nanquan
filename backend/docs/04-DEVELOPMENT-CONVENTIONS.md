# 04-DEVELOPMENT-CONVENTIONS

## 目标

统一团队开发风格，保证代码可读、可维护、可交接。

## 1. 包结构规范

按职责分包:

- `controller`
- `service`
- `mapper`
- `pojo`
- `utils`
- `config`

禁止随意新建无语义包名。

## 2. 命名规范

- Controller: `*Controller`
- Service 接口: `*Service`
- Service 实现: `*ServiceImpl`
- Mapper: `*Mapper`
- 配置类: `*Config`

类名、方法名需表达业务语义，避免拼音缩写。

## 3. 接口返回规范

接口返回统一结构:

```json
{
  "code": 1,
  "message": "success",
  "data": {}
}
```

禁止同一模块出现多套返回结构。

## 4. 异常处理规范

- 统一在全局异常处理器处理异常。
- Controller 层不重复大面积 try-catch。
- 错误信息要可追踪，不暴露敏感信息。

## 5. 配置管理规范

- MySQL 与 OSS 配置必须改为组员自己的配置。
- 账号密码等敏感信息不得硬编码提交到公共仓库。
- 本地开发建议使用环境变量覆盖配置。

## 交接结论

规范的目标是提升协作效率，不是增加流程负担。提交代码前请自检是否符合本文件要求。
