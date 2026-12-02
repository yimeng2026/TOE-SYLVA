# SYLVA_Proven* 批量语料外置

本 PR 将 119,864 个 SYLVA_Proven*.lean 批量生成定理模块从主仓移除，迁至
https://github.com/yimeng2026/sylva-proven-corpus （单提交快照，源 commit e643b86）。

- 目的：解除主仓 lake build / CI 的 OOM（文件数 146,077 -> 26,213，降 82%）。
- 这些模块绝大多数为同义反复平凡定理，不计入任何理论规模；0 sorry != 证对了东西。
- 权威归档见 sylva-proven-corpus；本仓不再携带该批量目录。
- DEVELOPMENT_DIRECTIONS.md 5.2 既定拆分方向。