# Genus-one curves and the abelian local–global principle over Q^ab

Status: **written proof, not independently audited.**

Question. `LocalGlobalTransferForHilbertTenthOverQab` shows that Hilbert's tenth problem over Q^ab reduces to the local
fields A_p = Q̄ ∩ Q_p(μ_∞) under a local–global hypothesis LGP_ab: a geometrically integral variety over Q^ab with smooth
points over every henselization has a Q^ab-point. Is LGP_ab true for curves, starting with genus one?

Answer here. For genus-one curves, LGP_ab is **equivalent** to a capitulation statement: every element of the
Tate–Shafarevich group of an elliptic curve over an abelian number field dies in some larger abelian number field. The
p-primary part can only die in p-power abelian extensions. Over Q these are totally real and ramified only at p and at primes
≡ 1 mod p. The 2-part over Q capitulates in quadratic fields. The first open case is Ш(E/Q)[3], with Selmer's curve
3x³ + 4y³ + 5z³ = 0 as the test case. LGP_ab itself stays **open**.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | A class ξ over an abelian field F is locally trivial at every place of Q^ab iff ξ lies in Ш(E/F') for some abelian F' ⊃ F | PROVED |
| Thm 1.2 | LGP_ab for smooth projective genus-one curves over abelian fields ⇔ lim_{F'} Ш(E/F') = 0 over abelian F' (capitulation in Q^ab) | PROVED |
| Prop 2.1 | A class of order p^a killed by an abelian L ⊃ F is already killed by the p-part L_p (with [L_p : F] a power of p) | PROVED (corestriction) |
| Cor 2.2 | p-primary classes survive in every abelian extension of degree prime to p. Over Q with p odd, the only fields that can kill them are totally real p-power abelian fields ramified only at p and at primes q ≡ 1 mod p | PROVED |
| Prop 3.1 | Every class in Ш(E/Q)[2] dies in a quadratic field; every curve y² = f(x) over Q has infinitely many Q^ab-points | PROVED (elementary) |
| Ex 3.2 | Selmer's curve 3x³ + 4y³ + 5z³ = 0 is locally soluble at every place of Q^ab and has no point over any abelian field of degree prime to 3. LGP_ab predicts a point over a totally real 3-power abelian field. Cyclic cubic points coming from lines correspond to rational points on a K3 double plane branched along the dual sextic | OPEN (reduction only) |
| §4 | Route for odd p through the (1 − ζ_p)-isogeny on ker(Res_{L/Q}E → E) and Selmer control by ramified primes; needs a finiteness-of-Ш input | not carried out |
| — | LGP_ab for genus-one curves; LGP_ab; H10(Q^ab) | OPEN |

## Idea

A torsor has a point over a field exactly when its class dies there. Local conditions over Q^ab only involve finitely many
bad places, and each is met over a finite abelian field, so LGP_ab for genus one is the vanishing of the direct limit of
Tate–Shafarevich groups over abelian fields. Corestriction shows that degree prime to p never helps a p-primary class.
For odd p over Q, this forces the killing fields to be totally real, of p-power degree, with very restricted ramification.

## Open questions

1. Does Selmer's curve 3x³ + 4y³ + 5z³ = 0 have a point over some cyclic cubic field (equivalently, by Corollary 2.2 and
   cubic-point geometry, over a totally real 3-power abelian field)? Is the K3 double plane in Example 3.2 ever soluble over Q?
2. Capitulation of Ш(E/Q)[p] in cyclic degree-p fields for odd p, through Mazur–Rubin Selmer control of the twisted
   abelian varieties ker(Res_{L/Q}E → E). Can the finiteness input be avoided?
3. A class in some Ш(E/F) surviving every p-power abelian extension would refute LGP_ab and remove the conditional
   decidability route for H10(Q^ab).

## Credits

- E. Selmer, *The Diophantine equation ax³ + by³ + cz³ = 0*, Acta Math. 85 (1951) (Selmer's curve; used as cited).
- P. L. Clark, *Abelian points on algebraic curves*, arXiv:math/0604263, and G. Frey (Q^ab is not PAC): curves without
  Q^ab-points, all from local obstructions.
- B. Mazur and K. Rubin, *Ranks of twists of elliptic curves and Hilbert's tenth problem*, Invent. Math. 181 (2010) (the
  twisted abelian varieties and Selmer control used in the route of §4; nothing is claimed from it).
- J.-P. Serre, *Galois Cohomology* (cd Q^ab = 1, corestriction); Kronecker–Weber; Hasse–Weil.
- Builds on the repository package `LocalGlobalTransferForHilbertTenthOverQab`.

Lemma 1.1 and Proposition 2.1 are standard Galois-cohomology arguments; no priority is claimed. A web search found no
treatment of LGP_ab or of capitulation of Tate–Shafarevich groups in Q^ab as such.

Files: [Proof.md](Proof.md).
