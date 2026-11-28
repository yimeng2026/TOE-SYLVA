#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""TOE-SYLVA 光锥极限交换已知答案验证。

对应 arXiv:2611.34924v1 式（4.32）—（4.34）。本脚本只提供指定公式的
数值验证，不证明一般紫外有限、可重整化或 TOE—光锥物理映射。
"""

import argparse
import sys
from pathlib import Path

import nullcone_limits_core as core

if sys.platform == "win32":
    sys.stdout.reconfigure(encoding="utf-8")

PASS_COUNT = 0
FAIL_COUNT = 0
CHECK_RECORDS = []


def check(label, condition, detail=""):
    """登记一项断言；失败时保留实际值、参考值、误差与判定界。"""
    global PASS_COUNT, FAIL_COUNT
    status = "PASS" if condition else "FAIL"
    CHECK_RECORDS.append({"test": label, "status": status, "detail": detail})
    if condition:
        PASS_COUNT += 1
        print(f"  [PASS] {label}")
    else:
        FAIL_COUNT += 1
        print(f"  [FAIL] {label}: {detail}")


def run_all_tests():
    """运行 56 项正向检查与 1 项负测试，返回核心结构化结果。"""
    global PASS_COUNT, FAIL_COUNT
    PASS_COUNT = 0
    FAIL_COUNT = 0
    CHECK_RECORDS.clear()

    results = core.run_all_tests()
    for item in results["checks"]:
        detail = (
            f"actual={item['actual']} | reference={item['reference']} | "
            f"absolute_error={item['absolute_error']} | bound={item['bound']} | "
            f"tolerance={item['tolerance']}"
        )
        check(item["name"], item["passed"], detail)

    for index, negative in enumerate(results["negative_controls"], 1):
        wrong = negative["check"]
        detail = (
            f"wrong_actual={wrong['actual']} | wrong_reference={wrong['reference']} | "
            f"absolute_error={wrong['absolute_error']} | bound={wrong['bound']} | "
            f"rejected={negative['rejected']}"
        )
        check(f"negative_control_{index}", negative["rejected"], detail)
    return results


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-dir", default=str(Path(__file__).resolve().parent))
    args = parser.parse_args(argv)

    print("=" * 72)
    print("TOE-SYLVA 光锥极限交换已知答案验证（指定公式，非一般理论证明）")
    print("=" * 72)
    try:
        results = run_all_tests()
    except Exception as exc:
        check("runtime_error", False, f"{type(exc).__name__}: {exc}")
        results = {
            "overall_passed": False,
            "script_exit_code": 2,
            "error": f"{type(exc).__name__}: {exc}",
            "checks": [],
            "negative_controls": [],
        }

    core.write_outputs(results, Path(args.output_dir))
    total = PASS_COUNT + FAIL_COUNT
    print(f"\n{PASS_COUNT}/{total} 检查通过")
    if FAIL_COUNT:
        print(f"[WARN] {FAIL_COUNT} 项检查失败；详见上方实际值、参考值与误差。")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
