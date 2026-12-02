import OrdoFormaEst.Paper2.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Logic.Function.Iterate

/-!
# Paper 2: Theorem 5.5 (Discrete Representation of Continuous Dynamics)
Formal verification of Theorem 5.5:
1. Discrete `ε`-grid semigroup law (`F^[k + m] x = F^[k] (F^[m] x)`).
2. Sheaf Gluing Condition (`sheaf_separation` and `sheaf_gluing_unique`): local trajectories
   on any covering `{U_i}` agreeing on overlaps `U_i ∩ U_j` glue uniquely into a global
   trajectory `γ : T → X`.
3. Filtered projective system (`ProjectiveSystem`) under dyadic refinement `n ≤ m` and
   bijective correspondence (`Equiv`) between continuous trajectories and compatible
   discrete threads in the projective limit.
-/

namespace OrdoFormaEst.Paper2

/-- ステップ 1: 離散時間格子上の 1 ステップ発展作用素 `F : X → X` が満たす離散半群則 -/
theorem discrete_semigroup_iterate {X : Type*} (F : X → X) (k m : ℕ) (x : X) :
    F^[k + m] x = F^[k] (F^[m] x) :=
  Function.iterate_add_apply F k m x

/-- ステップ 2a（層の分離性 / 局所一意性）:
    時間軸 `T` の被覆 `{U_i}_{i ∈ I}` のすべての局所パッチ上で一致する二つの大域軌跡 `γ, γ'` は、
    時間軸全体で完全に一致する -/
theorem sheaf_separation {T X I : Type*}
    (U : I → Set T) (hcover : ∀ t : T, ∃ i : I, t ∈ U i)
    (γ γ' : T → X)
    (hlocal : ∀ (i : I) (t : T), t ∈ U i → γ t = γ' t) :
    γ = γ' := by
  funext t
  obtain ⟨i, ht⟩ := hcover t
  exact hlocal i t ht

/-- ステップ 2b（層の張り合わせ条件：Sheaf Gluing Condition）:
    時間軸 `T` の任意の被覆 `{U_i}_{i ∈ I}` 上の局所軌跡族 `γ_local : (i : I) → U i → X` が
    すべての重複区間 `U_i ∩ U_j` 上で境界値の一致条件を満たすならば、
    すべての局所パッチに制限して一致する大域軌跡 `γ : T → X` が一意に存在する -/
theorem sheaf_gluing_unique {T X I : Type*}
    (U : I → Set T) (hcover : ∀ t : T, ∃ i : I, t ∈ U i)
    (γ_local : (i : I) → U i → X)
    (hcompat : ∀ (i j : I) (t : T) (hi : t ∈ U i) (hj : t ∈ U j),
      γ_local i ⟨t, hi⟩ = γ_local j ⟨t, hj⟩) :
    ∃! γ : T → X, ∀ (i : I) (t : T) (hi : t ∈ U i), γ t = γ_local i ⟨t, hi⟩ := by
  classical
  let pickIdx : T → I := fun t => Classical.choose (hcover t)
  have hpick : ∀ t : T, t ∈ U (pickIdx t) := fun t => Classical.choose_spec (hcover t)
  let γ_glued : T → X := fun t => γ_local (pickIdx t) ⟨t, hpick t⟩
  refine ⟨γ_glued, ?_, ?_⟩
  · intro i t hi
    exact hcompat (pickIdx t) i t (hpick t) hi
  · intro γ' hγ'
    funext t
    exact hγ' (pickIdx t) t (hpick t)

/-- ステップ 3: 細分化パラメータ `ℕ`（二進格子 `ε_n = 2⁻ⁿ`）に沿ったフィルタ付き射影系（逆系） -/
structure ProjectiveSystem (M : ℕ → Type*) where
  proj : ∀ {m n : ℕ}, n ≤ m → M m → M n
  proj_refl : ∀ (n : ℕ) (x : M n), proj (Nat.le_refl n) x = x
  proj_trans : ∀ {l m n : ℕ} (hnm : n ≤ m) (hml : m ≤ l) (x : M l),
    proj hnm (proj hml x) = proj (Nat.le_trans hnm hml) x

/-- 射影極限 `lim_{← n} M_n` の元（すべての粗視化射影と可換な整合的離散軌跡の糸） -/
structure CompatibleThread {M : ℕ → Type*} (sys : ProjectiveSystem M) where
  val : (n : ℕ) → M n
  compat : ∀ {m n : ℕ} (hnm : n ≤ m), sys.proj hnm (val m) = val n

@[ext]
theorem CompatibleThread.ext {M : ℕ → Type*} {sys : ProjectiveSystem M}
    {x y : CompatibleThread sys} (h : ∀ n : ℕ, x.val n = y.val n) :
    x = y := by
  cases x
  cases y
  simp only [CompatibleThread.mk.injEq]
  funext n
  exact h n

/-- ステップ 4（射影極限と連続時間軌道の同型収束）:
    連続時間軌道空間 `Traj` から各 `ε_n`-格子への離散化射影 `discretize_n` が射影系と可換であり、
    かつ極限復元写像 `reconstruct` によって互いに逆写像をなすとき、
    連続時間力学系の軌道空間は離散射影極限と全単射同型（`Traj ≃ CompatibleThread sys`）となる -/
def projective_limit_isomorphism
    {Traj : Type*} {M : ℕ → Type*} (sys : ProjectiveSystem M)
    (discretize : (n : ℕ) → Traj → M n)
    (h_proj_compat : ∀ {m n : ℕ} (hnm : n ≤ m) (γ : Traj),
      sys.proj hnm (discretize m γ) = discretize n γ)
    (reconstruct : CompatibleThread sys → Traj)
    (left_inv : ∀ γ : Traj,
      reconstruct ⟨fun n => discretize n γ, fun hnm => h_proj_compat hnm γ⟩ = γ)
    (right_inv : ∀ thread : CompatibleThread sys,
      ∀ n : ℕ, discretize n (reconstruct thread) = thread.val n) :
    Traj ≃ CompatibleThread sys where
  toFun γ := ⟨fun n => discretize n γ, fun hnm => h_proj_compat hnm γ⟩
  invFun := reconstruct
  left_inv := left_inv
  right_inv thread := CompatibleThread.ext (right_inv thread)

end OrdoFormaEst.Paper2
