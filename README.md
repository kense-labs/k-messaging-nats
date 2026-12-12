# k-messaging-nats

K 语言的轻量消息总线库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

在已建立的 NATS 会话发送 PUB，按字节数限定载荷。成功表示写入完成，不表示代理持久化。未实现订阅重连。

## 使用

```k
import messaging_nats from "kense-labs/k-messaging-nats@main";
```

[实际接口](messaging_nats.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为载荷 0 至 15 字节及 8 种预算。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
