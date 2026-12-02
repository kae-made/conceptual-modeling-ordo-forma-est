import OrdoFormaEst.Paper3.Basic

/-!
# Paper 3: Theorem 4.1 (Uniqueness of Boundary-Conditioned Transformation)
Formal verification of Theorem 4.1:
1. Universal property of the pullback `M_Src ×_{C_FORM} M_Aspect` (`pullback_universal`),
   establishing unique mediating morphisms for compatible pairs.
2. Complete boundary conditions (`IsCompleteBoundary`): every generator in `C_FORM`
   receives a unique target assignment (`∃! y`), inducing a unique Left Kan Extension
   realization `F_Targ*` (`left_kan_extension_unique`).
3. Bilateral schema preservation (Axiom 2.1): inconsistent or target-violating boundary
   assignments collapse to initial object `0` (`none`), while consistent complete boundary
   conditions uniquely determine `F_Targ* ∈ Valid(C_Targ)`.
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1（引き戻し / ファイバー積の普遍性）:
    共通形式基盤 `CForm` への射影 `π₁ : M₁ → CForm` と `π₂ : M₂ → CForm` の引き戻し
    `FormPullback π₁ π₂` に対し、`π₁ ∘ f₁ = π₂ ∘ f₂` を満たす任意の射対 `(f₁, f₂)` は
    一意の媒介射 `h : X → FormPullback π₁ π₂` を誘導する -/
theorem pullback_universal {X M₁ M₂ CForm : Type*}
    (π₁ : M₁ → CForm) (π₂ : M₂ → CForm)
    (f₁ : X → M₁) (f₂ : X → M₂)
    (hcomm : ∀ x : X, π₁ (f₁ x) = π₂ (f₂ x)) :
    ∃! h : X → FormPullback π₁ π₂,
      (∀ x : X, (h x).1.1 = f₁ x) ∧ (∀ x : X, (h x).1.2 = f₂ x) := by
  refine ⟨fun x => ⟨(f₁ x, f₂ x), hcomm x⟩, ⟨fun _ => rfl, fun _ => rfl⟩, ?_⟩
  intro h' ⟨h'₁, h'₂⟩
  funext x
  apply Subtype.ext
  ext
  · exact h'₁ x
  · exact h'₂ x

/-- ステップ 2–3: 完全な境界条件アスペクト（形式要素ごとに多重度 `1` の一意対応を規定する関係） -/
def IsCompleteBoundary {Gen TargElem : Type*} (R_asp : Gen → TargElem → Prop) : Prop :=
  ∀ g : Gen, ∃! t : TargElem, R_asp g t

/-- 左カン拡張の普遍性による一意割り当て写像の構成:
    完全な境界条件 `IsCompleteBoundary R_asp` のもとでは、各生成元 `g` に境界条件を
    充足するターゲット要素を割り当てる写像 `F* : Gen → TargElem` が一意に存在する -/
theorem left_kan_extension_unique {Gen TargElem : Type*}
    {R_asp : Gen → TargElem → Prop}
    (hcomp : IsCompleteBoundary R_asp) :
    ∃! F_star : Gen → TargElem, ∀ g : Gen, R_asp g (F_star g) := by
  classical
  let F₀ : Gen → TargElem := fun g => Classical.choose (hcomp g)
  have hF₀ : ∀ g : Gen, R_asp g (F₀ g) := fun g => (Classical.choose_spec (hcomp g)).1
  refine ⟨F₀, hF₀, ?_⟩
  intro F' hF'
  funext g
  exact (Classical.choose_spec (hcomp g)).2 (F' g) (hF' g)

/-- ステップ 4（公理 2.1：両側スキーマ保存則とコミット評価）:
    境界条件から一意構成された候補写像 `F₀` に対し、変換先スキーマ `C_Targ` の不変条件
    `IsValidTarg` を検証し、違反があれば始対象 `0`（`none`）へ崩壊する構造変換作用素 -/
noncomputable def boundaryTransform {Gen TargElem : Type*}
    (IsValidTarg : (Gen → TargElem) → Prop)
    (R_asp : Gen → TargElem → Prop) :
    Option { F : Gen → TargElem // IsValidTarg F } := by
  classical
  by_cases hcomp : IsCompleteBoundary R_asp
  · let F₀ : Gen → TargElem := fun g => Classical.choose (hcomp g)
    by_cases hvalid : IsValidTarg F₀
    · exact some ⟨F₀, hvalid⟩
    · exact none
  · exact none

/-- 定理 4.1（境界条件に基づく一意変換定理）:
    完全かつ変換先スキーマ公理と無矛盾な境界条件 `R_asp` が与えられたとき、
    `boundaryTransform` が構成する変換先状態 `F_Targ* ∈ Valid(C_Targ)` は一意に決定される -/
theorem boundary_conditioned_transformation_unique {Gen TargElem : Type*}
    (IsValidTarg : (Gen → TargElem) → Prop)
    (R_asp : Gen → TargElem → Prop)
    (hcomp : IsCompleteBoundary R_asp)
    (hsound : ∀ F : Gen → TargElem, (∀ g : Gen, R_asp g (F g)) → IsValidTarg F) :
    ∃! F_targ : { F : Gen → TargElem // IsValidTarg F },
      boundaryTransform IsValidTarg R_asp = some F_targ ∧
      (∀ g : Gen, R_asp g (F_targ.1 g)) := by
  classical
  obtain ⟨F₀, hF₀, hF₀_uniq⟩ := left_kan_extension_unique hcomp
  have hv₀ : IsValidTarg F₀ := hsound F₀ hF₀
  have hdef : boundaryTransform IsValidTarg R_asp = some ⟨F₀, hv₀⟩ := by
    have hchoose : (fun g => Classical.choose (hcomp g)) = F₀ :=
      hF₀_uniq (fun g => Classical.choose (hcomp g))
        (fun g => (Classical.choose_spec (hcomp g)).1)
    simp [boundaryTransform, hcomp, hchoose, hv₀]
  refine ⟨⟨F₀, hv₀⟩, ⟨hdef, hF₀⟩, ?_⟩
  intro F' ⟨_, hF'⟩
  apply Subtype.ext
  exact hF₀_uniq F'.1 hF'

/-- 系（公理 2.1 による不整合境界条件の始対象 `0` への崩壊）:
    境界条件が不完全・矛盾している場合（`¬ IsCompleteBoundary R_asp`）、
    変換は始対象 `0`（`none`）へと即座に崩壊する -/
theorem inconsistent_boundary_collapses_to_zero {Gen TargElem : Type*}
    (IsValidTarg : (Gen → TargElem) → Prop)
    (R_asp : Gen → TargElem → Prop)
    (hincomp : ¬ IsCompleteBoundary R_asp) :
    boundaryTransform IsValidTarg R_asp = none := by
  classical
  simp [boundaryTransform, hincomp]

end OrdoFormaEst.Paper3
