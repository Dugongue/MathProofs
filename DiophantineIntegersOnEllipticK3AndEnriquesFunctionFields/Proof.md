# Transferring a Diophantine definition through function fields

All subrings contain the identity. We work in characteristic zero, with geometrically integral varieties. Consider the following two properties of $P(T,\mathbf W)\in\mathbb Z[T,\mathbf W]$ over a field $F$.

1. For every $n\in\mathbb Z$ there is $\mathbf w\in\mathbb Z^m$ with $P(n,\mathbf w)=0$.
2. If $P(x,\mathbf y)=0$ in $F$, then $x\in\mathbb Z$.

The first property is independent of the field. The second passes to every subring of $F$. Thus the same polynomial defines the ordinary integers in every such subring.

## 1. Integer witnesses

**Lemma 1.** Let $L$ be a number field in which $\mathbb Z$ is Diophantine. There exists a polynomial with properties 1 and 2 over $L$.

**Proof.** Start with a defining equation over $L$. Choose a rational basis $b_1,\ldots,b_d$ of $L$. Replace each witness by $\sum_i b_i U_i$ with its own tuple of variables. Expand the coefficients in this basis and clear integer denominators. Set each of the resulting $d$ integer polynomials equal to zero. At an integer input a witness over $L$ gives rational coordinates satisfying all equations by linear independence. Conversely even a solution in $L$ of the coordinate equations recovers a solution of the original equation by taking the linear combinations. This direction only uses the polynomial identity.

Choose distinct rational primes $p,q$ unramified in $L$ with $p\equiv1\bmod 8$ and $q\equiv1\bmod 8p$, using Dirichlet's theorem. None of $p,q,pq$ is a square in $L$, since the corresponding quadratic subfield would ramify at $p$ or $q$. Combine equations two at a time by $a^2-pb^2=0$ to obtain a single equation $G(T,\mathbf U)=0$.

The polynomial

$$
D(S)=(S^2-p)(S^2-q)(S^2-pq)
$$

has no root in $L$ and has a root modulo every positive integer. Indeed at each odd prime away from $pq$ one of the three units is a square in the residue field and Hensel's lemma applies. At $p$ use $q$, at $q$ use $p$ by quadratic reciprocity, and at $2$ use $p\equiv1\bmod 8$. Apply the Chinese remainder theorem to the resulting prime-power roots.

With $e=\deg_{\mathbf U} G$, take

$$
P(T,\mathbf A,S)=D(S)^eG(T,\mathbf A/D(S)).
$$

This is a polynomial. For rational witnesses choose $S\in\mathbb Z$ making $D(S)$ a multiple of their common denominator and multiply the witnesses by $D(S)$. Conversely division by $D(S)$ is always valid in $L$. $\square$

For the remainder we take the hypothesis of Lemma 1 from [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), including its stated arithmetic inputs. Their Corollary 1.1 already treats individual subrings of number fields. We gave the construction to retain the same integer witnesses after passing to function fields and their subrings.

## 2. Specialization

**Lemma 2.** Suppose $F$ embeds into $\mathbb C$ and $P$ has the two properties over $F$. They persist over $F(t)$ and over $F(A)$ for every abelian variety $A/F$ with $A(F)$ Zariski dense.

**Proof.** A solution in a function field gives rational functions $f,\mathbf g$ satisfying the equation. On a nonempty open $U$ where all are regular, specialization gives $f(U(F))\subseteq\mathbb Z$.

On the affine line, choose a rational number $a$ lying in $U(F)$. The values $f(a+1/j)$ for sufficiently large positive integers $j$ are integers converging to $f(a)$. They are eventually constant, forcing equality of rational functions.

For $A$ take $a\in U(F)$. In a complex neighborhood $V$ of $a$ inside $U(\mathbb C)$ the function $f$ differs from $f(a)$ by less than $1/2$. Hence $f=f(a)$ on $A(F)\cap V$. This intersection is Zariski dense. Indeed, the closure $H$ of $A(F)$ in $A(\mathbb C)$ is a compact topological group. The translates of $V-a$ by elements of $A(F)$ cover $H$ by density, so finitely many suffice. Thus finitely many translates of $A(F)\cap V$ cover $A(F)$. By Zariski density and irreducibility one translate is Zariski dense, proving the assertion. It follows that $f=f(a)$ in $F(A)$. $\square$

