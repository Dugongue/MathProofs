# Joint conjugate constraints on the Brauer–Manin set of a curve

Let $K/F$ be a finite extension of number fields of degree $n$. No normality assumption is needed. For a smooth projective geometrically connected curve $C/K$ of genus at least two write $J$ for its Jacobian. At infinite places use connected components in adelic products, denoted by a bullet.

We give sufficient conditions for

$$
C(\mathbb A_K)_\bullet^{\mathrm{Br}}=C(K).
$$

In particular, if $C$ is the base change of $D/F$, it suffices that

$$
\operatorname{rank}\operatorname{Jac}(D)(F)=0,\qquad
n<\operatorname{gon}_F(D).
$$

There is no rank hypothesis on $J(K)$ in this statement. The gonality is the least degree of a nonconstant $F$-morphism to the projective line. A second criterion treats curves mapping to an abelian variety whose rank over $F$ can be positive.

The common arithmetic input throughout is that the Tate–Shafarevich group of $J/K$ has zero divisible subgroup. This follows from the finiteness theorem stated by OpenAI [2, Theorem 1.1]. The conclusions can instead be read with the zero-divisible-subgroup hypothesis explicit, independently of that preprint.

## The joint criterion

If $\operatorname{Pic}^1_{C/K}(K)$ is empty, the Brauer–Manin set is empty by Stoll [1, Corollary 7.4]. Otherwise choose a class $a$ in this set and write $i(P)=[P]-a$. Use Weil restriction to form

$$
X=\operatorname{Res}_{K/F}C,\qquad
A=\operatorname{Res}_{K/F}J,\qquad
j=\operatorname{Res}_{K/F}i:X\hookrightarrow A.
$$

Thus $A(F)=J(K)$. Over an algebraic closure the coordinates of $X$ are indexed by the embeddings of $K$ over $F$ and are the corresponding conjugate curves.

**Theorem 1.** Let $H$ be the Zariski closure of $A(F)$ in $A$. If $j^{-1}(H)$ is finite, the asserted equality holds. Equivalently, for the purpose of this geometric test one may seek finitely many homomorphisms $u_i:A\to B_i$ over $F$ to abelian varieties such that

* each $u_i(A(F))$ is finite,
* for $u=(u_i)_i$ and every $s\in u(A(F))$, the fiber $(uj)^{-1}(s)$ is finite.

The second test uses the actual joint image. Arbitrary choices from the separate images need not occur together. One may also impose a stronger hypothesis by checking every geometric fiber.

**Proof.** The closure $H$ is an algebraic subgroup, since the group operations are morphisms. Its identity component $H^0$ is an abelian subvariety over $F$. Every component contains a point of $A(F)$ by density. The quotient $q:A\to A/H^0$ consequently has finite image on $A(F)$ and $H=q^{-1}(q(A(F)))$ on geometric points. Conversely any $u$ as above takes $H$ into the finite closed set $u(A(F))$. This proves equivalence. It also shows that every such observation factors through $q$, since the connected group $H^0$ maps to zero.

Take an adelic point $P$ surviving the Brauer–Manin pairing. By [1, Corollary 7.4], its image under $i$ belongs to the adelic closure of $J(K)$. In particular the finite components, regrouped by places of $F$, give a point of the closure of $A(F)$. Here $X(F_v)=\prod_{w\mid v}C(K_w)$, and the same identity holds for $A$. At every finite $v$ the regrouped tuple therefore belongs to $j^{-1}(H)(F_v)$ by local closedness. More precisely its image under $uj$ belongs to the diagonal copy of the finite set $u(A(F))$ across all finite places at once.

Take the reduced finite scheme $Z=j^{-1}(H)_{\rm red}$. The natural evaluation $X_K\to C$ takes $Z_K$ into a finite closed subscheme $W$ of $C$. For a finite place $w$ of $K$ the base change of the tuple at $v$ to $K_w$ followed by evaluation gives exactly $P_w$. Thus $P_w\in W(K_w)$ at every finite place. By [1, Corollary 7.3 and Theorem 8.2], a point surviving finite abelian descent on a curve and lying in a fixed finite subscheme at a density-one set of places is diagonal rational. This proves the difficult inclusion. The reverse follows by reciprocity. $\square$

Translation by a different choice of $a$ changes $j$ by an element of $A(F)$, preserving the test. The argument uses the full compatibility of the local coordinates. Existence of local points on a finite scheme alone would be insufficient.

## Trace and gonality

**Theorem 2.** More generally let $D/F$ be a smooth projective geometrically connected curve with Jacobian $B$ and let $f:C\to D_K$ be nonconstant. If $B(F)$ is finite and $n<\operatorname{gon}_F(D)$ then the asserted equality holds.

**Proof.** Take an adelic point as in Theorem 1, and hence a class $a$. Use the homomorphism from $A$ to $B$ obtained by pushforward along $f$ followed by trace. On geometric points this sums the conjugate pushforwards. Its image on $A(F)$ is finite. Consequently the local effective degree-$n$ divisors

$$
E_v=\sum_{w\mid v}(D_{K_w}\to D_{F_v})_*[f(P_w)]
$$

