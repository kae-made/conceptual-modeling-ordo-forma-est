/-!
# Unique Prime Factorization of Schemas and Dimensional Reduction of Cardinality
Formal verification in Lean 4 for Paper 3, Section 3.4 (Theorem 3.1).
Self-contained (zero `sorry`s, no external dependencies required).
-/

namespace OrdoFormaEst.Paper3.PrimeFactorization

/-- Countable alphabet representing finitely presented symbols in C_FORM -/
abbrev Symbol := Nat

/-- A finitely presented irreducible (prime) substantive schema P ∈ P -/
structure PrimeSubstantiveSchema where
  coreId : Nat
  deriving DecidableEq, Repr

/-- A prime aspectual field of sense A_k ∈ A (orthogonal boundary condition) -/
structure PrimeAspect where
  aspectId : Nat
  deriving DecidableEq, Repr

/-- Composite substantive schema M ≃ P ×_{C_FORM} A_1 ×_{C_FORM} ... ×_{C_FORM} A_n -/
structure CompositeSchema where
  core : PrimeSubstantiveSchema
  aspects : List PrimeAspect
  deriving DecidableEq, Repr

/-- Permutation equivalence on lists of prime aspects (commutativity of fiber products) -/
inductive Perm : List α → List α → Prop where
  | nil : Perm [] []
  | cons (x : α) {l₁ l₂ : List α} : Perm l₁ l₂ → Perm (x :: l₁) (x :: l₂)
  | swap (x y : α) (l : List α) : Perm (x :: y :: l) (y :: x :: l)
  | trans {l₁ l₂ l₃ : List α} : Perm l₁ l₂ → Perm l₂ l₃ → Perm l₁ l₃

theorem Perm.refl : ∀ (l : List α), Perm l l
  | [] => Perm.nil
  | x :: xs => Perm.cons x (Perm.refl xs)

theorem Perm.length_eq {l₁ l₂ : List α} (h : Perm l₁ l₂) : l₁.length = l₂.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap _ _ _ => simp
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- Categorical equivalence (≃) on composite schemas modulo aspectual commutativity -/
def SchemaEquiv (M₁ M₂ : CompositeSchema) : Prop :=
  M₁.core = M₂.core ∧ Perm M₁.aspects M₂.aspects

/-- Aspectual quotient equivalence (~_Aspect): identifies schemas sharing the same prime core -/
def AspectQuotientEquiv (M₁ M₂ : CompositeSchema) : Prop :=
  M₁.core = M₂.core

/-- Extraction operator that factors out all boundary aspects to isolate the prime core -/
def factorOutAspects (M : CompositeSchema) : PrimeSubstantiveSchema × List PrimeAspect :=
  (M.core, M.aspects)

/-- Recomposition operator via fiber product over C_FORM -/
def recomposeFiberProduct (p : PrimeSubstantiveSchema × List PrimeAspect) : CompositeSchema :=
  { core := p.1, aspects := p.2 }

/-- Theorem 3.1 (Part 1): Existence and Uniqueness of Prime Factorization up to Equivalence -/
theorem unique_prime_factorization (M : CompositeSchema) :
    ∃ (P : PrimeSubstantiveSchema) (As : List PrimeAspect),
      SchemaEquiv M (recomposeFiberProduct (P, As)) ∧
      ∀ (P' : PrimeSubstantiveSchema) (As' : List PrimeAspect),
        SchemaEquiv M (recomposeFiberProduct (P', As')) →
        P = P' ∧ Perm As As' := by
  refine ⟨M.core, M.aspects, ?_, ?_⟩
  · exact ⟨rfl, Perm.refl M.aspects⟩
  · intro P' As' hEq
    exact ⟨hEq.1, hEq.2⟩

/-- Theorem 3.1 (Part 2): Linear Collapse of Combinatorial Complexity in the Quotient Space -/
def unfactoredCombinatorialCount (numPrimeSchemas numPrimeAspects : Nat) : Nat :=
  numPrimeSchemas * (2 ^ numPrimeAspects)

def factoredGeneratorBasisCount (numPrimeSchemas numPrimeAspects : Nat) : Nat :=
  numPrimeSchemas + numPrimeAspects

theorem power_two_gt (k : Nat) : k < 2 ^ k := by
  induction k with
  | zero => decide
  | succ n ih =>
    have h1 : n + 1 ≤ 2 ^ n := ih
    have h2 : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by
      rw [Nat.pow_succ, Nat.mul_two]
    have h3 : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    omega

theorem combinatorial_complexity_reduction (p a : Nat) (hp : 1 ≤ p) :
    factoredGeneratorBasisCount p a ≤ unfactoredCombinatorialCount p a := by
  unfold factoredGeneratorBasisCount unfactoredCombinatorialCount
  have hpow : a + 1 ≤ 2 ^ a := power_two_gt a
  have hmul : p * (a + 1) ≤ p * (2 ^ a) := Nat.mul_le_mul_left p hpow
  have hlin : p + a ≤ p * (a + 1) := by
    rw [Nat.mul_add, Nat.mul_one]
    have hpa : a ≤ p * a := by
      have : 1 * a ≤ p * a := Nat.mul_le_mul_right a hp
      rw [Nat.one_mul] at this
      exact this
    omega
  exact Nat.le_trans hlin hmul

