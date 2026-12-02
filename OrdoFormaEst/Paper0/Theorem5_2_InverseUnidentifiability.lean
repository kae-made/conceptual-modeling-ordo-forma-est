import OrdoFormaEst.Paper0.Basic

/-!
# Paper 0: Theorem 5.2 (Inverse Unidentifiability from Observation)
Formal verification of Theorem 5.2:
1. Formalization of a Universe configuration (`UniverseConfig`) consisting of visible
   boundary fields, hidden unobserved fields, and internal bridges, together with the
   observation projection `observe : UniverseConfig → Phenomenon`.
2. Non-triviality of fibers via hidden sectors (`hidden_sector_preserves_observation`):
   attaching an unobserved field strictly changes the universe (`U₁ ≠ U₂`) while
   preserving the observed phenomenon (`observe U₁ = observe U₂`).
3. Non-injectivity of `observe` (`observe_not_injective`) and mathematical impossibility
   of any unique inverse reconstruction map `inv : Phenomenon → UniverseConfig`
   (`no_inverse_reconstruction_from_observation`).
-/

namespace OrdoFormaEst.Paper0

/-- 意味の場の仕様（クラス数と識別子数による特徴づけ） -/
structure FieldSpec where
  classCount : ℕ
  idCount : ℕ
  deriving DecidableEq, Repr

/-- 観測境界上で体験される現象（ユニバースの内包） -/
structure Phenomenon where
  boundarySignature : List FieldSpec
  deriving DecidableEq, Repr

/-- 実在のユニバース構成:
    観測境界に接続された意味の場群 `visible`、未観測セクター `hidden`、およびブリッジ数 `bridgeCount` -/
structure UniverseConfig where
  visible : List FieldSpec
  hidden : List FieldSpec
  bridgeCount : ℕ
  deriving DecidableEq, Repr

/-- ステップ 1: 観測プロセスとしての射影 `Π_obs : UniverseConfig → Phenomenon` -/
def observe (U : UniverseConfig) : Phenomenon :=
  { boundarySignature := U.visible }

/-- ステップ 2: 隠れた未観測セクター `S_hid` と隠れた実在ブリッジの付加操作 -/
def addHiddenSector (U : UniverseConfig) (S_hid : FieldSpec) : UniverseConfig :=
  { visible := U.visible,
    hidden := S_hid :: U.hidden,
    bridgeCount := U.bridgeCount + 1 }

/-- 補題 2a: 隠れた未観測セクターを付加するとユニバース構造は厳密に変化する（`U ≠ addHiddenSector U S_hid`） -/
theorem addHiddenSector_ne (U : UniverseConfig) (S_hid : FieldSpec) :
    addHiddenSector U S_hid ≠ U := by
  intro h
  have hbridge : U.bridgeCount + 1 = U.bridgeCount :=
    congrArg UniverseConfig.bridgeCount h
  exact Nat.succ_ne_self U.bridgeCount hbridge

/-- 補題 2b: 隠れた未観測セクターを付加しても観測される現象（内包）は完全に不変である -/
theorem hidden_sector_preserves_observation (U : UniverseConfig) (S_hid : FieldSpec) :
    observe (addHiddenSector U S_hid) = observe U :=
  rfl

/-- ステップ 3: 内部境界の再分割（単一スキーマ vs 複数スキーマ＋ブリッジ結合）による観測的縮退 -/
theorem internal_split_preserves_observation
    (vis : List FieldSpec) (hid₁ hid₂ : List FieldSpec) (b₁ b₂ : ℕ) :
    observe { visible := vis, hidden := hid₁, bridgeCount := b₁ } =
    observe { visible := vis, hidden := hid₂, bridgeCount := b₂ } :=
  rfl

/-- ステップ 4a: 観測射影 `Π_obs` は単射ではない（異なるユニバースが同一の現象を生成する） -/
theorem observe_not_injective : ¬ Function.Injective observe := by
  intro hinj
  let U₁ : UniverseConfig := { visible := [⟨1, 1⟩], hidden := [], bridgeCount := 0 }
  let U₂ : UniverseConfig := addHiddenSector U₁ ⟨2, 1⟩
  have hobs : observe U₂ = observe U₁ := hidden_sector_preserves_observation U₁ ⟨2, 1⟩
  exact addHiddenSector_ne U₁ ⟨2, 1⟩ (hinj hobs)

/-- 定理 5.2（観測からの逆算不可能性）:
    観測された現象データ `P : Phenomenon` のみから、元のユニバース全体の構造を
    一意に復元するいかなる逆写像 `inv : Phenomenon → UniverseConfig` も存在しない -/
theorem no_inverse_reconstruction_from_observation :
    ¬ ∃ inv : Phenomenon → UniverseConfig, ∀ U : UniverseConfig, inv (observe U) = U := by
  rintro ⟨inv, hinv⟩
  apply observe_not_injective
  intro U₁ U₂ hobs
  rw [← hinv U₁, ← hinv U₂, hobs]

end OrdoFormaEst.Paper0
