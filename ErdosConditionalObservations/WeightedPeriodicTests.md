# Escaping arbitrary measurable periodic tests under a weighted rank inequality

For $0<x\le1/3$ define
$$
                  h(x)=x\left(1+\tfrac12\log_2(1/(3x))\right),
                  \qquad h(0)=0 .
$$
The function is increasing and concave on $[0,1/3]$. We charge a test according to its forbidden fraction, independently of the number and arrangement of its components.

**Torus theorem.** Let $v_i\ne0$ be a finite list of integer vectors in $\mathbb Z^n$, and $B_i\subset\mathbb T=\mathbb R/\mathbb Z$ Lebesgue measurable with lengths $\delta_i<1/3$. Suppose for every nonempty sublist $I$,
$$
             \sum_{i\in I}h(\delta_i)
                  <\tfrac13\operatorname{rank}_{\mathbb Q}(v_i:i\in I).
             \tag{1}
$$
Then the set of $x\in\mathbb T^n$ satisfying $v_i\cdot x\notin B_i$ simultaneously has measure at least
$$
                 \alpha_r=(2/3)^r/r!
$$
where $r$ is the rank of the whole list. The tests may be translated separately. For countably many tests by finitely supported characters of a product of circles, if every $B_i$ is open and (1) holds for finite sublists, there is a simultaneous solution.

In particular if every selection of one representative from each of $m$ distinct groups has rank at least $m/b$, it suffices that every group satisfy $\sum_{i\text{ in group}}h(\delta_i)<1/(3b)$. Choose a representative for each group met by a given sublist and compare ranks. The number of tests in a group need not be bounded. At a common width $\delta$ and density bound $|I|\le b\operatorname{rank}(I)$, the scale of sufficient widths from (1) is $1/(b\log(2b))$.