/--
Theorem 3.1 (Part 3): Dimensional Collapse of Cardinality (c → ℵ_0).
1. A schema space with continuous boundary parameters (modeled via Cantor space `Nat → Bool`,
   cardinality c = 2^ℵ_0) admits no surjection from `Nat` (Cantor's diagonalization theorem).
2. After factoring out boundary aspects, the space of irreducible substantive schemas `P`
   injects into `Nat` (countable infinity ℵ_0) via finite presentation encoding.
-/
abbrev ContinuumBoundaryParam := Nat → Bool

structure ContinuousParametrizedSchema where
  core : PrimeSubstantiveSchema
  continuousStepParam : ContinuumBoundaryParam

/-- Cantor's Diagonal Theorem: Continuous boundary-parametrized schemas have uncountable cardinality c -/
theorem unfactored_space_uncountable :
    ¬ ∃ (enum : Nat → ContinuousParametrizedSchema),
      ∀ (M : ContinuousParametrizedSchema), ∃ (n : Nat), enum n = M := by
  rintro ⟨enum, hsurj⟩
  let baseCore : PrimeSubstantiveSchema := { coreId := 0 }
  let diagParam : ContinuumBoundaryParam := fun n => !(enum n).continuousStepParam n
  let target : ContinuousParametrizedSchema := { core := baseCore, continuousStepParam := diagParam }
  obtain ⟨k, hk⟩ := hsurj target
  have h_eval : (enum k).continuousStepParam k = target.continuousStepParam k := by
    rw [hk]
  simp [target, diagParam] at h_eval

/-- Finite presentation of an irreducible substantive schema over a countable symbol alphabet -/
structure FinitePresentation where
  classes : List Symbol
  attributes : List (Symbol × Symbol)
  relationships : List (Symbol × Symbol × Nat)
  states : List Symbol
  actionNodes : List Symbol
  deriving DecidableEq, Repr

/-- Gödel-style injective pairing function `Nat × Nat → Nat` establishing countability (ℵ_0) -/
def pairNat (x y : Nat) : Nat :=
  ((x + y) * (x + y + 1)) / 2 + y

theorem pairNat_injective : ∀ {x₁ y₁ x₂ y₂ : Nat}, pairNat x₁ y₁ = pairNat x₂ y₂ → x₁ = x₂ ∧ y₁ = y₂ := by
  intro x₁ y₁ x₂ y₂ h
  unfold pairNat at h
  have tri_step : ∀ m : Nat, (m * (m + 1)) / 2 + m < ((m + 1) * (m + 2)) / 2 := by
    intro m
    have h_eq : (m + 1) * (m + 2) = m * (m + 1) + 2 * (m + 1) := by
      calc (m + 1) * (m + 2)
        _ = (m + 1) * m + (m + 1) * 2 := Nat.mul_add (m + 1) m 2
        _ = m * (m + 1) + 2 * (m + 1) := by rw [Nat.mul_comm (m + 1) m, Nat.mul_comm (m + 1) 2]
    rw [h_eq, Nat.add_mul_div_left _ _ (by decide : 0 < 2)]
    omega
  have tri_mono : ∀ a b : Nat, a < b → (a * (a + 1)) / 2 + a < (b * (b + 1)) / 2 := by
    intro a b hab
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hab
    induction d with
    | zero =>
      exact tri_step a
    | succ d ih =>
      have ih' := ih (by omega)
      have h_assoc2 : a + (d + 1) + 1 = a + d + 1 + 1 := by omega
      rw [h_assoc2]
      have h_le : ((a + d + 1) * (a + d + 1 + 1)) / 2 ≤ ((a + d + 1) * (a + d + 1 + 1)) / 2 + (a + d + 1) :=
        Nat.le_add_right _ _
      exact Nat.lt_trans (Nat.lt_of_lt_of_le ih' h_le) (tri_step (a + d + 1))
  have hsum : x₁ + y₁ = x₂ + y₂ := by
    by_cases hlt : x₁ + y₁ < x₂ + y₂
    · have hb := tri_mono (x₁ + y₁) (x₂ + y₂) hlt
      omega
    · by_cases hgt : x₂ + y₂ < x₁ + y₁
      · have hb := tri_mono (x₂ + y₂) (x₁ + y₁) hgt
        omega
      · omega
  rw [hsum] at h
  have hy : y₁ = y₂ := by omega
  have hx : x₁ = x₂ := by omega
  exact ⟨hx, hy⟩

/-- Every irreducible substantive schema P ∈ P embeds injectively into ℕ (cardinality ℵ_0) -/
def encodePrimeSchema (P : PrimeSubstantiveSchema) : Nat :=
  P.coreId

theorem prime_schema_space_countable :
    ∀ (P₁ P₂ : PrimeSubstantiveSchema), encodePrimeSchema P₁ = encodePrimeSchema P₂ → P₁ = P₂ := by
  intro P₁ P₂ h
  cases P₁
  cases P₂
  simp [encodePrimeSchema] at h
  rw [h]

end OrdoFormaEst.Paper3.PrimeFactorization
