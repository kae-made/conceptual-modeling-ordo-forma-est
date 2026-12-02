import OrdoFormaEst.Paper1.Basic
import OrdoFormaEst.Paper2.Basic
import OrdoFormaEst.Paper2.Theorem4_2_DynamicInvariants

/-!
# Paper 3: Basic Definitions
Foundation definitions for structural transformations and bridges as meaning fields:
- Meta-schema `C_FORM` representations (`FormModel`)
- Pullback / fiber product over `C_FORM` (`FormPullback`)
- Boundary-conditioned aspects and bilateral schema preservation (Axiom 2.1).
-/

namespace OrdoFormaEst.Paper3

/-- 形式圏 `C_FORM` 上の標準メタ形式モデル（Paper 1 & 2 の全公理を充足する第一級の意味の場） -/
structure FormModel (RawState Event : Type*) where
  sys : Paper2.VerifiedTransitionSystem RawState Event

/-- 有効状態型 `Valid(C)` の省略記法 -/
abbrev FormModel.ValidState {RawState Event : Type*} (M : FormModel RawState Event) : Type _ :=
  { F : RawState // M.sys.IsValid F }

/-- 形式圏 `C_FORM` への射影を備えた二つのモデルの引き戻し（ファイバー積 `M₁ ×_{C_FORM} M₂`） -/
def FormPullback {M₁ M₂ CForm : Type*}
    (π₁ : M₁ → CForm) (π₂ : M₂ → CForm) : Type _ :=
  { p : M₁ × M₂ // π₁ p.1 = π₂ p.2 }

/-- 公理 2.1（両側スキーマ保存則）:
    境界条件アスペクトと変換先スキーマがともに無矛盾であるとき、
    健全な変換元形式表現は変換先の有効モデル状態へと写像される -/
structure SchemaPreservingTransform
    {SrcForm TargRaw TargEvent : Type*}
    (IsValidSrc : SrcForm → Prop)
    (Targ : FormModel TargRaw TargEvent) where
  transform : SrcForm → Option Targ.ValidState
  sound : ∀ φ : SrcForm, IsValidSrc φ → ∃ F_targ : Targ.ValidState, transform φ = some F_targ

end OrdoFormaEst.Paper3
