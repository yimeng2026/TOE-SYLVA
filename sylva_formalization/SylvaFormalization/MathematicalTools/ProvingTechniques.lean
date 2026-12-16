/-
================================================================================
TUTORIAL: 证明技巧进阶
================================================================================
难度级别: 中级到高级
预计时间: 60-90 分钟
前置教程: 01_introduction/BasicTutorial.lean

学习目标:
- 掌握 calc 块进行链式推导
- 学习使用 have 和 calc 组织复杂证明
- 理解归纳证明（induction）
- 学会使用自动化策略（simp, linarith, nlinarith）
- 掌握反证法（by_contra）

================================================================================
CONCEPT: 证明策略工具箱
================================================================================

🎯 核心策略:

1. **基本策略**
   - rfl: 自反性（证明 a = a）
   - simp: 简化（使用 simp 引理库）
   - norm_num: 数值归一化

2. **等式证明**
   - rw [h]: 重写（使用等式 h）
   - calc: 链式计算
   - ring: 环代数自动证明

3. **不等式证明**
   - linarith: 线性不等式求解
   - nlinarith: 非线性不等式求解
   - positivity: 正性自动证明

4. **逻辑推理**
   - intro: 引入假设
   - apply: 应用定理
   - exact: 精确匹配
   - by_contra: 反证法
   - cases: 情况分析

5. **高级策略**
   - induction: 归纳法
   - have: 引入辅助引理
   - calc: 链式推导

💡 策略选择指南:
- 代数等式 → ring, calc, rw
- 不等式 → linarith, nlinarith, calc
- 逻辑命题 → intro, apply, tauto
- 复杂证明 → have, calc, induction

================================================================================
-/

import Mathlib

namespace Sylva.Tutorial.ProvingTechniques

-- ============================================================================
-- SECTION 1: calc 块详解
-- ============================================================================

/-
================================================================================
CONCEPT: calc 块（链式推导）
================================================================================

calc 块允许你写出多步推导，每步都有明确的理由。

语法：
calc
  a = b := by proof1
  _ = c := by proof2
  _ = d := by proof3

💡 优点：
- 清晰展示推导过程
- 便于调试（错误会精确定位到某一步）
- 数学上标准的书写方式

⚠️ 注意事项：
- 每一步都必须是等式
- 可以使用 _ 引用上一步的右边
- 可以用 <, ≤, >, ≥ 替代 =
================================================================================
-/

-- ============================================================================
-- EXAMPLE: 使用 calc 证明代数恒等式
-- ============================================================================

/-
证明：(a + b)² + (a - b)² = 2(a² + b²)

这个证明展示了 calc 块的典型用法。
-/

theorem calc_example_1 (a b : ℝ) : (a + b) ^ 2 + (a - b) ^ 2 = 2 * (a ^ 2 + b ^ 2) := by
  calc
    (a + b) ^ 2 + (a - b) ^ 2 
        = (a^2 + 2*a*b + b^2) + (a^2 - 2*a*b + b^2) := by ring
    _ = a^2 + 2*a*b + b^2 + a^2 - 2*a*b + b^2 := by ring
    _ = 2*a^2 + 2*b^2 := by ring
    _ = 2 * (a^2 + b^2) := by ring

-- ============================================================================
-- EXERCISE: calc 块练习
-- ============================================================================

-- 练习 1.1：使用 calc 证明（难度：⭐⭐）
/-
🎯 证明：a³ - b³ = (a-b)(a² + ab + b²)
💡 提示：从右边展开，使用 ring
-/

theorem exercise_1_1 (a b : ℝ) : a^3 - b^3 = (a - b) * (a^2 + a*b + b^2) := by
  ring  -- 练习 1.2：不等式链（难度：⭐⭐⭐）
/-
🎯 证明：若 0 < a < b，则 a² < b²
💡 提示：使用 nlinarith 或分步推导
-/

theorem exercise_1_2 (a b : ℝ) (ha : 0 < a) (h : a < b) : a^2 < b^2 := by
  nlinarith [h, mul_pos ha (sub_pos.mpr h)]
/-
🎯 证明黄金比例恒等式：φ⁵ = 5φ + 3
💡 提示：利用 φ² = φ + 1 反复降次
-/

