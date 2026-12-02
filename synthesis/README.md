# TOE-SYLVA · `synthesis/` —— SID 合成不完备内核

> 状态：Provisional / Under Suspicion。方法底座：《Who, What, Where, When, Why》九章 + 哥德尔不完备的结构提取。

## 这是什么

把"跨域谓词迁移的审计学"扶正为 **Lean 4 类型化裁决层**：让**可判定性 / 不能自证 / 反抹除 / 反偷换**成为**构造期门禁**，而不是 README 格言。

- 依赖仅 `import Std`（无 Mathlib），与 `sylva_formalization` 主构建**解耦**——本目录是独立提案模块，不进入主 `lake build`。
- 编译：`lean synthesis/Synthesis.lean`（本机 lean v4.36.0 + Std），**exit 0、0 sorry**；核心定理公理足迹仅 `[propext, Classical.choice, Quot.sound]`。

## 内核证明的四件事（对应 SID 四命题）

| 定理 | 含义 | SID |
|---|---|---|
| `bridge_rejects_out_of_portability` | 谓词只能在 `portableTo` 内比较 → 越界可判定为 `false` | 安全区先画 |
| `no_compare_over_normative` | 对 normative 目标的 compare 桥恒不良构 → 自称 master framework 必被拦下 | 命题二 |
| `no_self_certification` | `authorId = handoffId` 的证书永不被接受 → 没有断言能自证裁决完备 | 命题一 |
| `erased_blocks_inference` / `substituted` / `unit_needs_failing_sentence` | 反抹除 / 反偷换 / 无必然失败句则无法构造单元 | §2.3.2 / §2.5.2 / §1.3 |

## 与生态的衔接

- 证据级同构映射 + 硬边界（`machine_checked` 不自动跳 `externally_validated`）见 `evidence-schema/docs/09-synthesis-incompleteness.md`。
- CI 门禁（默认 Suspended / 反抹除 / 反偷换 / 判断债 L1）见 `evidence-schema/tools/synthesis_check.py`。

## metaphor-tax（自审）

本文件**不声称证明了哥德尔定理**；它在一个可判定的操作模型里固化 SID 的结构机制。凡把此模型外推到"某物理本体不完备"，若缺可有效公理化 / 可编码算术 / 自指谓词存在的前提，即为原文禁止的 **Misplacement**，本内核不背书。
