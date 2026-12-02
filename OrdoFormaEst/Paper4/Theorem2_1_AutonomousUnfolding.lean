import OrdoFormaEst.Paper4.Basic

/-!
# Paper 4: Theorem 2.1 (Self-Elimination of Form & Autonomous Self-Unfolding of the Universe)
Formal verification of Theorem 2.1:
1. Immediate self-elimination (`four_inconsistencies_collapse`): any candidate violating
   non-polysemy, internal consistency, non-singularity, or bilateral schema preservation
   immediately collapses to initial object `0` (`none`) under `deltaUniv`, and `0` is
   absorbing (`zero_is_absorbing`).
2. Autonomous self-unfolding (`autonomous_self_unfolding`): consistent meaning fields
   evolve infinitely and deterministically via equational logic without any external
   observer or manual intervention.
-/

namespace OrdoFormaEst.Paper4

/-- ステップ 2a（厳密始対象 `0 = none` の吸収零元性）:
    ひとたび始対象 `0`（`none`）へ崩壊した軌道は、その後のいかなる遷移でも `0` のままである -/
theorem zero_is_absorbing {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) :
    (none : Option Candidate).bind U.deltaUniv = none :=
  rfl

/-- ステップ 2b（主張 1: 4 類型の不整合構造の始対象 `0` への即時自己淘汰）:
    (a) 言語的多義性破綻、(b) 内部矛盾、(c) 特異点到達、(d) 両側スキーマ保存則違反の
    いずれか一つでも含む形式・軌道は、`deltaUniv` のもとで即座に始対象 `0`（`none`）へ崩壊する -/
theorem four_inconsistencies_collapse {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) (F : Candidate)
    (hincons : ¬ U.nonPolysemous F ∨ ¬ U.internalConsistent F ∨
               ¬ U.noSingularity F ∨ ¬ U.bilateralConsistent F) :
    U.deltaUniv F = none := by
  have hnot : ¬ U.IsConsistent F := by
    intro ⟨h₁, h₂, h₃, h₄⟩
    rcases hincons with ha | hb | hc | hd
    · exact ha h₁
    · exact hb h₂
    · exact hc h₃
    · exact hd h₄
  unfold PlenitudeUniverse.deltaUniv
  exact ite_eq_right hnot

/-- ステップ 3–4（主張 2: 無矛盾軌道の等式論理による外部介入不要の自律的自己展開）:
    無矛盾な初期状態 `F₀`（`U.IsConsistent F₀`）が与えられたとき、外部の操作者を一切仮定せず、
    `deltaUniv` の反復適用によって無限の正規自己展開軌道 `F_0 → F_1 → ...` が自律的に生起する -/
theorem autonomous_self_unfolding {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) (F₀ : Candidate)
    (h₀ : U.IsConsistent F₀) :
    let orbit : ℕ → Candidate := fun n => U.equationalStep^[n] F₀
    ∀ n : ℕ, U.IsConsistent (orbit n) ∧ U.deltaUniv (orbit n) = some (orbit (n + 1)) := by
  intro orbit n
  have hcons : U.IsConsistent (orbit n) := by
    induction n with
    | zero => exact h₀
    | succ k ih =>
      simp only [orbit, Function.iterate_succ_apply']
      exact U.step_preserves (U.equationalStep^[k] F₀) ih
  refine ⟨hcons, ?_⟩
  unfold PlenitudeUniverse.deltaUniv
  rw [ite_eq_left hcons]
  simp only [orbit, Function.iterate_succ_apply']

end OrdoFormaEst.Paper4
