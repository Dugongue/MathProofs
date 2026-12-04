# Lean certificate for the combined consequence

The Lean kernel checked the following propositional assembly and a comparison to its frozen statement. The theorem takes the displayed complexity and arithmetic implications as premises. Its axiom audit is empty.

```lean
import Init

namespace HypoWorldsRevival

def Implications
    (pBqp pBpp pRp pZpp pNp npInBqp colourInBqp
      signedReduces signedP ordinaryP randomizedReduces mcspP mktpP
      pitP finiteFieldFactorP nonresidueP : Prop) : Prop :=
  (pBqp → pBpp) ∧ (pBpp → pRp) ∧ (pRp → pZpp) ∧
  (pBpp → pitP) ∧ (pBpp → finiteFieldFactorP) ∧ (finiteFieldFactorP → nonresidueP) ∧
  (pBqp → npInBqp → pNp) ∧ (pNp → npInBqp) ∧ (colourInBqp ↔ npInBqp) ∧
  (pNp → signedP) ∧ (mcspP → pRp → signedP) ∧ (mktpP → pZpp → signedP) ∧
  (randomizedReduces → ordinaryP → pBpp → signedP) ∧ (signedP → signedReduces)

theorem trustedWorldPortfolio
    {pBqp pBpp pRp pZpp pNp npInBqp colourInBqp
      signedReduces signedP ordinaryP randomizedReduces mcspP mktpP
      pitP finiteFieldFactorP nonresidueP : Prop}
    (edges : Implications pBqp pBpp pRp pZpp pNp npInBqp colourInBqp
      signedReduces signedP ordinaryP randomizedReduces mcspP mktpP
      pitP finiteFieldFactorP nonresidueP)
    (hypothesis : pBqp) :
    (pBpp ∧ pRp ∧ pZpp ∧ pitP ∧ finiteFieldFactorP ∧ nonresidueP) ∧
    ((npInBqp ↔ pNp) ∧ (colourInBqp ↔ pNp)) ∧
    (¬signedReduces → ¬pNp ∧ ¬mcspP ∧ ¬mktpP ∧
      (randomizedReduces → ¬ordinaryP) ∧ (ordinaryP → ¬randomizedReduces)) := by
  obtain ⟨toBpp, toRp, toZpp, toPit, toFactors, toNonresidue, toNp, toNpInBqp,
    toColour, signedFromNp, signedFromMcsp, signedFromMktp, signedFromRandomized, reduction⟩ :=
    edges
  have bpp := toBpp hypothesis
  have rp := toRp bpp
  have zpp := toZpp rp
  have factors := toFactors bpp
  have npEquiv : npInBqp ↔ pNp := ⟨toNp hypothesis, toNpInBqp⟩
  refine ⟨⟨bpp, rp, zpp, toPit bpp, factors, toNonresidue factors⟩,
    ⟨npEquiv, toColour.trans npEquiv⟩, ?_⟩
  intro strict
  have notSignedP : ¬signedP := fun signed => strict (reduction signed)
  exact ⟨fun np => notSignedP (signedFromNp np),
    fun mcsp => notSignedP (signedFromMcsp mcsp rp),
    fun mktp => notSignedP (signedFromMktp mktp zpp),
    fun randomized ordinary => notSignedP (signedFromRandomized randomized ordinary bpp),
    fun ordinary randomized => notSignedP (signedFromRandomized randomized ordinary bpp)⟩

end HypoWorldsRevival
```
