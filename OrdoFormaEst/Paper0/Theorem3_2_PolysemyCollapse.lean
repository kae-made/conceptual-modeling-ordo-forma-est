import OrdoFormaEst.Paper0.Basic

/-!
# Paper 0: Theorem 3.2 (Degeneration to Identity Morphism & Collapse of Meaning via Polysemy)
Formal verification of Theorem 3.2:
1. Polysemous labeling functor `L : C_sem ⥤ C_lex` identifying distinct contextual objects
   `A ≠ B` (`L.obj A = L.obj B = w`).
2. Folding of a non-trivial semantic link `R : A ⟶ B` into a self-loop on `w`
   (and collapse of relational span projections onto the diagonal `w × w`).
3. Degeneration to the identity morphism `𝟙 w` when contextual distinctions are quotiented out.
4. Violation of Proposition 2.3 (`SatisfiesNonTriviality`) and collapse of the meaning field.
-/

namespace OrdoFormaEst.Paper0

open CategoryTheory

universe u₁ u₂ v₁ v₂

/-- ステップ 1–2a: 多義的ラベリング関手による意味的リンクの自己ループ化:
    異なる対象 `A ≠ B` が同一の語彙ラベル `w` へ写されるとき、
    `A` から `B` への任意の関係射 `R : A ⟶ B` は `w` 上の自己準同型（自己ループ `w ⟶ w`）へ折り畳まれる -/
def polysemousSelfLoop
    {C_sem : Type u₁} [Category.{v₁} C_sem]
    {C_lex : Type u₂} [Category.{v₂} C_lex]
    (L : C_sem ⥤ C_lex)
    {A B : C_sem} {w : C_lex}
    (hA : L.obj A = w) (hB : L.obj B = w)
    (R : A ⟶ B) : w ⟶ w :=
  eqToHom hA.symm ≫ L.map R ≫ eqToHom hB

/-- ステップ 2b: スパン表現における対角線への潰れ（左射影と右射影の一致）:
    多義的ラベリング `ℓ : A ⊕ B → Lex` が異なる文脈 `A, B` に同一の語彙ラベル `w` を割り当てるとき、
    元の非自明なスパン `A ← R → B` から誘導されるラベル上のスパンは対角線上に潰れ、
    命題 2.3（`SpanNonDiagonal`）を破る -/
theorem polysemy_collapses_span_to_diagonal
    {A B R Lex : Type*} (ℓ : A ⊕ B → Lex) {w : Lex}
    (hA : ∀ a : A, ℓ (.inl a) = w)
    (hB : ∀ b : B, ℓ (.inr b) = w)
    (S : SemanticSpan A R B) :
    let S_lex : SemanticSpan Lex R Lex :=
      { projLeft := fun r => ℓ (.inl (S.projLeft r)),
        projRight := fun r => ℓ (.inr (S.projRight r)) }
    ¬ SpanNonDiagonal S_lex := by
  intro S_lex ⟨r, hne⟩
  apply hne
  exact (hA (S.projLeft r)).trans (hB (S.projRight r)).symm

/-- ステップ 3: 文脈差異の喪失による恒等射 `𝟙 w` への縮退:
    商圏化によって単一ラベル `w` 上の文脈差異が消去されたとき（`Subsingleton (w ⟶ w)`）、
    折り畳まれた自己ループ射は恒等射 `𝟙 w` に厳密に縮退する -/
theorem polysemy_degenerates_to_identity
    {C_sem : Type u₁} [Category.{v₁} C_sem]
    {C_lex : Type u₂} [Category.{v₂} C_lex]
    (L : C_sem ⥤ C_lex)
    {A B : C_sem} {w : C_lex}
    (hA : L.obj A = w) (hB : L.obj B = w)
    (h_no_context : Subsingleton (w ⟶ w))
    (R : A ⟶ B) :
    polysemousSelfLoop L hA hB R = 𝟙 w :=
  Subsingleton.elim _ _

/-- ステップ 4（定理 3.2: 命題 2.3 の非自明性条件の破綻と意味の崩壊）:
    恒等射 `𝟙 w` へ縮退した関係射は命題 2.3（`SatisfiesNonTriviality`）を破り、
    意味の場が非自明な構造として存続することを不可能にする（始対象 0 への崩壊） -/
theorem polysemy_collapses_meaning_field
    {C_sem : Type u₁} [Category.{v₁} C_sem]
    {C_lex : Type u₂} [Category.{v₂} C_lex]
    (L : C_sem ⥤ C_lex)
    {A B : C_sem} {w : C_lex}
    (hA : L.obj A = w) (hB : L.obj B = w)
    (h_no_context : Subsingleton (w ⟶ w))
    (R : A ⟶ B) :
    ¬ SatisfiesNonTriviality w w (polysemousSelfLoop L hA hB R) := by
  intro h_nontriv
  have h_id := polysemy_degenerates_to_identity L hA hB h_no_context R
  exact h_nontriv rfl h_id

end OrdoFormaEst.Paper0
