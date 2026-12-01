import OrdoFormaEst.Paper1.Basic
import Mathlib.CategoryTheory.Equivalence
import Mathlib.CategoryTheory.Functor.FullyFaithful
import Mathlib.CategoryTheory.Opposites

/-!
# Paper 1: Theorem 5.3 (Schema Isomorphism / Categorical Equivalence)
Formal verification of the Lawvere–Gabriel–Ulmer reconstruction core for Theorem 5.3:
1. Given an equivalence between valid model categories `Valid(C₁) ≌ Valid(C₂)` and
   fully faithful contravariant evaluation embeddings `Υᵢ : Cᵢᵒᵖ ⥤ Eᵢ` whose images
   are closed under precomposition with the model equivalence, we construct an explicit
   categorical equivalence `C₁ ≌ C₂`.
2. Normalization of alternative representations: referential attribute pullback
   `β = α ∘ r` uniquely recovers the relation morphism `r` when identifier `α` is monic.
-/

namespace OrdoFormaEst.Paper1

open CategoryTheory

universe u₁ u₂ v₁ v₂ w₁ w₂

/-- Lawvere–Gabriel–Ulmer 評価埋め込みデータ:
    スキーマ圏 `C` が反変評価関手 `Υ : Cᵒᵖ ⥤ E` によって忠実充満に埋め込まれている構造 -/
structure EvaluationEmbedding (C : Type u₁) [Category.{v₁} C] (E : Type w₁) [Category.{w₁} E] where
  embed : Cᵒᵖ ⥤ E
  ff : embed.FullyFaithful

/-- 定理 5.3（ステップ1–3: 評価関手埋め込みの同値から誘導されるスキーマ圏の圏同値 C₁ ≌ C₂）:
    評価関手圏のあいだの圏同値 `M : E₁ ≌ E₂` が `Υ₁` と `Υ₂` の像を互いに移し合うとき、
    元のスキーマ圏同士の圏同値 `C₁ ≌ C₂` が忠実充満性により一意に構成される -/
noncomputable def schema_equivalence_from_evaluation
    {C₁ : Type u₁} [Category.{v₁} C₁] {E₁ : Type w₁} [Category.{w₁} E₁]
    {C₂ : Type u₂} [Category.{v₂} C₂] {E₂ : Type w₂} [Category.{w₂} E₂]
    (Υ₁ : EvaluationEmbedding C₁ E₁)
    (Υ₂ : EvaluationEmbedding C₂ E₂)
    (M : E₁ ≌ E₂)
    (hF : ∀ X : C₁, ∃ Y : C₂,
      Nonempty (Υ₂.embed.obj (Opposite.op Y) ≅ M.functor.obj (Υ₁.embed.obj (Opposite.op X))))
    (hG : ∀ Y : C₂, ∃ X : C₁,
      Nonempty (Υ₁.embed.obj (Opposite.op X) ≅ M.inverse.obj (Υ₂.embed.obj (Opposite.op Y)))) :
    C₁ ≌ C₂ := by
  classical
  -- Step 1: 対象対応 F_obj : C₁ → C₂ と自然同型 Ev_{F(X)}^{(2)} ≅ Ev_X^{(1)} ∘ Ψ
  let F_obj : C₁ → C₂ := fun X => Classical.choose (hF X)
  let F_iso : ∀ X : C₁,
      Υ₂.embed.obj (Opposite.op (F_obj X)) ≅ M.functor.obj (Υ₁.embed.obj (Opposite.op X)) :=
    fun X => Classical.choice (Classical.choose_spec (hF X))
  -- Step 2: Υ₂ の忠実充満性を用いた反変関手 F_op : C₁ᵒᵖ ⥤ C₂ᵒᵖ の構成
  let F_op : C₁ᵒᵖ ⥤ C₂ᵒᵖ := {
    obj := fun X => Opposite.op (F_obj X.unop)
    map := fun f =>
      Υ₂.ff.preimage ((F_iso _).hom ≫ M.functor.map (Υ₁.embed.map f) ≫ (F_iso _).inv)
    map_id := fun X => by
      apply Υ₂.ff.map_injective
      simp
    map_comp := fun f g => by
      apply Υ₂.ff.map_injective
      simp
  }
  -- Step 3: 対称に G_op : C₂ᵒᵖ ⥤ C₁ᵒᵖ を構成し、単位・余単位自然同型から圏同値 C₁ ≌ C₂ を得る
  let G_obj : C₂ → C₁ := fun Y => Classical.choose (hG Y)
  let G_iso : ∀ Y : C₂,
      Υ₁.embed.obj (Opposite.op (G_obj Y)) ≅ M.inverse.obj (Υ₂.embed.obj (Opposite.op Y)) :=
    fun Y => Classical.choice (Classical.choose_spec (hG Y))
  let G_op : C₂ᵒᵖ ⥤ C₁ᵒᵖ := {
    obj := fun Y => Opposite.op (G_obj Y.unop)
    map := fun f =>
      Υ₁.ff.preimage ((G_iso _).hom ≫ M.inverse.map (Υ₂.embed.map f) ≫ (G_iso _).inv)
    map_id := fun X => by
      apply Υ₁.ff.map_injective
      simp
    map_comp := fun f g => by
      apply Υ₁.ff.map_injective
      simp
  }
  let unitIso : 𝟭 C₁ᵒᵖ ≅ F_op ⋙ G_op := NatIso.ofComponents
    (fun X => Υ₁.ff.preimageIso
      ((M.unitIso.app (Υ₁.embed.obj (Opposite.op X.unop))).trans
        ((M.inverse.mapIso (F_iso X.unop).symm).trans (G_iso (F_obj X.unop)).symm)))
    (fun {X Y} f => by
      apply Υ₁.ff.map_injective
      simp [F_op, G_op, Υ₁.ff.map_preimage, Υ₂.ff.map_preimage])
  let counitIso : G_op ⋙ F_op ≅ 𝟭 C₂ᵒᵖ := NatIso.ofComponents
    (fun Y => Υ₂.ff.preimageIso
      ((F_iso (G_obj Y.unop)).trans
        ((M.functor.mapIso (G_iso Y.unop)).trans
          (M.counitIso.app (Υ₂.embed.obj (Opposite.op Y.unop))))))
    (fun {X Y} f => by
      apply Υ₂.ff.map_injective
      simp [F_op, G_op, Υ₁.ff.map_preimage, Υ₂.ff.map_preimage])
  exact (CategoryTheory.Equivalence.mk F_op G_op unitIso counitIso).unop

/-- 定理 5.3（ステップ2の補題：表現形式の正規化）:
    直接リレーション射 r : B → A と参照特徴値射 β : B → P が可換図式 β = α ∘ r（α は単射識別子）
    を満たすとき、異なる表現形式 r₁, r₂ が同じ参照特徴値等式を誘導するならば r₁ = r₂（一意性） -/
theorem referential_representation_unique {A B P : Type*}
    (α : A → P) (hα : Function.Injective α)
    (r₁ r₂ : B → A) (hcomm : α ∘ r₁ = α ∘ r₂) :
    r₁ = r₂ := by
  funext b
  apply hα
  exact congrFun hcomm b

end OrdoFormaEst.Paper1
