# Section spectra over all number fields with index one

Let $D\ge2$, $p>D$ an odd prime, $q=\max(2,D-1)$, and $b\ge1$. A list $W$ of $b$-tuples of number fields of degrees at most $D$ is specified by a program enumerating presentations by monic integral polynomials. Write $W(L)$ if some listed tuple embeds componentwise in $L$, with independent embeddings.

**Theorem.** There exist a smooth projective geometrically integral curve $C/\mathbb Q$, a nonempty open $U\subset\mathbb A^1_{\mathbb Q}$, a smooth projective family $X\to U$ with geometrically integral fibres, and a map $X\to C\times U$ over $U$. Put $K=\mathbb Q(C)$. There are fixed number fields $P,T$ of consecutive degrees $p,p+1$ and a fixed central division algebra $\Delta/\mathbb Q$ of degree $p$, split by $P$. For each list $W$ one can choose an integer $s\in U$ such that the generic fibre $V_s$ of $X_s\to C$ has the following properties.

1. It is smooth projective geometrically integral of dimension $p^2+q$. For **every** number field $L$,
$$
 V_s(L(C))\ne\varnothing
 \quad\Longleftrightarrow\quad
 \Delta_L\text{ splits}\quad\text{or}\quad T\hookrightarrow L
                        \quad\text{or}\quad W(L).                    \tag{1}
$$
Whenever nonempty, the points are Zariski dense.
2. It has points over every completion of $L(C)$ and every $L_v(C)$ for every such $L$. Every closed fibre of $X_s\to C$ has a point over its residue field.
3. Its index is one, witnessed by points over $P(C)$ and $T(C)$ independently of $W$. Over $P(C)$ all these varieties are birational to the same product of a power of an elliptic curve with projective space.

