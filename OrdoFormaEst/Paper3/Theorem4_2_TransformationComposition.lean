import OrdoFormaEst.Paper3.Theorem4_1_BoundaryTransformation

/-!
# Paper 3: Theorem 4.2 (Composition Law of Transformations & Invariant Preservation)
Formal verification of Theorem 4.2:
1. Pullback Pasting Lemma (`pullback_pasting_equiv`): establishing a canonical bijection
   `(M₀ ×_{C} M_Asp₁) ×_{C} M_Asp₂ ≃ M₀ ×_{C} (M_Asp₁ ×_{C} M_Asp₂)`.
2. Bowtie composition of complete boundary relations (`bowtieRelation_complete`) and
   uniqueness equality between sequential composition `T₂ ∘ T₁` and direct transformation
   under `M_Asp₁ ⋈ M_Asp₂` (`composed_transform_eq_bowtie`).
3. Inductive preservation of invariants and causal step commutativity across multi-stage
   transformations (`composed_transform_preserves_dynamics`).
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1（引き戻しの貼り合わせ補題：Pullback Pasting Lemma）:
    2段階の引き戻し `(M₀ ×_{C} A₁) ×_{C} A₂` と、複合アスペクト `A₁ ×_{C} A₂` との引き戻し
    `M₀ ×_{C} (A₁ ×_{C} A₂)` は、自然な結合律全単射（`Equiv`）によって同型である -/
def pullback_pasting_equiv {M₀ A₁ A₂ C₁ C₂ : Type*}
    (π₀ : M₀ → C₁) (π₁_src : A₁ → C₁)
    (π₁_targ : A₁ → C₂) (π₂_src : A₂ → C₂) :
    FormPullback (fun p : FormPullback π₀ π₁_src => π₁_targ p.1.2) π₂_src ≃
    FormPullback π₀ (fun q : FormPullback π₁_targ π₂_src => π₁_src q.1.1) where
  toFun x :=
    ⟨(x.1.1.1.1, ⟨(x.1.1.1.2, x.1.2), x.2⟩), x.1.1.2⟩
  invFun y :=
    ⟨(⟨(y.1.1, y.1.2.1.1), y.2⟩, y.1.2.1.2), y.1.2.2⟩
  left_inv x := by
    cases x
    rfl
  right_inv y := by
    cases y
    rfl

/-- ステップ 2a: 2つの境界条件アスペクトの関係合成（複合アスペクト `R_asp₁ ⋈ R_asp₂`） -/
def bowtieRelation {Gen₀ Gen₁ Gen₂ : Type*}
    (R₁ : Gen₀ → Gen₁ → Prop) (R₂ : Gen₁ → Gen₂ → Prop)
    (g₀ : Gen₀) (g₂ : Gen₂) : Prop :=
  ∃ g₁ : Gen₁, R₁ g₀ g₁ ∧ R₂ g₁ g₂

/-- 完全な境界条件アスペクトの複合 `R₁ ⋈ R₂` もまた完全な境界条件（多重度 1）である -/
theorem bowtieRelation_complete {Gen₀ Gen₁ Gen₂ : Type*}
    {R₁ : Gen₀ → Gen₁ → Prop} {R₂ : Gen₁ → Gen₂ → Prop}
    (hc₁ : IsCompleteBoundary R₁) (hc₂ : IsCompleteBoundary R₂) :
    IsCompleteBoundary (bowtieRelation R₁ R₂) := by
  intro g₀
  obtain ⟨g₁, hR₁, hg₁_uniq⟩ := hc₁ g₀
  obtain ⟨g₂, hR₂, hg₂_uniq⟩ := hc₂ g₁
  refine ⟨g₂, ⟨g₁, hR₁, hR₂⟩, ?_⟩
  intro g₂' ⟨g₁', hR₁', hR₂'⟩
  have heq₁ : g₁' = g₁ := hg₁_uniq g₁' hR₁'
  subst heq₁
  exact hg₂_uniq g₂' hR₂'

