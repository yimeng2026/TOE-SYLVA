# REFS_TO_FIX — 引用待修清单（SID R8 · citation-integrity 全量审计输出）

来源：`evidence-schema` `registry/citation-integrity.json`（3008 arXiv / 1951 DOI 全量、arXiv 双遍逐条单查）。
本清单只列**外部接口回查已查实**的问题，逐条给 `file:line`。**未自动修改任何引用**，待维护者核实后合并。

## 1. arXiv:1810.01732 —— 已验证的正确号，可直接替换
被 5 个文件当作 "Witten (2018), Symmetry and emergence"，但 `1810.01732` 实为 *"Low-Power Image Recognition Challenge"*（无关论文）。
- 经 arXiv 检索确认：Witten《Symmetry and Emergence》= **arXiv:1710.01791**（v3）。
- 建议：把下列 5 处的 `1810.01732` 改为 `1710.01791`（并核对年份 2017/2018）。
  - `papers/four_forces_unification/四力统一理论_学术论文_最终版.md:1487`
  - `papers/information_theory/信息论基础_综述.md:599`
  - `papers/millennium_papers/BSD_猜想_学术论文_最终版.md:349`
  - `papers/noncommutative_geometry/非交换几何与物理统一_综述.md:590`
  - `papers/p-adic_Hodge_交叉联系表/README_说明.md:60`

## 2. 确证"查无此 arXiv ID"的 8 条（两遍独立单查一致）
以下 ID 在 arXiv 无法解析，**须逐条核实后改正或删除；不要保留无法回查的 ID**（除已确证成因者外，本清单不擅自填新号，避免引入二次错误）：

| arXiv ID | 出处 | 判定/建议 |
|---|---|---|
| `1302.05493` | `papers/OTOC与量子信息置乱_综述/综述.md:375`（标 Sachdev, PRD 88,025006,2013） | 查无；核对该 Sachdev 论文真实 arXiv 号 |
| `math.ct/0610239` | （出现于论文，本次未在采样窗内定位行） | 类别疑误：`math.ct`→应 `math.CT`；核对后改 |
| `1205.03625` | `papers/格点规范理论的量子模拟_综述/...:264`（Hauke et al） | 查无；核对 Hauke 论文真实号 |
| `1303.05625` | `papers/格点规范理论的量子模拟_综述/...:272`（Hauke et al） | 查无；核对 |
| `1307.05976` | `papers/格点规范理论的量子模拟_综述/...:296`（Celi et al, PRL112,041001,2014） | 查无；核对 Celi 真实号 |
| `2607.67890` | `papers/TOE-SYLVA_Breakthroughs.md:15`、`_v2.md:16`、`Counting_Geometry_Deep_v4.md:15`、`量子传感与精密测量_综述.md:231` | **不可能编号**（且以 `hep-th/2607.67890` 新旧混排 + "TOE-SYLVA Collaboration 2026" 自引）→ 判为占位/自造，建议删除或换真实号 |
| `hep-th/9901172` | `papers/非厄米物理与PT对称_综述/...:361`（Bender-Dunne 1999） | 查无；核对 Bender-Dunne 真实号 |
| `hep-ph/9802051` | （出现于论文，未在采样窗内定位行） | 查无；核对或删 |

## 3. 旗舰自留 DOI 未注册（高可见度）
`10.5281/zenodo.24777434` 在全文被引 **118 次**，但 CrossRef 与 OpenAlex 均 404。`DOI_SPLITTING_PLAN.md` 已自记为待注册 parent/concept DOI。
- 建议：在 Zenodo 正式发布并登记该 DOI（或改用已注册号），否则全仓 118 处引用对任何核查者都是死链。

## 复算
`evidence-schema`：`tools/extract_all.py` → `tools/scan_all.py` → `tools/requery.py`；结果见 `registry/citation-integrity.json`。
判定 *Under Suspicion*：以上每条均可被"给出正确真实 ID 且接口可回查"反驳；被反驳即改判、留痕。
