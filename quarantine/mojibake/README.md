# quarantine/mojibake - 不可机器修复的双重编码损坏样本

`VerificationTests.lean` 原路径 `sylva_formalization/SylvaFormalization/Tests/VerificationTests.lean`，
**字节原样搬入**：git blob `ac38081d0126e3c886d253bae505dcfc0ae55bad`，内容 sha256 前缀 `22f4a38d5695`（7549 字节，LF）。未作任何改动。

> 注：早先一次核对比对的是本机 worktree 副本，其哈希为 `e95f8ff11c85` —— 那是 git 在 Windows 检出时把 LF 归一化成 CRLF 后的**副本哈希**，不是仓库内 blob 的哈希。内容级断言一律以 blob 为准。

## 为什么不修
UTF-8 字节被按 GBK/GB18030 解码后再存成 UTF-8。实测：

| 实验 | 结果 |
|---|---|
| `gb18030` 逆向还原 | 注释**成功还原成中文**（`-- Lean验证测试套件`）→ 成因确认 |
| 还原后 `lean +leanprover/lean4:v4.29.0` 错误数 | **28 → 28，未减少** |
| `λ` | 可逆（`位` → `λ`） |
| `→` `∀` `∃` | **不可逆**（不映射字节已写成字面 `?`） |
| 换行符 | **被 GBK 前导字节当尾字节吞掉**，原换行位置无从判断 |

后果是注释与代码粘连，甚至吞掉关键字：

```
-- 测试1：LocalGlobal模块可导入def test_localglobal_import : Type :=
-- 测试2：NumericalZeros模块可导入?test_numericalzeros_import : Type :=
```

第二行连 `def` 都没了。修它必须猜换行与算符，违反本仓规矩（不猜、不编），故隔离。

## 没有信息损失
`archive/sylva_complete/VerificationTests.lean` 与本文件内容**逐字节相同**（两份 blob sha 一致），原路径也留在 git 历史里。
搬动只改变它在 CI 中的身份：从「live 树」变成「显式隔离区」。

## 全库清点（main `a630cf4e37`，扫 25,015 个源文件，2026-12-09 实测）
- 命中双重编码 **38** 个；其中 **37 个在 `archive/` 下**，**live 树只有本文件这 1 个**。
- 命中的 archive 文件里 **35/37 使用派生副本命名**。全库此类命名 `.lean` 共 **73**：
  `_amputated` 36、`_fixed` 15、`_filled` 12、`_original` 3、`.bak` 2、`_legacy` 2、`_vN` 2、`_current` 1。
- 检测器签名集由实测推出（530 字符：≥3 个损坏文件出现且 2,734 个含中文干净文件零出现）；
  在该快照上 **误报 0**，live 树覆盖完整。见 `scripts/mojibake_guard.py` 头部说明。