have the same rational divisor class $b\in\operatorname{Pic}^n_{D/F}(F)$ at every finite place. Explicitly $b$ is the sum of the conjugates of $f_*a$ plus a single element of $B(F)$ from the joint image. This argument concerns classes in the Picard scheme, so it does not require a chosen divisor representing $a$.

At each infinite place the same formula for the sum over local points gives an effective divisor whose class differs from $b$ by an element of $B(F_v)^0$, the identity component, by the adelic closure statement including components. The class $b$ is represented by a line bundle there too. Indeed over $\mathbb C$ this is automatic, and over $\mathbb R$ every element of the identity component is twice another element, by divisibility of a connected compact abelian Lie group. The obstruction to descending a line bundle from the complexification is a homomorphism into $\operatorname{Br}(\mathbb R)$, killed by two. It vanishes on that component.

For clarity, the obstruction of an invariant geometric line bundle class is the scalar two-cocycle obtained by composing choices of descent isomorphisms. Automorphisms are scalars by geometric connectedness and properness. Killing the cocycle is precisely effective descent of the line bundle. The obstruction commutes with localization and is additive by tensor product. Thus the obstruction of $b$ vanishes everywhere, and injectivity of the Brauer localization map for a number field gives a line bundle $\mathcal L$ over $F$ representing $b$.

By base change for global sections, $h^0(D,\mathcal L)\ge1$ since $E_v$ is effective at any finite place. If there were two independent $F$-sections their ratio would give a nonconstant rational function of degree at most $n$, contrary to the gonality hypothesis. Hence there is one geometric effective divisor $E$ in this class, defined over $F$. At every finite place $E_v$ equals its base change. Each $P_w$ therefore lies in the fixed finite scheme $f^{-1}(\operatorname{Supp}(E)_K)$. Apply [1, Theorem 8.2] as before. $\square$

In the special case $C=D_K$, the identity map gives the opening assertion. The degree bound can be replaced by the requirement that every attainable trace class admitting local effective divisors as above has at most one independent section. The proof needs uniqueness only for these classes. This distinction permits a test even at or beyond gonality.

## Rank stability and conjugate image curves

**Theorem 3.** Let $B/F$ be an abelian variety with $\operatorname{rank}B(K)=\operatorname{rank}B(F)$. Suppose $f:C\to B_K$ is nonconstant. Let $e>0$ annihilate $B(K)/B(F)$, which is finite by finite generation. If two of the conjugate geometric image curves of $[e]f$ are distinct, the asserted equality holds.

**Proof.** With $a$ as before write $f(P)=f_J i(P)+b_0$ for the induced Jacobian homomorphism $f_J$ and a constant $b_0\in B(K)$. This follows from the universal property over an algebraic closure and descent of the constant difference. Thus the regrouped adelic image under $[e]f$ is in the finite-place closure of $B(F)$ inside $\operatorname{Res}_{K/F}B_K$, viewed diagonally. It lies locally in the diagonal abelian subvariety. Geometrically the common coordinate must lie in the intersection of the two distinct irreducible image curves, a finite scheme up to reduction. Each conjugate map onto its image has finite fibers. Hence the inverse image of the diagonal on $X$ is finite. Evaluate on $C$ and apply [1, Theorem 8.2] as in Theorem 1. $\square$

## Finite certification of the arithmetic relations

One can certify the finite-image hypothesis without computing a saturated Mordell–Weil basis. Choose points generating $\Lambda\subset J(K)$ and a prime $p$. Retain their Kummer images and set

$$
Q_j=\operatorname{Sel}_{p^j}(J/K)/\delta_j(\Lambda).
$$

The spanning test from OpenAI [3, Theorem 52.21] uses equality of the two successive quotient lengths. In ordinary cohomology the reason is the exact sequence

$$
0\longrightarrow (J(K)/\Lambda)/p^j(J(K)/\Lambda)
\longrightarrow Q_j\longrightarrow \mathrm{Sha}(J/K)[p^j]\longrightarrow0.
$$

The increment of $\log_p|Q_j|$ is at least the missing free rank since neither torsion contribution decreases. Equality of consecutive orders therefore certifies finite index. If every generator maps to torsion under the proposed joint homomorphism $u$, its entire rational image is finite. For Theorem 3 apply the same argument to $B(K)$ with points from $B(F)$ to certify rank stability. A separate exponent bound is needed for the stated choice of $e$, or one can require that every multiplication leaves the two image curves distinct. This last condition holds if the original two curves are not translates by a torsion point, since the inverse image of a multiplied curve is a finite union of such translates.

These criteria do not settle the general Hasse-principle question. If $A(F)$ is Zariski dense, the connected quotient in Theorem 1 is trivial and that test cannot force a positive-dimensional $X$ into finite support.

## References

1. Michael Stoll, [Finite descent obstructions and rational points on curves](https://arxiv.org/pdf/math/0606465v3), Corollaries 7.3 and 7.4 and Theorem 8.2.
2. OpenAI, [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026), December 19, 2026, Theorem 1.1.
3. OpenAI, [Synthetic arithmetic cohomology II. Comparison to Galois cohomology](https://github.com/openai/math/tree/main/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026), December 25, 2026, Theorem 52.21.
