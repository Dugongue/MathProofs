# Rational sections with points at every completion

We remove the degree bound from the [horizontal-place construction](../HorizontalPlaces/README.md). A single projective family supplies smooth local lifts at **every closed point of the parameter line** and still has no rational section. The construction of this auxiliary family is unconditional.

## 1. The auxiliary theorem

There is a projective morphism $D\to\mathbb P^1_s$ over $\mathbb Q$ such that

* for every number field $K$ and every $c\in\mathbb P^1(K)$, the fibre has a $K$-point at which the morphism is smooth,
* the generic fibre has no $\mathbb Q(s)$-point.

The proof uses two translates of a Châtelet pencil and Hilbert irreducibility over the field of each individual parameter. No uniform bound on this field is needed.

### The pencil

Use [Poonen, Proposition 4.1 and §5](https://arxiv.org/pdf/0712.1782#page=4) over $\mathbb Q$. We use the original pencil before the later base change in that paper. Write $a=v/u$ on its parameter line so that the fibre at $a=\infty$ is the smooth Châtelet surface with points at every completion of $\mathbb Q$ and no rational point. Write
$$
 \pi:V\longrightarrow\mathbb P^1_a
$$
for the projective family. In the finite chart the defining quartic is
$$
 P_\infty(X)+a^2P_0(X).
$$
Here we retain the names of the two polynomials in Poonen's homogeneous presentation, dehomogenizing in $X$. The polynomial $P_0$ is a separable product of quadratics from the exceptional surface and $P_\infty$ is an irreducible quartic over $\mathbb Q$. They have no common geometric root. On the smooth locus the affine equation is of the form
$$
 y^2-\delta z^2=P_\infty(X)+a^2P_0(X)
$$
for a fixed nonzero rational $\delta$. The projective family is flat with geometrically integral fibres, as in the cited construction.

For **every** number field $K$ the displayed quartic is irreducible in $K(a)[X]$. Indeed $-P_\infty/P_0$ has simple zeros over $\overline{\mathbb Q}$, so it is not a square even in $\overline{\mathbb Q}(X)$. Treating the expression as quadratic in $a$ gives irreducibility over this function field. Coprimality gives primitivity in $\overline{\mathbb Q}[X][a]$, hence irreducibility in the two-variable polynomial ring and then over $\overline{\mathbb Q}(a)$ in $X$ by Gauss's lemma. This argument is useful because irreducibility of a single rational specialization need not persist after change of number field.

### Simultaneous soluble fibres

Fix a number field $K$ and a finite $c\in K$. We claim that some $a\in K$ gives smooth fibres $V_a,V_{c-a}$ both having $K$-points.

The argument of [Poonen, Lemma 5.2](https://arxiv.org/pdf/0712.1782#page=5) applies after base change to $K$. There is a finite set $S$ of places including the archimedean places such that at each finite place $w$ outside $S$ every local parameter gives a fibre with a $K_w$-point. Indeed spread out the flat projective family with geometrically integral fibres away from finitely many primes. Uniform Lang–Weil for these bounded-degree fibres gives a smooth residue point for sufficiently large residue fields, removing the lower-dimensional singular locus. Flatness makes the morphism smooth at this residue point, and lifting over the valuation ring gives the assertion. Projectivity of the parameter line supplies an integral parameter for any local value.

For $w\in S$ the fibre at infinity has a $K_w$-point by base change and the morphism is smooth there. Its local image contains a neighbourhood $N_w$ of infinity. The automorphism $a\mapsto c-a$ fixes infinity, so one can impose the nonempty open condition
$$
 a\in N_w,\qquad c-a\in N_w
$$
at once, with $a$ finite. The neighbourhoods may depend on $K$ and $c$.

The two quartics in $X$ obtained by using $a$ and $c-a$ are each irreducible over $K(a)$ by the preceding proof and the automorphism of the parameter. Hilbert irreducibility with weak approximation over $K$ supplies $a\in K$ satisfying every local condition and preserving irreducibility and degree of both quartics. We also exclude the finite set of nonsmooth parameters for either pencil. This use of simultaneous irreducibility does not require disjoint splitting fields. One can specialize the compositum of the two splitting fields with its full arithmetic group, or intersect the two Hilbert subsets.

Both smooth Châtelet surfaces now have points everywhere locally. The Hasse principle for Châtelet surfaces with irreducible quartic over a number field gives $K$-points on both. We use Colliot-Thélène, Sansuc and Swinnerton-Dyer, *Intersections of two quadrics and Châtelet surfaces*, Theorem B(i)(b), as applied in [Poonen, proof of Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6). If $\delta$ is a square in $K$, the split norm equation already gives points directly.

### Addition and the reciprocal chart

Inside $\mathbb P^1_s\times V\times V$ let $D_0$ be the closure of the graph of addition $s=a+b$ on the open where both pencil parameters $a,b$ are finite. At each finite $c\in K$ the preceding pair of points gives a $K$-point on $D_0$ above $c$. The map to $s$ is smooth at this point, since on the graph it is the composite of the product of the two smooth pencil maps near the chosen points and addition on the affine plane.

There is **no rational point of $D_0$ above infinity**. Indeed for homogeneous coordinates the graph closure satisfies
$$
 s_0 a_1 b_1=s_1(a_0 b_1+a_1 b_0).
$$
At $s_1=0$ at least one parameter is infinite, requiring a rational point of $V_\infty$. Properness and the valuative criterion at infinity therefore exclude a $\mathbb Q(s)$-point of $D_0$.

Take $D$ to be the disjoint union of $D_0$ and its pullback by the involution $s\mapsto 1/s$. The second component likewise has no rational section, now by evaluation at zero. A field-valued generic point would have to choose one component. On the other hand the second component gives smooth lifts above infinity by the finite-parameter assertion at zero. This proves the auxiliary theorem.

## 2. All horizontal places and all constant places

In [the companion section theorem, §6](../LocalCompanions/README.md) replace the auxiliary block by the $D$ above times the $t$ line, with trivial action. Retain the constant finite block $Z$ with point degrees three and five. The proof of the section criterion is unchanged. At rational $t$ a generic witness over $\mathbb Q(s)$ must project constantly to the auxiliary product of elliptic curves. On the only accessible slice with nonzero kernel, the disjoint blocks force it to choose one witness type. Neither $D$ nor $Z$ supplies a generic witness. A genuine witness is constant in the sense that its block at fixed $t$ is defined over $\mathbb Q$, and specialization gives a rational witness there. Conversely a rational witness gives a section by holding the other coordinates fixed.

Write $F=\mathbb Q(s)$. Fix a rational $t$, a level and a companion. In the prescribed slice the inclusion of $D$ with the fixed coordinate flag supplies a morphism into the family over the $s$ line. Indeed the column equations vanish on that block, and their invariant multiples vanish there as well. The trivial group action retains this map in the twists. Thus for every closed point $x$ of the line there is a point of the family over its residue field $\kappa(x)$, a number field of arbitrary degree. More strongly, choose a smooth lift in $D$ over $\kappa(x)$. Hensel lifting along $D$ gives a section over the henselization of $\mathcal O_{\mathbb P^1,x}$. Composing with the inclusion and passing to fraction fields gives points over the corresponding henselization of $F$ and over its completion. **Only the auxiliary lift needs to be smooth.** There is no requirement that the entire incidence family be smooth at all closed parameters.

For any nontrivial absolute value of $F$ that restricts nontrivially to $\mathbb Q$, the completion contains the corresponding completion $\mathbb Q_v$ of the constants. The constant block $Z$ has a point there, hence gives a point over the completion of $F$. It also supplies points over every $\mathbb Q_v(s)$. The other nontrivial absolute values are nonarchimedean and trivial on $\mathbb Q$. Their valuation rings dominate the local ring at a closed point of the proper smooth line. That local ring is a discrete valuation ring with fraction field $F$, so a dominating valuation ring of $F$ equals it. These are precisely the horizontal cases just treated.

The valuation statements extend to arbitrary rank. If a Krull valuation restricts nontrivially to $\mathbb Q$, that restriction is equivalent to a finite prime valuation. A monic defining polynomial of a component of $Z$ has a simple integral root in the corresponding $\mathbb Q_p$ by construction. Approximate that root by a rational integer $r$ closely enough that
$$
 v(f(r))>2v(f'(r)),\qquad f'(r)\ne0 .
$$
The inequality only compares values of rational numbers, so it still holds in the ambient ordered value group. Hensel's lemma gives a root in the henselization. For the completion, a valuation of $F$ has rank at most two by the relative Abhyankar inequality over the restricted valuation on $\mathbb Q$. Its coarsening of rank one gives the same topology, since the rank-one quotient is nontrivial and taking inverse images of sufficiently small balls gives a cofinal system of neighbourhoods. The rank-one completion argument therefore applies. Valuations trivial on the constants were already covered by the discrete valuation ring argument.

The finite block also supplies a zero-cycle of degree one on the generic fibre and a section over a single constant cubic extension. These positive conclusions hold for both companions and every level simultaneously.

## 3. Scope

With the integer definition over $\mathbb Q$, the rational section tests of the companion theorem remain independently prescribable even under the promise of points over **all** nontrivial completions of $\mathbb Q(s)$, all valuation henselizations for nontrivial Krull valuations, and the residue fields of all closed points on the line. In particular the promises do not make the section problem decidable. The conclusions concern solvability at each place separately.

Even without any Diophantine-definition assumption, one obtains a smooth projective geometrically integral variety of general type over $\mathbb Q(s)$ of index one, without a rational point but with all the stated local points. Use the [smooth extension theorem](../SmoothExtensions/README.md) with $B=\mathbb P^1_s$, just one level, input $Y_1=D$ and degree bound one. The field $\mathbb Q(s)$ is admissible, so the generic point belongs to the good open and the point criterion rules out a rational point. The construction includes $D$ at the distinguished slice and retains $Z$, giving all local lifts by §2. The disjoint union in the auxiliary theorem therefore does not impose disconnectedness on the final variety.
