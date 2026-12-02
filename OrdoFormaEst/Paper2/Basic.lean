import OrdoFormaEst.Paper1.Basic
import Mathlib.CategoryTheory.Category.Basic

/-!
# Paper 2: Basic Definitions
Foundation definitions for dynamic conceptual modeling:
- Moore state machine transitions (`next`, `ignore`, `cantHappen` collapsing to initial object `0`)
- Orthogonal state/event/action decomposition primitives
- Symmetric monoidal action DAG operations (`seq`, `par`, `id`, `swap`)
- Valid dynamic execution trajectories avoiding the singularity `0`.
-/

namespace OrdoFormaEst.Paper2

/-- 公理 D-1・D-2: 状態遷移テーブル（STT）の遷移結果（次状態・無視・禁止遷移/特異点 0 崩壊） -/
inductive TransitionOutcome (State : Type*) where
  | next (s' : State) : TransitionOutcome State
  | ignore : TransitionOutcome State
  | cantHappen : TransitionOutcome State
  deriving DecidableEq, Repr

/-- 公理 D-1（ムーア機械標準形）:
    遷移先状態 `s'` のみに依存するエントリアクション写像 `entryAction : State → Action` を持つ状態機械 -/
structure MooreMachine (State Event Action : Type*) where
  step : State → Event → TransitionOutcome State
  entryAction : State → Action
  idAction : Action
  singularityAction : Action

/-- ムーア機械の 1 ステップアクション評価（次状態のみに依存し、遷移前状態や経路に依存しない） -/
def MooreMachine.evalAction {State Event Action : Type*}
    (M : MooreMachine State Event Action) (s : State) (e : Event) : Action :=
  match M.step s e with
  | .next s' => M.entryAction s'
  | .ignore => M.idAction
  | .cantHappen => M.singularityAction

/-- 16種基本プロセス部品の自由対称モノイド圏（非循環ストリング図 DAG の構文代数） -/
inductive MonoidalAction (Prim : Type*) where
  | prim (p : Prim) : MonoidalAction Prim
  | id : MonoidalAction Prim
  | seq (f g : MonoidalAction Prim) : MonoidalAction Prim
  | par (f g : MonoidalAction Prim) : MonoidalAction Prim
  | swap : MonoidalAction Prim
  deriving DecidableEq, Repr

/-- 普遍的実行セマンティクスにおける 1 ステップ大域遷移系（特異点 0 への崩壊を含む） -/
structure DynamicTransitionSystem (ValidState Event : Type*) where
  delta : ValidState → Event → Option ValidState

/-- 正規稼働軌道（始対象 0 = `none` を一度も踏まない無限状態遷移列） -/
def IsNormalTrajectory {ValidState Event : Type*}
    (sys : DynamicTransitionSystem ValidState Event)
    (traj : ℕ → ValidState) (events : ℕ → Event) : Prop :=
  ∀ n : ℕ, sys.delta (traj n) (events n) = some (traj (n + 1))

end OrdoFormaEst.Paper2
