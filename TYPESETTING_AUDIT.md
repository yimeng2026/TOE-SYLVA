# TOE-SYLVA 排版深度核对清单 (TYPESETTING AUDIT)

> 自动生成于跨全仓 2353 个 .md 的只读扫描。**仅诊断、不改正文**——遵循本仓 `BATTLE_LEDGER.md` 既定原则：“防误伤与修复同等重要”。

## 1. LaTeX 定界符 `$ $ $$ $$`（GitHub **不渲染**，公式会显示成字面乱码）
- **可安全修（成对平衡）**: 14 个文件 / 726 处 → 建议 `$ $`→`$ $`、`$$ $$`→`$$ $$`
    - `papers/辐射压力_公理化研究/02_千界花园评议记录.md` — 206 处（inline $×99/$×99, display $$×4/$$×4）
    - `papers/MNOP_History_and_Pardon_Proof.md` — 84 处（inline $×35/$×35, display $$×7/$$×7）
    - `framework/105_cnf_standard_model_unification.md` — 68 处（inline $×31/$×31, display $$×3/$$×3）
    - `framework/MATH_PHYSICS_WORLDVIEW_2026.md` — 64 处（inline $×27/$×27, display $$×5/$$×5）
    - `papers/量子模拟与量子多体物理算法_综述/量子模拟与量子多体物理算法_综述.md` — 64 处（inline $×32/$×32, display $$×0/$$×0）
    - `framework/62_mathematical_hierarchy_emergence.md` — 58 处（inline $×20/$×20, display $$×9/$$×9）
    - `papers/计算化学与分子模拟_综述/计算化学与分子模拟_综述.md` — 56 处（inline $×18/$×18, display $$×10/$$×10）
    - `framework/CNF_RESTRUCTURING_2026.md` — 54 处（inline $×25/$×25, display $$×2/$$×2）
    - `framework/104_cnf_empirical_validation_protocol.md` — 26 处（inline $×13/$×13, display $$×0/$$×0）
    - `framework/TOE_RESEARCH_ATLAS_2026.md` — 22 处（inline $×11/$×11, display $$×0/$$×0）
    - `papers/AI_FAILURE_TO_VERIFIABLE_PROTOCOL.md` — 12 处（inline $×6/$×6, display $$×0/$$×0）
    - `papers/AI_HALLUCINATION_REPORT_FINAL.md` — 6 处（inline $×3/$×3, display $$×0/$$×0）
    - `framework/38_参考文献汇总.md` — 4 处（inline $×0/$×0, display $$×2/$$×2）
    - `papers/known-answer-tests/README.md` — 2 处（inline $×1/$×1, display $$×0/$$×0）
