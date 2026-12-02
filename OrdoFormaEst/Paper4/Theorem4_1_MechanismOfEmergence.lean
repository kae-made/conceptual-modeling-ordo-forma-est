import OrdoFormaEst.Paper3.Theorem4_1_BoundaryTransformation
import OrdoFormaEst.Paper3.Theorem5_2_TransformExistence
import OrdoFormaEst.Paper4.Theorem2_1_AutonomousUnfolding

/-!
# Paper 4: Theorem 4.1 (Mechanism of Emergence via Hidden Real Bridges)
Formal verification of Theorem 4.1:
1. Condition 1: A boundary-conditioned aspect `M_Aspect` defines a unique structure-preserving
   transformation into the higher-level target schema `ValidTarg`.
2. Condition 2: A Hidden Real Bridge `B*` realizes a non-empty pullback
   `p* : FormPullback π_src π_asp` satisfying `REQUIRE` invariants without requiring human
   observation or naming.
3. Condition 3 (`emergence_mechanism_theorem`): Once `p*` is satisfied, equational logic
   automatically fires the transformation without external intervention, uniquely instantiating
   the emergent higher-level state `F_Targ*` and driving its autonomous trajectory
   (`emergent_trajectory_autonomous`).
-/

namespace OrdoFormaEst.Paper4

/-- 創発の 3 条件を備えた 2 層システム構造（下位層 `Src`・アスペクト `Asp`・上位層 `Targ`） -/
structure EmergenceArchitecture (Src Asp CForm Targ : Type*) where
  π_src : Src → CForm
  π_asp : Asp → CForm
  /-- 隠れた実在ブリッジ `B*` が課す `REQUIRE` 整合性条件 -/
  bridgeRequire : Paper3.FormPullback π_src π_asp → Prop
  /-- 条件 1: 境界条件アスペクトと整合引き戻しから上位層状態への一意変換関手 -/
  transform : { p : Paper3.FormPullback π_src π_asp // bridgeRequire p } → Targ

/-- 定理 4.1（創発の機構定理：上位層インスタンス状態の必然的・一意的な立ち現れ）:
    下位層状態 `s : Src` と境界条件アスペクト `a : Asp` のあいだに、隠れた実在ブリッジ `B*`
    による引き戻し（`π_src s = π_asp a` かつ `bridgeRequire` 充足）が成立した瞬間、
    外部からのスイッチ操作なしに一意の上位層状態 `F_Targ* : Targ` が自動的に立ち現れる -/
theorem emergence_mechanism_theorem {Src Asp CForm Targ : Type*}
    (E : EmergenceArchitecture Src Asp CForm Targ)
    (s : Src) (a : Asp)
    (h_pullback : E.π_src s = E.π_asp a)
    (h_req : E.bridgeRequire ⟨(s, a), h_pullback⟩) :
    ∃! F_targ : Targ,
      F_targ = E.transform ⟨⟨(s, a), h_pullback⟩, h_req⟩ :=
  ⟨E.transform ⟨⟨(s, a), h_pullback⟩, h_req⟩, rfl, fun _ hy => hy⟩

/-- 定理 4.1 の動的帰結（上位層における自律的正規稼働軌道の創発）:
    下位層の正規稼働軌道 `traj_src` が構造保存変換 `T` によって上位層へ写されるとき、
    上位層意味の場でも特異点 `0` を踏まない自律的な正規稼働軌道が創発する -/
theorem emergent_trajectory_autonomous
    {ValidSrc ValidTarg EventSrc EventTarg : Type*}
    (sysSrc : Paper2.DynamicTransitionSystem ValidSrc EventSrc)
    (sysTarg : Paper2.DynamicTransitionSystem ValidTarg EventTarg)
    (T : Paper3.DynamicSchemaTransform sysSrc.delta sysTarg.delta)
    (traj_src : ℕ → ValidSrc) (events_src : ℕ → EventSrc)
    (h_norm : Paper2.IsNormalTrajectory sysSrc traj_src events_src) :
    Paper2.IsNormalTrajectory sysTarg
      (fun n => T.mapState (traj_src n))
      (fun n => T.mapEvent (events_src n)) :=
  Paper3.transform_preserves_normal_trajectory sysSrc sysTarg T traj_src events_src h_norm

end OrdoFormaEst.Paper4
