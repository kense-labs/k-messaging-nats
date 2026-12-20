# k-messaging-nats

K0562 · 轻量消息总线 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

在已建立的 NATS 会话发送 PUB，按字节数限定载荷。成功表示写入完成，不表示代理持久化。未实现订阅重连。

## 架构与安装

公开接口与实现位于 [`messaging_nats.k`](messaging_nats.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import messaging_nats;`：

```sh
k add kense-labs/k-messaging-nats --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](messaging_nats.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：载荷 0 至 15 字节及 8 种预算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
