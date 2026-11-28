"""TOE-SYLVA null-cone limit audit: numerical core."""

import mpmath as mp

mp.mp.dps = 80


def _positive_s(value):
    try:
        converted = mp.mpf(value)
    except (TypeError, ValueError) as exc:
        raise ValueError(f"invalid s: {value!r}") from exc
    if not mp.isfinite(converted) or converted <= 0:
        raise ValueError(f"s must be finite and > 0, got {value!r}")
    return converted


def _positive_n(value):
    if isinstance(value, bool) or not isinstance(value, int) or value <= 0:
        raise ValueError(f"n must be a positive integer, got {value!r}")
    return value


def partial_amplitude(s, n):
    s, n = _positive_s(s), _positive_n(n)
    return mp.fsum(mp.exp(-2j * k / s) / (k * k) for k in range(1, n + 1)) / (2 * s * s)


def closed_form_amplitude(s):
    s = _positive_s(s)
    return mp.polylog(2, mp.exp(-2j / s)) / (2 * s * s)


def tail_bound(s, n):
    s, n = _positive_s(s), _positive_n(n)
    return 1 / (2 * s * s * n)


def harmonic_number(n):
    n = _positive_n(n)
    return mp.fsum(1 / mp.mpf(k) for k in range(1, n + 1))


def expanded_third_order(s, n):
    s, n = _positive_s(s), _positive_n(n)
    return -1j * harmonic_number(n) / (s ** 3)


def no_phase_amplitude(s, n):
    s, n = _positive_s(s), _positive_n(n)
    return mp.fsum(1 / mp.mpf(k * k) for k in range(1, n + 1)) / (2 * s * s)


def no_phase_closed_form(s):
    s = _positive_s(s)
    return mp.zeta(2) / (2 * s * s)


def make_check(name, actual, reference, bound, require_nonnegative=False):
    bound = mp.mpf(bound)
    if not mp.isfinite(bound) or bound < 0:
        raise ValueError("bound must be finite and nonnegative")
    error = abs(actual - reference)
    tolerance = bound * (1 + mp.mpf("1e-12"))
    passed = bool(error <= tolerance)
    if require_nonnegative:
        passed = passed and bool(mp.re(actual) >= 0)
    return {
        "name": name,
        "actual": mp.nstr(actual, 45),
        "reference": mp.nstr(reference, 45),
        "absolute_error": mp.nstr(error, 25),
        "bound": mp.nstr(bound, 25),
        "tolerance": mp.nstr(tolerance, 25),
        "passed": passed,
    }


import argparse
import json
import platform
import sys
from fractions import Fraction
from pathlib import Path

S_VALUES = ("0.5", "1", "2.5", "10")
N_VALUES = (100, 200, 400, 800, 1600)


def run_all_tests():
    checks = []
    orders = []
    for s_text in S_VALUES:
        previous = None
        for n in N_VALUES:
            actual = partial_amplitude(s_text, n)
            reference = closed_form_amplitude(s_text)
            bound = tail_bound(s_text, n)
            check = make_check(f"closed_form_s{s_text}_N{n}", actual, reference, bound)
            check.update({"family": "closed_form", "s": s_text, "n": n})
            checks.append(check)
            error = mp.mpf(check["absolute_error"])
            if previous is not None and error > 0 and previous[1] > 0:
                orders.append({
                    "s": s_text,
                    "n_from": previous[0],
                    "n_to": n,
                    "observed_order": mp.nstr(mp.log(previous[1] / error) / mp.log(2), 20),
                })
            previous = (n, error)

    previous_harmonic = mp.mpf("0")
    for n in (10, 100, 1000, 10000):
        harmonic = harmonic_number(n)
        remainder = harmonic - mp.log(n) - mp.euler
        check = make_check(
            f"harmonic_asymptotic_N{n}", remainder, mp.mpf("0"),
            1 / (2 * mp.mpf(n)), require_nonnegative=True,
        )
        check.update({"family": "harmonic", "n": n, "harmonic": mp.nstr(harmonic, 45),
                      "strictly_growing": bool(harmonic > previous_harmonic)})
        check["passed"] = check["passed"] and check["strictly_growing"]
        checks.append(check)
        previous_harmonic = harmonic

    for n in (10, 100, 1000):
        exact = sum((Fraction(1, k) for k in range(1, n + 1)), Fraction(0))
        exact_mp = mp.mpf(exact.numerator) / exact.denominator
        for s_text in S_VALUES:
            actual = expanded_third_order(s_text, n)
            reference = -1j * exact_mp / mp.mpf(s_text) ** 3
            check = make_check(f"third_order_s{s_text}_N{n}", actual, reference, mp.mpf("1e-70"))
            check.update({"family": "third_order", "s": s_text, "n": n})
            checks.append(check)

    for s_text in S_VALUES:
        for n in N_VALUES:
            check = make_check(
                f"no_phase_s{s_text}_N{n}", no_phase_amplitude(s_text, n),
                no_phase_closed_form(s_text), tail_bound(s_text, n),
            )
            check.update({"family": "no_phase", "s": s_text, "n": n})
            checks.append(check)

    bound = tail_bound(1, 100)
    wrong_reference = closed_form_amplitude(1) + 2 * bound + 1
    wrong_check = make_check("deliberately_wrong_reference", partial_amplitude(1, 100), wrong_reference, bound)
    negative = {"description": "错误参考值必须被统一判定界拒绝", "rejected": not wrong_check["passed"],
                "check": wrong_check}

    overall = all(item["passed"] for item in checks) and negative["rejected"]
    return {
        "schema": "toe-nullcone-limit-audit-v1",
        "formula_source": "arXiv:2611.34924v1 equations (4.32)-(4.34)",
        "scope_limit": "单例公式复核，不能证明一般紫外有限、可重整化或 TOE 物理映射",
        "environment": {"python": sys.version, "mpmath": mp.__version__, "platform": platform.platform(),
                        "decimal_digits": mp.mp.dps},
        "s_values": list(S_VALUES), "n_values": list(N_VALUES),
        "checks": checks, "convergence_orders": orders,
        "negative_controls": [negative], "overall_passed": overall,
        "script_exit_code": 0 if overall else 1,
    }


