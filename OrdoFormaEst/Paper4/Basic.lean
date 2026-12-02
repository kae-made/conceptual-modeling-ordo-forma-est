import OrdoFormaEst.Paper0.Theorem3_2_PolysemyCollapse
import OrdoFormaEst.Paper1.Basic
import OrdoFormaEst.Paper2.Basic
import OrdoFormaEst.Paper3.Basic

/-!
# Paper 4: Basic Definitions
Foundation definitions for the Ontology of Form (`Ordo Forma Est`):
- Plenitude of Forms (`PlenitudeUniverse`, Axiom 2.1)
- Fourfold consistency criteria (non-polysemy, internal invariants, non-singularity,
  bilateral schema preservation)
- Universal transition operator `deltaUniv : Candidate → Option Candidate` collapsing
  inconsistent states to the strict initial object `0` (`none`).
-/

namespace OrdoFormaEst.Paper4

/-- 公理 2.1（形式の充満原理）が張る候補形式空間と 4 類型の整合性条件 -/
structure PlenitudeUniverse (Candidate : Type*) where
  /-- (a) 言語的非縮退性（Paper 0 定理 3.2） -/
  nonPolysemous : Candidate → Prop
  /-- (b) 静的・動的内部無矛盾性（Paper 1 定理 5.2・Paper 2 定理 4.2） -/
  internalConsistent : Candidate → Prop
  /-- (c) 状態遷移特異点（Can't Happen）の非到達（Paper 2 系 4.1） -/
  noSingularity : Candidate → Prop
  /-- (d) 両側スキーマ保存則の充足（Paper 3 公理 2.1） -/
  bilateralConsistent : Candidate → Prop
  decNonPoly : DecidablePred nonPolysemous
  decInternal : DecidablePred internalConsistent
  decNoSing : DecidablePred noSingularity
  decBilateral : DecidablePred bilateralConsistent
  /-- 等式論理に基づく自律的 1 ステップ展開規則 -/
  equationalStep : Candidate → Candidate
  /-- 等式論理は整合的状態から整合的次状態へと閉じる（Paper 2 定理 4.2・Paper 3 定理 4.2） -/
  step_preserves : ∀ F : Candidate,
    (nonPolysemous F ∧ internalConsistent F ∧ noSingularity F ∧ bilateralConsistent F) →
    (nonPolysemous (equationalStep F) ∧ internalConsistent (equationalStep F) ∧
     noSingularity (equationalStep F) ∧ bilateralConsistent (equationalStep F))

/-- 4 類型の整合性条件をすべて充足する無矛盾述語 -/
abbrev PlenitudeUniverse.IsConsistent {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) (F : Candidate) : Prop :=
  U.nonPolysemous F ∧ U.internalConsistent F ∧
  U.noSingularity F ∧ U.bilateralConsistent F

/-- 普遍的遷移作用素 `Δ_univ : Ω_all → Ω_all ⊔ {0}`（不整合なら即座に始対象 `0 = none` へ崩壊） -/
def PlenitudeUniverse.deltaUniv {Candidate : Type*}
    (U : PlenitudeUniverse Candidate) (F : Candidate) : Option Candidate :=
  letI := U.decNonPoly
  letI := U.decInternal
  letI := U.decNoSing
  letI := U.decBilateral
  if U.IsConsistent F then some (U.equationalStep F) else none

end OrdoFormaEst.Paper4
