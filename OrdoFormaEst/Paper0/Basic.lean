import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.EqToHom

/-!
# Paper 0: Basic Definitions
Foundation definitions for the ontology of distinction and relations:
- Semantic spans (`A ← R → B`) representing relational structure
- Proposition 2.3: Non-triviality / non-degeneracy condition of a meaning field
- Lexical labeling functor `L : C_sem ⥤ C_lex`.
-/

namespace OrdoFormaEst.Paper0

open CategoryTheory

universe u v w

/-- 意味的関係スパン `A ← R → B` -/
structure SemanticSpan (A R B : Type*) where
  projLeft : R → A
  projRight : R → B

/-- 命題 2.3（意味の場の非自明性条件）:
    非自明な関係射 `r : X ⟶ Y` は（同一対象上の）恒等射 `𝟙 X` と区別されなければならない -/
def SatisfiesNonTriviality {C : Type u} [Category.{v} C]
    (X Y : C) (r : X ⟶ Y) : Prop :=
  ∀ (h : X = Y), ¬ (h ▸ r = 𝟙 Y)

/-- スパン表現における命題 2.3（非対角条件）:
    すべての個体ペアが対角線 `(x, x)` に潰れていないこと -/
def SpanNonDiagonal {W R : Type*} (S : SemanticSpan W R W) : Prop :=
  ∃ r : R, S.projLeft r ≠ S.projRight r

end OrdoFormaEst.Paper0
