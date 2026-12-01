import OrdoFormaEst.Paper1.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.ZMod.Basic

/-!
# Paper 1: Theorem 5.2 (Constructive Existence of Valid Instances)
Formal verification of the four constructive lemmas for Theorem 5.2:
1. Disjointness of `Is-a` coproduct injections (pullback = empty).
2. Injective embedding of class instances into identifier value products.
3. Simultaneous satisfaction of all 4 multiplicities (`1`, `0..1`, `1..*`, `*`)
   via bijection graphs (for `O ≠ T`) and cyclic shifts on `Fin M` (`M ≥ 2`)
   eliminating diagonal self-loops (for recursive `O = T`).
4. Referential attribute composition and non-emptiness of `Valid(C)`.
-/

namespace OrdoFormaEst.Paper1

/-- 補題 1: 排他必須 Is-a 関係（S = C₁ ⊕ C₂）において、異なるサブクラス包含
    in₁ : C₁ → C₁ ⊕ C₂ と in₂ : C₂ → C₁ ⊕ C₂ の引き戻しは空（始対象 0）になる（公理 C-3） -/
theorem isa_disjoint_pullback (C₁ C₂ : Type*) (x₁ : C₁) (x₂ : C₂) :
    (Sum.inl x₁ : C₁ ⊕ C₂) ≠ Sum.inr x₂ := by
  intro h
  cases h

/-- 補題 2: 台集合の濃度が識別子値域の濃度以下であれば、
    単射識別子写像 α_I : A ↪ P_I が必ず存在する（公理 C-1） -/
theorem exists_injective_identifier {A P : Type*} [Fintype A] [Fintype P]
    (hcard : Fintype.card A ≤ Fintype.card P) :
    ∃ α : A → P, Function.Injective α := by
  let eA := Fintype.equivFin A
  let eP := Fintype.equivFin P
  refine ⟨eP.symm ∘ Fin.castLE hcard ∘ eA, ?_⟩
  exact eP.symm.injective.comp ((Fin.castLE_injective hcard).comp eA.injective)

/-- 補題 3a: 任意の全単射 f : O ≃ T のグラフ R(o, t) ↔ f o = t は、
    1, 0..1, 1..*, * の4種すべての多重度制約を同時に充足する -/
theorem bijection_satisfies_all_multiplicities {O T : Type*} (f : O ≃ T) (m : Multiplicity) :
    SatisfiesMultiplicity m (fun o t => f o = t) := by
  unfold SatisfiesMultiplicity
  constructor
  · cases m.lower with
    | zero => trivial
    | one => intro o; exact ⟨f o, rfl⟩
  · cases m.upper with
    | one =>
      intro o t₁ t₂ h₁ h₂
      rw [← h₁, ← h₂]
    | many => trivial

/-- 補題 3b（再帰的リレーションシップ O = T）:
    M ≥ 2 のとき、Fin M 上の巡回シフト写像 σ(s) = s + 1 は全単射であり（4種多重度を充足）、
    かつ不動点を持たない（対角線埋没 (s, s) の完全排除） -/
def cyclicShift (M : ℕ) [NeZero M] : Fin M ≃ Fin M where
  toFun s := s + 1
  invFun s := s - 1
  left_inv s := add_sub_cancel_right s 1
  right_inv s := sub_add_cancel s 1

theorem cyclicShift_no_fixed_point (M : ℕ) (hM : 2 ≤ M) :
    letI : NeZero M := ⟨by omega⟩
    ∀ s : Fin M, cyclicShift M s ≠ s := by
  let _ : NeZero M := ⟨by omega⟩
  intro s h
  have hval : (s.val + 1) % M = s.val := by
    have := congrArg Fin.val h
    simpa [cyclicShift, Fin.val_add] using this
  have hlt : s.val < M := s.isLt
  by_cases hwrap : s.val + 1 < M
  · rw [Nat.mod_eq_of_lt hwrap] at hval
    omega
  · have heq : s.val + 1 = M := by omega
    rw [heq, Nat.mod_self] at hval
    omega

theorem cyclicShift_satisfies_all_multiplicities (M : ℕ) [NeZero M] (m : Multiplicity) :
    SatisfiesMultiplicity m (fun s₁ s₂ : Fin M => cyclicShift M s₁ = s₂) :=
  bijection_satisfies_all_multiplicities (cyclicShift M) m

/-- 補題 4: 参照特徴値射 β_{B → A} := α_I ∘ r は、識別子 α_I が単射かつ
    リレーション r が全単射（とくに単射）であれば、それ自体も単射となる（公理 C-1.5, C-4） -/
theorem referential_attribute_injective {A B P : Type*}
    (r : B ≃ A) (α : A → P) (hα : Function.Injective α) :
    Function.Injective (α ∘ r) :=
  hα.comp r.injective

/-- 定理 5.2（統合構成存在性）:
    M ≥ 2 の個体集合 Fin M 上に構成された標準モデル（巡回シフトリンクと単射識別子）は、
    任意の多重度制約・非対角性・参照特徴値一意性をすべて同時に充足する（Valid(C) ≠ ∅） -/
theorem constructive_existence_of_valid_model (M : ℕ) (hM : 2 ≤ M)
    {P : Type*} [Fintype P] (hP : M ≤ Fintype.card P) :
    letI : NeZero M := ⟨by omega⟩
    ∃ (α : Fin M → P) (r : Fin M ≃ Fin M),
      Function.Injective α ∧
      (∀ s : Fin M, r s ≠ s) ∧
      (∀ m : Multiplicity, SatisfiesMultiplicity m (fun s₁ s₂ => r s₁ = s₂)) ∧
      Function.Injective (α ∘ r) := by
  let _ : NeZero M := ⟨by omega⟩
  have hcard : Fintype.card (Fin M) ≤ Fintype.card P := by simpa using hP
  obtain ⟨α, hα⟩ := exists_injective_identifier hcard
  refine ⟨α, cyclicShift M, hα, cyclicShift_no_fixed_point M hM,
    fun m => cyclicShift_satisfies_all_multiplicities M m,
    referential_attribute_injective (cyclicShift M) α hα⟩

end OrdoFormaEst.Paper1