- **需人工判（数量不平衡，自动转有写坏风险）**: 11 个文件
    - `sylva_papers/backup/2026-04-22/PvsNP_突破_相变理论形式化.md` — 3 处（$×0 $×0 $$×3 $$×0）
    - `sylva_papers/backup/latest/PvsNP_突破_相变理论形式化.md` — 3 处（$×0 $×0 $$×3 $$×0）
    - `framework/44_particle_physics_standard_model.md` — 2 处（$×0 $×0 $$×2 $$×0）
    - `framework/20_black_hole_physics_complete.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `framework/43_black_hole_thermodynamics.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `papers/TOE-SYLVA_Breakthroughs_v2.md` — 1 处（$×1 $×0 $$×0 $$×0）
    - `papers/qec_ftqc/QEC-FTQC_系列论文_完整合并版_乔瀚.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `papers/qec_ftqc/04_论文四/论文4_ColorCode_vs_SurfaceCode.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `papers/回应与评论/知乎问答_系列/16_CFD涡结构低压区.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `papers/数学基础强化_系列/17_微分Galois理论与可积性障碍_从Liouville到Morales-Ramis.md` — 1 处（$×0 $×0 $$×1 $$×0）
    - `papers/非厄米物理与PT对称_综述/非厄米物理与PT对称_综述.md` — 1 处（$×0 $×0 $$×1 $$×0）

## 2. 表格断表（行竖线数 ≠ 表头，≥2 行）
- 68 个文件。GitHub 会把列错位渲染。**逐表人工核对**（自动补 `|` 可能篡改语义）：
    - `academic/collection_math_physics.md` — 最多 14 行错位
    - `papers/TOE-SYLVA_Breakthroughs_v2.md` — 最多 8 行错位
    - `papers/数学基础强化_系列/25_纽结不变量与陈西蒙斯理论_从Jones多项式到拓扑量子场论.md` — 最多 8 行错位
    - `academic/collection_algebraic_geometry.md` — 最多 7 行错位
    - `papers/量子参考系与视角量子力学_综述/量子参考系与视角量子力学_综述.md` — 最多 7 行错位
    - `archive/sylva_complete/sylva_dependency_complete.md` — 最多 6 行错位
    - `papers/数学基础强化_系列/19_张量网络与全息纠缠_从MERA到时空涌现的信息几何.md` — 最多 6 行错位
    - `sylva_formalization/SylvaFormalization/SYLVA_Symmetry_v5.25.md` — 最多 6 行错位
    - `sylva_papers/backup/2026-04-22/sylva_dependency_complete.md` — 最多 6 行错位
    - `sylva_papers/backup/latest/sylva_dependency_complete.md` — 最多 6 行错位
    - `archive/sylva_complete/SYLVA重建指南.md` — 最多 5 行错位
    - `framework/98_fermion_mass_spectrum.md` — 最多 5 行错位
    - `framework/nl2lean_pilot_report.md` — 最多 5 行错位
    - `papers/millennium_papers/黎曼假设_学术论文_最终版.md` — 最多 5 行错位
    - `papers/prd_2026_syk_cmera/supplementary.md` — 最多 5 行错位
    - `papers/数学基础强化_系列/22_动力系统与遍历论深化_从混沌到SRB测度与KAM.md` — 最多 5 行错位
    - `papers/高阶拓扑相_综述/综述.md` — 最多 5 行错位
    - `sylva_formalization/SylvaFormalization/TOE_SYLVA_Solutions/ROADMAP_AXIOM_TO_THEOREM.md` — 最多 5 行错位
    - `sylva_papers/backup/2026-04-22/SYLVA重建指南.md` — 最多 5 行错位
    - `sylva_papers/backup/latest/SYLVA重建指南.md` — 最多 5 行错位
    - `archive/sylva_complete/SYLVA_MATHEMATICAL_CONTENT.md` — 最多 4 行错位
    - `framework/75_statistical_physics_criticality.md` — 最多 4 行错位
    - `framework/paper_screen/u4_cleanup_log.md` — 最多 4 行错位
    - `papers/数学基础强化_系列/09_相变的信息几何判据_曲率奇异性与标度律的统一.md` — 最多 4 行错位
    - `sylva_papers/backup/2026-04-22/numericalzeros_progress_report.md` — 最多 4 行错位
    - `sylva_papers/backup/2026-04-22/Sylva-Paper-06a_Spectral-Degeneracy.md` — 最多 4 行错位
    - `sylva_papers/backup/2026-04-22/SYLVA_MATHEMATICAL_CONTENT.md` — 最多 4 行错位
    - `sylva_papers/backup/latest/numericalzeros_progress_report.md` — 最多 4 行错位
    - `sylva_papers/backup/latest/Sylva-Paper-06a_Spectral-Degeneracy.md` — 最多 4 行错位
    - `sylva_papers/backup/latest/SYLVA_MATHEMATICAL_CONTENT.md` — 最多 4 行错位
    - `academic/ACADEMIC_TASKS.md` — 最多 3 行错位
    - `framework/submission_materials_plan.md` — 最多 3 行错位
    - `papers/岛公式与副本虫洞_Page曲线_综述/岛公式与副本虫洞_Page曲线_综述.md` — 最多 3 行错位
    - `papers/数学基础强化_系列/24_顶点算符代数与月光理论_从共形场到魔群.md` — 最多 3 行错位
    - `papers/神经流形几何与表示动力学_综述/综述.md` — 最多 3 行错位
    - `papers/落地验证_系列/第二期/00_立项书.md` — 最多 3 行错位
    - `papers/落地验证_系列/第二期/03_T9_档案审计.md` — 最多 3 行错位
    - `papers/落地验证_系列/第二期/04_总报告.md` — 最多 3 行错位
    - `sylva_papers/backup/2026-04-22/Sylva-Paper-07a_Spectral-Dynamics.md` — 最多 3 行错位
    - `sylva_papers/backup/2026-04-22/SYMBOL_CONVENTIONS.md` — 最多 3 行错位

## 3. `\begin{}/\end{}` 疑似在 `$$` 之外（缺 display 包裹）
    - `framework/Paper_Final_PRD.md` — 122 处
    - `framework/Cover_Letter.md` — 16 处

## 4. 正文裸露 `数字°`（不在 `$...$` 内）
- 22 个文件。注意：温度 °C / 地质方位等**本身是合法 Unicode**，多数**不应改**；仅"数学角度语境"才宜转 `^{\circ}`。**逐处人工判**。
    - `papers/环境科学与地球系统建模_综述/环境科学与地球系统建模_综述.md` — 28 处
    - `papers/回应与评论/知乎问答_系列/17_彩虹为什么是弧形.md` — 16 处
    - `framework/126_geology_geophysics_cnf.md` — 8 处
    - `papers/回应与评论/回复_沧海红尘_第二轮_密铺缺口与六预言判决.md` — 8 处
    - `sylva_papers/backup/2026-04-22/电磁波干涉与能量守恒_修正版.md` — 8 处
    - `sylva_papers/backup/latest/电磁波干涉与能量守恒_修正版.md` — 8 处
    - `papers/量子材料与量子器件制备_综述/量子材料与量子器件制备_综述.md` — 6 处
    - `papers/room_temp_sc/latest_research_digest.md` — 5 处
    - `papers/前沿奖项包圆_系列/01_诺奖物理2026_IceCube高能中微子与Halzen.md` — 5 处
    - `framework/08_electroweak_unification.md` — 4 处
    - `papers/jfm_2026_cmera_les/supplementary.md` — 4 处
    - `papers/room_temp_sc/organized/08-手册章节/03-第4-5章_材料与实验.md` — 4 处
    - `papers/中微子天文学与中微子物理_综述/中微子天文学与中微子物理_综述.md` — 4 处
    - `papers/地球物理学_综述/textbook/第04章_地热_热演化与岩石圈.converted.md` — 4 处
    - `papers/地球物理学_综述/textbook/第04章_地热_热演化与岩石圈.md` — 4 处
    - `framework/71_atmospheric_climate_physics.md` — 3 处
    - `papers/room_temp_sc/handbook/figures/figure_list.md` — 3 处
    - `papers/room_temp_sc/organized/08-手册章节/04-第6章_未来展望.md` — 3 处
    - `papers/topo_quantum_internet/论文七_Altermagnet超导体高阶拓扑Majorana角点模.md` — 3 处
    - `papers/中微子天文学与中微子物理_综述/research/neutrino_dim01.md` — 3 处
    - `papers/光子行为_CNF解释/05_数据验证报告.md` — 3 处
    - `papers/有机化学与反应机理_综述/有机化学与反应机理_综述.md` — 3 处

## 已修 vs 待决（本轮已提交）
- 已修（PR #7/#8/#9）：数学内 `°`→`^\circ`、行尾空格、00/03 目录、02 作者笔误——共 133 文件，均内容无损、保留原 EOL。
- 待你决定：本报告 1~4 项，多为**渲染语法**改动，需平衡"修复 vs 防误伤"。可让我按子集分批、**逐文件验证后**再修。
## 5. 逐文件复查结论（batch5 验证）

- **`\( \)` 定界符**：14 个成对平衡文件已在 PR#10 转换；剩余 11 个所谓“不平衡”经**逐文件核对**为**假阳性**——其 `\[2ex]`/`\[8pt]`/`\[1em]` 等是数学环境内的**垂直间距命令**（已正确位于 `$$…$$` 内），非 display 定界符，**不应转换**（盲转会写坏公式）。
- **真实笔误（已修，PR batch5）**：`papers/TOE-SYLVA_Breakthroughs_v2.md` L135 孤立 `\(` → 修正为 `(d/e)`（删多余反斜杠）。
- **断表分类**：可机械安全修（仅缺首/尾外层竖线、内容列数与表头一致）= **0 处**；需人工判（单元格内含未转义 `|`，列数不等，盲目补/删竖线会篡改数据归属）= **326 处**。后者不在本轮自动改。

### 5.1 断表工作清单（按 需人工 > 可修 排序，Top 25）
- `academic/collection_math_physics.md`：可修 0 / 需人工 14
- `papers/数学基础强化_系列/25_纽结不变量与陈西蒙斯理论_从Jones多项式到拓扑量子场论.md`：可修 0 / 需人工 12
- `sylva_formalization/SylvaFormalization/SYLVA_Symmetry_v5.25.md`：可修 0 / 需人工 11
- `papers/量子参考系与视角量子力学_综述/量子参考系与视角量子力学_综述.md`：可修 0 / 需人工 10
- `academic/ACADEMIC_TASKS.md`：可修 0 / 需人工 8
- `papers/TOE-SYLVA_Breakthroughs_v2.md`：可修 0 / 需人工 8
- `sylva_formalization/SylvaFormalization/TOE_SYLVA_Solutions/ROADMAP_AXIOM_TO_THEOREM.md`：可修 0 / 需人工 8
- `academic/collection_algebraic_geometry.md`：可修 0 / 需人工 7
- `framework/INDEX_EQUATIONS.md`：可修 0 / 需人工 7
- `papers/millennium_papers/黎曼假设_学术论文_最终版.md`：可修 0 / 需人工 7
- `_streamA_progress.md`：可修 0 / 需人工 6
- `archive/sylva_complete/sylva_dependency_complete.md`：可修 0 / 需人工 6
- `papers/数学基础强化_系列/19_张量网络与全息纠缠_从MERA到时空涌现的信息几何.md`：可修 0 / 需人工 6
- `papers/数学基础强化_系列/22_动力系统与遍历论深化_从混沌到SRB测度与KAM.md`：可修 0 / 需人工 6
- `archive/sylva_complete/sylva_api_reference_v2.md`：可修 0 / 需人工 5
- `archive/sylva_complete/SYLVA_MATHEMATICAL_CONTENT.md`：可修 0 / 需人工 5
- `archive/sylva_complete/SYLVA重建指南.md`：可修 0 / 需人工 5
- `framework/98_fermion_mass_spectrum.md`：可修 0 / 需人工 5
- `framework/nl2lean_pilot_report.md`：可修 0 / 需人工 5
- `papers/prd_2026_syk_cmera/supplementary.md`：可修 0 / 需人工 5
- `papers/高阶拓扑相_综述/综述.md`：可修 0 / 需人工 5
- `framework/75_statistical_physics_criticality.md`：可修 0 / 需人工 4
- `framework/paper_screen/u4_cleanup_log.md`：可修 0 / 需人工 4
- `papers/数学基础强化_系列/09_相变的信息几何判据_曲率奇异性与标度律的统一.md`：可修 0 / 需人工 4
- `papers/数学基础强化_系列/24_顶点算符代数与月光理论_从共形场到魔群.md`：可修 0 / 需人工 4


## 6. 终审结论（batch7 推进后）

### 6.1 已安全修复（内容无损 / 经逐文件验证）
- **微修（PR #7/#8/#9 已合并 main）**：行尾空格、数学内 `°`→`^{\circ}`、00/03 补目录、02 作者笔误；共 ~133 文件。
- **定界符渲染修复（PR #10 已合并 main）**：14 文件 / 726 处 GitHub 不渲染的 `\( \)`、`\[ \]` → `$` / `$$`（仅成对平衡文件）。
- **真实笔误（PR #12 已合并 main）**：`TOE-SYLVA_Breakthroughs_v2.md` 孤立 `\(`。
- **断表补空作者格（PR #13 待审）**：`collection_math_physics.md`(14)+`collection_algebraic_geometry.md`(7)，列数对齐、不臆造数据。
- **表内数学裸 `|`（PR #14 待审）**：46 文件 / 77 行 `|`→`\vert `（非 `\|`，避免被 MathJax 当范数双竖线 ‖）。

### 6.2 经核对确认为「不可自动修 / 假阳性」
- **LaTeX 源码文件（2 个）**：`framework/Cover_Letter.md`、`framework/Paper_Final_PRD.md` 是 `\documentclass{revtex4-2}`/`\begin{document}` 真·LaTeX 论文，**不是** Markdown 公式问题。**已核实：本轮所有 typeset 提交均未触碰这两个文件**（无误伤）。
- **`\begin/\end` 缺 `$$` 告警**：即上述 LaTeX 源文件 → **假阳性，不动**。
- **反引号代码段内的 `|`**：GFM 内对代码段里的 `\|` 处理不一致（会显示字面 `\|`），无干净自动修法 → 留人工。
- **缺非作者列的断表 / 单元格内裸 `|` 需 `\lvert/\rvert` 配对**：需逐格数据判断，自动补/删会错列（误伤）→ 留人工（§5.1 清单）。
- **正文裸 `数字°`**：多为温度 °C / 合法 Unicode → 多数**不应改**，仅数学角度语境才转，需人判。

### 6.3 总判定
全仓 2353 个 .md，**可被规则严格证明安全**的排版缺陷已全部处理（5 个已合并 PR + 2 个待审 PR）。**剩余全部需要逐格人工语义判断或本就不是 Markdown 问题**——继续批量自动改会越过“防误伤”边界，故此处停止自动化，转人工按需。
