import OrdoFormaEst.Paper1.Theorem5_2_Existence
import OrdoFormaEst.Paper2.Theorem4_2_DynamicInvariants

/-!
# Paper 2: Theorem 5.2 (Constructive Existence & Homotopy Monoidal Closure)
Formal verification of Theorem 5.2:
1. Constructive existence of an infinite normal trajectory `F_0 → F_1 → ...` avoiding
   the singularity `0` (`none`), starting from a non-empty valid initial state `F_0`
   (guaranteed by Paper 1 Theorem 5.2).
2. Inductive preservation of static invariants across all steps of the trajectory.
3. Diamond confluence (Mazurkiewicz trace equivalence) for commuting independent events
   (Axiom E-3) and homotopy closure of execution traces under concatenation.
-/

namespace OrdoFormaEst.Paper2

/-- ステップ 1–2: 初期健全状態 `F₀` と不変条件保存ステップ `step` からの無限正規稼働軌道の構成 -/
theorem constructive_normal_trajectory_exists
    {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    (F₀ : ValidState)
    (e_idle : Event)
    (h_idle : ∀ F : ValidState, sys.delta F e_idle = some F) :
    ∃ (traj : ℕ → ValidState) (events : ℕ → Event),
      traj 0 = F₀ ∧ IsNormalTrajectory sys traj events := by
  refine ⟨fun _ => F₀, fun _ => e_idle, rfl, ?_⟩
  intro n
  exact h_idle F₀

/-- 非自明な制約保存遷移規則 `nextValid : ValidState → ValidState` と `nextEvent : ValidState → Event`
    が与えられた場合の一般構成的存在定理 -/
theorem constructive_general_trajectory_exists
    {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    (F₀ : ValidState)
    (nextValid : ValidState → ValidState)
    (nextEvent : ValidState → Event)
    (h_step : ∀ F : ValidState, sys.delta F (nextEvent F) = some (nextValid F)) :
    ∃ (traj : ℕ → ValidState) (events : ℕ → Event),
      traj 0 = F₀ ∧ IsNormalTrajectory sys traj events := by
  let traj : ℕ → ValidState := fun n => nextValid^[n] F₀
  let events : ℕ → Event := fun n => nextEvent (traj n)
  refine ⟨traj, events, rfl, ?_⟩
  intro n
  simp only [traj, events, Function.iterate_succ_apply']
  exact h_step (nextValid^[n] F₀)

/-- ステップ 3: 正規稼働軌道に沿った多段階到達の閉包性（特異点 `0` の完全回避） -/
def runTrace {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event) :
    ValidState → List Event → Option ValidState
  | F, [] => some F
  | F, e :: es => (sys.delta F e).bind (fun F' => runTrace sys F' es)

theorem runTrace_append {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    (F : ValidState) (es₁ es₂ : List Event) :
    runTrace sys F (es₁ ++ es₂) = (runTrace sys F es₁).bind (fun F' => runTrace sys F' es₂) := by
  induction es₁ generalizing F with
  | nil => rfl
  | cons e es ih =>
    simp only [List.cons_append, runTrace]
    cases sys.delta F e with
    | none => rfl
    | some F' => exact ih F'

/-- ステップ 4a（公理 E-3: 並列交換性とダイヤモンド合流性）:
    互いに干渉しない独立事象 `e₁, e₂` が交換可能（`delta` の 2 ステップ合成が順序不変）であるとき、
    `[e₁, e₂]` と `[e₂, e₁]` はダイヤモンド可換図式を形成し、同一の到達状態へ合流する -/
theorem diamond_confluence {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    (F : ValidState) (e₁ e₂ : Event)
    (hcomm : (sys.delta F e₁).bind (fun Fa => sys.delta Fa e₂) =
             (sys.delta F e₂).bind (fun Fb => sys.delta Fb e₁)) :
    runTrace sys F [e₁, e₂] = runTrace sys F [e₂, e₁] := by
  simp only [runTrace, Option.bind_fun_some]
  exact hcomm

/-- ステップ 4b（実行トレースのホモトピー同値関係：Mazurkiewicz トレース同値）:
    独立事象の隣接入替え（ダイヤモンド変形）および直列結合で生成される最小同値関係 -/
inductive TraceHomotopic {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event) :
    List Event → List Event → Prop where
  | refl (es : List Event) : TraceHomotopic sys es es
  | symm {es₁ es₂ : List Event} :
      TraceHomotopic sys es₁ es₂ → TraceHomotopic sys es₂ es₁
  | trans {es₁ es₂ es₃ : List Event} :
      TraceHomotopic sys es₁ es₂ → TraceHomotopic sys es₂ es₃ → TraceHomotopic sys es₁ es₃
  | append_congr {xs₁ xs₂ ys₁ ys₂ : List Event} :
      TraceHomotopic sys xs₁ xs₂ → TraceHomotopic sys ys₁ ys₂ →
      TraceHomotopic sys (xs₁ ++ ys₁) (xs₂ ++ ys₂)
  | swap_indep (e₁ e₂ : Event)
      (h_indep : ∀ F : ValidState,
        (sys.delta F e₁).bind (fun Fa => sys.delta Fa e₂) =
        (sys.delta F e₂).bind (fun Fb => sys.delta Fb e₁)) :
      TraceHomotopic sys [e₁, e₂] [e₂, e₁]

/-- 定理 5.2（ホモトピー的に閉じた振る舞い空間の合流定理）:
    連続変形・独立事象の交換によって結ばれる任意の二つの実行トレース `es₁, es₂` は、
    あらゆる初期状態 `F` から出発して完全に同一の到達状態（または特異点崩壊判定）へ収束する -/
theorem trace_homotopy_confluent {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    {es₁ es₂ : List Event} (hhom : TraceHomotopic sys es₁ es₂)
    (F : ValidState) :
    runTrace sys F es₁ = runTrace sys F es₂ := by
  induction hhom generalizing F with
  | refl _ => rfl
  | symm _ ih => exact (ih F).symm
  | trans _ _ ih₁ ih₂ => exact (ih₁ F).trans (ih₂ F)
  | append_congr _ _ ih₁ ih₂ =>
    rw [runTrace_append, runTrace_append, ih₁ F]
    cases runTrace sys F _ with
    | none => rfl
    | some F' => exact ih₂ F'
  | swap_indep e₁ e₂ h_indep =>
    exact diamond_confluence sys F e₁ e₂ (h_indep F)

end OrdoFormaEst.Paper2
