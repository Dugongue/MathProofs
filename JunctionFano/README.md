# Terminal Fano junctions with undecidable rational solubility

For a cubic $Y=V(f)\subset\mathbf P^{n-1}$ write $f(x)=T(x,x,x)$ with $T$ symmetric trilinear. The scheme of common junctions of points $[p_i]$ on $Y$ is cut out by
$$
 f(x)=0,\qquad T(p_i,p_i,x)=0,\qquad T(p_i,x,x)=0 .
$$
These equations say that each span with the junction is contained in the cubic, allowing a span to be a point. For two distinct endpoints not joined by a line they give exactly the intermediate points of two-line chains.

**Geometric theorem.** Work in characteristic zero. Fix integers $m\ge1$ and $l\ge2$. Suppose every nonzero geometric vector $z$ satisfies
$$
 \operatorname{rank} T(z,-,-)\ge 2m+6(m+1+l).
$$
Then for every independent list $p_1,\ldots,p_m$ of representatives of points on $Y$, the scheme of common junctions is a geometrically integral terminal Fano complete intersection. Put $a$ equal to the rank of the $m$ linear equations. Its dimension is $n-a-m-2$ and its anticanonical class is $(n-a-2m-3)$ times the hyperplane class. The affine cone is also terminal. On both spaces the singular locus has codimension at least $l$ and minimal log discrepancy along it at least $l$ when nonempty.

**Arithmetic consequence.** Assume the [Diophantine integer definition used in the rational distance theorem](../LinesAndFieldsOnCubics/RationalCubic.md). For arbitrarily large prescribed $l$ there is a **single** smooth rational cubic over $\mathbb Q$ on which rational solubility of these projective schemes for two rational endpoints is computably enumerable complete. This already holds on a computable family with no direct line, with a point over every completion, and with all the geometric properties just stated. There is no computable bound for the least height of a rational junction on positive instances in terms of the endpoint heights.

## 1. Rank after imposing the linear equations

Restrict to the vector space $W$ given by the linear equations and put
$$
 d=n-a,\quad c=m+1,\quad D=d-c,\quad R=6(c+l).
$$
Write $F=f|_W$ and $Q_i=T(p_i,-,-)|_W$ for the quadratic forms. Restricting a bilinear form to a subspace of codimension $a$ loses at most $2a$ in rank. Thus every nonzero combination of the quadrics has rank at least $R$, and so does the contraction of the trilinear form of $F$ by any nonzero vector in $W$. The independence of the $p_i$ is used here. No independence of their tangent hyperplanes is needed.

We prove the estimates over finite extensions of finite fields and transfer them as in [the linear cubic bound, §§4–6](../LinearCubicBound/README.md). For a given positive length $N$, spread the coefficient data over a finitely generated integral ring over $\mathbb Z[1/6]$. Both uniform rank conditions hold geometrically on a dense open, since failure is a closed incidence with a projective parameter. Fix a closed point there and let $\mathbb F_q$ range over finite extensions of its residue field. All constants below may depend on $N$ and the fixed fibre.

## 2. Two bounds on a character sum

Use $A=\mathbb F_q[t]/(t^N)$ and the functional $\tau$ taking the coefficient of $t^{N-1}$. For $u\in A$ put $h(u)=N-\operatorname{ord}(u)$ with order capped at $N$. For any nontrivial additive character $\psi$ of $\mathbb F_q$ consider the normalized sum
$$
 S=\mathbb E_{x\in W_A}\psi\left(\tau\left(u F(x)+\sum_i v_iQ_i(x)\right)\right),
 \quad r=h(u),\quad s=\max_i h(v_i),\quad b=\max(r,s)>0 .
$$


First $|S|\ll q^{-Rr/4}$. Two differences as in the cited proof bound $|S|^4$ by the probability that for independent uniform shifts $y,z$ one has
$$
 T(y,z,-)|_W=0\bmod t^r.
$$
Indeed the quadratic terms disappear from the linear part of the second difference and the top-coefficient pairing on $A$ is perfect. If $y$ has order $j<r$ then after factoring out $t^j$ the matrix in $z$ has a unit minor of size $R$ by the rank hypothesis. The conditional probability is at most $q^{-R(r-j)}$. Order at least $j$ costs $dj$ and $d\ge R$. Summing, including $y$ divisible by $t^r$, gives at most $(r+1)q^{-Rr}$.

