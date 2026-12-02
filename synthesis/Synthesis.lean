/-
  TOE-SYLVA · Synthesis 内核（合成不完备学说 SID 的类型化裁决层）
  v0.1 (2026-12-02)
  依赖仅 `import Std`（无 Mathlib）。本机 lean v4.36.0 编译通过、无 sorry。
  目标：把《Who,What,Where,When,Why》的最小单元与三本体类扶正为
        Lean 类型，使"可判定性 / 不自证 / 反抹除 / 反偷换"成为构造期门禁——
        写不出必然失败句、命名不出残差、无法向外部交接 → 实例根本构造不出。

  注意（诚实前提 / metaphor-tax）：本文件 NOT 声称证明了哥德尔定理；它在一个
  **可判定的操作模型**里把 SID 的结构机制固化为类型约束。凡把此模型外推到
  "物理本体不完备"，依 §1 假设纪律即为 Misplacement。
-/
import Std

namespace Toe.Sylva.Synthesis

/-! ## 0. 原文三件装置的类型化 -/

/-- 三个本体类：按谓词的跨域可迁移性（不是学科）。 -/
inductive OntClass where
  | metric      -- 跨域意义不变，仅单位换算
  | indicator   -- 部分存活，须附损失声明
  | normative   -- 一越界即失真：只许并置，禁止比较/加权/合并
  deriving Repr, DecidableEq

/-- 六失败模式：**仅作 Registry Format**，永不得当作穷尽分类学引用（SID 命题三）。 -/
inductive FailureMode where
  | degradation | erasure | temporalization | misplacement | substitution | pricing_as_devaluation
  deriving Repr, DecidableEq

/-- 七步流水线的判定归宿。 -/
inductive JudgmentState where
  | pass | passWithAddendum | suspended | reject | stopLoss
  deriving Repr, DecidableEq

/-! ## 1. 谓词、跨域断言与桥良构（对应原文 §1.3 / §1.4 / §4.3） -/

structure Predicate where
  name        : String
  home        : String
  /-- 该谓词在比较/桥接意义上**允许进入**的本体类集合（可判定画像）。 -/
  portableTo  : List OntClass
  deriving Repr

/-- 目标对象落在哪一本体类。 -/
structure CrossClaim where
  pred        : Predicate
  targetClass : OntClass

/-- 谓词只能在 `portableTo` 内被当作可比较的桥迁移（安全区先画）。 -/
def admissibleAsBridge (c : CrossClaim) : Bool :=
  c.pred.portableTo.contains c.targetClass

/-- 越界比较 → 桥不可采纳，这是**可判定的否证**（不是情绪、不是直觉）。 -/
theorem bridge_rejects_out_of_portability
    (p : Predicate) (oc : OntClass) (h : p.portableTo.contains oc = false) :
    admissibleAsBridge ⟨p, oc⟩ = false := h

/-- 桥的形态：并置(juxtapose) vs 比较(compare)。 -/
inductive BridgeKind where | juxtapose | compare
  deriving Repr, DecidableEq

/-- 原文铁律：对 Normative 目标，**比较**桥永不良构（只许并置）。
    于是"把规范层并入同一可计算标度的 master framework"在门禁处即被判 false。 -/
def bridgeWf (kind : BridgeKind) (target : OntClass) : Bool :=
  match kind, target with
  | .compare, .normative => false
  | _, _                 => true

/-- **SID 命题二（操作模型）**：任何声称把规范层也"比较/统一"的桥，必然不可良构。 -/
theorem no_compare_over_normative (t : OntClass) (h : t = OntClass.normative) :
    bridgeWf BridgeKind.compare t = false := by
  subst h; rfl

/-! ## 2. 最小单元 (P, D, o, m)：写不出必然失败句就无法构造（对应 §1.3 采纳判据） -/

/-- 一句"必然为假/坏"的句子：目标 + 触发的模式 + 该句。给不出 → 无法建 `Contradiction4`。 -/
structure FailingSentence where
  target    : String
  breakMode : FailureMode
  sentence  : String          -- 具体那句必然坏的话
  deriving Repr

/-- 跨域断言的可判定最小单元。**采纳的唯一门票是 `failing`**：
    该字段不是可选装饰，而是构造子必需的参数——类型层面 enforce"无必然句则删除"。 -/
