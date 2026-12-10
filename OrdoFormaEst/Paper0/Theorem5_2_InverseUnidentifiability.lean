import OrdoFormaEst.Paper0.Basic

/-!
# Paper 0: Theorem 5.2 (Inverse Unidentifiability from Observation)
Formal verification of Theorem 5.2 on an abstract `UniverseConfig` model:
1. Visible-sector subdivision (`splitVisibleSector`) changes the universe while
   preserving `observe`.
2. Adjoining an unconnected hidden sector (`addHiddenSector`) likewise preserves
   `observe`.
3. Non-injectivity of `observe` (`observe_not_injective`) and non-existence of a
   left inverse `inv : Phenomenon → UniverseConfig` (`no_left_inverse_from_observation`).
-/

namespace OrdoFormaEst.Paper0

structure FieldSpec where
  classCount : ℕ
  idCount : ℕ
  deriving DecidableEq, Repr

structure Phenomenon where
  boundarySignature : List FieldSpec
  deriving DecidableEq, Repr

structure UniverseConfig where
  visibleBoundary : List FieldSpec
  visibleSchemaCount : ℕ
  visibleBridgeCount : ℕ
  hidden : List FieldSpec
  hiddenBridgeCount : ℕ
  deriving DecidableEq, Repr

def observe (U : UniverseConfig) : Phenomenon :=
  { boundarySignature := U.visibleBoundary }

def splitVisibleSector (U : UniverseConfig) : UniverseConfig :=
  { U with
    visibleSchemaCount := U.visibleSchemaCount + 1,
    visibleBridgeCount := U.visibleBridgeCount + 1 }

theorem splitVisibleSector_ne (U : UniverseConfig) :
    splitVisibleSector U ≠ U := by
  intro h
  have hschema : U.visibleSchemaCount + 1 = U.visibleSchemaCount :=
    congrArg UniverseConfig.visibleSchemaCount h
  exact Nat.succ_ne_self U.visibleSchemaCount hschema

theorem splitVisibleSector_preserves_observation (U : UniverseConfig) :
    observe (splitVisibleSector U) = observe U :=
  rfl

def addHiddenSector (U : UniverseConfig) (S_hid : FieldSpec) : UniverseConfig :=
  { U with
    hidden := S_hid :: U.hidden,
    hiddenBridgeCount := U.hiddenBridgeCount + 1 }

theorem addHiddenSector_ne (U : UniverseConfig) (S_hid : FieldSpec) :
    addHiddenSector U S_hid ≠ U := by
  intro h
  have hbridge : U.hiddenBridgeCount + 1 = U.hiddenBridgeCount :=
    congrArg UniverseConfig.hiddenBridgeCount h
  exact Nat.succ_ne_self U.hiddenBridgeCount hbridge

theorem hidden_sector_preserves_observation (U : UniverseConfig) (S_hid : FieldSpec) :
    observe (addHiddenSector U S_hid) = observe U :=
  rfl

theorem observe_not_injective : ¬ Function.Injective observe := by
  intro hinj
  let U₁ : UniverseConfig :=
    { visibleBoundary := [⟨1, 1⟩],
      visibleSchemaCount := 1,
      visibleBridgeCount := 0,
      hidden := [],
      hiddenBridgeCount := 0 }
  let U₂ : UniverseConfig := splitVisibleSector U₁
  have hobs : observe U₂ = observe U₁ := splitVisibleSector_preserves_observation U₁
  exact splitVisibleSector_ne U₁ (hinj hobs)

theorem no_left_inverse_from_observation :
    ¬ ∃ inv : Phenomenon → UniverseConfig, ∀ U : UniverseConfig, inv (observe U) = U := by
  rintro ⟨inv, hinv⟩
  apply observe_not_injective
  intro U₁ U₂ hobs
  rw [← hinv U₁, ← hinv U₂, hobs]

theorem no_inverse_reconstruction_from_observation :
    ¬ ∃ inv : Phenomenon → UniverseConfig, ∀ U : UniverseConfig, inv (observe U) = U :=
  no_left_inverse_from_observation

end OrdoFormaEst.Paper0
