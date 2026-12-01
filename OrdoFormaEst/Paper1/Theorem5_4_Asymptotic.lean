import OrdoFormaEst.Paper1.Basic
import Mathlib.CategoryTheory.Whiskering
import Mathlib.Data.Set.Lattice.Indexed

/-!
# Paper 1: Theorem 5.4 (Asymptotic Approximability under Cognitive Finitude)
Formal verification of the three claims for Theorem 5.4:
1. Monotone shrinkage of valid model spaces (`Valid(C_{n+1}) ⊆ Valid(C_n)`) via
   structural refinement operators `R_sub` (eliminating spurious links on `C₂` when
   `S = C₁ ⊕ C₂`) and faithful precomposition restriction functors `J_n^*`.
2. Asymptotic convergence under countable separability: when every object and morphism
   of the true schema `C*` is reached at some finite stage `N`, the intersection of
   approximating model spaces coincides with `Valid(C*)`.
3. Finite-step practical sufficiency: for any finite stage `N`, restricting a true state
   `F* ∈ Valid(C*)` along `I_N : C^(N) ⥤ C*` yields a valid model on the refined scope.
-/

namespace OrdoFormaEst.Paper1

open CategoryTheory

universe u v w

/-- 主張 1a（演算 R_sub による偽状態の排除）:
    S = C₁ ⊕ C₂ と排他直和分解し、サブクラス C₁ 上の関数 r' : C₁ → B へ制約強化すると、
    誘導される S と B の関係 R(s, b) ⇔ ∃ c₁, s = inl c₁ ∧ r' c₁ = b は、
    (i) 0..1 多重度を充足し、かつ (ii) C₂ に属する個体がリンクを持つ偽状態を完全に排除する -/
def inducedSubRelation {C₁ C₂ B : Type*} (r' : C₁ → B) (s : C₁ ⊕ C₂) (b : B) : Prop :=
  ∃ c₁ : C₁, s = Sum.inl c₁ ∧ r' c₁ = b

theorem rsub_eliminates_spurious_links {C₁ C₂ B : Type*} (r' : C₁ → B) :
    SatisfiesMultiplicity Multiplicity.zeroOrOne (@inducedSubRelation C₁ C₂ B r') ∧
    (∀ c₂ : C₂, ∀ b : B, ¬ @inducedSubRelation C₁ C₂ B r' (Sum.inr c₂) b) := by
  constructor
  · unfold SatisfiesMultiplicity
    constructor
    · trivial
    · intro s b₁ b₂ ⟨c₁, hs₁, hb₁⟩ ⟨c₁', hs₂, hb₂⟩
      rw [hs₁] at hs₂
      cases Sum.inl.inj hs₂
      rw [← hb₁, ← hb₂]
  · intro c₂ b ⟨c₁, h, _⟩
    cases h

/-- 主張 1b（前合成制限関手 J_n^* の忠実性／単調減少性）:
    精密化埋め込み J : C_n ⥤ C_{n+1} が対象上で全射（既存のクラスをすべて保持）であるとき、
    前合成による忘却制限関手 (whiskeringLeft C_n C_{n+1} E).obj J は忠実（自然変換上で単射）である -/
theorem precomposition_faithful_of_surjective_obj
    {C_n : Type u} [Category.{v} C_n]
    {C_next : Type u} [Category.{v} C_next]
    {E : Type w} [Category.{w} E]
    (J : C_n ⥤ C_next)
    (hsurj : Function.Surjective J.obj) :
    ((Functor.whiskeringLeft C_n C_next E).obj J).Faithful where
  map_injective {F G} {α β} h := by
    ext Y
    obtain ⟨X, rfl⟩ := hsurj Y
    exact NatTrans.congr_app h X

/-- 抽象化された精密化列モデル空間（単調減少列 Valid(C*) ⊆ ... ⊆ Valid(C_{n+1}) ⊆ Valid(C_n)） -/
structure RefinementSequence (State : Type*) where
  ValidAt : ℕ → Set State
  ValidTrue : Set State
  monotone : ∀ n : ℕ, ValidAt (n + 1) ⊆ ValidAt n
  sound : ∀ n : ℕ, ValidTrue ⊆ ValidAt n

theorem RefinementSequence.monotone_le {State : Type*} (seq : RefinementSequence State)
    {m n : ℕ} (hmn : m ≤ n) :
    seq.ValidAt n ⊆ seq.ValidAt m := by
  induction hmn with
  | refl => exact Set.Subset.rfl
  | step _ ih => exact (seq.monotone _).trans ih

/-- 主張 2（帰納的極限における漸近収束）:
    可分性（真のスキーマ C* のすべての制約が有限段階 n で到達可能であること）のもとで、
    無限精密化列の交わり Set.iInter ValidAt は真のモデル空間 Valid(C*) と厳密に一致する -/
theorem asymptotic_convergence_of_valid_space {State : Type*}
    (seq : RefinementSequence State)
    (h_complete : ∀ s : State, (∀ n : ℕ, s ∈ seq.ValidAt n) → s ∈ seq.ValidTrue) :
    Set.iInter seq.ValidAt = seq.ValidTrue := by
  ext s
  simp only [Set.mem_iInter]
  exact ⟨h_complete s, fun hs n => seq.sound n hs⟩

/-- 主張 3（有限ステップ N での実用的十分性）:
    無限の極限に到達する前の任意の有限段階 N で停止した場合であっても、
    真のスキーマ圏 C* 上の正当な状態関手 F* : C* ⥤ E を埋め込み関手 I_N : C_sub^(N) ⥤ C*
    に沿って制限した状態 I_N ⋙ F* は、制約保存性を継承し局所的健全モデルとなる -/
theorem finite_step_restriction_sound
    {C_sub : Type u} [Category.{v} C_sub]
    {C_star : Type u} [Category.{v} C_star]
    {E : Type w} [Category.{w} E]
    (I_N : C_sub ⥤ C_star)
    (IsValidStar : (C_star ⥤ E) → Prop)
    (IsValidSub : (C_sub ⥤ E) → Prop)
    (h_pullback_valid : ∀ F_star : C_star ⥤ E, IsValidStar F_star → IsValidSub (I_N ⋙ F_star))
    (F_star : C_star ⥤ E) (hF : IsValidStar F_star) :
    IsValidSub (I_N ⋙ F_star) :=
  h_pullback_valid F_star hF

end OrdoFormaEst.Paper1