structure Contradiction4 where
  pred         : Predicate
  home         : String
  target       : String
  mode         : FailureMode
  failing      : FailingSentence       -- 门票①：必然失败句
  outsideHome  : target ≠ home          -- 门票②：越界须实据（无默认，证不出即无法构造）

/-- 存在 Contradiction4 ⟹ 必然已存在一个 FailingSentence（采纳判据的形式面）。 -/
theorem unit_needs_failing_sentence :
    (∃ _ : Contradiction4, True) → (∃ _ : FailingSentence, True) := by
  rintro ⟨c, _⟩
  exact ⟨c.failing, trivial⟩

/-! ## 3. SID 命题一（操作模型）：合成系统不能自我认证（对应 §5 自我认证指标 / §9.1） -/

/-- 证书：一条统一桥产出的**不是**单条定理，而是"断言 + 命名残差 + 外部收讫人"。
    `residues` 非空是构造子强制字段：无法把系统判为"完备"，除非它拒绝命名残差。 -/
structure SuspicionCertificate where
  claim            : String
  residues         : List String       -- 命名出的不完备残差（该合成的"哥德尔句"位）
  authorId         : Nat
  handoffId        : Nat
  residueNonempty  : residues.length > 0

/-- 外部密封：收讫人必须≠作者（无确认收讫即非完成交接，§3.7）。 -/
def externallySealed (c : SuspicionCertificate) : Bool :=
  c.authorId != c.handoffId

/-- **SID 命题一**：作者自己封的证书永不被接受——没有跨域断言能自证裁决完备。 -/
theorem no_self_certification (c : SuspicionCertificate) (h : c.authorId = c.handoffId) :
    externallySealed c = false := by
  unfold externallySealed
  simp [h]

/-- 类型不空：一条合法证书是可构造的（残差非空 + 外部交接）。 -/
example : Nonempty SuspicionCertificate :=
  ⟨{ claim := "CHSH-bound-bridge"
     residues := ["continuous-limit-open", "matter-content-open"]
     authorId := 1, handoffId := 2
     residueNonempty := by decide }⟩

/-! ## 4. 反抹除（Erasure）：分布未知 ⟹ 禁由总量推个体（对应 §2.3.2 / §4.6） -/

structure Aggregate where
  value             : Float
  distributionKnown : Bool

/-- 分布未知时，任何"由聚合到个体"的推断都不被放行。 -/
def admitIndividualInference (a : Aggregate) : Bool := a.distributionKnown

theorem erased_blocks_inference (a : Aggregate) (h : a.distributionKnown = false) :
    admitIndividualInference a = false := by
  unfold admitIndividualInference; exact h

/-! ## 5. 反偷换（Substitution）：谓词消失且未被反驳 ⟹ 记为偷换（对应 §2.5.2） -/

/-- before 有 q、after 无 q、且 q 未进 refuted 名单 → 该 q 被"取消而非反驳"。 -/
def substituted (before after refuted : List String) (q : String) : Bool :=
  before.contains q && !after.contains q && !refuted.contains q

/-- 可判定：一旦 substituted 为真，q 必须被显式恢复为"未反驳却被取消"。 -/
example : substituted ["justice","coverage"] ["coverage"] [] "justice" = true := by decide

/-! ## 6. 正面样例：Metric 安全层的无损桥（呼应 TOE-SYLVA 的 CHSH 核心确为 Metric 桥） -/

/-- duration 类谓词：portableTo 含 metric → 跨 metric 域桥良构且可采纳。 -/
def durationPredicate : Predicate :=
  { name := "duration", home := "physics", portableTo := [OntClass.metric, OntClass.indicator] }

example : admissibleAsBridge ⟨durationPredicate, OntClass.metric⟩ = true := by
  unfold admissibleAsBridge durationPredicate; decide

example : bridgeWf BridgeKind.compare OntClass.metric = true := rfl

end Toe.Sylva.Synthesis

/-! ## 公理足迹：核心理由只依赖可计算判定，不引入 classical 之外的多余公理。 -/
#print axioms Toe.Sylva.Synthesis.bridge_rejects_out_of_portability
#print axioms Toe.Sylva.Synthesis.no_compare_over_normative
#print axioms Toe.Sylva.Synthesis.no_self_certification
#print axioms Toe.Sylva.Synthesis.erased_blocks_inference