theorem exercise_1_3 {φ : ℝ} (hφ : φ^2 = φ + 1) : φ^5 = 5*φ + 3 := by
  have h3 : φ^3 = 2*φ + 1 := by
    calc
      φ^3 = φ * φ^2 := by ring
      _ = φ * (φ + 1) := by rw [hφ]
      _ = φ^2 + φ := by ring
      _ = (φ + 1) + φ := by rw [hφ]
      _ = 2*φ + 1 := by ring
  have h4 : φ^4 = 3*φ + 2 := by
    calc
      φ^4 = φ * φ^3 := by ring
      _ = φ * (2*φ + 1) := by rw [h3]
      _ = 2*φ^2 + φ := by ring
      _ = 2*(φ + 1) + φ := by rw [hφ]
      _ = 3*φ + 2 := by ring
  calc
    φ^5 = φ * φ^4 := by ring
    _ = φ * (3*φ + 2) := by rw [h4]
    _ = 3*φ^2 + 2*φ := by ring
    _ = 3*(φ + 1) + 2*φ := by rw [hφ]
    _ = 5*φ + 3 := by ring
-- SECTION 2: have 辅助引理
-- ============================================================================

/-
================================================================================
CONCEPT: have - 引入辅助引理
================================================================================

复杂证明需要分解成多个小步骤。have 允许你：
1. 证明一个中间结论
2. 在后续证明中使用它

语法：
have name : statement := by
  proof

💡 最佳实践：
- 给辅助引理有意义的名字
- 每个 have 只证明一个小步骤
- 复杂证明可能有多个层次的 have

⚠️ 注意事项：
- have 引入的引理只在当前证明上下文中可用
- 不要过度使用，简单证明可以直接内联
================================================================================
-/

-- ============================================================================
-- EXAMPLE: 使用 have 组织复杂证明
-- ============================================================================

/-
证明：对于所有 n ≥ 1，1 + 2 + ... + n = n(n+1)/2

这个证明展示了如何使用 have 来组织归纳证明。
-/

theorem sum_formula (n : ℕ) : ∑ i ∈ Finset.Icc 1 n, (i : ℝ) = n * (n + 1) / 2 := by
  induction n with
  | zero =>
    have h_empty : Finset.Icc 1 0 = ∅ := by
      decide
    rw [h_empty]
    norm_num
  | succ n ih =>
    have h1 : ∑ i ∈ Finset.Icc 1 (n + 1), (i : ℝ) =
        (∑ i ∈ Finset.Icc 1 n, (i : ℝ)) + ((↑(n + 1)) : ℝ) := by
      rw [Finset.sum_Icc_succ_top (by norm_num)]
      <;> rfl
    rw [h1, ih]
    have hcast : ((↑(n + 1)) : ℝ) = ↑n + 1 := by simp
    rw [hcast]
    have h : (↑n : ℝ) * ((↑n : ℝ) + 1) / 2 + ((↑n : ℝ) + 1) =
        ((↑n : ℝ) + 1) * (((↑n : ℝ) + 1) + 1) / 2 := by
      field_simp
      ring
    simpa using h

-- ============================================================================
-- EXERCISE: have 练习
-- ============================================================================

-- 练习 2.1：使用 have 证明（难度：⭐⭐⭐）
/-
🎯 证明：若 a² + b² = 0（实数），则 a = 0 且 b = 0
💡 提示：
1. 先证明 a² ≥ 0 和 b² ≥ 0
2. 然后证明 a² = 0 和 b² = 0
3. 最后推出 a = 0 和 b = 0
-/

theorem exercise_2_1 (a b : ℝ) (h : a^2 + b^2 = 0) : a = 0 ∧ b = 0 := by
  have ha2 : a^2 ≥ 0 := sq_nonneg a
  have hb2 : b^2 ≥ 0 := sq_nonneg b
  have ha2_zero : a^2 = 0 := by linarith
  have hb2_zero : b^2 = 0 := by linarith
  exact ⟨pow_eq_zero ha2_zero, pow_eq_zero hb2_zero⟩
/-
🎯 证明柯西-施瓦茨不等式的一个特例：
(a² + b²)(c² + d²) ≥ (ac + bd)²
💡 提示：展开右边，证明差值非负
-/