The first two alternatives in (1) are decidable and impossible in degrees at most $D$. The list may be empty. The construction refines [Yangcheng Li, *Sections over Constant Field Extensions and Local Solubility*, Theorem 1.2 and §6.4](https://hexagonmath.org/pdf/2612.12118v1). We use Li's preprint as a mathematical input, especially Lemmas 3.1 and 4.1. We explain every change affecting its field restrictions. In particular the assertion that *only* the list matters for arbitrary $L$ would be false in this construction.

## Construction

Follow Li §§3–5 with $q$ elliptic coordinates and prime $p$. Use the universal integer relation and square tests from §3.1, even for $D=2$. This avoids the sextic tests whose soundness depends on the testing field. With $q\ge2$ one can read both sides of an integer square equation. There are at most $D-1$ coefficients to read in a trace-zero monic polynomial. Include one additional scalar root test
$$
                       Z^{p+1}-t=0 .
$$
Here $t$ is an integer reading. The universal relation on the code, field coefficient slots and $t$ accepts either a listed array with $t=0$ or the all-zero field slots with $t=\delta$, for an integer $\delta$ specified below. To avoid any dependence of the curve on $\delta$, put it in a separate integer unknown and enforce its chosen value by a single affine row after the curve has been chosen. This changes only a constant term. In the second alternative the other polynomials are pure powers, hence soluble. As in Li, each test separately has rational solutions when its own readings are free, including the additional test at $t=0$. Use a universal enumeration with padding, so infinitely many integer codes work for each list.

Li's Lemma 3.1 and block construction in §3.3 now give a fixed curve with rational marks, a non-CM elliptic curve $E$, maps to $E$ controlling all possible maps after extension, and an independent spare map. The directed first derivatives read a common integer vector at the marks.

Take the two large primes $r_i\equiv1\bmod p$ of Li §4, also avoiding $p+1$, and take $\Delta$ with invariants $1/p,-1/p$ there and zero elsewhere. Choose $A$ a unit and a non-$p$th power modulo each $r_i$. Put $P=\mathbb Q(\sqrt[p]{A})$. Irreducibility at both primes gives degree $p$ and splits $\Delta$ over $P$ by the local invariants. Choose $\delta$ congruent to one at both primes and of valuation one at a third prime, by the Chinese remainder theorem. Then
$$
 G(Z)=Z^{p+1}-\delta,\qquad T=\mathbb Q[Z]/G
$$
give a field of degree $p+1$ by Eisenstein, and $G$ has a root in each $\mathbb Q_{r_i}$ by Hensel lifting.

In Li (5.2) replace the auxiliary factor by
$$
                     h(\xi)=\frac{G(\xi)^p}{(\xi^p-A)^{p+1}}.
$$
It has value one at infinity. Keep the normalized equations, interpolators and the rest of $H$ unchanged. In particular the norm equation on the base $E^q\times\mathbb P^1$ over $K$ is
$$
 \operatorname{Nrd}_{\Delta}(z)=f(H)=1+R H^{pN}+(r_1r_2)^{-1}H^{2pN},
$$
where $R$ denotes Li's pole function with order $a$ at each mark, $p\nmid a$ and $pN>a$.

Use the open with denominators and $f(H)$ nonzero. At the constant tuple $(O,\ldots,O,0)$ the denominators are nonzero as rational functions and $H$ is regular at each mark. Thus $f(H)$ either has a pole or has value one there. This works for every rational parameter. After splitting $\Delta$ the norm equation over the open is a product with $\mathrm{SL}_p$ by scaling one row. This proves the dimension assertion and the claimed birational type by rationality of $\mathrm{SL}_p$.

Take the projective closure and resolution retaining the base and projective norm coordinates $[z:u]$ as in Li §5.3. The resolution is an isomorphism over the original smooth open. Shrink $U$ by generic smoothness, properness and openness of geometric integrality, exactly as there. Each remaining rational parameter has nonempty original open over the generic point of $C$, so the fibres over that point are smooth and geometrically integral by localization and the split description. Wherever the base denominators and $f(H)$ are nonzero the identity $\operatorname{Nrd}(z)=u^p f(H)$ persists by closure.

## All testing fields

If $\Delta_L$ splits, density follows from the product description. Indeed $E(L(C))$ is infinite by the spare map. Otherwise $\Delta_L$ is division, and at some prime above an $r_i$ the local degree over $\mathbb Q_{r_i}$ is prime to $p$. Consequently $A$ has no $p$th root in $L$, nor in $L(C)$ by regularity. All the anisotropic denominator forms of Li (5.1) therefore work over both fields. At a rational mark, the norm valuation of a nonzero vector is $p$ times its minimum coordinate valuation by residual anisotropy, also proving division over $L(C)$.

Assume first that $T$ does not embed. The factor $h$ is a unit at each mark for every projective $\xi$, by evaluating on primitive coordinates. The argument of Li §5.1 shows that $H$ is regular there and its vanishing imposes exactly the marked equations. Indeed only the assigned summand survives interpolation, and the iterated forms $X^p-AY^p$ detect simultaneous vanishing. If $H$ is nonzero at a mark, $f(H)$ has pole order $a$ there. Otherwise $f(H)$ has value one. In particular it is never identically zero. Thus all points on the compactification are over the allowed base open, and $u=0$ is impossible by division. The norm valuation forces all marked equations. By the integer relation and the extra root test these imply $W(L)$.

Conversely, if $W(L)$ or $T\hookrightarrow L$, use the corresponding branch of the integer relation. The latter branch is essential for density, since merely setting $\xi$ to a fixed root of $G$ would lose a dimension. All required roots are algebraic integers. Use Li (3.3) with arbitrary spare coefficients and (5.4) with arbitrary integral interpolation parameter. The marked equations imply $H=0$ at the marks, whether or not $h$ itself vanishes there.

To verify the norm condition without assuming $p\nmid[L: \mathbb Q]$, apply Li Lemma 4.1, stated for arbitrary number fields. Only local fields $L_v$ with nonsplit algebra matter. Their degrees over $\mathbb Q_{r_i}$ are prime to $p$ by the invariant formula. The disk estimate in §5.2 applies there verbatim because the new numerator is integral, the new denominator is a power of the old one, and the additional root is integral. More explicitly the formal elliptic maps have integral expansions divisible by the marked parameter $\tau$, all denominators are units on primitive coordinates by residual anisotropy and the interpolated root is integral. Thus $H\in\tau\mathcal O_{L_v}[[\tau]]$.

For clarity, at horizontal points of local residue degree divisible by $p$ the residual algebra splits. At other horizontal points poles away from the marks have order divisible by $p$ in $f(H)$, and zeros cannot occur. In fact the three valuations, normalized by $w(r_i)=1$, are
$$
                      0,\qquad w(R)+pNz,\qquad -1+2pNz
$$
for $z=w(H)$ at a potential zero. The outer terms cannot tie since ramification is prime to $p$. The middle lies above their average when $w(R)\ge0$, and is positive by the disk estimate otherwise. Units are horizontal norms by residual local norm surjectivity and Hensel lifting. The unique vertical component has $w(R)=0$, so its leading term is a norm and the remaining principal unit a $p$th power, as in Li Proposition 4.2. This proves sufficiency. Varying the spare coefficients and interpolation parameter gives density on the base. Li §5.2 gives density on each soluble norm fibre via the dominant parametrization of the norm-one group.

## Local points and index

At the two nonsplit constant places take $\xi$ a local root of $G$ with all elliptic coordinates zero. Its denominator is nonzero since $A$ is not a $p$th power there, and $f(H)=1$. Elsewhere use the split norm at the constant tuple. For horizontal completions of $K$ the argument of Li §5.4 applies. At an unmarked nonsplit point $A$ has no $p$th root in its residue field. With zero elliptic coordinates, $f(H)$ is residually nonzero as a function of $\xi$, by evaluation at a geometric root of $G$ (the two irreducible polynomials of different degrees are coprime). Thus some rational $\xi$ gives a unit. At a mark choose rational slopes and a root solving its single row, giving residue one. Horizontal units are norms by the residual number-field norm theorem and Hensel lifting, since $\Delta$ splits at all real places. Properness gives points on closed fibres, and extending constants preserves all the local assertions. Finally subtract the zero-cycle supplied by $P(C)$ from that supplied by $T(C)$ to obtain degree one.

## A comparison problem in a single family

Take $D=2$, $p=3$, $b=1$. In one family of eleven-dimensional generic fibres, **inclusion and equality of the sets of number fields giving sections are both $\Pi^0_2$-complete** under many-one reductions on pairs of integer parameters in $U$. Both assertions remain true restricting the tests to quadratic fields. Indeed existence is uniformly computably enumerable by searching the generic fibre as in Li Corollary 1.3. The universal implication between two such predicates is $\Pi^0_2$. Send a program to the list of quadratic fields obtained by adjoining square roots of primes indexed by its halting domain. The resulting section set on these fields is precisely that domain. Inclusion of domains also implies inclusion over every field by (1), since both exceptional alternatives are common. Codes can be padded effectively away from the finite excluded parameters, which can be hardwired for this fixed family. Comparing a domain with the full domain reduces totality to either question, with the full domain on the left for inclusion.

Singleton lists of distinct quadratic fields give infinitely many fibres with **no rational map in either direction**, even after multiplying either side by any projective space over $K$. Indeed a field giving points on the source but none on the target yields a dense source set by (1), which must meet the domain of any such map. All these fibres still become birational over the same cubic extension, have index one and pass every local test above.

The comparison statements transfer to smooth projective varieties over $\mathbb Q(t)$ by fixing a nonconstant $t\in K$ and applying Weil restriction as in Li Corollary 6.1. The field tests and local assertions are preserved by that argument, and the same constant extensions supply degree-three and degree-four zero-cycles. If using equations for the family rather than individual fibres, apply the restriction over the finite étale base change of the parameter open induced by $K/\mathbb Q(t)$. This is one fixed family, so its defining data may again be hardwired.
