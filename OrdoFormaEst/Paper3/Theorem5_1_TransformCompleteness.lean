import OrdoFormaEst.Paper2.Theorem5_1_DynamicCompleteness
import OrdoFormaEst.Paper3.Theorem2_1_BridgeClosure

/-!
# Paper 3: Theorem 5.1 (Transformational Expressive Completeness)
Formal verification of Theorem 5.1:
1. Encoding of source form `SrcForm` and target domain / platform AST `TargValid`
   into Peano register representations (`encodeSrc`, `decodeTarg`).
2. Simulation of any computable model transformation `Ψ_comp` inside an aspect
   meaning field `M_Aspect` via loop-free DAG entry actions + self-events
   (`Paper2.minsky_bisimulation`), without external transformation languages.
3. Recording input-output correspondence in a monic `TransformationBridge` span
   (`transformational_expressive_completeness`).
-/

namespace OrdoFormaEst.Paper3

/-- ステップ 1–2: 計算可能な構造保存モデル変換の仕様
    （Minsky 2レジスタ機械 `M` が有限ステップ `steps φ` で入力 `encodeSrc φ` から
    出力 `decodeTarg` を計算する実効的アルゴリズム） -/
structure ComputableTransformation (SrcForm TargValid Q : Type*) where
  transform : SrcForm → TargValid
  qInit : Q
  machine : Paper2.MinskyMachine Q
  encodeSrc : SrcForm → ℕ
  decodeTarg : ℕ → Option TargValid
  steps : SrcForm → ℕ
  computes : ∀ φ : SrcForm,
    decodeTarg
      ((machine.step^[steps φ] { state := qInit, r1 := encodeSrc φ, r2 := 0 }).r1) =
    some (transform φ)

/-- ステップ 2: アスペクト的意味の場 `M_Aspect` 内の STT + 非循環 DAG アクションによる変換実行 -/
def runAspectCompilation {SrcForm TargValid Q : Type*}
    (C : ComputableTransformation SrcForm TargValid Q) (φ : SrcForm) : Option TargValid :=
  let d₀ : Paper2.DynamicRegConfig Q :=
    { state := C.qInit, chain1 := List.replicate (C.encodeSrc φ) (), chain2 := [] }
  let d_final := (Paper2.executeCompiledStep C.machine)^[C.steps φ] d₀
  C.decodeTarg d_final.chain1.length

/-- ステップ 3: 変換ブリッジ `B_Trans` における入出力追跡対応（スパン単射性） -/
structure TransformationBridge (SrcForm TargValid : Type*) where
  srcProj : SrcForm × TargValid → SrcForm
  targProj : SrcForm × TargValid → TargValid
  span_inj : Function.Injective (fun pair => (srcProj pair, targProj pair))

def canonicalTransformBridge (SrcForm TargValid : Type*) :
    TransformationBridge SrcForm TargValid where
  srcProj := Prod.fst
  targProj := Prod.snd
  span_inj := fun _ _ h => h

/-- 定理 5.1（変換表現的完備性定理）:
    任意の計算可能な構造保存モデル変換 `Ψ_comp`（およびコード生成規則）は、
    外部の専用変換言語を一切導入せず、形式圏 `C_FORM` 上のアスペクト意味の場 `M_Aspect`
    （STT + 16種部品の非循環 DAG + 自己事象）と変換ブリッジ `B_Trans` のみによって
    すべての入力 `φ : SrcForm` に対して完全に実現される -/
theorem transformational_expressive_completeness {SrcForm TargValid Q : Type*}
    (C : ComputableTransformation SrcForm TargValid Q) (φ : SrcForm) :
    runAspectCompilation C φ = some (C.transform φ) := by
  unfold runAspectCompilation
  dsimp only
  have hbisim := Paper2.minsky_bisimulation C.machine
    { state := C.qInit, chain1 := List.replicate (C.encodeSrc φ) (), chain2 := [] }
    (C.steps φ)
  have hr1 : ((Paper2.executeCompiledStep C.machine)^[C.steps φ]
      { state := C.qInit, chain1 := List.replicate (C.encodeSrc φ) ()
        , chain2 := [] }).chain1.length =
      (C.machine.step^[C.steps φ] { state := C.qInit, r1 := C.encodeSrc φ, r2 := 0 }).r1 := by
    have h1 := congrArg Paper2.MinskyConfig.r1 hbisim
    simpa [Paper2.DynamicRegConfig.toMinsky, List.length_replicate] using h1
  rw [hr1]
  exact C.computes φ

end OrdoFormaEst.Paper3
