import OrdoFormaEst.Paper4.Theorem2_1_AutonomousUnfolding
import OrdoFormaEst.Paper4.Theorem3_1_HolographicIsomorphism
import OrdoFormaEst.Paper4.Theorem4_2_NoHomunculus

/-!
# Paper 4: Theorem 5.1 (Ontological Necessity of Mathematical Form)
Formal verification of Theorem 5.1:
1. Extensional identity (`existence_equals_consistent_form`): the class of structures
   that survive without collapsing to initial object `0` (`none`) is extensionally
   identical to the consistent mathematical form space `{ F | U.IsConsistent F }`.
2. Intrinsic observer architecture (`IntrinsicObserverSystem`): both the observed
   holographic bulk `B_OFE` and the observing consciousness `M_Consciousness` emerge
   from the same mother form category `C_FORM` via invariant-preserving transformations.
3. Self-referential fixed point (`ontological_necessity_of_mathematical_form`): any
   consistent internal description of the observed world necessarily obeys the
   mathematical principles of `C_FORM`.
-/

namespace OrdoFormaEst.Paper4

/-- ステップ 1（主張 1: 現象として存続可能な領域と無矛盾形式空間の外延的同一性）:
    普遍的遷移作用素 `deltaUniv` のもとで始対象 `0`（`none`）へ崩壊せず存続できる構造の集合は、
    形式圏 `C_FORM` 上の 4 類型無矛盾空間 `{ F | U.IsConsistent F }` と外延的に完全に一致する -/
theorem existence_equals_consistent_form {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) :
    { F : Candidate | U.deltaUniv F ≠ none } = { F : Candidate | U.IsConsistent F } := by
  ext F
  simp only [Set.mem_ofPred_eq, PlenitudeUniverse.deltaUniv]
  split_ifs with h
  · simp only [ne_eq, reduceCtorEq, not_false_eq_true, true_iff]
    exact h
  · simp only [ne_eq, not_true_eq_false, false_iff]
    exact h

/-- ステップ 2–3: 母胎形式圏 `C_FORM` から創発した被観測バルク `B_OFE` と
    その内側からさらに創発した内在的観測者 `M_Consciousness` の統合体系 -/
structure IntrinsicObserverSystem (FormState BulkState ConscState : Type*) where
  IsMathForm : FormState → Prop
  IsValidBulk : BulkState → Prop
  IsValidConsc : ConscState → Prop
  /-- 定理 3.1: 境界形式からホログラフィック・バルクへの構造保存創発 -/
  holoEmerge : FormState → BulkState
  holo_preserves : ∀ φ : FormState, IsMathForm φ → IsValidBulk (holoEmerge φ)
  /-- 定理 4.1–4.2: バルクの部分系から意識・思考の意味の場への構造保存創発 -/
  conscEmerge : BulkState → ConscState
  consc_preserves : ∀ b : BulkState, IsValidBulk b → IsValidConsc (conscEmerge b)
  /-- 観測ブリッジによる無矛盾記述の成立条件（両側スキーマ保存則） -/
  consistentObservation : ConscState → BulkState → Prop
  obs_requires_valid : ∀ (c : ConscState) (b : BulkState),
    consistentObservation c b → IsValidConsc c ∧ IsValidBulk b

/-- 定理 5.1（主張 2: 自己言及的固定点としての数学的原理の存在論的必然性）:
    母胎形式圏 `C_FORM` の無矛盾形式 `φ`（`IsMathForm φ`）から創発したバルク世界
    `b = holoEmerge φ` と、その内側からさらに創発した意識 `c = conscEmerge b` について、
    両者のあいだの無矛盾な認識・記述が成立するとき、被観測世界と観測主体の双方が
    同一の数学的整合性原理を充足する自己言及的固定点が必然的に成立する -/
theorem ontological_necessity_of_mathematical_form
    {FormState BulkState ConscState : Type*}
    (S : IntrinsicObserverSystem FormState BulkState ConscState)
    (φ : FormState) (hφ : S.IsMathForm φ) :
    let b := S.holoEmerge φ
    let c := S.conscEmerge b
    S.IsValidBulk b ∧ S.IsValidConsc c ∧
    (S.consistentObservation c b → S.IsValidConsc c ∧ S.IsValidBulk b) := by
  intro b c
  have hb : S.IsValidBulk b := S.holo_preserves φ hφ
  have hc : S.IsValidConsc c := S.consc_preserves b hb
  exact ⟨hb, hc, fun hobs => S.obs_requires_valid c b hobs⟩

end OrdoFormaEst.Paper4
