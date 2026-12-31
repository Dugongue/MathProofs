# Integral points, graph capacity and eight further questions

## 187 · A counterexample for all odd primes at once

**The universal assertion with a reduced horizontal boundary is false.** Consider
$\mathcal X=\mathbf P^1_{\mathbf Z}\setminus V(T^4-2Z^4)$,
based at $b=[1:0]$. The rational point $x=[0:1]$ belongs to every depth of the specified locus, for **each** odd prime $p$, yet does not come from $\mathcal X(\mathbf Z)$.

This uses the boundary phenomenon of the cubic counterexample in Hexagon 2612.11541. Here is a proof with an entire family. Take a squarefree integer $A>1$, $d\ge3$, $D=V(T^d-AZ^d)$ and any odd prime $p\nmid dA$. This is a finite flat reduced horizontal divisor, since the monic polynomial gives a torsion-free algebra with reduced generic fibre. It has $d$ distinct geometric generic points. The complement is regular, the pair has good reduction at $p$, and $b$ is integral. Evaluating the defining form at $x$ gives $-A$, a unit away from the primes of $A$. By separatedness of the projective line the rational section has no alternative integral extension avoiding $D$ at those primes. In particular its image at $p$ cannot equal that of any integral point.

**Local proof.** At $\ell\mid A$ the divisor has one Galois orbit over $\mathbf Q_\ell$ by Eisenstein. Put $V=U_1$. Geometric inertia generators at the punctures have the single relation that their sum vanishes in the abelianization. Thus

$$
V=(\mathbf Q_p[D(\overline{\mathbf Q}_\ell)]/\mathbf Q_p\mathbf 1)(1).
$$

For a finite-image representation $W$ and $j>0$, $W(j)$ has zero invariants, as one sees after killing the finite action and taking Frobenius. By local Tate duality and the local Euler characteristic formula at $\ell\ne p$,

$$
\dim H^1(G_\ell,W(j))=\dim H^0(G_\ell,W^\vee(1-j)).
$$

For $V$ this dimension is the number of orbits minus one, hence zero. In degree $j\ge2$ the central graded quotient is a quotient of $V^{\otimes j}$ by the iterated bracket construction, hence again of the form $W(j)$ with $W$ of finite image. The displayed dimension vanishes. Induction in the pointed-set cohomology sequence of each central extension now gives $H^1(G_\ell,U_n)=\{1\}$ at every depth. The neutral class is realized by $b$.

