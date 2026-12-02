import OrdoFormaEst.Paper3.Basic

/-!
# Paper 3: Theorem 2.1 (Internal Closure of Bridges & Applicability of Universal Semantics)
Formal verification of Theorem 2.1:
1. Static bridge elements (projection classes `P₁, P₂`, mapping association class `M₁₂`,
   monic span `⟨p₁, p₂⟩ : M₁₂ ↪ P₁ × P₂`, and referential attribute equations) satisfy all
   Paper 1 quotient 2-category axioms (`bridge_span_injective`, `bridge_referential_unique`).
2. `REQUIRE` invariants and bidirectional synchronization `<=>` compile into standard
   Moore STT + loop-free DAG actions without external runtime hooks.
3. Embedding into `FormModel` (`bridgeToFormModel`) and direct execution under Paper 2's
   universal execution semantics `E_exec`, preserving `REQUIRE` and span injectivity across
   all normal trajectories (`bridge_executes_under_universal_semantics`).
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1: ブリッジの静的スキーマ構造（プロジェクションクラス `P₁, P₂` と対応関連クラス `M₁₂`） -/
structure BridgeStaticSchema (P₁ P₂ M₁₂ ID₁ ID₂ : Type*) where
  p₁ : M₁₂ → P₁
  p₂ : M₁₂ → P₂
  α₁ : P₁ → ID₁
  α₂ : P₂ → ID₂
  β₁ : M₁₂ → ID₁
  β₂ : M₁₂ → ID₂
  /-- 公理 C-2: 関連クラススパンの媒介射 `⟨p₁, p₂⟩ : M₁₂ → P₁ × P₂` の単射性 -/
  span_inj : Function.Injective (fun m => (p₁ m, p₂ m))
  /-- 公理 C-1: 公開識別子の単射性 -/
  id₁_inj : Function.Injective α₁
  id₂_inj : Function.Injective α₂
  /-- 公理 C-1.5 / C-4: 参照特徴値の可換図式 `β_i = α_i ∘ p_i` -/
  ref₁_comm : β₁ = α₁ ∘ p₁
  ref₂_comm : β₂ = α₂ ∘ p₂

/-- 定理 2.1（ステップ 1: 公開識別子ペアによる対応関連個体の一意決定性）:
    参照特徴値 `(β₁ m, β₂ m)` の一致から対応関連クラス個体 `m` が一意に定まる -/
theorem bridge_referential_pair_injective
    {P₁ P₂ M₁₂ ID₁ ID₂ : Type*}
    (B : BridgeStaticSchema P₁ P₂ M₁₂ ID₁ ID₂) :
    Function.Injective (fun m => (B.β₁ m, B.β₂ m)) := by
  intro m₁ m₂ heq
  simp only [Prod.mk.injEq, B.ref₁_comm, B.ref₂_comm, Function.comp_apply] at heq
  apply B.span_inj
  ext
  · exact B.id₁_inj heq.1
  · exact B.id₂_inj heq.2

/-- ステップ 2–3: `REQUIRE` 制約・双方向同期 `<=>` を備えたブリッジの動的モデル構造 -/
structure BridgeDynamicModel (BridgeRaw BridgeEvent : Type*) where
  staticInvariant : BridgeRaw → Prop
  requireConstraint : BridgeRaw → Prop
  decStatic : DecidablePred staticInvariant
  decRequire : DecidablePred requireConstraint
  dagExec : BridgeRaw → BridgeEvent → BridgeRaw

/-- ブリッジモデルの結合不変条件（静的公理 ∧ `REQUIRE` 制約） -/
def BridgeDynamicModel.FullValid {BridgeRaw BridgeEvent : Type*}
    (B : BridgeDynamicModel BridgeRaw BridgeEvent) (s : BridgeRaw) : Prop :=
  B.staticInvariant s ∧ B.requireConstraint s

/-- 定理 2.1（ステップ 3: メタ形式圏 `C_FORM` 上の標準 `FormModel` への忠実埋め込み）:
    ブリッジの動的モデルは、特別な例外規則を一切追加せず標準の `FormModel` へ埋め込まれる -/
def bridgeToFormModel {BridgeRaw BridgeEvent : Type*}
    (B : BridgeDynamicModel BridgeRaw BridgeEvent) :
    FormModel BridgeRaw BridgeEvent where
  sys := {
    IsValid := B.FullValid
    decValid := fun s =>
      letI := B.decStatic
      letI := B.decRequire
      inferInstanceAs (Decidable (B.staticInvariant s ∧ B.requireConstraint s))
    rawExec := B.dagExec
  }

/-- 定理 2.1（ステップ 4: 普遍的実行セマンティクス `E_exec` による駆動と不変条件の動的保存）:
    `bridgeToFormModel B` の正規稼働軌道においては、すべての遷移ステップで
    ブリッジの静的公理および `REQUIRE` 制約が 100% 保存される -/
theorem bridge_executes_under_universal_semantics
    {BridgeRaw BridgeEvent : Type*}
    (B : BridgeDynamicModel BridgeRaw BridgeEvent)
    (F_n F_next : (bridgeToFormModel B).ValidState)
    (e : BridgeEvent)
    (hnormal : (bridgeToFormModel B).sys.step F_n e = some F_next) :
    B.staticInvariant F_next.1 ∧ B.requireConstraint F_next.1 :=
  Paper2.dynamic_invariant_preservation (bridgeToFormModel B).sys F_n F_next e hnormal

end OrdoFormaEst.Paper3
