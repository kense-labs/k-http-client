# k-http-client

K 语言的有界请求客户端库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

使用连接独占的 TCP 套接字发起 HTTP/1.1 GET。限定声明长度和累计读取，失败时丢弃响应并关闭连接。限 Content-Length 响应，未提供 TLS。

## 使用

```k
import http_client from "kense-labs/k-http-client@main";
```

[实际接口](http_client.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为正文长度 0..8 与上限 0..8 的交叉积，比较长度检查和失败前输出。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
