# DASHBOARD — 真实证明率 (机器复算)

> 由 `scripts/proof_rate.py` 生成 · 日期 2026-12-03 · 口径: DEVELOPMENT_DIRECTIONS §5.1
> 定义: 真实证明率 = 零公理·零postulate·非平凡 的独立推导定理 ÷ 声称定理总数。人工/批量分开, 不合并。

## 人工策划核心 (non-Proven, `sylva_formalization/SylvaFormalization/`)

| 指标 | 数值 |
|---|---:|
| curated .lean 文件数 | 22,311 |
| theorem/lemma 总数 | 547,189 |
| 证明为 trivial/rfl | 544,628 (99.53%) |
| 含 sorry/admit | 98 |
| 非平凡独立推导 | 2,463 |
| **真实证明率** | **0.4501%** |
| 声明 axiom 数 | 194 |
| 声明 postulate 数 | 12 |
| 跨文件重复 axiom 名 | 22 |

## 批量模块 (SYLVA_Proven*)

单独归档于 https://github.com/yimeng2026/sylva-proven-corpus ，**不计入真实证明率**（同义反复平凡定理；0 sorry 非质量信号）。

## 物理核心 = axiom 占位 (非定理)

以下"统一/涌现"主张在 Lean 核心里是 **axiom 而非 theorem**，即形式层已诚实标注未证：

- `axiom emergentEinsteinEquation`（重复声明 4×）
- `axiom couplingHierarchy`（重复声明 4×）
- `axiom chargeQuantization`（重复声明 2×）
- `axiom causalNetworkChernSimonsLevel`
- `axiom spectralConvergence`
- `axiom continuumLimitTheorem`
- `axiom FirstChernNumber_Integrality`
- `axiom InstantonModuliDimension`
- `axiom beale_kato_majda_criterion`（重复声明 4×）
- `axiom weak_strong_uniqueness`（重复声明 4×）
- `axiom regularity_criterion`（重复声明 4×）
- `axiom leray_hopf_existence`（重复声明 3×）

## α=1/137 kill-test (framework/16)

- 形式层：**0 条** theorem 给出 α=1/137（该值仅存在于 .md 拟合）。
- 拟合式 `4π·ln10·ζ(3)·C_network`：前三项=34.78，缺无起源的 `ln10` 与凑数 `C_network≈3.94` 得不出 137。
- 判定: Indicator（有损拟合），非 Metric 推导。见 evidence-schema `registry/incompleteness-breakpoints.json`。

> 全部数字由本脚本可复算；口径冲突以 §5.1 为准。