theorem exercise_2_2 (a b c d : ℝ) : (a^2 + b^2) * (c^2 + d^2) ≥ (a*c + b*d)^2 := by
  have h : (a^2 + b^2) * (c^2 + d^2) - (a*c + b*d)^2 = (a*d - b*c)^2 := by ring
  have h2 : (a*d - b*c)^2 ≥ 0 := sq_nonneg (a*d - b*c)
  linarith
-- SECTION 3: 反证法
-- ============================================================================

/-
================================================================================
CONCEPT: by_contra - 反证法
================================================================================

反证法（归谬法）的基本思想：
要证明 P，假设 ¬P，导出矛盾。

语法：
by_contra h
-- 现在 h : ¬P 在上下文中
-- 证明 False

💡 什么时候用反证法？
- 直接证明困难时
- 要证明"不存在"某物时
- 命题包含否定（¬）时

⚠️ 常见错误：
- 忘记最后导出矛盾
- 假设错误（应该假设结论的否定）
================================================================================
-/

-- ============================================================================
-- EXAMPLE: 反证法示例
-- ============================================================================

/-
证明：√2 是无理数（简化版：证明不存在有理数等于 √2）
-/ 
example : ¬ ∃ q : ℚ, (q : ℝ) = Real.sqrt 2 := by
  rintro ⟨q, hq⟩
  have h1 : Irrational (Real.sqrt 2) := by
    apply irrational_sqrt_two
  have h2 : ¬ Irrational (Real.sqrt 2) := by
    rw [←hq]
    simp
  contradiction

-- ============================================================================
-- EXERCISE: 反证法练习
-- ============================================================================

-- 练习 3.1：简单反证法（难度：⭐⭐）
/-
🎯 证明：若 n² 是偶数，则 n 是偶数（n 为自然数）
💡 提示：反设 n 是奇数，推出 n² 是奇数，矛盾
-/

theorem exercise_3_1 (n : ℕ) (h : Even (n^2)) : Even n := by
  by_contra hcontra
  have hodd : Odd n := by
    have hcases : Odd n ∨ Even n := by exact?
    rcases hcases with (hodd | heven)
    · exact hodd
    · exfalso
      exact hcontra heven
  rcases hodd with ⟨k, hk⟩
  have h1 : n = 2 * k + 1 := by linarith
  have h2 : n ^ 2 = (2 * k + 1) ^ 2 := by rw [h1]
  have h3 : (2 * k + 1) ^ 2 = 4 * k ^ 2 + 4 * k + 1 := by ring
  have h4 : Odd (n ^ 2) := by
    rw [h2, h3]
    refine ⟨2 * k ^ 2 + 2 * k, ?_⟩
    ring_nf
  have h5 : Even (n ^ 2) := h
  have h6 : ∃ m, n ^ 2 = 2 * m := by
    rcases h5 with ⟨m, hm⟩
    refine ⟨m, ?_⟩
    linarith
  rcases h6 with ⟨m, hm⟩
  have h7 : n ^ 2 = 2 * m := by linarith
  omega
/-
🎯 证明：方程 x³ = x 在自然数中只有 x = 0 或 x = 1 的解
💡 提示：反设 x ≥ 2，证明 x³ > x
-/

theorem exercise_3_2 (x : ℕ) (h : x^3 = x) : x = 0 ∨ x = 1 := by
  by_cases hx : x ≤ 1
  · interval_cases x <;> simp
  · have h2 : x ≥ 2 := by omega
    have h3 : x^3 > x := by
      have h4 : x^2 > 1 := by nlinarith [h2]
      nlinarith [h2, h4]
    omega
-- SECTION 4: 归纳法进阶
-- ============================================================================

/-
================================================================================
CONCEPT: induction - 数学归纳法
================================================================================

归纳法原理：
1. 证明 P(0) 成立（基础步骤）
2. 假设 P(n) 成立，证明 P(n+1) 成立（归纳步骤）
3. 结论：∀n, P(n) 成立

语法：
induction n with
| zero => ...      -- 基础情况
| succ n ih => ... -- 归纳步骤，ih 是归纳假设

💡 变体：
- 强归纳法：induction' n using Nat.strongRecOn
- 结构归纳法：对归纳类型使用 induction

