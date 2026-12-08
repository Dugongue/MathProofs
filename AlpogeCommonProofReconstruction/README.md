# A reconstruction of the common proof behind the December 2026 announcement (index)

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

Input: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz
(41 Lean statement files, every proof omitted). The announcement lists abc (uniform, Szpiro), effective
Roth/subspace, effective Mordell/Shafarevich, Vojta/Bombieri–Lang, effective Zilber–Pink for mixed Shimura
varieties, a candidate notion of absolute shtuka, a new proof of ERH/Artin/Dedekind "via Stepanov", and
corollaries; it says everything followed once "the right definition" was found.

## Component packages

| Package | Question | Main conclusion |
|---|---|---|
| [SharpArakelovDiophantineDAG](../SharpArakelovDiophantineDAG/) | master Diophantine statement | sharp arithmetic Arakelov (Milnor–Wood) inequality h ≤ (a+ε)χ(F,S)+C |
| [StepanovRouteERHArtinDedekind](../StepanovRouteERHArtinDedekind/) | the L-function side | Bombieri–Stepanov transported to Spec O_K; Siegel zeros sit in the lower-bound step |
| [AbsoluteShtukaRequirementsAndCandidates](../AbsoluteShtukaRequirementsAndCandidates/) | the definition | Frobenius lift + log-connection N with Nφ_m = mφ_mN on a Habiro/prismatic-type self-product |
| [ZilberPinkStatementForensics](../ZilberPinkStatementForensics/) | statement fingerprints, ZP | constant ladder fixes the proof order; ZP = effective Pila–Zannier |

## The reconstructed architecture (one paragraph)

The new definition equips Spec O_F with what a curve over a finite field has: a Frobenius-type self-map on a
self-product (needed by Stepanov's method) and an absolute log-derivation with a Kodaira–Spencer map of degree
χ(F,S) = (log|d_F| + Σ_S log Nv)/[F:Q] (needed by the function-field proofs of Szpiro/abc). These are one
structure, because any absolute derivative of the integers must be a Frobenius lift (Joyal, Buium). The
Kodaira–Spencer half gives a sharp arithmetic Arakelov inequality whose instances are abc (slope 1 on M_{0,4}),
sharp Mordell (slope 1 on M_{g,n}), the Faltings height bound (slope g/2) and arithmetic BMY (slope 4g+2, giving
Szpiro's 6 at g=1); restriction to fibres gives Vojta for curves, hence effective Mordell, Siegel, Shafarevich,
Roth, subspace, Skolem. The Frobenius half runs Stepanov's auxiliary-polynomial argument on the twisted
self-product to bound Chebotarev counts, giving ERH for Dedekind zetas, then Artin holomorphy (poles on the line
removed by a converse theorem) and Dedekind as a corollary. Effective Zilber–Pink then follows the Pila–Zannier
strategy: uniform Bombieri–Lang on level covers for large Galois orbits, effective Brauer–Siegel from ERH+Artin
for special points, and a Pila–Wilkie-shaped count. The Ackermann constants in the statements (level − 12 =
number of nested descent steps; Bombieri–Lang 19 → pure ZP 22, uniform BL 23 → mixed ZP 26) match this order.

## Agreement and tension between the four analyses

- Agreement: A and D independently identify the same master inequality (confidence 0.45 and 0.6); C finds the
  BMY constants equal the characteristic-0 function-field Kodaira–Spencer constants exactly; B and C both need a
  Frobenius-twisted self-product, and C's candidate supplies one.
- Tension 1 (archimedean input): one statement file assumes Kobayashi hyperbolicity before a height bound, so an
  archimedean Schwarz-lemma / log-derivative lemma is needed; the candidate definition does not supply it.
- Tension 2 (higher dimension): Vojta / Bombieri–Lang in dimension ≥ 2 is open even over C(t), so a pure
  function-field transport cannot give item 4; the proof must use structure special to Z (plausibly the Frobenius
  half), which is the weakest point of the whole reconstruction.
- Tension 3: the released abc is too weak in the degree aspect to give "no Siegel zeros" (Granville–Stark), which
  is consistent with ERH being proved by the separate Stepanov half.

## Proved along the way (elementary, by the component packages)

- Artin holomorphy implies the compositum form of the Dedekind conjecture.
- A one-sided Chebotarev bound gives RH except for real zeros (Landau-type argument).
- The released abc constant gives only log c ≤ (1 + O(1/log₃ rad)) log rad.
- Sharp Mordell at (g, n+1), restricted to a fibre, gives Vojta's inequality for curves uniformly in the curve.
- The λ-structure of Z alone yields no Mason-type Wronskian; Mason's argument along the q-line loses exponentially.
- log Φ_n(1) = Λ(n) (n > 1), so ψ(x) is a diagonal-times-cyclotomic intersection number on Spec Z[q].

## Falsifiable predictions (consequences the reconstruction expects, not announced)

Artin's primitive-root conjecture; effective Siegel / Brauer–Siegel and polynomial least prime in Chebotarev
classes; effective Shafarevich for abelian varieties; effective André–Oort and large Galois orbits for all Shimura
types (including E₆, E₇); an arithmetic Ax–Schanuel; truncated Griffiths/Nevanlinna analogues. Not expected:
simplicity of zeros, Zilber–Pink uniform in families, positivity for the order-6 critical class.

## Credits

L. Alpöge and coauthor (announcement and statements). Classical inputs: Parshin, Vojta, Tan, Miyaoka, Szpiro,
Mason–Stothers, Kodaira–Spencer, Faltings, Peters, McQuillan, Yamanoi, Stepanov, Bombieri, Weil, Stark, Booker,
Krishnamurthy, Pila, Zannier, Wilkie, Habegger, Binyamini, Daw, Joyal, Buium, Borger, Connes, Consani, Scholze.