**Global proof.** Use the actual path torsor from $b$ to $x$ modulo the $(n+1)$-st lower central subgroup. As usual it is unramified outside the bad primes and $p$, and crystalline at $p$ because both endpoints are integral there with good reduction. At every other prime where $x$ is integral its own local path is allowed. The preceding calculation deals with every remaining prime. Hence its global class is Selmer and localizes at $p$ to $j_p(x)$, as required. These are the local conditions and path maps of [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2–3](https://arxiv.org/pdf/1209.0640). Taking $A=2$ and $d=2^s$ for any $s\ge2$ gives infinitely many distinct puncture counts with one fixed set of good primes. In this subfamily $D$ itself is regular. It is étale away from two, and at two its Eisenstein equation gives a discrete valuation ring with uniformizer $T/Z$. Thus requiring regularity of the divisor alone is insufficient. The same argument checks the cubic $T^3-5TZ^2-5Z^3$ at $p=3$ by Eisenstein at $5$ and squarefree reduction of the polynomial modulo $3$.

**Limit of the counterexample.** Even when the orbit count exceeds one, the same computation gives an injection from the local cohomology at depth $n$ to that at depth one, since the higher central $H^1$ vanish. After passing to a splitting field, depth one tests valuations of ratios of linear factors, by Kummer theory. More explicitly, take primitive local equations $L_i$ for the punctures and primitive coordinates for a point $y$. Relative to an integral basepoint, whose $L_i$-values are units, the tests are $v(L_i(y))-v(L_j(y))$. Restriction at this abelian level is injective by corestriction. Thus a nonintegral rational point passing the local test via its own class requires all valuations to be equal and positive, forcing all punctures to reduce to one point. A single geometric point of the special fibre alone does not imply a single Galois orbit in characteristic zero. Excluding total collision rules out this mechanism on the punctured line. It leaves open whether a different Selmer class can give an extra local point. The everywhere étale three-section example already has an affirmative answer by [Betts, Kumpitsch and Lüdtke, Theorem D](https://arxiv.org/pdf/2305.09462). Large finite depth-two searches are unnecessary for either conclusion and are not certified here.

## 249 · Exact capacity comparisons without a computability claim

Write $\boxtimes$ for strong product, $G^m$ for strong powers, and call two letters confusable if equal or adjacent. A code is a set of words in which every pair has a nonconfusable coordinate. The lexicographic product confuses a pair if its outer letters are adjacent, or if they coincide and its inner letters are confusable.

**Ordered products.** For all nonempty finite simple graphs $G,H,Z$,

$$
\Theta((G\circ H)\boxtimes Z)=\Theta(G\boxtimes H\boxtimes Z).
$$

In particular the answer to [Sason, question (145)](https://arxiv.org/pdf/2608.06573) is negative in both orders.

For the upper bound the lexicographic graph has all strong edges. For the reverse take an independent code of size $M$ in $(G\boxtimes H\boxtimes Z)^m$. Choose $k$ codewords independently, writing them $(g_i,h_i,z_i)$ with entries of length $m$. Form $k+1$ blocks $(g_i,h_{i+1},z_i)$ for $0\le i\le k$, with $g_0,z_0,h_{k+1}$ fixed. At the first differing input block $i$, separation through $g_i$ or $z_i$ survives in output block $i$. Separation through $h_i$ survives in block $i-1$ because the outer words there coincide. This gives rate $M^{k/(m(k+1))}$. Let $k$ tend to infinity and take the supremum over $m$.

**Why finite type classes need care.** In [Vrana, preprint version 1, Lemma 3.9, (48)](https://arxiv.org/pdf/1903.01857v1), substitute an edgeless pair $a,b$ and a singleton $c$ into the two vertices of a complete graph. Restrict to words having each letter once. The words $abc,bca,cab$ are pairwise separated through $a,b$. The proposed upper graph has a complete outer type graph and only two inner orderings, so its independence number is two. This disproves that finite upper comparison. It says nothing by itself against a limiting formula or about later versions.

**Extension to arbitrary sets of outer words with fixed counts.** Let $B=G[(H_v)_v]$ be substitution, so each outer letter $v$ has its own inner graph. Fix a nonempty set $S$ of length-$m$ outer words each having counts $n_v$. Let $A=G^m[S]$, let $D$ be the subgraph of $B^m$ induced by all words above $S$, and put $P=\boxtimes_v H_v^{n_v}$, omitting zeros. For every nonempty graph $Z$,

$$
\Theta(D\boxtimes Z)=\Theta(A\boxtimes P\boxtimes Z).
$$

For the lower bound group $r$ rows of $S$ into one block. Use the preceding shift on a code in $(A\boxtimes P\boxtimes Z)^r$, placing the inner letters of each next row at the occurrences of the corresponding outer letter in the current row, in order. At the first differing block the preceding outer block is identical, so a separating inner pair lands at the same position. The endpoint rows can always be filled. Let the number of blocks grow, then take the supremum over $r$.

For the upper bound let $C$ be any independent code in $(D\boxtimes Z)^r$. Encode $k$ successive codewords by retaining all outer and $Z$ words, and allocating for each used $v$ a list of $rm+(k-1)rn_v$ positions carrying letters of $H_v$. In each block of $rm$ coordinates use the first $rm$ still vacant positions in that list as a temporary array. Write an inner letter of type $v$ at array position $j$ exactly when the outer letter at coordinate $j$ is $v$. Only those positions become occupied. At the end fill any remaining vacancies arbitrarily. For two inputs the first differing block starts with identical vacant positions. Its separating coordinate either survives in the outer or auxiliary graph or has equal outer letter $v$ and separated inner letters written at an identical position. No write is overwritten. This proves

$$
|C|^k \le \alpha\left((A\boxtimes P\boxtimes Z)^{rk}
 \boxtimes \mathop{\boxtimes}_{v:n_v>0} H_v^{r(m-n_v)}\right).
$$

Fixing the extra coordinates costs at most their total vertex count, a constant independent of $k$. Take $rk$-th roots and the indicated limits. The proof uses the first differing **codeword**. It would be invalid for arbitrary pairs of nonconfusable sequences whose earlier differing blocks could still be confusable.

**Further consequence with inner types fixed.** Let $D_s$ use all outer words of counts $sn_v$ and require fixed inner counts $s n_{v,h}$, with $\sum_h n_{v,h}=n_v$. Let $R_s$ be the strong product of the outer type graph with the separate inner type graphs for these same counts. Then

$$
\sup_s \alpha(D_s\boxtimes Z^s)^{1/s}
=\sup_s \alpha(R_s\boxtimes Z^s)^{1/s}.
$$

For a code at scale $s$ the shift gives the lower bound using one extra block, with all filler words chosen of the prescribed types. For the upper bound choose a fixed integer $q$ with $q n_v\ge m-n_v$ for all used $v$. Encode $k$ blocks as before with lists of length $(k+q)s n_v$. Each ends with exactly $qs n_v$ free positions, so the missing counts $qs n_{v,h}$ fit exactly. Append $q$ fixed outer blocks and corresponding auxiliary coordinates. This embeds the code powers in independent sets at scale $(k+q)s$ on the right. Taking roots gives the claim. No assertion for arbitrary individual spectral points is needed.

None of the formulas gives a computable stopping rule for the lower estimates to $\Theta$. Even strict failure to attain a given bound at every finite power allows equality in the limit. The proposed undecidability route would need a strict limiting deficit on negative instances. No such deficit is proved here.

## 186 · Commensurated subgroups and bounded denominators

**An auxiliary question has a negative answer.** In the terminology of [Shalom and Willis, end of §6](https://arxiv.org/pdf/0911.1966), fix $M,L$. Products of at most $M$ elementary rational matrices of denominator at most $L$ cannot cover $\mathrm{SL}_2(\mathbf Z)$.

To prove it, maintain a prefix as an integral product followed by a rational remainder $R$ in a finite set, initially $\{I\}$. For the next elementary factor $E(t)=I+tN$, choose an integer $q>0$ making $qRNR^{-1}$ integral. Write $t=kq+s$, with $0\le s<q$. There are only finitely many possible $s$ for each $R$, by the denominator bound. Then

$$
R E(t)=(I+qRNR^{-1})^k R E(s).
$$

Induction through $M$ steps keeps the remainder set finite. If the final product is integral the last remainder is integral too. Every extracted factor is a power of an integral unipotent, conjugate in $\mathrm{SL}_2(\mathbf Z)$ to a translation by choosing a primitive fixed vector and extending it to a basis. Only finitely many conjugators are needed.

In $\mathrm{PSL}_2(\mathbf Z)=C_2*C_3$ write the standard translation as $ab$, with $a^2=b^3=1$. Count changes of sign among successive $b^{\pm1}$ syllables of a reduced word. Powers of $ab$ have no changes. Multiplying reduced words cancels a suffix against a prefix and merges at most one syllable pair, so it adds at most two changes beyond the sum. The proposed products have a uniform bound, whereas $(aba b^{-1})^n$ has $2n-1$ changes. This proves the obstruction.

The argument eliminates one bounded-generation strategy. It gives no classification of infinite commensurated subgroups in cocompact or mixed-place lattices. In particular, obtaining a measurable factor would still require justifying the relevant measure class before applying any rigidity statement requiring quasi-invariance.

## 188 · Positivity and simultaneous approximation

**Exact reduction.** Fix integers $h,k\ge1$, rational points $\lambda_i=e^{2\pi i t_i}$ on the unit circle with rational real and imaginary parts, none a root of unity, and $r>0$ rational. For all sign vectors $\sigma$ form

$$
u_n^\sigma=n^k\sum_{i=1}^h(1-\Re \lambda_i^n)
      - r\sum_i \sigma_i\Im\lambda_i^n.
$$

These are rational recurrences of order at most $(2h+1)(k+1)$, annihilated by the shift polynomial $(X-1)^{k+1}\prod_i(X^2-2\Re(\lambda_i)X+1)^{k+1}$. The initial term is zero. Simultaneous positivity is equivalent to

$$
r\le \inf_{n\ge1} n^k
 \frac{\sum_i(1-\cos(2\pi n t_i))}{\sum_i|\sin(2\pi n t_i)|}.
$$

Indeed take the maximizing signs separately at each $n$. A positivity oracle therefore computes this real by bisection using the $n=1$ value as upper bound. For $h=1$ the ratio is $\tan(\pi\|nt_1\|)$, with $\|\cdot\|$ distance to the nearest integer. For general $h$, put $d=\max_i\|nt_i\|$. The ratio is at least $4d/(\pi h)$ by $1-\cos(2\pi x)\ge8\|x\|^2$, and at most $\pi^2 h d/2$ for $d\le1/4$ by using the largest coordinate in the denominator. Thus positivity of the infimum is equivalent to a uniform lower bound $d\ge c n^{-k}$ for some $c>0$.

This extends the type of obstruction in [Ouaknine and Worrell, §5](https://arxiv.org/pdf/1307.2779). An infimum of the tangent expression need not equal the infimum of its linearization. Neither a metric statement about almost every angle nor a result restricted to simple roots decides these repeated-root inputs.

## 193 · Redundancy of one matrix condition

**In the conventions of [Galkin, Golyshev and Iritani, §§3.4 and 4.6](https://arxiv.org/pdf/1404.6407), the Stokes–Euler identity for a full exceptional collection implies the required factorization.** Let $A_i$ be the asymptotic basis and $B_i=\widehat\Gamma_F\operatorname{Ch}(E_i)$. Their Gram matrices for the nonsymmetric flat-section pairing agree, by the Stokes formula, the assumed identity and Riemann–Roch. In particular the $B_i$ form a basis. The map $T B_i=A_i$ is an isometry and commutes with the canonical operator $K$ defined by $[x,y)=[y,Kx)$, by nondegeneracy (compare [Cotti, Dubrovin and Guzzetti, Propositions 4.16–17](https://arxiv.org/pdf/1811.09235)).

Serre duality in the $B_i$ basis identifies $K$ with $(-1)^{\dim F}\exp(-2\pi i\rho)$ where $\rho$ is cup product by $c_1(F)$, since tensoring by the canonical bundle multiplies the modified Chern character by this exponential. The finite logarithm of the unipotent factor recovers $\rho$ up to a nonzero scalar. Thus $T$ commutes with $\rho$, as does multiplication by the Gamma class. The required left factor is their composition with the central connection normalization $(2\pi)^{-\dim F/2}$. This does not identify $T$ with the identity or establish the existence of the collection. Proposed family-specific hyperplane arguments require separate proofs. In particular $h^6\kappa=0$ alone cannot justify $h\kappa=0$.

## 203 · A quantitative check on Gaussian rounding

For Gaussian sign functions $f,g$ on the same Euclidean space, put $c_j=\langle\Pi_j f,\Pi_j g\rangle$ for orthogonal projections onto Hermite degree $j$. Parseval and Cauchy–Schwarz give $\sum_j|c_j|\le1$. With $X$ standard Gaussian, $a_f=\mathbf E[X f(X)]$ and $b=\sqrt{2/\pi}$, one has $\|a_f\|\le b$ by testing its own unit direction against the absolute first moment. Therefore $|c_1|\le b^2$. Numerical witnesses exceeding this ceiling are invalid.

**Stability refinement.** If $c_1\ge b^2-\varepsilon>0$, let $u,v$ be the directions of $a_f,a_g$. Then

$$
\left|c_3-\frac{b^2}{6}\langle u,v\rangle^3\right|\le 4\varepsilon^{1/4}.
$$

Indeed, for $Z=u\cdot X$ and $E=\{f(X)\ne\operatorname{sign}Z\}$, write $\delta=\Pr(E)$. The law of $|Z|$ has density at most $b$, so

$$
\varepsilon/b\ \ge\ b-\|a_f\|
 =2\mathbf E[|Z|\mathbf1_E]\ge 2\int_0^{\delta/b}(\delta-bt)\,dt=\delta^2/b.
$$

Replacing $f$ by this halfspace has $L^2$ error at most $2\varepsilon^{1/4}$, and likewise for $g$. Projections contract. The normalized third Hermite polynomial $(Z^3-3Z)/\sqrt6$ has inner product $-b/\sqrt6$ with the halfspace sign, and the correlation of two such normalized polynomials is $\langle u,v\rangle^3$ by Gaussian moments. This proves the estimate. Restricted-degree optimization and its reported numerical intervals do not determine the unrestricted Grothendieck constant.

## 207 · A dimension threshold for one spectral test

[Chodosh, Choi, Mantoulidis and Schulze, Theorem 1.1 and Remark 1(c)](https://arxiv.org/pdf/2409.01463) cover the open dense assertion for closed embedded surfaces in three-space. A result within a symmetry class alone would still leave the density issue in the full space in higher dimensions.

Consider the test $2\mu+D<0$, where $\mu$ is the bottom of the negative shrinker Jacobi operator and $D$ counts parabolic translation symmetries. Take the seven-dimensional Simons cone in $\mathbf R^4\times\mathbf R^4$, defined by $|x|=|y|$, times $\mathbf R^{n-7}$. On its smooth part let $r^2=|x|^2+|y|^2$. There are three principal curvatures of each sign $\pm1/r$, the rest zero, so $|A|^2=6/r^2$. For

$$
L=\Delta-\tfrac12 X\cdot\nabla+|A|^2+\tfrac12
$$

one obtains $Lr^{-2}=\tfrac32r^{-2}$ using the radial Laplacian $\partial_r^2+6r^{-1}\partial_r$. With Gaussian weight $d\gamma=e^{-|X|^2/4}d\mathrm{vol}$, integration by parts for $w=r^{-2}$ gives

$$
\int (w\eta)(-L+3/2)(w\eta)\,d\gamma
 = \int w^2|\nabla\eta|^2\,d\gamma
$$

for compactly supported cutoffs on the regular set. This gives the lower bound on $-L$, and cutting off at $r=\epsilon$ costs $O(\epsilon)$ since $w^2r^6=r^2$. The outer cutoff cost tends to zero by Gaussian decay. Hence $\mu=-3/2$. The static cone has $n-7$ spatial translations and one time translation of parabolic weight two, giving $D=n-5$. The test yields $n-8$, failing strictly negative sign from $n=8$ onward. This is a limitation of that test, with no claim that the cone occurs generically.

## 209 · The quantifier in the surface congruence problem

For $\pi=\pi_1(S)$, define $N_m$ as the intersection of the subgroups of index at most $m$. Finite generation gives only finitely many such subgroups, by counting permutation representations. Hence $N_m$ is characteristic of finite index. The kernels $K_m$ of the induced outer actions on $\pi/N_m$ are decreasing and cofinal among congruence kernels. Indeed, an inner action on a finer quotient descends to an inner action on any coarser characteristic quotient. For a finite quotient $q$ of the mapping class group, $q(K_m)$ eventually stabilizes by finiteness. The target is equivalent to this stable group being trivial for **every** $q$, by taking normal cores of finite-index subgroups.

Nontriviality at any specified finite list of levels cannot preclude a later drop. No effective stabilization bound follows from the descending chain argument. The proposed finite quotient calculations require additional verification and do not address all levels. [Wilton and Sisto](https://arxiv.org/abs/2410.00556) establish a conditional implication assuming residual finiteness of all hyperbolic groups.

## 230 · Coefficients in loop homology

Rational ellipticity only specifies rational information. The universal coefficient theorem adds possible contributions from torsion in two adjacent degrees over a finite field.

**Covering lemma.** For a covering homomorphism $Y\to B$ of path-connected topological groups with central kernel $\mathbf Z^k$ and finite Betti numbers, the Poincaré series satisfy $P_B(z)=(1+z)^kP_Y(z)$ over any field $F$. Indeed, quotient successively by the cyclic factors. On each intermediate group, translation by a deck element is homotopic to the identity along a path. For a cyclic step $Y'\to B'$ with generator $t$, the short exact sequence of chains has first map $t-1$ on $C_*(Y';F)$ and cokernel $C_*(B';F)$, since simplices lift and each orbit is free. The homology sequence gives $b_i(B')=b_i(Y')+b_{i-1}(Y')$. Iteration proves the identity. Thus polynomial bounds pass to this cover. Applying such a lemma to orbit spaces still requires the appropriate connected group model and geometric estimates. The proposed low-cohomogeneity applications are not verified here, and the unrestricted curvature assertion does not follow.

## 242 · A reduction for a Kummer surface

Let $\theta^5-\theta+1=0$, $L=\mathbf Q(\theta)$, and write $N$ for the norm. The polynomial is irreducible modulo three. It has no linear factor there, and any quadratic root would have fourth power $1$ or $-1$ in $\mathbf F_9^*$, neither compatible with the equation for a nonrational root. Its discriminant is $3125-256=19\cdot151$. In [Harpaz and Skorobogatov, equation (1) and Theorem B](https://arxiv.org/pdf/1504.02343), the three quadrics become

$$
\lambda u^2=N(\lambda)s^2\theta^2+B\theta+C.
$$

Indeed Lagrange interpolation identifies $\operatorname{Tr}(v/f'(\theta))$ with the coefficient of $\theta^4$ in the power basis. The first two vanishing conditions remove degrees four and three successively, and the third fixes degree two. Direct polynomial reduction gives the following independently checkable certificates. Vectors specify coefficients of $u$ in increasing degree.

| $\lambda$ | $u$ | $s$ | $(C,B,N(\lambda)s^2)$ |
|---|---|---:|---|
| $\theta^2-\theta-2$ | $(12,10,-25,5,-15)$ | 7 | $(-43,-459,1519)$ |
| $\theta^3+\theta-2$ | $(46,-7,-27,23,-21)$ | 8 | $(-5238,7597,-1472)$ |

**Reduction for a further example.** For $\lambda=-(\theta+2)(\theta^2+1)$, $N(\lambda)=-29$ by evaluation at $-2,i,-i$. Write $u=(a,b,c,d,e)$, $h=d+a+b$, $t=e-h+c$, and set

$$
U=3a+2b,\quad W=6a+5b+2c,\quad
 R=4a^2+4ab+2b^2-2bc-2c^2,\quad
 T=5a^2+6ab+4ac+2bc+3b^2-3c^2.
$$

Reducing the product modulo $\theta^5-\theta+1$ and taking the degree-three coefficient, the sum of degree-three and degree-four coefficients, and the degree-two equation gives the equivalent system

$$
2Uh=R+t^2,\qquad 2Wh=T-2Ut,\qquad
 29s^2=a^2+6ac+b^2+4bc-e^2+t^2+4ae.
$$

Thus for $W\ne0$ a search in three parameters need only solve

$$
Wt^2+2U^2t+WR-UT=0
$$

and recover $h$, then $d,e$ and test a rational square. If $W=0$ and $U\ne0$, take $t=T/(2U)$ and $h=(R+t^2)/(2U)$. When both vanish, $b=-3a/2$ and $c=3a/4$ give $T=29a^2/16$, forcing $a=b=c=0$. Then $t=0$, $h=e=d$ and $29s^2=-e^2$, impossible projectively over the rationals. This reduction is exact and does not furnish a height bound. A finite unsuccessful search has no implication for rational solubility. The two displayed points settle existence only for their own parameters. The cited density theorem has additional local and Tate–Shafarevich hypotheses, and no argument here extends it to arbitrary K3 surfaces.