**Theorem 3.** Start with any fixed number field $L$. Build a tower by adjoining independent variables or taking the function field of an abelian variety having Zariski dense rational points over the current field. One polynomial depending only on $L$ defines $\mathbb Z$ in all subrings of every such tower.

**Proof.** Apply Lemmas 1 and 2 inductively. Each finite stage embeds in $\mathbb C$. Directed unions of these finite towers work as well since a solution involves finitely many elements. $\square$

In particular a dominant rational map $Y\dashrightarrow X_L$ from such a model $Y$ suffices for $k(X)$ over any number field $k\subseteq L$, by the inclusion $k(X)\hookrightarrow L(Y)$. All geometric data of finite presentation over $\overline k$ used below may be defined over a finite extension of $k$, chosen **before** applying Lemma 1.

Any abelian variety over a number field acquires Zariski dense rational points over a finite extension. Indeed, decompose it up to isogeny over $\overline k$ into simple factors. On each positive-dimensional factor a generically finite map to affine space supplies infinitely many points of bounded degree, of which only finitely many are torsion by Northcott's theorem and the bounded difference between a symmetric ample height and its canonical height. An infinite-order point generates a Zariski dense subgroup on a simple factor, since its closure is an infinite algebraic subgroup. Take one such point on each factor, extend the field to define the choices and the isogeny, and take the product of the subgroups. The same conclusion about function fields therefore holds for torsors after a finite extension supplying a point.

## 3. Elliptic K3 surfaces and Enriques surfaces

**Theorem 4.** Let $X/k$ be a smooth projective surface with a geometric genus-one fibration $X_{\overline k}\to B$ admitting a multisection $\sigma:C\to X_{\overline k}$ from a smooth projective curve of genus at most one. Suppose there is no positive integer killing all differences of pairs of geometric points of the multisection lying on a common smooth fiber. Then there exists a polynomial as in Lemma 1 over $k(X)$.

**Proof.** Enlarge $k$ to a number field $L$ defining the data and making $C$ either a projective line or an elliptic curve with infinitely many $L$-points. Write $h:C\to B$ for the composite and $d$ for its degree. On the smooth fibers define a degree-zero divisor class

$$
Q(c)=d[\sigma(c)]-\sigma_*\big(h^*[h(c)]\big)
\quad\in\operatorname{Pic}^0(X_{h(c)}).
$$

Here the divisor on the right counts multiplicities. Equivalently it is the intersection of the horizontal cycle $\sigma_*C$ with that fiber, so the classes form a section of the pulled-back relative Jacobian over the smooth locus. For every such pair of points the difference of their $Q$-values is $d$ times their original difference. Consequently $Q$ has infinite order generically. Indeed, a multiple $mQ$ vanishing generically would vanish everywhere on this locus by separatedness, and $md$ would kill all the differences.

Put $F=L(C)$. Base change of the generic fiber to $F$ gives a genus-one curve with the point supplied by $\sigma$, hence an elliptic curve $E/F$. Via the chosen origin $Q$ supplies an infinite-order point of $E(F)$. Thus $E(F)$ is Zariski dense and

$$
k(X)\hookrightarrow F(E),\qquad L\subset F\subset F(E)
$$

is covered by Theorem 3. The field inclusion uses dominance of the base change. $\square$

