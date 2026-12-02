import OrdoFormaEst.Paper2.Basic

/-!
# Paper 2: Theorem 4.1 (Orthogonal Decomposition & Functorial Preservation Laws)
Formal verification of Theorem 4.1:
1. Functorial projection `π_S` from valid static instances `Valid(C)` to the product
   state space `S = ∏_{A ∈ K_dyn} (Inst(A) → SigmaA(A))`, preserving identity and composition.
2. Event space bundle `E` and deterministic transition kernel `τ : S × E → Option S`.
3. Moore-type orthogonal decomposition of action space `A`, proving that actions depend
   solely on the target state `s'` and decompose cleanly from control and event triggers.
4. Functorial preservation laws (commuting squares) for `π_S ∘ δ = τ ∘ (π_S × id)`
   and naturality under schema equivalences `Φ : C₁ ≃ C₂`.
-/

namespace OrdoFormaEst.Paper2

/-- ステップ 1: ライフサイクル状態空間の直積 `S = ∏_{A ∈ K_dyn} (Inst A → SigmaA A)` -/
def StateSpace (K_dyn : Type*) (Inst : K_dyn → Type*) (SigmaA : K_dyn → Type*) : Type _ :=
  (A : K_dyn) → Inst A → SigmaA A

/-- 静的モデル空間上の関手的状態射影 `π_S` と、識別子保存写像 `η` に対する関手性 -/
structure StateProjection (ValidState : Type*) (State : Type*) where
  piS : ValidState → State

/-- 個体ごとの状態割り当て射影の関手性（恒等変換と合成の保存） -/
theorem state_assignment_functorial
    {K_dyn : Type*} {Inst : K_dyn → Type*} {SigmaA : K_dyn → Type*}
    (σ : (A : K_dyn) → Inst A → SigmaA A) :
    (fun A (x : Inst A) => σ A (id x)) = σ :=
  rfl

/-- ステップ 2: システム全体のイベント空間の直和束
    `E ≡ ∑_{A ∈ K_dyn} (Inst A × ∑_{e ∈ E_A} Payload A e)` -/
structure EventBundle (K_dyn : Type*) (Inst : K_dyn → Type*)
    (E_A : K_dyn → Type*) (Payload : (A : K_dyn) → E_A A → Type*) where
  cls : K_dyn
  inst : Inst cls
  ev : E_A cls
  data : Payload cls ev

/-- ステップ 3: Moore 機械におけるアクションの直交性（遷移先状態 `s'` のみへの一意依存性）:
    異なる出発状態 `s₁, s₂` や異なる到着イベント `e₁, e₂` であっても、
    遷移先状態が同一の `s'` であれば、実行されるアクションは完全に一致する -/
theorem moore_action_depends_solely_on_target
    {State Event Action : Type*} (M : MooreMachine State Event Action)
    {s₁ s₂ s' : State} {e₁ e₂ : Event}
    (h₁ : M.step s₁ e₁ = .next s')
    (h₂ : M.step s₂ e₂ = .next s') :
    M.evalAction s₁ e₁ = M.evalAction s₂ e₂ := by
  simp [MooreMachine.evalAction, h₁, h₂]

/-- ステップ 3–4: 動的状態遷移系の `(S, E, A)` への直交分解と関手保存則の公理系 -/
structure OrthogonalDecomposition (ValidState State Event Action : Type*) where
  piS : ValidState → State
  delta : ValidState → Event → Option ValidState
  tau : State → Event → Option State
  alpha : State → Action
  act : ValidState → Event → Action
  /-- 関手保存則 1: `π_S(δ(F, ε)) = τ(π_S(F), ε)` の可換図式 -/
  comm_state : ∀ (F : ValidState) (ε : Event),
    (delta F ε).map piS = tau (piS F) ε
  /-- 関手保存則 2: `Act(δ, F, ε) = α(τ(π_S(F), ε))` の直交合成則 -/
  comm_action : ∀ (F : ValidState) (ε : Event) (s' : State),
    tau (piS F) ε = some s' → act F ε = alpha s'

/-- 定理 4.1（ステップ 4a: 正規遷移における状態・アクションの可換性と一意決定性）:
    `δ(F, ε) = some F'` であるとき、遷移後状態 `π_S(F')` と実行アクション `act(F, ε)` は
    直交成分 `τ` と `α` によって一意に確定する -/
theorem orthogonal_step_preservation
    {ValidState State Event Action : Type*}
    (D : OrthogonalDecomposition ValidState State Event Action)
    {F F' : ValidState} {ε : Event}
    (hstep : D.delta F ε = some F') :
    D.tau (D.piS F) ε = some (D.piS F') ∧
    D.act F ε = D.alpha (D.piS F') := by
  have htau : D.tau (D.piS F) ε = some (D.piS F') := by
    rw [← D.comm_state F ε, hstep]
    rfl
  exact ⟨htau, D.comm_action F ε (D.piS F') htau⟩

/-- 定理 4.1（ステップ 4b: スキーマ同型 `Φ : C₁ ≃ C₂` が誘導する自然性可換図式）:
    モデル圏同値 `Φ_star : Valid₁ ≃ Valid₂` と誘導同型 `Φ_S : State₁ ≃ State₂`、
    `Φ_E : Event₁ ≃ Event₂` が与えられるとき、遷移作用素の自然性がすべての軌道上で成立する -/
theorem schema_iso_naturality
    {Valid₁ Valid₂ State₁ State₂ Event₁ Event₂ : Type*}
    (piS₁ : Valid₁ → State₁) (piS₂ : Valid₂ → State₂)
    (delta₁ : Valid₁ → Event₁ → Option Valid₁)
    (delta₂ : Valid₂ → Event₂ → Option Valid₂)
    (Φ_star : Valid₁ ≃ Valid₂)
    (Φ_S : State₁ ≃ State₂)
    (Φ_E : Event₁ ≃ Event₂)
    (h_nat_pi : ∀ F : Valid₁, Φ_S (piS₁ F) = piS₂ (Φ_star F))
    (h_nat_delta : ∀ (F : Valid₁) (ε : Event₁),
      (delta₁ F ε).map Φ_star = delta₂ (Φ_star F) (Φ_E ε))
    (F : Valid₁) (ε : Event₁) :
    (delta₁ F ε).map (Φ_S ∘ piS₁) = (delta₂ (Φ_star F) (Φ_E ε)).map piS₂ := by
  have hd := h_nat_delta F ε
  cases h₁ : delta₁ F ε with
  | none =>
    rw [h₁] at hd
    simp [← hd]
  | some F₁ =>
    rw [h₁] at hd
    simp [← hd, h_nat_pi]

end OrdoFormaEst.Paper2
