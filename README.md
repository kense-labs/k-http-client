# k-http-client

K0421 · 有界请求客户端 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

使用连接独占的 TCP 套接字发起 HTTP/1.1 GET。限定声明长度和累计读取，失败时丢弃响应并关闭连接。限 Content-Length 响应，未提供 TLS。

## 架构与安装

公开接口与实现位于 [`http_client.k`](http_client.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import http_client;`：

```sh
k add kense-labs/k-http-client --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](http_client.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正文长度 0..8 与上限 0..8 的交叉积，比较长度检查和失败前输出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
