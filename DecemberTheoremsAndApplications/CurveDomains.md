# Integral curves as variable domains. A decision criterion

**Question.** Fix a number field $K$, a finite set of places $S$ including the archimedean places, and $R=\mathcal O_{K,S}$. Given finitely many affine algebraic sets $C_i\subset\mathbb A^{n_i}$ of dimension at most one over $K$, variables range over points of $C_i(R)=C_i(K)\cap R^{n_i}$. A formula can use any number of variables of each sort, arbitrary polynomial equations over $K$ in all their coordinates, Boolean operations and quantifiers over these sorts. There is no separate unrestricted ring variable. Empty domains are allowed with the usual bounded-quantifier semantics. When is the resulting theory decidable?

**Inputs and status.** The positive algorithm uses the claimed [OpenAI Vojta Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) and the geometric lemma in *Sparse power equations reduce to linear tests and give higher moments*. The negative direction uses [Koymans and Pagano, Theorem 1.1](https://arxiv.org/pdf/2412.01768). For the distinction between affine curves with finitely and infinitely many integral points compare [Alvanos, Bilu and Poulakis, Theorem 1.1](https://arxiv.org/pdf/0907.2097). Here the question concerns arbitrary relations across all finite products of the domains. The conclusions are informal deductions.

## Criterion and applications

For each geometric curve component defined over $K$, take its smooth projective model and count the geometric points over infinity in the specified affine embedding. Call a component **exceptional for the decision problem** if its genus is zero, there is exactly one point over infinity, and it contains infinitely many points of $C_i(R)$.

1. **Classification.** The theory is decidable if and only if no component is exceptional for the decision problem. The condition itself can be decided from equations. In the decidable case one can describe solutions in integer parameters by Presburger formulas, decide finiteness and list the solutions whenever finite.
2. **Integral points on a single curve.** Regardless of the outcome in item 1, emptiness and finiteness of each $C_i(R)$ are decidable. All its points have an effective description by finite lists, polynomial maps on additive congruence classes and Laurent polynomial maps on tuples of powers of fixed algebraic numbers with Presburger restrictions.
3. **The negative case is already existential.** One exceptional component makes feasibility of polynomial equalities and disequalities undecidable. For a smooth geometrically integral affine curve of genus zero with one point over infinity and a nonempty integral locus, even systems of polynomial equations alone suffice. This direction needs no Vojta assumption.
4. **Coupled Pell and unit equations.** One may simultaneously use any finite list of domains $x^2-Dy^2=c$ with $Dc\ne0$, and $uv=1$, and impose arbitrary polynomial equations across their coordinates. Each domain has genus zero and two geometric points at infinity. The decision result applies without independence assumptions on the associated units.
5. **Unbounded numbers of exponent variables.** As an intermediate consequence, zero tests for arbitrary finite sums of products of algebraic constants to integral affine exponents reduce uniformly to Presburger arithmetic. This also computes all integer zeros of a simple linear recurrence presented as a sum of exponentials. The number of bases and terms can be part of the input. No fixed torus or supplementary Shimura data enter this proof.

## The arithmetic step. Solving unit equations by taking high powers

Let $E$ be any input number field and $T$ a finite set of places including all archimedean ones. Compute generators of $\Gamma=\mathcal O_{E,T}^\times$, keeping track of the finite torsion part. One standard construction uses the kernel of the map from divisors supported on finite places of $T$ to the ideal class group, generators of the resulting principal ideals, and ordinary fundamental units.

For $a_i\ne0$, list the solutions of
$$
\sum_{i=1}^r a_i u_i=1,\qquad u_i\in\Gamma,
$$
having no nonempty zero subsum on the left. Take $k\ge\max(4,r^2)$. The group $\Gamma/\Gamma^k$ is finite with computable representatives, by reducing exponents of generators modulo $k$. For each possible list write $u_i=c_i x_i^k$. Apply the individual enumeration of nondegenerate power sums from the preceding geometric lemma to the coefficients $a_i c_i$. This gives finitely many $E$-rational possibilities. Keep the solutions with $u_i\in\Gamma$, remove repetitions and check the original equation. Only the individual effective exceptional-set algorithm in Theorem A is needed for this step, without any uniform count across families.

Now consider a zero test
$$
\sum_j b_j\prod_i\alpha_i^{L_{ij}(n)}=0,\qquad n\in\mathbb Z^p
$$
with $b_j,\alpha_i$ nonzero algebraic numbers and $L_{ij}$ integral affine. Work in a common number field and take $T$ large enough that all bases are units. Enumerate the partitions into minimal zero subsums. No singleton block can occur. Dividing a block by minus its chosen last term gives precisely a nondegenerate unit equation. The resulting finite list of possible ratios leaves equations
$$
\prod_i\alpha_i^{M_i(n)}=\beta.
$$
In the computed unit basis these give linear integral equations for free components and linear congruences for torsion. A right side outside the unit group is impossible. Unit coordinates can even be found by enumerating products of the generators once membership is verified. Taking the finite unions over blocks and partitions proves item 5. Arbitrary Boolean combinations and quantification are allowed after translation. Polynomial factors in the exponent variables outside the powers are excluded.

## Decomposing the affine domains

Pass to the reduced sets and compute geometric irreducible components over a finite Galois extension. Any $K$-point on a component moved by Galois lies on its intersection with a distinct conjugate. For curves these intersections are zero-dimensional. Solve them, and the isolated points and singular points, directly and filter for $R$-integrality. The remaining points lie on smooth opens of geometric components defined over $K$. Removing intersections avoids duplicate representations. These are effective operations using factorization, normalization and zero-dimensional elimination.

For such a component let $Y$ be the smooth projective normalization of its projective closure, $\pi:Y\to\mathbb P^{n_i}$ its natural map and $D$ the reduced inverse image of the hyperplane at infinity. Write $g$ for its genus and $r=\#D(\overline K)$. Here $r\ge1$ since no positive-dimensional complete variety embeds as a closed subset of affine space. On $Y\setminus D$ the given affine coordinates are regular. The normalization is an isomorphism over the smooth open under consideration, so exclude only finitely many further points of $Y$ as needed.

### Positive logarithmic canonical degree

If $2g-2+r>0$, put $L=K_Y+D$. It is big and has a nonzero section $s$ by Riemann–Roch, since $h^0(L)=g-1+r$. Take a very ample $H$ sufficiently large that $H+L$ is globally generated. Choose generators $t_j$ for $H$ and include all $s t_j$ among generators for $H+L$. The height presentation $h_L=h_{H+L}-h_H$ is nonnegative away from the zeros of $s$. Indeed projecting a coordinate vector onto this sublist cannot increase its logarithmic projective height.

Use a projective model of the graph of $\pi$ and the inverse image of the hyperplane as contact subscheme. Its generic support is $D$. Every point under consideration has zero truncated contact count outside $S$, since the projective image has coordinates $[1:x_1:\cdots:x_{n_i}]$ with each $x_j\in R$. In Theorem A take degree one, $A=L$, identical height presentations, tolerance $1/2$ and a prescribed integer constant below minus the logarithmic root discriminant of $K$. Outside the computed proper closed set the inequality forces negative height. Add the zeros of $s$. The resulting finite set suffices, and exact tests give all required points.

### Two points at infinity and genus zero

Choose a finite Galois extension $E/K$ splitting both points of $D$. The genus-zero model over $E$ with a rational point is a projective line. Choose a coordinate $t$ sending the two points to zero and infinity. Thus the original affine coordinates $x_j$ are Laurent polynomials in $t$ over $E$.

A detail about singular models matters here. On the affine normalization the functions $t$ and $t^{-1}$ are integral over the original affine coordinate ring after extension to $E$, by finiteness of normalization. Compute monic equations for them, for example by enumerating polynomial expressions in the $x_j$ and testing identities in $E(t)$. For points with $x_j\in R$, these equations bound both signs of $v(t)$ at every finite place $v$ outside those over $S$. Explicitly multiply the root by a common denominator of the coefficients at $v$ to make it integral there. Use the same argument for its inverse. At all but finitely many places this forces $v(t)=0$.

Enlarge $T$ to include places over $S$ and all coefficient denominators of these monic equations and of the Laurent polynomials. Write $t$ uniquely in a free unit basis of $\mathcal O_{E,T}^\times$ with one of finitely many torsion factors. Impose the following tests on the exponents.

- For each place $v$ of $T$ outside those over $S$, split into the finitely many permitted values of $v(t)$. They give linear constraints. On each slice, write $t=\varpi^a u$ locally with $a=v(t)$ fixed and $u$ a unit. For each Laurent polynomial multiply by a fixed local denominator. Integrality is then a congruence for $u$ modulo a fixed prime power. Write each generator as its uniformizer power times a local unit. Since the residue unit groups modulo prime powers are finite, all these conditions are computable congruence tests on exponents.
- Require $x_j=\sigma(x_j)$ for all $\sigma\in\mathrm{Gal}(E/K)$. After substituting the unit basis these are exactly the exponential equations already treated. This gives descent even when the two points at infinity are conjugate.
- Exclude the finitely many omitted points by testing their parameter values, using linear equations on exponents whenever the excluded value is a unit.

All other integrality conditions outside $S$ are automatic by construction. Conversely these tests imply rationality and integrality of the affine coordinates. On the chosen smooth open the parameterization is injective. The point set is thus effectively represented by a Presburger set, with coordinates given by Laurent polynomials in products of powers of fixed algebraic numbers. Substitution into an arbitrary polynomial across many such domains again gives exponential equations. Handle finite domains by explicit finite choices. Boolean operations and bounded quantifiers translate directly, which proves the decision claim whenever all other components have finite integral loci. Presburger sets admit a decision of finiteness by asking whether some box contains them, and a search for such a box terminates in the finite case.

### One point at infinity and genus zero

The single point is $K$-rational, so the affine normalization is $\mathbb A^1_K$. Fix its parameter $t$. The coordinate functions are polynomials $P_j(t)\in K[t]$. Let
$$
T_0=\{t\in K:P_j(t)\in R\text{ for every }j\}.
$$
As above, $t$ satisfies a monic equation over the affine coordinate ring. Clearing denominators gives a nonzero $a\in R$ with $aT_0\subset R$. Put $z=at$. Clear all coefficients of $P_j(z/a)$ by a common nonzero $b\in R$. Membership for $z\in R$ now depends only on $z\bmod bR$, by testing divisibility of each cleared polynomial by $b$. The ring $R/bR$ is finite and computable by ordinary ideal arithmetic away from $S$. Hence $T_0$ is a computable union of finitely many additive cosets of $J=(b/a)R$ inside $a^{-1}R$.

If this union is empty there are no points on the selected open. Otherwise it is infinite, even after deleting the finite set $F\subset T_0$ of parameters omitted on passing to that open. This detects exactly the exceptional case in the criterion. It also completes the single-domain description in item 2.

## Recovering ring arithmetic from a single exceptional component

Suppose $T_0\ne\varnothing$ in the preceding case. Write $T_*=T_0\setminus F$. On the selected open the parameter $t$ is given by an inverse rational expression in the affine coordinates. If its chosen denominator vanishes at additional points, delete these finitely many parameters too. A point variable ranging over the original algebraic set can be restricted to this open using polynomial equations and disequalities. Expressions in its parameter can be cleared of denominators there.

Let
$$
H=\{h\in K:T_0+h=T_0\}.
$$
This additive subgroup contains $J$ and lies in $a^{-1}R$ because $T_0$ is nonempty. It is computable by taking the translation stabilizer of the finite set of classes in $a^{-1}R/J$. We need to encode membership in $H$ using only point variables, which range over $T_*$ on the chosen open.

For every occupied class of $T_0$ modulo $J$ choose $|F|+1$ distinct constants $\lambda$ from that class outside $F$. An expression $h$ belongs to $H$ precisely if, for each class, at least one of its chosen constants satisfies $h+\lambda\in T_*$. Indeed for a genuine period at most $|F|$ of the candidates land in deleted points. Conversely the test sends each occupied class into an occupied class. Already one successful test gives $h\in a^{-1}R$, so translation acts bijectively on the finite ambient quotient. Inclusion of the finite occupied subset into itself forces equality. Each positive test is expressible by introducing a point on the open with parameter $h+\lambda$.

Every $h\in H$ is a difference of two parameters from $T_*$, since $T_0$ is infinite and only finitely many choices of $t$ or $t+h$ are excluded. Thus one can range over $H$ by differences of two parameters subject to the tests just proved. Finally $bR\subseteq aH\subseteq R$, so $R$ is an effectively computable finite union of translates of $aH$. Encode a ring variable by one of these translates applied to a tested difference. Any polynomial system over $R$ is thereby reduced to a finite disjunction of existential polynomial systems with disequalities in point variables alone.

The ring $R$ is infinite and finitely generated over $\mathbb Z$. For example a positive power of each inverted prime ideal is principal by finiteness of the ideal class group, and adjoining inverses of the resulting generators to $\mathcal O_K$ suffices. [Koymans and Pagano, Theorem 1.1](https://arxiv.org/pdf/2412.01768) therefore rules out a decision algorithm even for the indicated existential fragment. In the smooth geometrically integral one-point case the normalization is the curve itself, the inverse parameter is a regular function on the affine curve and thus polynomial in the coordinates, and no deletions are necessary. A decision algorithm for systems of equations alone could then handle the finitely many branches separately, again a contradiction. This proves items 1 and 3. $\square$

The domain restriction is essential. In the Pell application one may constrain sums and products of coordinates of finitely many Pell points by arbitrary polynomial relations. Introducing unrestricted new scalar variables from $R$ would already permit the undecidable problem directly.