⚠️ 注意事项：
- 确保归纳假设确实适用于归纳步骤
- 有时需要推广命题才能归纳
================================================================================
-/

-- ============================================================================
-- EXAMPLE: 斐波那契数列性质
-- ============================================================================

/-
斐波那契数列：F(0) = 0, F(1) = 1, F(n+2) = F(n) + F(n+1)

证明：F(0) + F(1) + ... + F(n) = F(n+2) - 1
-/

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => fib n + fib (n + 1)

theorem fib_sum (n : ℕ) : ∑ i ∈ Finset.range (n + 1), fib i = fib (n + 2) - 1 := by
  induction n with
  | zero =>
    -- n = 0：左边 = F(0) = 0，右边 = F(2) - 1 = 1 - 1 = 0
    simp [fib]
  | succ n ih =>
    -- 归纳步骤
    rw [Finset.sum_range_succ, ih]
    simp [fib]
    omega

-- ============================================================================
-- EXERCISE: 归纳法练习
-- ============================================================================

-- 练习 4.1：幂的和（难度：⭐⭐⭐）
/-
🎯 证明：1 + 2 + 2² + ... + 2ⁿ = 2ⁿ⁺¹ - 1
💡 提示：使用归纳法，基础情况 n = 0
-/

theorem exercise_4_1 (n : ℕ) : ∑ i ∈ Finset.range (n + 1), (2 : ℕ)^i = 2^(n + 1) - 1 := by
  induction n with
  | zero =>
    simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    ring_nf
    omega
/-
🎯 证明：对于所有 n ≥ 1，n³ - n 能被 3 整除
💡 提示：
1. 基础情况 n = 1：1³ - 1 = 0 能被 3 整除
2. 归纳步骤：假设 3 | (n³ - n)，证明 3 | ((n+1)³ - (n+1))
3. 展开 (n+1)³ - (n+1) = n³ + 3n² + 3n + 1 - n - 1 = (n³ - n) + 3(n² + n)
-/

theorem exercise_4_2 (n : ℕ) (hn : n ≥ 1) : 3 ∣ (n^3 - n) := by
  have hinductive : ∀ m : ℕ, 3 ∣ m ^ 3 - m := by
    have h_nonneg : ∀ k : ℕ, k ^ 3 ≥ k := by
      intro k
      cases k with
      | zero => norm_num
      | succ k' =>
        have h1 : (k' + 1) ^ 3 ≥ k' + 1 := by
          cases k' with
          | zero => norm_num
          | succ k'' =>
            ring_nf
            <;> omega
        exact h1
    intro m
    induction m with
    | zero => norm_num
    | succ m ih =>
      have hmain_eq : (m + 1) ^ 3 - (m + 1) = (m ^ 3 - m) + 3 * (m ^ 2 + m) := by
        have h1 : m ^ 3 ≥ m := h_nonneg m
        have h2 : (m + 1) ^ 3 ≥ m + 1 := h_nonneg (m + 1)
        ring_nf
        <;> omega
      rw [hmain_eq]
      have h3 : 3 ∣ m ^ 3 - m := ih
      have h4 : 3 ∣ 3 * (m ^ 2 + m) := by
        use (m ^ 2 + m)
      exact Nat.dvd_add h3 h4
  exact hinductive n
-- SECTION 5: 自动化策略
-- ============================================================================

/-
================================================================================
CONCEPT: 自动化策略
================================================================================

Lean 提供了强大的自动化策略：

1. **simp** - 简化器
   - 使用 simp 引理库重写表达式
   - simp [h1, h2] 使用额外的引理
   - simp? 显示使用了哪些引理

2. **linarith** - 线性算术求解器
   - 解决线性不等式/等式
   - 自动使用上下文中的不等式

3. **nlinarith** - 非线性算术求解器
   - 处理多项式不等式
   - 支持平方非负等事实

4. **tauto** - 命题逻辑求解器
   - 解决重言式
   - 处理复杂的逻辑组合

5. **ring** / **ring_nf** - 环代数
   - 证明环中的等式
   - 归一化多项式

6. **field_simp** - 域代数
   - 处理分式表达式
   - 自动通分

💡 使用策略：
- 先用 ring/field_simp 归一化
- 然后用 simp 简化
- 最后用 linarith/nlinarith 求解不等式

⚠️ 注意事项：
- 自动化策略可能很慢，复杂证明要分解
- 有时需要手动提示（如提供辅助不等式）
================================================================================
-/

-- ============================================================================
-- EXAMPLE: 自动化策略组合
-- ============================================================================

/-
证明：若 0 < x < y 且 0 < a < b，则 ax < by

这个证明展示了多种策略的组合使用。
-/

theorem auto_example (x y a b : ℝ) 
    (h1 : 0 < x) (h2 : x < y) 
    (h3 : 0 < a) (h4 : a < b) : 
    a * x < b * y := by
  nlinarith [mul_pos h1 h3, mul_pos (sub_pos.mpr h2) (sub_pos.mpr h4)]

-- ============================================================================
-- EXERCISE: 自动化策略练习
-- ============================================================================

-- 练习 5.1：不等式链（难度：⭐⭐⭐）
/-
🎯 证明：对于正实数 a, b, c，有
(a+b+c)(1/a + 1/b + 1/c) ≥ 9
💡 提示：使用 nlinarith，可能需要展开
-/

theorem exercise_5_1 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b + c) * (1/a + 1/b + 1/c) ≥ 9 := by
  field_simp
  nlinarith [sq_nonneg (a*b - b*c), sq_nonneg (b*c - c*a), sq_nonneg (c*a - a*b),
             sq_nonneg (a - b), sq_nonneg (b - c), sq_nonneg (c - a),
             mul_pos ha hb, mul_pos hb hc, mul_pos ha hc]
