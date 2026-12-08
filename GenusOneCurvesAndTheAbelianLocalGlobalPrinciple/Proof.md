# Genus-one curves and the abelian local–global principle: proofs

Written proof, not independently audited.

## 0. Setting

K := Q^ab = Q(μ_∞). For a place w of K, K_w^h is the henselization; for w above p it is the field A_p = Q̄ ∩ Q_p(μ_∞) of
`LocalGlobalTransferForHilbertTenthOverQab` (Proposition 1 there); every archimedean K_w^h is C (K contains i). An
*abelian field* is a finite subextension of K/Q.

**Hypothesis LGP_ab** (from that package). Every geometrically integral K-variety with a smooth point over every K_w^h
has a K-point.

For an elliptic curve E over an abelian field F and a field L ⊃ F inside K put
  Ш_K(E/F) := { ξ ∈ H¹(F, E) : ξ becomes trivial in H¹(K_w^h, E) for every place w of K }.
For a smooth projective genus-one curve C over F with Jacobian E, [C] ∈ H¹(F, E) is its class; C(L) ≠ ∅ iff
[C]|_L = 0, for every field L ⊃ F.

## 1. LGP_ab for genus-one curves is a capitulation statement

**Lemma 1.1 (finite level).** Let ξ ∈ H¹(F, E), F abelian. Then ξ ∈ Ш_K(E/F) iff there is an abelian field F' ⊃ F with
ξ|_{F'} ∈ Ш(E/F') (the usual Tate–Shafarevich group of E over the number field F').

*Proof.* Let C be a torsor representing ξ.
(⇐) Every K_w^h contains the henselization of F' at the place v below w. C has a point over the completion F'_v, hence
over that henselization (a henselian valued field of characteristic 0 and rank one is existentially closed in its
completion).
(⇒) Let S be the set of finite places of F where E has bad reduction or C has no smooth proper model with genus-one
special fibre. For a finite v ∉ S the special fibre is a smooth genus-one curve over a finite field, which has a rational
point (Hasse–Weil), and Hensel's lemma gives C(F_v) ≠ ∅; so C(F'_{v'}) ≠ ∅ for all places v' above v of any F' ⊃ F. For
v ∈ S fix a place w of K above v. C has a point over K_w^h, which is the union of the henselizations of the abelian fields
L ⊂ K at the places below w; a point has finitely many coordinates, so C has a point over the henselization of some
abelian L_v at w|L_v. For any other place w' of K above v there is σ ∈ Gal(K/F) with w' = σw; σ maps the point to a
point over the henselization of σ(L_v) = L_v (L_v/Q is Galois) at w'|L_v. Put F' := F(i)·∏_{v∈S} L_v, an abelian field.
At every place v' of F' above v ∈ S, C has a point over F'^h_{v'} ⊂ F'_{v'}; above v ∉ S, see above; archimedean places of
F' are complex. Hence ξ|_{F'} ∈ Ш(E/F'). ∎

**Theorem 1.2.** The following are equivalent:
(a) LGP_ab holds for all smooth projective genus-one curves over abelian fields.
(b) (Capitulation) For every abelian field F, every elliptic curve E/F and every ξ ∈ Ш(E/F) there is an abelian field
L ⊃ F with ξ|_L = 0.

*Proof.* A smooth projective curve has only smooth points, and every point over K lies over some abelian field.
(a) ⇒ (b): a torsor C with class ξ ∈ Ш(E/F) has points over every completion of F, hence over every K_w^h (each contains
a henselization of F, existentially closed in the completion); (a) gives a K-point, i.e. a point over an abelian L.
(b) ⇒ (a): if C has points over every K_w^h, then [C] ∈ Ш_K(E/F), and Lemma 1.1 gives F' with [C]|_{F'} ∈ Ш(E/F'); (b)
over F' gives L with [C]|_L = 0. ∎

So for genus one, LGP_ab is exactly "Tate–Shafarevich groups of elliptic curves over abelian fields capitulate in Q^ab":
Ш_K(E/K) := lim_{F'} Ш(E/F') = 0 (direct limit over abelian fields under restriction).

## 2. Reduction to p-power abelian extensions

**Proposition 2.1.** Let F be abelian, ξ ∈ H¹(F, E) of order p^a (p prime), and L ⊃ F abelian with ξ|_L = 0. Let
L_p ⊂ L be the fixed field of the prime-to-p part of Gal(L/F). Then ξ|_{L_p} = 0, and [L_p : F] is a power of p.

*Proof.* Gal(L/F) is abelian, so it is the product of its p-part and its prime-to-p part H; L_p = L^H has
Gal(L_p/F) ≅ the p-part. Then cor_{L/L_p} ∘ res_{L/L_p} is multiplication by [L : L_p] = |H|, prime to p, on
H¹(L_p, E). Applied to ξ|_{L_p}, which has p-power order: |H|·ξ|_{L_p} = cor(ξ|_L) = 0, so ξ|_{L_p} = 0. ∎

**Corollary 2.2.** (1) A p-primary class ξ ≠ 0 survives in every abelian L with p ∤ [L : F].
(2) Over F = Q and p odd: every field L_p that can kill a p-primary class is a p-power abelian extension of Q, hence
totally real (complex conjugation has order ≤ 2 in a group of odd order) and ramified only at p and at primes q ≡ 1 mod p
(the p-part of (Z/N)^× comes from the factors (Z/q)^× with p | q − 1 and from (Z/p^e)^×).
(3) Hence, for E/Q and odd p, capitulation of ξ ∈ Ш(E/Q)[p^∞] in Q^ab is equivalent to capitulation in the compositum
of the cyclotomic Z_p-extension layers with the cyclic p-power subfields of Q(ζ_q), q ≡ 1 mod p.

*Proof.* (1) is the case L_p = F. (2) Kronecker–Weber: L ⊂ Q(ζ_N), Gal(L/Q) is a quotient of (Z/N)^×, and a p-group
quotient factors through the p-Sylow subgroup. (3) Every p-power abelian extension of Q lies in that compositum by (2). ∎

**Remark 2.3 (no archimedean or Brauer leverage).** Odd-period classes are trivial at the real place (H¹(R, E) is killed by
2), so the totally real fields of (2) give no obstruction from real points. Br of every abelian field's completions plays
no role over K (cd K = 1). Any counterexample to LGP_ab among genus-one curves over Q must therefore be a class in some
Ш(E/F') that survives every p-power abelian extension, for some prime p. Clark's and Frey's curves without Q^ab-points
(and Proposition 2 of the parent package) are of a different kind: they fail a local condition over K, so they are not
counterexamples to LGP_ab.

## 3. The period-2 part over Q capitulates

**Proposition 3.1.** Let E/Q be an elliptic curve. Every ξ ∈ Ш(E/Q)[2] dies in a quadratic field. More generally every
curve over Q with a model y² = f(x), f ∈ Q[x] non-constant (any genus), has infinitely many points over quadratic fields,
hence over K.

*Proof.* The second statement: for x₀ ∈ Q with f(x₀) ≠ 0, (x₀, √f(x₀)) is a point over Q(√f(x₀)) ⊂ K. For the first, a
class ξ ∈ Ш(E/Q)[2] is represented by a locally soluble 2-covering; its obstruction to having a Q-rational divisor of degree
2 lies in Br(Q) and is locally trivial, hence trivial (Hasse–Brauer–Noether), so the torsor has a Q-rational divisor of
degree 2 and therefore a model y² = g(x) with g ∈ Q[x] of degree 4 (Riemann–Roch). Apply the second statement. ∎

So the first open case of capitulation over Q is p = 3: classes ξ ∈ Ш(E/Q)[3], represented by everywhere locally soluble
plane cubics over Q. By Corollary 2.2 they have a K-point iff they have a point over a totally real 3-power abelian field
ramified only at 3 and at primes ≡ 1 mod 3.

**Example 3.2 (test case).** Selmer's curve 3x³ + 4y³ + 5z³ = 0 is everywhere locally soluble over Q and has no rational
point (Selmer 1951, used as cited); it is therefore locally soluble at every place of K. LGP_ab predicts a point over a
field of 3-power degree, abelian and totally real (Corollary 2.2). It has no point over any abelian field of degree prime
to 3 (Corollary 2.2(1)); in particular none over quadratic, biquadratic or cyclotomic fields Q(ζ_m) with 3 ∤ φ(m). Whether
it has a point over some cyclic cubic field is open to us.

*A natural search space.* Lines ax + by + cz = 0 over Q cut the cubic in cubic points; the cut is a cyclic cubic field iff
the discriminant of the restricted binary cubic is a square. This discriminant, as a function of (a : b : c), is a sextic
form vanishing on the dual curve, so cyclic cubic points coming from rational lines correspond to rational points of a
double cover of P² branched along a sextic (a K3 surface). A rational point on it, off the ramification, gives a point of
Selmer's curve over a cyclic (or trivial) cubic algebra. We did not decide whether such points exist; since the curve has
no Q-point and the cut is irreducible over Q for every line, each such point would give a cyclic cubic field.

## 4. A route for odd p (not carried out)

For a cyclic extension L/Q of degree p, Gal(L/Q) = ⟨σ⟩, inflation–restriction identifies ker(H¹(Q, E) → H¹(L, E)) with
H¹(Gal(L/Q), E(L)) ≅ E(L)^{N=0}/(1 − σ)E(L) (Tate cohomology of a cyclic group). E(L)^{N=0} is the group of rational points
of the (p − 1)-dimensional abelian variety A_L := ker(Res_{L/Q}E → E), which carries an action of Z[ζ_p] with
A_L[1 − ζ_p] ≅ E[p]. Thus ξ ∈ Ш(E/Q)[p] capitulates in L iff a lift of ξ to H¹(Q, E[p]) lies in the image of the Kummer map
of the (1 − ζ_p)-isogeny on A_L(Q), modulo the image of E(Q). Mazur and Rubin control the (1 − ζ_p)-Selmer group of A_L by
choosing the ramified primes of L. If one can choose L so that this Selmer group is spanned by the lift of ξ and Ш(A_L/Q)
has no (1 − ζ_p)-torsion, capitulation follows. The second condition is a finiteness-of-Ш type input; we state the route
only and claim nothing from it.

## 5. Status

- Lemma 1.1, Theorem 1.2, Proposition 2.1, Corollary 2.2, Proposition 3.1: proved.
- LGP_ab for genus-one curves: equivalent to capitulation of Tate–Shafarevich groups in Q^ab; open. First open case: Ш(E/Q)[3]
  (test case Selmer's curve).
- LGP_ab in general and H10(Q^ab): open.
- Uniform existential decidability of the fields A_p: not addressed here.

## 6. Weakest steps

1. Lemma 1.1 uses that a smooth proper genus-one model with good reduction exists outside a finite set S; standard (spread
   out C over O_{F}[1/N]).
2. Proposition 3.1 uses the standard fact that a 2-covering with a Q-rational divisor class of degree 2 whose Brauer
   obstruction vanishes has a quartic model y² = g(x) over Q.
3. Example 3.2 relies on Selmer's local solubility claim, used as cited.