/-- 定理 4.2（ステップ 2b: 逐次合成 `T₂ ∘ T₁` と複合アスペクト `R₁ ⋈ R₂` による直接変換の一致）:
    `T₁` が `R₁` を満たし、`T₂` が `R₂` を満たすならば、合成変換 `T₂ ∘ T₁` は
    複合アスペクト `R₁ ⋈ R₂` が誘導する一意変換 `T_{1⋈2}` と完全に一致する -/
theorem composed_transform_eq_bowtie {Gen₀ Gen₁ Gen₂ : Type*}
    {R₁ : Gen₀ → Gen₁ → Prop} {R₂ : Gen₁ → Gen₂ → Prop}
    (hc₁ : IsCompleteBoundary R₁) (hc₂ : IsCompleteBoundary R₂)
    (T₁ : Gen₀ → Gen₁) (hT₁ : ∀ g₀, R₁ g₀ (T₁ g₀))
    (T₂ : Gen₁ → Gen₂) (hT₂ : ∀ g₁, R₂ g₁ (T₂ g₁))
    (T₁₂ : Gen₀ → Gen₂) (hT₁₂ : ∀ g₀, bowtieRelation R₁ R₂ g₀ (T₁₂ g₀)) :
    T₂ ∘ T₁ = T₁₂ := by
  obtain ⟨F_star, _, h_uniq⟩ := left_kan_extension_unique (bowtieRelation_complete hc₁ hc₂)
  have hcomp_rel : ∀ g₀, bowtieRelation R₁ R₂ g₀ ((T₂ ∘ T₁) g₀) :=
    fun g₀ => ⟨T₁ g₀, hT₁ g₀, hT₂ (T₁ g₀)⟩
  exact (h_uniq (T₂ ∘ T₁) hcomp_rel).trans (h_uniq T₁₂ hT₁₂).symm

/-- ステップ 3–4: 構造保存変換関手（不変条件と 1 ステップ状態遷移の可換図式を保存する変換） -/
structure DynamicSchemaTransform
    {Valid₀ Valid₁ Event₀ Event₁ : Type*}
    (δ₀ : Valid₀ → Event₀ → Option Valid₀)
    (δ₁ : Valid₁ → Event₁ → Option Valid₁) where
  mapState : Valid₀ → Valid₁
  mapEvent : Event₀ → Event₁
  comm_step : ∀ (F : Valid₀) (e : Event₀),
    (δ₀ F e).map mapState = δ₁ (mapState F) (mapEvent e)

/-- 定理 4.2（ステップ 3–4: 2段階変換の合成における不変条件・因果遷移の可換図式保存）:
    2つの構造保存変換 `T₁ : M₀ → M₁` と `T₂ : M₁ → M₂` の合成 `T₂ ∘ T₁` は、
    変換元の任意の正規遷移ステップ `δ₀ F e = some F'` を変換先 `M₂` の正規遷移ステップへと
    厳密な可換図式のもとで保存する -/
theorem composed_transform_preserves_dynamics
    {Valid₀ Valid₁ Valid₂ Event₀ Event₁ Event₂ : Type*}
    {δ₀ : Valid₀ → Event₀ → Option Valid₀}
    {δ₁ : Valid₁ → Event₁ → Option Valid₁}
    {δ₂ : Valid₂ → Event₂ → Option Valid₂}
    (T₁ : DynamicSchemaTransform δ₀ δ₁)
    (T₂ : DynamicSchemaTransform δ₁ δ₂)
    {F F' : Valid₀} {e : Event₀}
    (hstep : δ₀ F e = some F') :
    δ₂ (T₂.mapState (T₁.mapState F)) (T₂.mapEvent (T₁.mapEvent e)) =
    some (T₂.mapState (T₁.mapState F')) := by
  have h₁ := T₁.comm_step F e
  rw [hstep] at h₁
  simp only [Option.map_some] at h₁
  have h₂ := T₂.comm_step (T₁.mapState F) (T₁.mapEvent e)
  rw [← h₁] at h₂
  simp only [Option.map_some] at h₂
  exact h₂.symm

end OrdoFormaEst.Paper3
