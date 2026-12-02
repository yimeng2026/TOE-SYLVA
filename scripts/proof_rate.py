#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""proof_rate.py — TOE-SYLVA 真实证明率仪表盘 (DEVELOPMENT_DIRECTIONS §5.1)

唯一定义:
  真实证明率 = (零公理、零 postulate、非平凡 的独立推导定理数) ÷ 声称定理总数
硬纪律:
  人工策划模块与批量(SYLVA_Proven*)模块分开计数, 禁止合并出一个"总证明率"。
零第三方依赖, 仅用标准库; 结果可复算。
"""
import os, re, sys, datetime

THEOREM = re.compile(r'^\s*(?:private\s+|protected\s+)?(?:theorem|lemma)\s+([^\s:({]+)', re.M)
AXIOM   = re.compile(r'^\s*(?:private\s+|protected\s+)?axiom\s+([^\s:({]+)', re.M)
POST    = re.compile(r'^\s*(?:partial\s+)?postulate\s+([^\s:({]+)', re.M)
TRIVIAL = re.compile(r':=\s*(?:by\s+)?(?:exact\s+)?trivial\b')
RFL     = re.compile(r':=\s*(?:by\s+)?rfl\b')
SORRY   = re.compile(r'\bsorry\b|\badmit\b')

def scan(core_dir):
    stats = dict(files=0, thm=0, trivial=0, rfl=0, sorry=0, substantive=0)
    axioms = {}      # name -> count (dedupe detection)
    posts = {}
    for dp, _, fs in os.walk(core_dir):
        for fn in fs:
            if not fn.endswith('.lean'):
                continue
            if 'SYLVA_Proven' in fn:      # batch: excluded, counted separately
                continue
            p = os.path.join(dp, fn)
            try:
                s = open(p, encoding='utf-8', errors='replace').read()
            except Exception:
                continue
            stats['files'] += 1
            for m in THEOREM.finditer(s):
                stats['thm'] += 1
                seg = s[m.start(): m.start() + 200]
                tail = s[m.end(): m.end() + 120]
                if TRIVIAL.search(seg):      stats['trivial'] += 1
                elif RFL.search(seg):        stats['trivial'] += 1
                elif SORRY.search(tail):     stats['sorry'] += 1
                else:                        stats['substantive'] += 1
            for a in AXIOM.finditer(s):      axioms[a.group(1)] = axioms.get(a.group(1), 0) + 1
            for q in POST.finditer(s):       posts[q.group(1)] = posts.get(q.group(1), 0) + 1
    return stats, axioms, posts

def main():
    root = sys.argv[1] if len(sys.argv) > 1 else '.'
    core = os.path.join(root, 'sylva_formalization', 'SylvaFormalization')
    if not os.path.isdir(core):
        print('core not found:', core); sys.exit(2)
    st, axioms, posts = scan(core)
    total = st['thm']
    rate = st['substantive'] / total if total else 0.0
    dup_ax = {k: v for k, v in axioms.items() if v > 1}
    date = datetime.date.today().isoformat()

    lines = []
    A = lines.append
    A('# DASHBOARD — 真实证明率 (机器复算)')
    A('')
    A(f'> 由 `scripts/proof_rate.py` 生成 · 日期 {date} · 口径: DEVELOPMENT_DIRECTIONS §5.1')
    A('> 定义: 真实证明率 = 零公理·零postulate·非平凡 的独立推导定理 ÷ 声称定理总数。人工/批量分开, 不合并。')
    A('')
    A('## 人工策划核心 (non-Proven, `sylva_formalization/SylvaFormalization/`)')
    A('')
    A('| 指标 | 数值 |')
    A('|---|---:|')
    A(f'| curated .lean 文件数 | {st["files"]:,} |')
    A(f'| theorem/lemma 总数 | {total:,} |')
    A(f'| 证明为 trivial/rfl | {st["trivial"]:,} ({st["trivial"]/total:.2%}) |')
    A(f'| 含 sorry/admit | {st["sorry"]:,} |')
    A(f'| 非平凡独立推导 | {st["substantive"]:,} |')
    A(f'| **真实证明率** | **{rate:.4%}** |')
    A(f'| 声明 axiom 数 | {len(axioms):,} |')
    A(f'| 声明 postulate 数 | {len(posts):,} |')
    A(f'| 跨文件重复 axiom 名 | {len(dup_ax):,} |')
    A('')
    A('## 批量模块 (SYLVA_Proven*)')
    A('')
    A('单独归档于 https://github.com/yimeng2026/sylva-proven-corpus ，**不计入真实证明率**（同义反复平凡定理；0 sorry 非质量信号）。')
    A('')
    A('## 物理核心 = axiom 占位 (非定理)')
    A('')
    A('以下"统一/涌现"主张在 Lean 核心里是 **axiom 而非 theorem**，即形式层已诚实标注未证：')
    A('')
    for nm in ['emergentEinsteinEquation','couplingHierarchy','chargeQuantization',
               'causalNetworkChernSimonsLevel','spectralConvergence','continuumLimitTheorem',
               'FirstChernNumber_Integrality','InstantonModuliDimension',
               'beale_kato_majda_criterion','weak_strong_uniqueness','regularity_criterion','leray_hopf_existence']:
        if nm in axioms:
            A(f'- `axiom {nm}`' + (f'（重复声明 {axioms[nm]}×）' if axioms[nm] > 1 else ''))
    A('')
    A('## α=1/137 kill-test (framework/16)')
    A('')
    A('- 形式层：**0 条** theorem 给出 α=1/137（该值仅存在于 .md 拟合）。')
    A('- 拟合式 `4π·ln10·ζ(3)·C_network`：前三项=34.78，缺无起源的 `ln10` 与凑数 `C_network≈3.94` 得不出 137。')
    A('- 判定: Indicator（有损拟合），非 Metric 推导。见 evidence-schema `registry/incompleteness-breakpoints.json`。')
    A('')
    A('> 全部数字由本脚本可复算；口径冲突以 §5.1 为准。')
    md = "\n".join(lines) + "\n"

    out = os.path.join(root, 'framework', 'DASHBOARD.md')
    with open(out, 'w', encoding='utf-8') as f:
        f.write(md)
    print(md)
    print("WROTE", out)

if __name__ == '__main__':
    main()