/-
🎯 化简并证明：
((a+b)² - (a-b)²) / (4ab) = 1
💡 提示：使用 field_simp 和 ring
-/

theorem exercise_5_2 (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ((a + b)^2 - (a - b)^2) / (4 * a * b) = 1 := by
  have h1 : (a + b)^2 - (a - b)^2 = 4 * a * b := by ring
  rw [h1]
  field_simp [ha, hb]
-- CHALLENGE: 综合应用
-- ============================================================================

/-
挑战：证明 AM-GM 不等式（二元形式）

对于非负实数 a, b，有：
(a + b) / 2 ≥ √(ab)

要求：
1. 两边平方（确保非负）
2. 化简为等价形式
3. 证明 (a-b)² ≥ 0 蕴含所需不等式

提示：使用 have 组织证明，使用 nlinarith 处理不等式
-/

theorem challenge_AM_GM (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (a + b) / 2 ≥ Real.sqrt (a * b) := by
  have ha_nonneg : 0 ≤ a := ha
  have hb_nonneg : 0 ≤ b := hb
  have hprod_nonneg : 0 ≤ a * b := mul_nonneg ha_nonneg hb_nonneg
  have hsqrt_nonneg : 0 ≤ Real.sqrt (a * b) := Real.sqrt_nonneg (a * b)
  have hmean_nonneg : 0 ≤ (a + b) / 2 := by linarith
  have hsq2 : (Real.sqrt (a * b)) ^ 2 = a * b := Real.sq_sqrt hprod_nonneg
  have hsq_mean : ((a + b) / 2) ^ 2 = (a ^ 2 + 2 * (a * b) + b ^ 2) / 4 := by ring
  have hmain : ((a + b) / 2) ^ 2 ≥ (Real.sqrt (a * b)) ^ 2 := by
    rw [hsq2, hsq_mean]
    have h : (a ^ 2 + 2 * (a * b) + b ^ 2) / 4 ≥ a * b := by
      have hsq : (a - b) ^ 2 ≥ 0 := by exact sq_nonneg (a - b)
      linarith
    exact h
  have hfinal : (a + b) / 2 ≥ Real.sqrt (a * b) := by
    nlinarith [hsqrt_nonneg, hmean_nonneg, sq_nonneg ((a + b) / 2 - Real.sqrt (a * b))]
  exact hfinal
-- SOLUTIONS
-- ============================================================================

section Solutions

-- 练习 1.1 解答
theorem solution_1_1 (a b : ℝ) : a^3 - b^3 = (a - b) * (a^2 + a*b + b^2) := by
  calc
    a^3 - b^3 = (a - b) * (a^2 + a*b + b^2) := by ring

-- 练习 1.2 解答
theorem solution_1_2 (a b : ℝ) (ha : 0 < a) (h : a < b) : a^2 < b^2 := by
  nlinarith [h, mul_pos ha (sub_pos.mpr h)]

-- 练习 1.3 解答
theorem solution_1_3 {φ : ℝ} (hφ : φ^2 = φ + 1) : φ^5 = 5*φ + 3 := by
  have h3 : φ^3 = 2*φ + 1 := by
    calc
      φ^3 = φ * φ^2 := by ring
      _ = φ * (φ + 1) := by rw [hφ]
      _ = φ^2 + φ := by ring
      _ = (φ + 1) + φ := by rw [hφ]
      _ = 2*φ + 1 := by ring
  have h4 : φ^4 = 3*φ + 2 := by
    calc
      φ^4 = φ * φ^3 := by ring
      _ = φ * (2*φ + 1) := by rw [h3]
      _ = 2*φ^2 + φ := by ring
      _ = 2*(φ + 1) + φ := by rw [hφ]
      _ = 3*φ + 2 := by ring
  calc
    φ^5 = φ * φ^4 := by ring
    _ = φ * (3*φ + 2) := by rw [h4]
    _ = 3*φ^2 + 2*φ := by ring
    _ = 3*(φ + 1) + 2*φ := by rw [hφ]
    _ = 5*φ + 3 := by ring

-- 练习 2.1 解答
theorem solution_2_1 (a b : ℝ) (h : a^2 + b^2 = 0) : a = 0 ∧ b = 0 := by
  have ha2 : a^2 ≥ 0 := sq_nonneg a
  have hb2 : b^2 ≥ 0 := sq_nonneg b
  have ha2_zero : a^2 = 0 := by
    linarith [h, ha2, hb2]
  have hb2_zero : b^2 = 0 := by
    linarith [h, ha2, hb2]
  have ha_zero : a = 0 := pow_eq_zero ha2_zero
  have hb_zero : b = 0 := pow_eq_zero hb2_zero
  exact ⟨ha_zero, hb_zero⟩

-- 练习 2.2 解答
theorem solution_2_2 (a b c d : ℝ) : (a^2 + b^2) * (c^2 + d^2) ≥ (a*c + b*d)^2 := by
  have h : (a^2 + b^2) * (c^2 + d^2) - (a*c + b*d)^2 = (a*d - b*c)^2 := by
    ring
  have h2 : (a*d - b*c)^2 ≥ 0 := sq_nonneg (a*d - b*c)
  linarith [h, h2]

-- 练习 3.2 解答
theorem solution_3_2 (x : ℕ) (h : x^3 = x) : x = 0 ∨ x = 1 := by
  by_cases hx : x ≤ 1
  · -- x ≤ 1，所以 x = 0 或 x = 1
    interval_cases x <;> simp
  · -- x > 1，证明不可能
    have h2 : x ≥ 2 := by omega
    have h3 : x^3 > x := by
      have h4 : x^2 > 1 := by nlinarith [h2]
      nlinarith [h2, h4]
    linarith

-- 练习 4.1 解答
theorem solution_4_1 (n : ℕ) : ∑ i ∈ Finset.range (n + 1), (2 : ℕ)^i = 2^(n + 1) - 1 := by
  induction n with
  | zero =>
    simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    ring_nf
    omega

-- 练习 5.1 解答思路
theorem solution_5_1 (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a + b + c) * (1/a + 1/b + 1/c) ≥ 9 := by
  field_simp
  nlinarith [sq_nonneg (a*b - b*c), sq_nonneg (b*c - c*a), sq_nonneg (c*a - a*b),
            sq_nonneg (a - b), sq_nonneg (b - c), sq_nonneg (c - a),
            mul_pos ha hb, mul_pos hb hc, mul_pos ha hc]

-- 练习 5.2 解答
theorem solution_5_2 (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ((a + b)^2 - (a - b)^2) / (4 * a * b) = 1 := by
  have h1 : (a + b)^2 - (a - b)^2 = 4 * a * b := by
    ring
  rw [h1]
  field_simp [ha, hb]

end Solutions

end Sylva.Tutorial.ProvingTechniques
