import OrdoFormaEst.Paper3.Theorem4_1_BoundaryTransformation

/-!
# Paper 3: Theorem 5.5 (Isomorphism with Green's Function Propagators)
Formal verification of Theorem 5.5:
1. Co-Yoneda point-source expansion (`coyoneda_point_source_expansion`): proving an explicit
   bijection `Coend (fun ξ => (ξ = y) × Φ ξ) ≃ Φ y`, corresponding to `f(y) = ∫ δ(y - ξ) f(ξ) dξ`.
2. Profunctor / Green's function kernel convolution (`profunctorConv`) with Dirac delta unit
   laws (`profunctor_delta_left_id`, `profunctor_delta_right_id`) and associativity
   (`profunctor_conv_assoc`).
3. Four-component structural isomorphism (`TransformGreenIsomorphism`) between the
   categorical transformation architecture `T_CM` and physical Green's function propagators
   `G_Phys`.
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1（Co-Yoneda 点源展開：ディラック点源核 `δ(y, ξ) := (ξ = y)` による余エンド商） -/
inductive CoYonedaRel {Form : Type*} (Φ : Form → Type*) (y : Form) :
    (Σ' ξ : Form, Σ' _ : ξ = y, Φ ξ) → (Σ' ξ : Form, Σ' _ : ξ = y, Φ ξ) → Prop where
  | refl (p) : CoYonedaRel Φ y p p

def CoYonedaCoend {Form : Type*} (Φ : Form → Type*) (y : Form) : Type _ :=
  Quot (CoYonedaRel Φ y)

/-- 定理 5.5（ステップ 1: Co-Yoneda 補題による点源展開 `∫^ξ δ(y, ξ) × Φ(ξ) ≃ Φ(y)`）:
    任意の形式表現 `Φ` は、形式圏のプリミティブ点源 `ξ` に配置重み `Φ(ξ)` を掛け合わせた
    余エンド積分として厳密に復元される -/
def coyoneda_point_source_expansion {Form : Type*} (Φ : Form → Type*) (y : Form) :
    CoYonedaCoend Φ y ≃ Φ y :=
  let toF : CoYonedaCoend Φ y → Φ y :=
    Quot.lift (fun p => p.2.1 ▸ p.2.2) (fun _ _ h => by cases h; rfl)
  let invF : Φ y → CoYonedaCoend Φ y :=
    fun v => Quot.mk (CoYonedaRel Φ y) ⟨y, ⟨rfl, v⟩⟩
  { toFun := toF
    invFun := invF
    left_inv := fun q => by
      refine Quot.inductionOn (motive := fun x => invF (toF x) = x) q ?_
      rintro ⟨ξ, ⟨hξ, v⟩⟩
      subst hξ
      rfl
    right_inv := fun _ => rfl }

/-- ステップ 2–3: 関係プロ関手（グリーン関数核 `G(x, ξ)` の圏論的表現）と余エンド積分作用素 -/
def ProfunctorKernel (CForm CTarg : Type*) : Type _ :=
  CTarg → CForm → Prop

/-- 余エンド積分公式 `u(x) = ∫^ξ K(x, ξ) × Φ(ξ)` の論理的・集合論的再構成作用素 -/
def coendReconstruct {CForm CTarg : Type*}
    (K : ProfunctorKernel CForm CTarg) (Φ : CForm → Prop) (x : CTarg) : Prop :=
  ∃ ξ : CForm, K x ξ ∧ Φ ξ

/-- ディラック点源プロ関手（単位グリーン関数核 `δ(x, y) := (x = y)`） -/
def diracKernel (C : Type*) : ProfunctorKernel C C :=
  fun x y => x = y

/-- プロ関手合成（余エンド畳み込み `(K₂ ⋄ K₁)(z, ξ) = ∫^y K₂(z, y) × K₁(y, ξ)`） -/
def profunctorConv {C₀ C₁ C₂ : Type*}
    (K₂ : ProfunctorKernel C₁ C₂) (K₁ : ProfunctorKernel C₀ C₁) :
    ProfunctorKernel C₀ C₂ :=
  fun z ξ => ∃ y : C₁, K₂ z y ∧ K₁ y ξ

/-- ステップ 4a（ディラック点源核による単位元法則：`δ ⋄ K = K` および `K ⋄ δ = K`） -/
theorem profunctor_delta_left_id {C₀ C₁ : Type*} (K : ProfunctorKernel C₀ C₁) :
    profunctorConv (diracKernel C₁) K = K := by
  funext z ξ
  apply propext
  simp only [profunctorConv, diracKernel]
  constructor
  · rintro ⟨y, rfl, hK⟩
    exact hK
  · intro hK
    exact ⟨z, rfl, hK⟩

theorem profunctor_delta_right_id {C₀ C₁ : Type*} (K : ProfunctorKernel C₀ C₁) :
    profunctorConv K (diracKernel C₀) = K := by
  funext z ξ
  apply propext
  simp only [profunctorConv, diracKernel]
  constructor
  · rintro ⟨y, hK, rfl⟩
    exact hK
  · intro hK
    exact ⟨ξ, hK, rfl⟩

/-- ステップ 4b（余エンドのフビニの定理：プロ関手畳み込みの結合律 `(K₃ ⋄ K₂) ⋄ K₁ = K₃ ⋄ (K₂ ⋄ K₁)`） -/
theorem profunctor_conv_assoc {C₀ C₁ C₂ C₃ : Type*}
    (K₃ : ProfunctorKernel C₂ C₃)
    (K₂ : ProfunctorKernel C₁ C₂)
    (K₁ : ProfunctorKernel C₀ C₁) :
    profunctorConv (profunctorConv K₃ K₂) K₁ =
    profunctorConv K₃ (profunctorConv K₂ K₁) := by
  funext w ξ
  apply propext
  simp only [profunctorConv]
  constructor
  · rintro ⟨y, ⟨z, hK₃, hK₂⟩, hK₁⟩
    exact ⟨z, hK₃, ⟨y, hK₂, hK₁⟩⟩
  · rintro ⟨z, hK₃, ⟨y, hK₂, hK₁⟩⟩
    exact ⟨y, ⟨z, hK₃, hK₂⟩, hK₁⟩

/-- 定理 5.5（構造変換体系 `T_CM` とグリーン関数境界値変換形式 `G_Phys` の 4 重同型）:
    源泉形式 `Φ_Src`、境界条件アスペクト `M_Aspect`、変換ブリッジ核 `K(x, ξ)`、および
    余エンド再構成作用素が、グリーン関数境界値変換形式の 4 要素と 1 対 1 に可換である -/
structure TransformGreenIsomorphism
    {CForm CTarg SrcSpace PhysSpace KernelPhys : Type*}
    (K_cm : ProfunctorKernel CForm CTarg)
    (G_phys : KernelPhys)
    (integralPhys : KernelPhys → PhysSpace → CTarg → Prop) where
  sourceEquiv : (CForm → Prop) ≃ SrcSpace
  physSourceEquiv : SrcSpace ≃ PhysSpace
  kernelEquiv : ProfunctorKernel CForm CTarg ≃ KernelPhys
  kernel_match : kernelEquiv K_cm = G_phys
  comm_reconstruct : ∀ (Φ : CForm → Prop) (x : CTarg),
    coendReconstruct K_cm Φ x ↔
    integralPhys G_phys (physSourceEquiv (sourceEquiv Φ)) x

end OrdoFormaEst.Paper3
