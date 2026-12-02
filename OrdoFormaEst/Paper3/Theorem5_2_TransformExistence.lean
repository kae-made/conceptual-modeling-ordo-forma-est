import OrdoFormaEst.Paper2.Theorem3_1_SyntaxSemantics
import OrdoFormaEst.Paper2.Theorem4_2_DynamicInvariants
import OrdoFormaEst.Paper3.Theorem4_1_BoundaryTransformation
import OrdoFormaEst.Paper3.Theorem4_2_TransformationComposition

/-!
# Paper 3: Theorem 5.2 (Transformational Existence & Invariant Closure)
Formal verification of Theorem 5.2:
1. Constructive existence of a structure-preserving transformation functor
   `constructive_transform_exists` under consistent complete boundary conditions.
2. Preservation of normal execution trajectories (`transform_preserves_normal_trajectory`):
   mapping every normal trajectory in `M_Src` to a normal trajectory in `M_Targ`
   avoiding the initial object `0` (`none`).
3. Autonomous closure of the transformed implementation model under symmetric monoidal
   action semantics and Paper 2's universal execution semantics `E_exec`
   (`transformed_model_autonomously_closed`).
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1（構造保存変換関手の構成的存在性）:
    無矛盾かつ完全な境界条件 `R_asp` とターゲットスキーマ `C_Targ` が与えられたとき、
    任意の健全な変換元形式表現をターゲット有効モデルへと写す変換関手が構成的に存在する -/
theorem constructive_transform_exists {SrcForm Gen TargElem : Type*}
    (projectSrc : SrcForm → (Gen → TargElem → Prop))
    (IsValidTarg : (Gen → TargElem) → Prop)
    (hcomp : ∀ φ : SrcForm, IsCompleteBoundary (projectSrc φ))
    (hsound : ∀ (φ : SrcForm) (F : Gen → TargElem),
      (∀ g : Gen, projectSrc φ g (F g)) → IsValidTarg F) :
    ∃ T : SrcForm → { F : Gen → TargElem // IsValidTarg F },
      ∀ (φ : SrcForm) (g : Gen), projectSrc φ g ((T φ).1 g) := by
  classical
  refine ⟨fun φ =>
    let F₀ : Gen → TargElem := fun g => Classical.choose (hcomp φ g)
    ⟨F₀, hsound φ F₀ (fun g => (Classical.choose_spec (hcomp φ g)).1)⟩, ?_⟩
  intro φ g
  exact (Classical.choose_spec (hcomp φ g)).1

/-- ステップ 2（正規稼働軌道の保存と特異点 `0` の回避）:
    変換元意味の場の正規稼働軌道 `traj_src` に対し、構造保存変換関手 `T` を適用した像
    `fun n => T.mapState (traj_src n)` もまた、変換先ターゲットドメインにおいて
    特異点 `0`（`none`）を一度も踏まない正規稼働軌道となる -/
theorem transform_preserves_normal_trajectory
    {ValidSrc ValidTarg EventSrc EventTarg : Type*}
    (sysSrc : Paper2.DynamicTransitionSystem ValidSrc EventSrc)
    (sysTarg : Paper2.DynamicTransitionSystem ValidTarg EventTarg)
    (T : DynamicSchemaTransform sysSrc.delta sysTarg.delta)
    (traj_src : ℕ → ValidSrc) (events_src : ℕ → EventSrc)
    (h_norm : Paper2.IsNormalTrajectory sysSrc traj_src events_src) :
    Paper2.IsNormalTrajectory sysTarg
      (fun n => T.mapState (traj_src n))
      (fun n => T.mapEvent (events_src n)) := by
  intro n
  have hcomm := T.comm_step (traj_src n) (events_src n)
  rw [h_norm n] at hcomm
  simp only [Option.map_some] at hcomm
  exact hcomm.symm

/-- ステップ 3–4（変換後実装モデルの対称モノイド圏と普遍的実行セマンティクス下での閉包性）:
    変換後の実装モデル `M_impl` がコミット検証付き遷移系 `VerifiedTransitionSystem`
    と対称モノイド意味論 `MonoidalSemantics` を備えるとき、イソトピー不変性と
    全軌道上の不変条件保存の両方を自律的に充足する -/
theorem transformed_model_autonomously_closed
    {ImplRaw ImplEvent Prim : Type*}
    (M_impl : FormModel ImplRaw ImplEvent)
    (sem : Paper2.MonoidalSemantics Prim ImplRaw)
    {D₁ D₂ : Paper2.MonoidalAction Prim}
    (hiso : Paper2.ActionIso D₁ D₂)
    (traj : ℕ → M_impl.ValidState) (events : ℕ → ImplEvent)
    (h_traj : ∀ n : ℕ, M_impl.sys.step (traj n) (events n) = some (traj (n + 1))) :
    Paper2.evalMonoidal sem D₁ = Paper2.evalMonoidal sem D₂ ∧
    ∀ n : ℕ, M_impl.sys.IsValid (traj n).1 :=
  ⟨Paper2.evalMonoidal_respects_isotopy sem hiso,
   Paper2.trajectory_preserves_invariants M_impl.sys traj events h_traj⟩

end OrdoFormaEst.Paper3