def generate_report(results):
    lines = [
        "# TOE-SYLVA 光锥极限交换最小复核报告", "",
        f"**脚本判定：{'通过' if results.get('overall_passed') else '未通过'}。**", "",
        "本报告只复核指定 Gaussian 态与相位下的 graviton-pair 公式。它不能证明一般紫外有限、可重整化、整套量子引力理论或任何 TOE 物理映射。", "",
        "## 复跑命令", "", "```bash", "python toe-nullcone-pilot/verify_nullcone_limits.py", "```", "",
        "## 环境", "", f"- Python：`{results.get('environment', {}).get('python', '运行异常')}`",
        f"- mpmath：`{results.get('environment', {}).get('mpmath', '运行异常')}`",
        f"- 十进制精度：{results.get('environment', {}).get('decimal_digits', '运行异常')} 位", "",
        "## 检查汇总", "", "| 类别 | 数量 | 通过 |", "|---|---:|---:|",
    ]
    checks = results.get("checks", [])
    for family in ("closed_form", "third_order", "harmonic", "no_phase"):
        selected = [item for item in checks if item.get("family") == family]
        lines.append(f"| {family} | {len(selected)} | {sum(bool(x['passed']) for x in selected)} |")
    lines += ["", "## 正向检查明细", "", "| 检查 | 实际值 | 参考值 | 绝对误差 | 判定界 | 状态 |", "|---|---|---|---|---|---|"]
    for item in checks:
        lines.append(f"| {item['name']} | {item['actual']} | {item['reference']} | {item['absolute_error']} | {item['bound']} | {'PASS' if item['passed'] else 'FAIL'} |")
    for negative in results.get("negative_controls", []):
        check = negative["check"]
        lines += ["", "## 负测试", "", f"- 描述：{negative['description']}",
                  f"- 错误答案被拒绝：{negative['rejected']}", f"- 错误答案误差：{check['absolute_error']}",
                  f"- 判定界：{check['bound']}"]
    if results.get("error"):
        lines += ["", "## 运行异常", "", results["error"]]
    lines += ["", "完整参数、收敛阶和环境原始记录见 `results.json`。最终进程退出码以 `RUN_LOG.md` 的外部运行记录为准。", ""]
    return "\n".join(lines)


def write_outputs(results, output_dir):
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    (output_dir / "results.json").write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding="utf-8")
    (output_dir / "REPORT.md").write_text(generate_report(results), encoding="utf-8")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-dir", default=str(Path(__file__).resolve().parent))
    args = parser.parse_args(argv)
    try:
        results = run_all_tests()
    except Exception as exc:
        results = {"overall_passed": False, "script_exit_code": 2, "error": f"{type(exc).__name__}: {exc}",
                   "checks": [], "negative_controls": []}
    write_outputs(results, Path(args.output_dir))
    print(f"overall={'PASS' if results['overall_passed'] else 'FAIL'} checks={len(results['checks'])}")
    print(f"script_exit_code={results['script_exit_code']}")
    print(f"output_dir={Path(args.output_dir).resolve()}")
    return results["script_exit_code"]


if __name__ == "__main__":
    raise SystemExit(main())
