import Mathlib.CategoryTheory.Category.Basic
import Mathlib.Data.Finset.Basic

/-!
# Paper 1: Basic Definitions
Foundation definitions for conceptual information modeling:
4 multiplicities (`1`, `0..1`, `1..*`, `*`) and associative class spans.
-/

namespace OrdoFormaEst.Paper1

/-- 4種の多重度（全域性 lower ∈ {0, 1} × 単射性/関数性 upper ∈ {single, many}） -/
inductive LowerBound | zero | one
  deriving DecidableEq, Repr

inductive UpperBound | one | many
  deriving DecidableEq, Repr

structure Multiplicity where
  lower : LowerBound
  upper : UpperBound
  deriving DecidableEq, Repr

namespace Multiplicity
def exactlyOne : Multiplicity := ⟨.one, .one⟩
def zeroOrOne : Multiplicity := ⟨.zero, .one⟩
def oneOrMore : Multiplicity := ⟨.one, .many⟩
def zeroOrMore : Multiplicity := ⟨.zero, .many⟩
end Multiplicity

/-- 関係に多重度制約が課されたときに集合間の対応関係 R ⊆ X × Y が満たすべき述語 -/
def SatisfiesMultiplicity {X Y : Type*} (m : Multiplicity) (R : X → Y → Prop) : Prop :=
  let totalCond := match m.lower with
    | .zero => True
    | .one => ∀ x : X, ∃ y : Y, R x y
  let funcCond := match m.upper with
    | .one => ∀ x : X, ∀ y₁ y₂ : Y, R x y₁ → R x y₂ → y₁ = y₂
    | .many => True
  totalCond ∧ funcCond

universe u v

/-- 公理 C-2: 関連クラススパン（A ←[p₁]— R —[p₂]→ B）の集合論的実現 -/
structure AssocSpan (X : Type u) (Y : Type v) where
  Carrier : Type (max u v)
  p₁ : Carrier → X
  p₂ : Carrier → Y
  /-- 識別子一意性（ペア (x, y) に対して関連インスタンスが一意に決まる） -/
  unique_pair : ∀ r₁ r₂ : Carrier, p₁ r₁ = p₁ r₂ → p₂ r₁ = p₂ r₂ → r₁ = r₂

/-- n項関係（任意個のドメイン X : Fin n → Type u 上の関係）を表す n脚スパン -/
structure NaryAssocSpan {n : ℕ} (X : Fin n → Type u) where
  Carrier : Type u
  proj : (k : Fin n) → Carrier → X k
  unique_tuple : ∀ r₁ r₂ : Carrier, (∀ k : Fin n, proj k r₁ = proj k r₂) → r₁ = r₂

end OrdoFormaEst.Paper1