Second, for $s>r$ we have $|S|\le q^{-R(s-r)/2}$. Average the phase over translations by the subgroup $t^r W_A$. By Cauchy–Schwarz the squared absolute value is bounded by the mean over shifts $y$ in this subgroup of the absolute value of the mean first difference over $x$. The cubic part cancels because $ut^r=0$. The remaining linear phase averages to zero unless
$$
 \left(\sum_i v_i Q_i\right)(y,-)=0\quad\text{over }A,
$$
using the bilinear polarizations. After removing $t^{N-s}$ the combination has a unit minor of size $R$, and after removing $t^r$ from $y$ we need vanishing through length $s-r$. This gives the second bound.

Together these imply $|S|\ll q^{-Rb/6}$, since either $r\ge 2b/3$ or $s-r>b/3$. The number of coefficient tuples at level $b$ is at most $q^{cb}$. Orthogonality with respect to the perfect top-coefficient pairing thus gives the count of solutions in $W_A$
$$
 q^{DN}+O(q^{DN-l})
$$
by summing the errors at the finitely many positive levels.


## 3. The singular centres

At length one the locus of deficient Jacobian rank in $W$ has dimension at most $d-R+m$. In fact a projective relation on the gradients has $m$ parameters. For a relation involving just the quadrics the bound before allowing these parameters is $d-R$ by the rank hypothesis. For a relation involving $F$ the highest parts are its gradient. The zero locus of this gradient has dimension at most $d-R$, since at each nonzero zero the derivative has rank at least $R$ by the contraction hypothesis, and the origin alone also meets the dimension bound. Passing to the highest parts gives an upper bound on dimension by projective closure and intersection with infinity. This proves the assertion. In particular $d-R+m\le D-l$.

By the count at length one the smooth centres contribute $q^D+O(q^{D-l})$ points. Here one can first apply Lang–Weil along extensions splitting all geometric components to see that there is just one component of dimension $D$, since the number of equations forces every component to have dimension at least $D$. The same argument works at each length. Subtracting the smooth centres times $q^{(N-1)D}$ from the count in §2 bounds the count above deficient centres by $O(q^{ND-l})$. Another application of Lang–Weil gives dimension at most $ND-l$ there.

These assertions on dimensions and geometric irreducibility hold at every closed point of the indicated open and hence at the geometric generic point by constructibility. This proves them for the original characteristic-zero data at every fixed length. Since the jets are complete intersections, smooth over the smooth centres and irreducible, they are reduced. Serre's criterion gives normality at every length. The affine cone is terminal by [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=2). More precisely, the [contact formula and inversion of adjunction](https://arxiv.org/pdf/math/0612862) give the infimum of the ambient jet costs over singular centres minus $cN$, over positive lengths $N$. This is at least $l$. Threshold zero cannot lower it since the centres already satisfy the equations.


The projective assertions follow on the punctured cone by local products with the multiplicative group, including the jet cost estimates since each smooth factor contributes its full expected jet dimension. The anticanonical formula follows by adjunction for $m$ quadrics and one cubic on $\mathbf P(W)$. Its coefficient is positive by hypothesis.

## 4. Arithmetic on a fixed cubic

Take the [high-rank construction](../HighRankUniversalCubic/README.md) with the full Hessian rank bound in the theorem for $m=2$. Its [distance construction](../LinesAndFieldsOnCubics/RationalCubic.md) realizes a computably enumerable complete graph relation on a computable sequence of distinct rational marks, with all distinct pairs locally joined in two lines. For instance one can use edges between the two members of the $j$-th disjoint pair exactly when $j$ belongs to a fixed complete computably enumerable set. No pair under test is on a common line. Hence the two-line condition is precisely existence of a rational point of the scheme in the geometric theorem. Rational points can be enumerated, proving completeness. A computable junction height bound on positive instances would permit finite search and decide the relation, a contradiction.

For these pairs $a=2$. Indeed proportional gradients would put each mark in the tangent hyperplane of the other and both mixed coefficients would vanish, giving a line. Thus even the multidegree and dimension of the projective complete intersections are constant in this family.

This is a statement about possibly singular Fano varieties and about local points without a smoothness condition. It does not assert local solubility in the smooth locus. The ambient cubic itself is rational with rational points.


In fact every real junction for the designated pairs is singular. By the polar subtraction in [the distance proof, §4](../LinesAndFieldsOnCubics/RationalCubic.md) and [the simultaneous construction, §4](../LinesAndFieldsOnCubics/Simultaneous.md), all such junctions lie in the old core with the added blocks zero. This linear space has smaller dimension than the geometric junction scheme, since the added blocks can be taken arbitrarily large. A smooth real point would give a real manifold of the full geometric dimension there by the implicit function theorem, which is impossible.
