# k-os-power

K1066 · 休眠事件 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

系统休眠与电源状态机，支持唤醒/睡眠/休眠切换，存在活跃电源抑制锁（inhibitor）时阻断非强制休眠。

## 架构与安装

根门面 [`os_power.k`](os_power.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_power;`：

```sh
k add kense-labs/k-os-power --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_power.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前态、目标电源事件、抑制锁计数与强制标志共 48 组电源切换验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