By [F. Bartsch, *New examples of geometrically special varieties*, Definition 3.7, Lemmas 3.8 and 3.10](https://doi.org/10.1007/s00229-026-01709-3), over an algebraically closed field of characteristic zero each elliptic K3 surface has such a multisection from an elliptic curve. Apply this over $\overline k$. This includes genus-one fibrations without a section. Every Enriques surface has, geometrically, an étale K3 double cover admitting a genus-one fibration, as recalled in the proof of Bartsch's Corollary 3.13. The field inclusion from that cover gives the same result for Enriques surfaces.

## 4. K3 surfaces with infinite automorphism group

**Theorem 5.** Let $X/k$ be a K3 surface with infinite geometric automorphism group. One polynomial has properties 1 and 2 over $k(X)$.

**Proof.** There is a number field $L$ over which infinitely many distinct curves on $X_L$ are parametrized by $\mathbb P^1_L$. Indeed, the geometric automorphism group is finitely generated and hence defined over a finite extension. By Bogomolov–Mumford an ample class is a sum of classes of rational curves. See [F. Bogomolov and Y. Tschinkel, *Density of rational points on elliptic K3 surfaces*, Theorem 2.4 and §4.2](https://intlpress.com/site/pub/files/_fulltext/journals/ajm/2000/0004/0002/AJM-2000-0004-0002-a006.pdf). Enlarge the field to define the finitely many parametrizations. If every component had finite orbit, a finite-index subgroup would preserve the ample class. This is impossible since a polarized K3 surface has finite automorphism group. Indeed the stabilizer acts via a sufficiently high projective embedding and is an algebraic group with zero Lie algebra because a K3 has no global vector fields.

Take the polynomial of Lemma 1 for this $L$. Given a solution over $L(X)$, its first coordinate $f$ restricts to a constant integer on each of those curves meeting the open of regularity of the tuple, by Lemma 2 applied to the parametrization. Only finitely many miss the open.

If $f$ were nonconstant, resolve the pencil of $f$ over $\overline k$ and take its Stein factorization. The resulting smooth projective surface maps to a smooth curve with connected fibers, followed by a finite map to $\mathbb P^1$. All but finitely many fibers of the first map are smooth and geometrically integral by generic smoothness and connectedness. Each of the infinitely many rational curves above has vertical strict transform, so infinitely many such smooth fibers are rational, as each exceptional fiber has only finitely many components. The generic geometric fiber must then have genus zero by constancy of genus on the smooth locus.

This contradicts the existence of a nonzero regular two-form pulled back from the K3. On a smooth rational fiber the canonical bundle of the surface restricts to the canonical bundle of that fiber by adjunction, hence every regular two-form vanishes there. Vanishing on a dense union forces the form to be zero. Thus $f$ is constant and its restriction to one of the curves shows it lies in $\mathbb Z$. $\square$

## 5. Constants, products and undecidability

In each case the argument gives a model over a finite extension $L$ on which specialization preserves the two properties. For products one may take a common finite extension before choosing the polynomial. The towers in Theorem 3 can be concatenated by base change since Zariski dense sets of rational points remain dense after field extension. The proof of Theorem 5 also works over a preceding field satisfying properties 1 and 2, using the same parametrized curves after base change. Dominant rational images inherit the conclusion by inclusion of fields.

For a function field $k(X)$ as above, quotients of integers with nonzero denominator define $\mathbb Q$ existentially. The field $k$ is then Diophantine even without parameters. If $u$ has the minimal polynomial over $\mathbb Q$ of a primitive element of $k$, then $u$ lies in $k$ by geometric integrality, and $1,u,\ldots,u^{[k : \mathbb Q]-1}$ span $k$ over $\mathbb Q$. Quantify $u$ and the rational coefficients. The same argument holds for the indicated purely transcendental extensions.

Finally, for any computably enumerable $S\subseteq\mathbb N$, take an integer equation representing $S$ over $\mathbb Z$ by the Davis–Putnam–Robinson–Matiyasevich theorem. Impose $P$ on each unknown. Combine all equations with the same nonsquare $p$ from Lemma 1. In the fields constructed by Theorem 3 it stays nonsquare by geometric integrality at every stage, and in Theorem 5 by geometric integrality of $X_L$. It therefore stays nonsquare in every subfield being considered. A positive instance has witnesses in $\mathbb Z$ for every equation. Conversely any solution over any subring forces the original unknowns to be integers. This gives a single many-one reduction valid over all the subrings for fixed $X$, without requiring any presentation of the subring. In particular Hilbert's tenth problem with integer coefficients is undecidable in each.