The finite-field argument uses the quotient and cohomology method of [Amir Jafari, The Alon–Jaeger–Tarsi conjecture and graded injectivity for products of bases, Hexagon 2612.04439v1](https://hexagonmath.org/pdf/2612.04439), especially Sections 2–4 and the interpolation argument of Corollary 1.2. That preprint's Theorem C already gives a positive forbidden fraction for fixed density by a uniform bound on the size per test. We use a continuous logarithmic cost on the **actual individual multiplicities** and a random translate of a large prime grid to handle unequal, arbitrary measurable tests. For the earlier irredundant-cover approach see [Nagy, Pach and Tomon](https://arxiv.org/abs/2205.03389).

## 1. Weighted finite-field statement

Let $p\ge7$ be prime, $V$ the space of linear forms on $\mathbb F_p^n$, and $S=\operatorname{Sym}(V)$. Write
$$
                 B=S/(x_1^p,\ldots,x_n^p)
$$
in any basis, since the ideal is invariant under basis change. Take a list $A$ of nonzero forms $z_i$ with positive integer weights $m_i<p/3$ and assume
$$
      \sum_{i\in I}h(m_i/p)<\tfrac13\operatorname{rank}_{\mathbb F_p}(z_i:i\in I)
                \qquad(\varnothing\ne I\subseteq A). \tag{2}
$$
With $P_A=\prod_i z_i^{m_i}$, multiplication by $P_A$ on $B$ is injective on each homogeneous component of degree $d<2p/3$.

Consequently, for arbitrary subsets $C_i\subset\mathbb F_p$ of sizes at most $m_i$, the points $y$ satisfying $z_i(y)\notin C_i$ for all $i$ determine every polynomial of total degree below $2p/3$. In particular such points exist. Indeed enlarge to equality of sizes and multiply a nonzero polynomial $f$ by $\prod_i\prod_{a\in C_i}(z_i-a)$. Its top part is nonzero modulo $(x_j^p)_j$ by the asserted injectivity. Some monomial of maximal total degree therefore has every exponent below $p$. It survives reduction by $x_j^p=x_j$, since each such replacement lowers total degree. The resulting polynomial is nonzero as a function by the univariate root bound applied one variable at a time. Wherever the product is nonzero the forbidden values are avoided and $f$ does not vanish.

We give the proof of injectivity, including the reductions from Jafari in the special form needed here.

## 2. The quotient and the logarithmic cost

Put $R=p/3$ and define
$$
    \phi(y)=
    \begin{cases}
    y(1+\tfrac12\log_2(R/y)),&0<y\le R,\\
    R,& y\ge R,\\
    0,& y=0 .
    \end{cases}
$$
Thus $\phi(m)=p\,h(m/p)$ below the cap. This is nondecreasing, concave and subadditive. For $x\ge y>0$ with $y<R$ we have
$$
               \phi(x)+\phi(y)-\phi(x+y)\ge y. \tag{3}
$$
When $x\ge R$ use $\phi(y)\ge y$. Otherwise extend the logarithmic expression to $2R$. Its values at $R,2R$ agree, so by concavity it dominates the capped function between them. For that expression the left side equals
$$
       \tfrac12(x+y)H_2(y/(x+y)),
$$
where $H_2$ is binary entropy in bits. Concavity on $[0,1/2]$ gives $H_2(u)\ge2u$, proving (3).

Assume a failure of injectivity and take one of least ambient dimension among all lists satisfying (2) and degrees below $2p/3$. Combine proportional forms by adding weights. The resulting list still satisfies (2), since the full weight along a line is below $R$ by $\phi(y)\ge y$ below the cap and the cost can only decrease.

For a subspace $W\le V$, project away $W$, discard zero images, and combine proportional images by adding weights. Write $\pi_W A$ for this list and $\Phi$ for the sum of costs $\phi$ on a list. Choose $W$ minimizing
$$
                      R\dim W+\Phi(\pi_W A)
$$
and having largest dimension among minimizers. It is proper by (2) at $W=0$. The product on the labels in $W$ acts injectively in every required degree by minimality of ambient dimension, with the empty case immediate. Hence the failure passes to the projected list in a degree no larger than the original one. Indeed choose complementary coordinates and take the component of a kernel element of least $W$-degree. In the least possible resulting $W$-degree the product acts on that component as the tensor product of multiplication by the inside factors and multiplication by the projected outside factors. If both maps were injective in the corresponding degrees that component could not vanish.

Denote the projected list now by $A$ and its space by $V$. It is nonempty. The choice of minimizer implies for every nonzero subspace $Y$ of this quotient
$$
                \Phi(A)-\Phi(\pi_Y A)<R\dim Y . \tag{4}
$$
Indeed the difference compares the objective at the minimizer with its enlargement by $Y$, and equality is excluded by maximal dimension. Thus every weight is below $R$, by taking its line and using subadditivity for other mergers. Let $N=\sum_i m_i$. For each $Y$ define
$$
 L(Y)=N-\sum_G\max_{i\in G}m_i
$$
where $G$ ranges over the nonzero proportionality classes modulo $Y$. From (3), combining each class in descending weight order and charging the full weight of labels in $Y$, we obtain
$$
                         L(Y)\le R\dim Y . \tag{5}
$$
The zero subspace gives equality since the list is simple, meaning its forms are pairwise nonproportional.

## 3. Detecting a kernel element

Here and in Section 4 we spell out the specializations of Jafari's Lemmas 2.1–2.3. For a list of labels with weights below $p$, call a linearly independent set of labels a face, including the empty set. For a face $J$ write $U_J$ for its span and put
$$
 S_J=S/(z_i^{m_i}:i\in J),\qquad
 C_s^j=\bigoplus_{|J|=j} S_J\otimes\bigwedge^s(V/U_J).
$$
The sum runs over faces only. Give exterior factors polynomial degree zero. With each inclusion of one more label use the quotient on both factors and the usual alternating sign in a fixed ordering. This defines a differential $\partial$ raising $j$ by one, since each two-step inclusion cancels in its two orders. Denote the cohomology in polynomial degree $D$ by $H_s^j(A)_D$. Over $\mathbb F_p$ the map $z\mapsto z^p$ is linear, so on each face the Koszul differential $\kappa$ from $V/U_J\to S_J$, $z\mapsto z^p$, is well defined. It lowers $s$ by one, raises polynomial degree by $p$, and commutes with $\partial$. It is exact at positive exterior degrees, since extending the face to a basis makes the added $p$th powers a regular sequence on $S_J$. Equivalently the complex there is the tensor product over the field of the one-variable complexes of multiplication by a $p$th power, together with the truncated factors from $J$.

A nonzero homogeneous kernel element of degree $d$ lifts to a polynomial $f$. The nonzero polynomial $fP_A$ vanishes on passage to $B$ and is killed by $\partial$ on the empty face. Hence choose $u_1$ with $\kappa u_1=fP_A$ and then $\kappa u_{i+1}=\partial u_i$ until $\partial u_s=0$. Exactness gives the successive choices as $\kappa\partial u_i=0$, and exterior degree is bounded. Choose a shortest such chain. Its last term gives
$$
                    H_s^{s-1}(A)_{N+d-sp}\ne0. \tag{6}
$$
For if $s>1$ and $u_s=\partial v$, subtracting $\kappa v$ from $u_{s-1}$ shortens the chain. At $s=1$ there are no incoming boundaries.

## 4. Reducing a nonzero class

For deletion remove a label. For contraction quotient by the span of the indicated labels and drop zero images, keeping proportional nonzero images as separate labels for now. In what follows each step produces a nonzero cohomology group on the resulting list. Polynomial degree never increases.

**Any list.** For a specified label $z$ a nonzero $H_s^j(A)_D$ permits either deletion with no changes of indices or contraction of $z$ lowering $j$ by one with $s$ unchanged. Indeed the cochains supported on faces containing $z$ form a subcomplex with deletion as quotient. Filter this subcomplex by powers of $z$. At filtration degree $i$ for $0\le i<m_z$, the associated graded is the row for the contraction, with face degree raised by one and polynomial degree raised by $i$. Extend a face containing $z$ to coordinates to see this, with classes represented by $z^i$ times any lift from the quotient. The conclusion follows by the long exact sequence and the fact that a finite filtered complex with nonzero cohomology in a degree has a graded piece with nonzero cohomology in that degree.

**Simple list.** For a specified $z$ we can instead demand one of these three outcomes.

* Delete $z$ without changing $s,j$, lowering $D$ by $m_z$.
* Contract $z$, lowering $s$ by one without changing $j$.
* Contract a subspace of dimension $v\ge2$, lowering $j$ by at least $v-1$ without changing $s$.

To verify this, modify the complex on faces containing $z$ by omitting $z$ only from the exterior quotient. The modified complex maps onto the original one. Its kernel consists on those faces of wedges having the factor $z$, hence is the subcomplex on faces containing $z$ in exterior degree $s-1$ by wedging a lift with $z$. If the original class fails to lift, the connecting map gives a nonzero class on that kernel in face degree $j+1$. The preceding filtration gives the second outcome.

For a nonzero lift consider the map from the deletion complex, shifted in polynomial degree by $m_z$, to the modified complex given by multiplication by $z^{m_z}$ and zero on faces containing $z$. Its image on cohomology gives the first outcome if it contains the lift. Otherwise the mapping cone has nonzero cohomology in degree $j$. Source faces have degree one less than their cardinality there.

In the cone retain only faces avoiding $z$ but spanning it, in both source and target. They form a subcomplex with acyclic quotient. Indeed filtering the quotient by the number of other labels gives, for each $J$ with $J\cup\{z\}$ independent, the exact three-term sequence
$$
       S_J \xrightarrow{z^{m_z}} S_J\longrightarrow S_J/(z^{m_z})
$$
with the common exterior factor and the source shift. The first map is injective in coordinates extending $J\cup\{z\}$.

Each retained face has a unique minimal subset $I$ spanning $z$, by uniqueness of the representation in an independent set. This subset is unchanged on adjoining labels. Thus the retained cone splits by $I$. Choose a summand giving nonzero cohomology and write $U=\operatorname{span}I$, $v=|I|\ge2$ by simplicity. Its faces are $I$ joined to faces of the contraction by $U$. Filter by powers of the ideal of $U$, counting the source shift $m_z$ in this filtration as well. The associated graded is the tensor product of the contraction complex with the two-term complex
$$
             L \xrightarrow{z^{m_z}} L,\qquad
             L=\operatorname{Sym}(U)/(y^{m_y}:y\in I),
$$
in face degrees $v-1,v$ with source polynomial shift $m_z$. Indeed on each face extend the other labels to a complement of $U$. In these coordinates the assertion is the ordinary tensor decomposition, and changing the complement adds only terms of higher filtration degree to lifts from $V/U$. The identification on the associated graded therefore respects the adjoining maps. Ordering $I$ first gives the tensor signs. The filtration is finite in fixed polynomial degree, so the Künneth formula over the field yields a nonzero class in the contraction with face degree $j-v+1$ or $j-v$ and polynomial degree at most $D$. This proves the third outcome.

## 5. Paying for all contractions at once

For a nonzero $H_s^j(A)_D$ on the simple quotient of Section 2, fix priority on labels in decreasing weight order, breaking ties arbitrarily. Apply the simple-list rule whenever possible. Whenever the current list has a parallel pair, apply the any-list rule to a lower-priority member. Stop with the empty list or at indices $(0,0)$ on a simple list. Termination follows because each move removes a label.

The combined contraction subspace $Y$ in the original quotient has dimension at most $s+2j$, since each contraction of dimension $v\ge2$ costs at least $v-1\ge v/2$ units of face degree. For every nonzero proportionality class modulo $Y$, its highest-priority member cannot be discarded by the any-list deletion. A higher-priority parallel companion would still be in its final class, since neither image could become zero without the other. Thus that member was either deleted at full polynomial degree cost or survives to the end. On a terminal simple list at indices $(0,0)$ a polynomial in the kernel of the face map is divisible by every remaining power and hence by their product by unique factorization. The empty case costs nothing further. It follows that
$$
                  N-D\le L(Y)\le R(s+2j).
$$
Apply this to (6), with $j=s-1$. We get $sp-d\le(p/3)(3s-2)$, or $d\ge2p/3$, contradicting the assumed failure. This proves the finite-field assertion.

## 6. Passing to arbitrary measurable forbidden sets

Fix a finite list as in (1). Take arbitrarily large primes $p$ for which every rational sublist rank is preserved on reduction modulo $p$. All sufficiently large primes work, by nonzero minors. Choose $\eta>0$ small enough that the inequalities remain strict and every argument stays below $1/3$ when all $\delta_i$ are increased by $2\eta$.

Take $y$ Haar uniform in $\mathbb T^n$. On the translated grid $y+p^{-1}\mathbb F_p^n$, test $i$ forbids exactly the residues
$$
               C_i(y)=\{a\in\mathbb F_p: \ v_i\cdot y+a/p\in B_i\}.
$$
The fraction $|C_i(y)|/p$ converges in $L^1(dy)$ to $\delta_i$. In fact $v_i\cdot y$ is Haar, and averaging over $p$-torsion translations of the circle is an $L^1$ contraction which kills all nonconstant terms of any fixed trigonometric polynomial for large enough $p$. Approximate $1_{B_i}$ in $L^1$ by such polynomials. This step requires no boundary regularity.

For large $p$ there is therefore a set of $y$ of measure tending to one on which all the sizes are at most $m_i=\lceil p(\delta_i+\eta)\rceil$. These satisfy (2). Choose coordinates over $\mathbb F_p$ so all forms depend only on the first $r$ variables. By interpolation there are at least $\binom{r+d}{r}$ passing vectors in those variables, the dimension of the polynomials of degree at most $d=\lceil2p/3\rceil-1$. Each such grid therefore has passing fraction at least $\binom{r+d}{r}p^{-r}$, which tends to $\alpha_r$. The average grid fraction over all $y$ equals the Haar measure of the passing set by translation invariance. Passing to the limit gives the stated bound. For open forbidden sets in a countable system, the closed conditions on a compact product of circles have the finite intersection property, completing the proof. $\square$

## 7. Ordered shifts with many tests per row

In the [ordered shift model](../ErdosInfiniteCompatibility/OrderedStars.md) write $\Gamma=\bigoplus_{i\ge1}\mathbb Ze_i$, ordered by the sign of the last nonzero coordinate. For circle arrays $X,T$ indexed by $g\le0$ write
$$
           Y_i(g)=X_g+T_{g+e_i},
           \qquad T_h=0\text{ for }h>0 .
$$
Fix $T_0$ arbitrarily. On each row $i$ allow countably many integer character tests of finite support, each having at least one nonzero coefficient at some $g\le-e_i$. Give each test an arbitrary open forbidden subset of the circle of length $\delta<1/3$. If
$$
              \sum_{\text{tests on row }i} h(\delta)<1/6
              \quad\text{for every }i,
$$
there exist $X,T$ passing all the tests on all rows. For finitely many tests arbitrary measurable forbidden sets are allowed and the passing set has positive Haar measure in the free variables.

Indeed apply the representative-rank argument of [Escape from thin periodic strips](PeriodicStrips.md). For completeness, choose one character per represented row of a finite list. Let $p_i$ be the least address of a nonzero coefficient there and $q_i=p_i+e_i\le0$. Absorb the fixed $T_0$ contribution into the forbidden set. If the resulting forms have rank $r$, there are at most $r$ distinct $p_i$ by projecting to $X$ and taking one form per distinct first nonzero coordinate. Likewise there are at most $r$ distinct strictly negative $q_i$ by projecting to free $T$. Since the $e_i=q_i-p_i$ are independent over the rationals, the number of represented rows is at most $2r$. This proves (1) by the group observation.

A test may use an arbitrarily fragmented set of residues. A common deletion defined by arbitrary joint conditions on an entire row need not admit such a description at low total cost. The result concerns the stated character tests and does not settle the similarity conjecture.
