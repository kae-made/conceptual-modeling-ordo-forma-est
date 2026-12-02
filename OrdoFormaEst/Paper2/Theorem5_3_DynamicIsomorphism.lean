import OrdoFormaEst.Paper2.Basic

/-!
# Paper 2: Theorem 5.3 (Dynamic Isomorphism / Uniqueness up to Monoidal Equivalence)
Formal verification of Theorem 5.3:
1. Mealy-to-Moore coproduct normalization (`State ⊕ (State × Action)`): proving exact
   action-output trace bisimulation (`mealy_moore_bisimulation`) for arbitrary input event lists.
2. Bisimulation equivalence (`DynamicEquivalence`): proving that any two observationally
   equivalent transition systems induce identical action histories across all trajectories.
-/

namespace OrdoFormaEst.Paper2

/-- ステップ 2: ミーリー型状態遷移テーブル（遷移の矢印自体に出力アクションが付随する形式） -/
structure MealyMachine (State Event Action : Type*) where
  nextState : State → Event → Option State
  transAction : State → Event → Action
  idAction : Action
  singularityAction : Action

/-- ミーリー機械の入力イベント列に対するアクション出力列の評価 -/
def MealyMachine.runActions {State Event Action : Type*}
    (M : MealyMachine State Event Action) : State → List Event → List Action
  | _, [] => []
  | s, e :: es =>
    match M.nextState s e with
    | none => [M.singularityAction]
    | some s' => M.transAction s e :: M.runActions s' es

/-- ミーリー型からムーア標準形への状態空間余積正規化:
    拡大状態空間 `State ⊕ (State × Action)` を構成し、エントリアクションを遷移先状態のみの関数にする -/
def mealyToMoore {State Event Action : Type*}
    (M : MealyMachine State Event Action) :
    MooreMachine (State ⊕ (State × Action)) Event Action where
  step
    | .inl s, e =>
      match M.nextState s e with
      | none => .cantHappen
      | some s' => .next (.inr (s', M.transAction s e))
    | .inr (s, _), e =>
      match M.nextState s e with
      | none => .cantHappen
      | some s' => .next (.inr (s', M.transAction s e))
  entryAction
    | .inl _ => M.idAction
    | .inr (_, a) => a
  idAction := M.idAction
  singularityAction := M.singularityAction

/-- 正規化されたムーア機械の入力イベント列に対するアクション出力列の評価 -/
def MooreMachine.runActions {State Event Action : Type*}
    (M : MooreMachine State Event Action) : State → List Event → List Action
  | _, [] => []
  | s, e :: es =>
    match M.step s e with
    | .cantHappen => [M.singularityAction]
    | .ignore => M.idAction :: M.runActions s es
    | .next s' => M.entryAction s' :: M.runActions s' es

/-- 補題: 拡大状態 `.inl s` と `.inr (s, a₀)` は、将来の任意の入力イベント列に対して同一の出力列を返す -/
theorem mealyToMoore_inr_eq_inl {State Event Action : Type*}
    (M : MealyMachine State Event Action) (s : State) (a₀ : Action) (es : List Event) :
    (mealyToMoore M).runActions (.inr (s, a₀)) es =
    (mealyToMoore M).runActions (.inl s) es := by
  cases es with
  | nil => rfl
  | cons e rest =>
    simp only [MooreMachine.runActions, mealyToMoore]
    cases M.nextState s e <;> rfl

/-- 定理 5.3（ステップ 2: ミーリー型からムーア標準形への正規化双模倣定理）:
    任意の初期状態 `s` と任意の入力イベント列 `es : List Event` に対し、
    元のミーリー機械と正規化されたムーア標準形は完全に同一のアクション出力列を生成する -/
theorem mealy_moore_bisimulation {State Event Action : Type*}
    (M : MealyMachine State Event Action) (s : State) (es : List Event) :
    (mealyToMoore M).runActions (.inl s) es = M.runActions s es := by
  induction es generalizing s with
  | nil => rfl
  | cons e rest ih =>
    simp only [MooreMachine.runActions, MealyMachine.runActions]
    cases h : M.nextState s e with
    | none =>
      have hstep : (mealyToMoore M).step (.inl s) e = .cantHappen := by simp [mealyToMoore, h]
      rw [hstep]
      rfl
    | some s' =>
      have hstep : (mealyToMoore M).step (.inl s) e = .next (.inr (s', M.transAction s e)) := by
        simp [mealyToMoore, h]
      rw [hstep]
      dsimp only
      exact congrArg (M.transAction s e :: ·)
        ((mealyToMoore_inr_eq_inl M s' (M.transAction s e) rest).trans (ih s'))

/-- ステップ 3–4: 観測的等価性と最小実現（双模倣同値 `Bisimulation`）:
    二つの状態機械 `M₁, M₂` が同型対応 `φ : State₁ ≃ State₂` および `ψ : Event₁ ≃ Event₂`
    のもとで遷移・アクション出力・モノイド合成を保存する構造 -/
structure DynamicEquivalence
    {State₁ State₂ Event₁ Event₂ Action : Type*}
    (M₁ : MooreMachine State₁ Event₁ Action)
    (M₂ : MooreMachine State₂ Event₂ Action) where
  stateEquiv : State₁ ≃ State₂
  eventEquiv : Event₁ ≃ Event₂
  id_eq : M₁.idAction = M₂.idAction
  sing_eq : M₁.singularityAction = M₂.singularityAction
  entry_comm : ∀ s : State₁, M₁.entryAction s = M₂.entryAction (stateEquiv s)
  step_comm : ∀ (s : State₁) (e : Event₁),
    match M₁.step s e with
    | .next s' => M₂.step (stateEquiv s) (eventEquiv e) = .next (stateEquiv s')
    | .ignore => M₂.step (stateEquiv s) (eventEquiv e) = .ignore
    | .cantHappen => M₂.step (stateEquiv s) (eventEquiv e) = .cantHappen

/-- 定理 5.3（ステップ 3–4: 動的モデル圏同値による全軌道アクション出力の完全一致）:
    `DynamicEquivalence M₁ M₂` が成立するとき、任意の初期状態 `s` と任意の入力イベント列
    `es : List Event₁` に対して両モデルの出力するアクション履歴は完全に一致する -/
theorem dynamic_equivalence_preserves_behavior
    {State₁ State₂ Event₁ Event₂ Action : Type*}
    {M₁ : MooreMachine State₁ Event₁ Action}
    {M₂ : MooreMachine State₂ Event₂ Action}
    (eq : DynamicEquivalence M₁ M₂)
    (s : State₁) (es : List Event₁) :
    M₁.runActions s es = M₂.runActions (eq.stateEquiv s) (es.map eq.eventEquiv) := by
  induction es generalizing s with
  | nil => rfl
  | cons e rest ih =>
    simp only [List.map_cons, MooreMachine.runActions]
    have hstep := eq.step_comm s e
    cases h₁ : M₁.step s e with
    | cantHappen =>
      rw [h₁] at hstep
      rw [hstep]
      simp only [eq.sing_eq]
    | ignore =>
      rw [h₁] at hstep
      rw [hstep]
      simp only [eq.id_eq, ih s]
    | next s' =>
      rw [h₁] at hstep
      rw [hstep]
      simp only [eq.entry_comm s', ih s']

end OrdoFormaEst.Paper2
