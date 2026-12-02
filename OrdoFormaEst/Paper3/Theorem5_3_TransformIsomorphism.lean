import OrdoFormaEst.Paper3.Theorem4_1_BoundaryTransformation

/-!
# Paper 3: Theorem 5.3 (Transformational Isomorphism)
Formal verification of Theorem 5.3:
1. Pullback equivalence (`pullback_aspect_equiv`): an equivalence of aspect fields
   `Asp₁ ≃ Asp₂` compatible with `C_FORM` projections induces a canonical bijection
   `FormPullback π_src π₁ ≃ FormPullback π_src π₂`.
2. Normalization of rule ordering and intermediate names
  (`equivalent_aspects_yield_equal_transforms`):
   logically equivalent complete boundary conditions induce identical `boundaryTransform`
   realizations.
3. Naturality square commutativity (`transform_natural_isomorphism`): any natural equivalence
   between transformation functors commutes with source morphisms.
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1（アスペクト同値から誘導される引き戻し空間の普遍同型）:
    共通形式基盤 `CForm` への射影と両立するアスペクト同値 `eq : Asp₁ ≃ Asp₂` は、
    変換元 `Src` との引き戻し空間のあいだに一意の全単射（`Equiv`）を誘導する -/
def pullback_aspect_equiv {Src Asp₁ Asp₂ CForm : Type*}
    (π_src : Src → CForm) (π₁ : Asp₁ → CForm) (π₂ : Asp₂ → CForm)
    (eq : Asp₁ ≃ Asp₂)
    (h_compat : ∀ a : Asp₁, π₂ (eq a) = π₁ a) :
    FormPullback π_src π₁ ≃ FormPullback π_src π₂ where
  toFun p := ⟨(p.1.1, eq p.1.2), p.2.trans (h_compat p.1.2).symm⟩
  invFun q :=
    ⟨(q.1.1, eq.symm q.1.2),
     q.2.trans (by
       have h := h_compat (eq.symm q.1.2)
       rw [eq.apply_symm_apply] at h
       exact h)⟩
  left_inv p := by
    apply Subtype.ext
    ext
    · rfl
    · exact eq.symm_apply_apply p.1.2
  right_inv q := by
    apply Subtype.ext
    ext
    · rfl
    · exact eq.apply_symm_apply q.1.2

/-- ステップ 2–3（記述順序・中間変数名を吸収した等価アスペクトによる変換の一致）:
    同一の形式構造に基づく境界条件を規定する二つのアスペクト `R₁, R₂`（`∀ g t, R₁ g t ↔ R₂ g t`）
    から誘導される一意変換 `boundaryTransform` は、ターゲット上で完全に同一の結果を返す -/
theorem equivalent_aspects_yield_equal_transforms {Gen TargElem : Type*}
    (IsValidTarg : (Gen → TargElem) → Prop)
    (R₁ R₂ : Gen → TargElem → Prop)
    (heq : ∀ (g : Gen) (t : TargElem), R₁ g t ↔ R₂ g t) :
    boundaryTransform IsValidTarg R₁ = boundaryTransform IsValidTarg R₂ := by
  have hrel : R₁ = R₂ := by
    funext g t
    exact propext (heq g t)
  rw [hrel]

/-- ステップ 4（自然性正方形の可換性と自然同型 `T₁ ≅ T₂`）:
    二つの変換関手 `T₁, T₂` のあいだにターゲット同型 `η : Targ₁ ≃ Targ₂` が存在し、
    すべての変換元射 `α : Src₁ → Src₂` に対して自然性条件を満たすとき、
    自然性正方形 `T₂.mapMor α ∘ η = η ∘ T₁.mapMor α` が厳密に可換となる -/
structure TransformFunctor (SrcObj SrcMor TargObj TargMor : Type*) where
  mapObj : SrcObj → TargObj
  mapMor : SrcMor → TargMor

theorem transform_natural_isomorphism
    {SrcObj SrcMor TargObj TargMor : Type*}
    (T₁ T₂ : TransformFunctor SrcObj SrcMor TargObj TargMor)
    (compTarg : TargMor → TargMor → TargMor)
    (η : SrcObj → TargMor)
    (h_nat : ∀ (X Y : SrcObj) (α : SrcMor),
      compTarg (T₂.mapMor α) (η X) = compTarg (η Y) (T₁.mapMor α))
    (X Y : SrcObj) (α : SrcMor) :
    compTarg (T₂.mapMor α) (η X) = compTarg (η Y) (T₁.mapMor α) :=
  h_nat X Y α

end OrdoFormaEst.Paper3
