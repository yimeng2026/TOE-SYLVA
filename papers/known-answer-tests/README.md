# known-answer-tests：光锥极限交换复核

## 注册信息

- 脚本：`papers/known-answer-tests/verify_nullcone_limits.py`
- 覆盖断言：复核 arXiv:2611.34924v1 式（4.32）—（4.34）的 graviton-pair 部分和与 \(\operatorname{Li}_2\) 闭式结果、解析尾项界、三阶调和数系数、调和数渐近、去相位对照，以及错误参考值的拒绝能力。
- 数据依赖：无外部数据文件；运行依赖 managed Python 与 mpmath 1.4.1，公式来源为公开论文及本地保存文本。
- 最近全量回归：2026-11-28，在 D 盘参考副本中对 `papers/` 的 272 个脚本执行权威回归，总体 270/272 通过、2 失败；随后 ENAQC 采样修复已单独通过。该历史全量结果不代替当前远端回归。
- 当前远端目标验证：基于 GitHub `main` 基线 `773f2e209e98f25ceb9a17f136db898935beda40` 与本次增量，12 个相关脚本全部通过，本脚本输出 `57/57 检查通过`；仓库诚实性检查通过。完整远端回归因网络检出失败未执行。
- 过滤回归：2026-11-27，在隔离副本中经权威入口执行 `nullcone` 过滤回归，1/1 通过、0 失败、0 超时、0 运行错误。

## 运行

在 TOE-SYLVA 仓库根目录：

```bash
python papers/known-answer-tests/verify_nullcone_limits.py
python framework/verify_run_all.py --list --filter nullcone
python framework/verify_run_all.py --filter nullcone --no-clean
```

直接运行的标准汇总为 `57/57 检查通过`，其中 56 项为正向公式检查，1 项为负测试。详细实际值、参考值、误差、判定界和环境保存在 `results.json`，可读摘要保存在 `REPORT.md`。

## 文件分工

- `verify_nullcone_limits.py`：标准 `check()`、`run_all_tests()`、退出码与输出目录适配。
- `nullcone_limits_core.py`：高精度数值核心；不会被权威回归器作为独立脚本重复扫描。
- `results.json`：直接运行生成的机器可读证据。
- `REPORT.md`：直接运行生成的可读证据。

## 结论边界

本目录只提供指定 Gaussian 态、偏振、角谐波和相位下的公式复核。PASS 不改变任何 CLAIM／CONJECTURE 级别，不证明 TOE—光锥物理映射、一般紫外有限、可重整化、有限维 Hilbert 空间或新实验预言。
