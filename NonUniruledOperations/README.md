# Cycle indices without a pluricanonical nonvanishing hypothesis

Let $X$ be smooth projective connected over $\mathbb C$, non-uniruled and of dimension $d\ge3$. Fix a permutation group $G\le\mathfrak S_N$ and let $Y$ be a smooth projective model of $X^N/G$.

**Theorem.** For fixed $X$ the stable birational class of $Y$ determines $N$ and the cycle index
$$
 C_G(x_1,\ldots,x_N)=\frac1{|G|}\sum_{g\in G}
                      \prod_{\ell=1}^N x_\ell^{c_\ell(g)},
$$
where $c_\ell(g)$ counts cycles of length $\ell$. Consequently every integral quasi-projective model of $X$ freely generates a normalized pre-lambda subring of the Grothendieck ring of varieties, even modulo the affine line.

There is also a version for smooth projective varieties whose maximal rationally connected quotient has dimension at least three. We prove it in §7.

We use pseudo-effectivity of $K_X$, supplied by [Boucksom, Demailly, Păun and Peternell](https://arxiv.org/abs/math/0405285). We never require a nonzero pluricanonical section. The method is to allow poles on the negative part of the canonical divisor and use both tangent and cotangent tensors. This changes the extension problem in [the earlier cycle-index argument](../IteratedSymmetricPowers/README.md). Exceptional divisors over terminal quotients lie in the allowed pole set. A separate boundedness argument keeps all the spaces of sections finite-dimensional.

## 1. Asymptotic multiplicities

Work first on a normal projective $\mathbb Q$-factorial variety $W$ with a pseudo-effective rational Cartier divisor $D$. Choose a very ample divisor $A$. For each prime divisor $E$ define
$$
 b_E(\epsilon)=
 \inf\{\operatorname{mult}_E B:B\ge0,\ B\sim_{\mathbb Q}D+\epsilon A\},
 \qquad
 \sigma_E(D)=\lim_{\epsilon\downarrow0}b_E(\epsilon)
$$
using positive rational $\epsilon$ and rational divisors. Pseudo-effectivity means membership in the closure of the numerical cone of effective divisors. Approximate the numerical class of $D$ by an effective rational divisor sufficiently closely that the difference between $D+\epsilon A$ and this approximation is ample. The difference has an effective rational representative by a very ample multiple. Thus the infima concern nonempty sets. Adding a general ample representative shows monotonicity as $\epsilon$ decreases. Intersecting with $A^{\dim W-1}$ bounds each multiplicity from above uniformly for $\epsilon\le1$.

Replacing $A$ by another ample rational divisor gives the same limit. A sufficiently large multiple of either ample divisor minus the other is ample, and comparing at parameters differing by this constant factor gives both inequalities. More generally a rational divisor numerically equivalent to zero can be absorbed at arbitrarily small additional ample cost, because its sum with $\delta A$ is ample for every rational $\delta>0$. The multiplicities therefore depend only on the numerical class. At a fixed $\epsilon$ finitely many infima can be approached simultaneously. Choose one effective approximant per divisor, clear denominators by a common multiple, and use a general member of the resulting linear system. Avoiding finitely many proper linear subspaces gives multiplicity at most that of the corresponding chosen member at every listed divisor.

Write
$$
 \mathcal N_W(D)=\bigcup_{\sigma_E(D)>0}E.
$$
We give the finiteness argument because it also controls poles later. The numerical classes of any finite collection $E_i$ with $\sigma_i=\sigma_{E_i}(D)>0$ are linearly independent. Otherwise there is a rational relation, since these are rational classes in the Néron–Severi space. Separate it into numerically equivalent effective sums
$$
 L=\sum_{i\in I}c_iE_i,\qquad L'=\sum_{j\in I'}c_jE_j
$$
with disjoint supports and strictly positive coefficients. Both sides are nonempty by ample intersection. Choose $i_0$ minimizing $\sigma_i/c_i$ on $I$. Take a positive rational $\lambda$ strictly below this minimum. Every effective representative $B_\epsilon$ of $D+\epsilon A$ contains $\lambda L$ for small enough $\epsilon$. Choose such representatives with multiplicity at $E_{i_0}$ tending to $\sigma_{i_0}$. Then
$$
 B_\epsilon-\lambda L+\lambda L'
$$
is effective and numerically equivalent to $D+\epsilon A$. Add an effective representative of $\epsilon A+\lambda(L-L')$ avoiding $E_{i_0}$, possible by ampleness. The resulting representative of $D+2\epsilon A$ has limiting multiplicity $\sigma_{i_0}-\lambda c_{i_0}<\sigma_{i_0}$, impossible. Finite dimension of the numerical divisor space proves finiteness of the union.

## 2. A bound on allowed poles

For smooth $W$ put $W^\circ=W\setminus\mathcal N_W(D)$. For every locally free sheaf $\mathcal E$ on $W$,
$$
 \dim H^0(W^\circ,\mathcal E)<\infty,\qquad
 H^0(W^\circ,\mathcal O)=\mathbb C
$$
when $W$ is integral. Indeed embed $\mathcal E$ in a finite direct sum of a sufficiently ample line bundle $\mathcal O(A)$ by generating its twisted dual. It suffices to bound pole orders of sections of $\mathcal O(A)$, and we may use that same $A$ in §1.

List the positive primes as $E_1,\ldots,E_s$. Suppose a sequence of nonzero sections has unbounded maximum pole order, passing to a subsequence where the maximum tends to infinity. Write $n_i$ for the actual nonnegative pole orders of one section and $B$ for the effective divisor obtained by adding $\sum n_iE_i$ to its divisor. Thus
$$
 B\sim A+\sum_i n_iE_i,\qquad
 \operatorname{mult}_{E_i}B=0\quad\text{if }n_i>0.
$$
Choose $i_0$ minimizing $\sigma_i/n_i$ among the positive $n_i$. This ratio tends to zero and we may assume $i_0$ fixed along a subsequence. Choose a positive rational $\lambda$ between one half and three quarters of this minimum. For a sequence of rational $\epsilon\downarrow0$, take effective representatives $C_\epsilon\sim_{\mathbb Q}D+\epsilon A$ with multiplicity at $E_{i_0}$ tending to $\sigma_{i_0}$. For small $\epsilon$ every listed multiplicity is at least $3\sigma_i/4$, by §1. Therefore
$$
 C_\epsilon-\lambda\sum_i n_i E_i+\lambda B
 \ \sim_{\mathbb Q}\ D+(\epsilon+\lambda)A
$$
is effective. Its multiplicity at $E_{i_0}$ has upper limit at most $\sigma_{i_0}/2$ while $\epsilon+\lambda$ tends to zero. This is a contradiction. Uniform boundedness puts all sections inside the space of sections of one line bundle on the projective variety. The regular-function assertion follows since a finite-dimensional integral domain over $\mathbb C$ is $\mathbb C$.

## 3. How the pole set transforms

We record three consequences of the definition. All varieties in the comparisons are normal projective and $\mathbb Q$-factorial, with smooth sources where indicated.

**Products.** On a product of smooth varieties let $D=\sum_i\operatorname{pr}_i^*D_i$ with the $D_i$ pseudo-effective. Take the perturbation to be the sum of pullbacks of very ample divisors. Summing pullbacks of approximants shows that the multiplicities vanish off primes pulled back from factors and gives the upper bound $\sigma_E(D_i)$ at $\operatorname{pr}_i^{-1}E$. For the reverse bound restrict an effective approximant to a general fibre with the $i$-th coordinate varying and the others fixed. The restriction is defined and effective and has at $E$ exactly the multiplicity of the pulled-back prime. Indeed every other component meets $\operatorname{pr}_i^{-1}E$ in a proper closed subset whose general fibre over the other coordinates cannot contain all of $E$. This proves equality after taking infima and limits.

**Finite quotients.** Let $q:M\to Z$ be a finite quotient of a smooth variety by a finite group, and let $D$ be a rational Cartier divisor on $Z$ with $q^*D$ pseudo-effective. The quotient is $\mathbb Q$-factorial. Indeed an orbit of finitely many points upstairs has a common neighbourhood where a prescribed pulled-back Weil divisor is principal, by trivializing its line bundle over the semilocal ring. Taking a norm makes a multiple of the original divisor principal locally downstairs. Here pullback of Weil divisors under the finite map uses ramification indices. With $A$ ample on $Z$ one can use $q^*A$ upstairs. Pushing effective approximants forward and dividing by $\deg q$ gives effective approximants downstairs by the norm of rational functions. Thus $D$ is pseudo-effective. For a prime $E$ of $M$ above a prime $F$ of $Z$ with ramification index $e$,
$$
 \sigma_E(q^*D)=e\sigma_F(D).
$$
Pullback gives the upper bound. For the lower bound choose approximants simultaneously approaching the infima at all primes above $F$, as in §1. These infima agree by transitivity. Average the approximants under the group, or equivalently pull back their normalized pushforwards. Their multiplicity at $E$ is now $e$ times that at $F$ downstairs, proving the reverse inequality.

**Resolutions.** Let $f:W\to Z$ be a projective birational morphism with $W$ smooth. Write
$$
 D_W=f^*D+R
$$
where $D$ is pseudo-effective rational Cartier on $Z$ and $R$ is effective exceptional. Then $D_W$ is pseudo-effective. For the strict transform $E$ of any prime $F$ downstairs we have $\sigma_E(D_W)=\sigma_F(D)$. For every exceptional $E$ we have $\sigma_E(D_W)\ge\operatorname{mult}_E R$.

For detail take very ample $A$ on $W$ and $B$ on $Z$. Pull back approximants for $D+\epsilon B$, add $R$, and add a general effective representative of $\epsilon(cA-f^*B)$ for sufficiently large fixed $c$. This proves the upper bound on strict transforms. For the other direction take effective $L_\epsilon\sim_{\mathbb Q}D_W+\epsilon A$. Its pushforward $M_\epsilon$ is effective and rationally equivalent with rational coefficients to $D+\epsilon f_*A$. Add a general representative of $\epsilon(c'B-f_*A)$ with $c'$ large to compare multiplicities at $F$, giving the lower bound on strict transforms. For an exceptional prime use the equality of divisors
$$
 L_\epsilon=f^*M_\epsilon+R+\epsilon(A-f^*f_*A).
$$
Indeed the principal divisor in the rational equivalence pushes forward and pulls back as the divisor of the same rational function. The first term on the right is effective since $Z$ is $\mathbb Q$-factorial, and the last has coefficients tending to zero. This proves the exceptional bound.

## 4. A birational invariant of mixed tensors

For any smooth projective non-uniruled $W$ take $D=K_W$ and use $W^\circ$ as in §2. For each integer $h\ge1$ form the polynomial
$$
 P_{W,h}(y_1,\ldots,y_h,z)
 =\sum_{\mathbf p,q}
 h^0\left(W^\circ,
      \bigotimes_{j=1}^h\Omega_W^{p_j}\otimes\bigwedge^q T_W\right)
 y_1^{p_1}\cdots y_h^{p_h}z^q .
$$
This is finite by §2 and has constant coefficient one. It is symmetric in the $y$ variables. The coefficient of $y_j z$ is positive because the identity endomorphism is a section of $\Omega_W^1\otimes T_W$ when $\dim W>0$.

The polynomial is birationally invariant. For a birational morphism between smooth projective varieties the relative canonical divisor is effective with strictly positive coefficients on all exceptional primes, by the Jacobian determinant. By §3 those primes are removed upstairs and the remaining divisorial regularity conditions match downstairs. Rational tensors of both variances are identified over the common isomorphism open. Regularity of sections of a locally free sheaf on a smooth open is determined in codimension one, so the spaces agree. Use a common resolution for a birational map. The product formula of §3 also identifies the open for a product with the product of the opens. The exterior power decompositions and Künneth for global sections then give multiplicativity.

## 5. Quotient traces

Set $M=X^N$, $Z=M/G$ and choose $Y$ a resolution unchanged over the free locus. A permutation with cycle lengths $l_i$ has age $d\sum_i(l_i-1)/2$ at a fixed tuple. For each nonidentity stabilizer element this exceeds one, with no pseudoreflections. Thus the quotient is terminal by Reid–Tai as in [the permutation quotient argument](../IteratedSymmetricPowers/README.md). The map $q:M\to Z$ is étale in codimension one, and $K_M=q^*K_Z$ for compatible canonical divisors. By §3 the class $K_Z$ is pseudo-effective, and so is $K_Y$. Hence $Y$ is non-uniruled by the same pseudo-effectivity theorem used above.

By terminality the discrepancy divisor on $Y$ is effective with strictly positive coefficients on every exceptional prime. The resolution calculation in §3 removes all of them from $Y^\circ$. On the remaining primes, the finite quotient calculation identifies the allowed poles exactly with those upstairs on $M^\circ=(X^\circ)^N$. Étale descent over the free locus and extension across subsets of codimension at least two now identify each space in $P_{Y,h}$ with the invariant space of the corresponding tensors on $M^\circ$. This use of tangent as well as cotangent tensors requires only étale comparison at the retained divisors.

Put $P=P_{X,h}$ and $\eta_\ell=(-1)^{\ell-1}$. Define
$$
 P_\ell=P(\eta_\ell y_1^\ell,\ldots,\eta_\ell y_h^\ell,\eta_\ell z^\ell).
$$
Then
$$
 P_{Y,h}=C_G(P_1,\ldots,P_N).
$$
Indeed the trace of a permutation on the product decomposition of the sections gets contributions only from basis choices constant on each cycle. For a cycle of length $\ell$ and common multidegree $(\mathbf p,q)$, each exterior slot gives its own interchange sign, including the exterior tangent slot. Their product is $(-1)^{(\ell-1)(\sum p_j+q)}$. The multidegree is multiplied by $\ell$. Taking disjoint consecutive cycles to compute traces and then averaging proves the formula.

## 6. Recovery and forest independence

Stable birationality of these smooth models implies birationality by non-uniruled cancellation, as in [the cycle-index argument](../IteratedSymmetricPowers/README.md). Thus the dimension recovers $N$ and we know $P_{Y,h}$. Take $h=N$ for $N\ge1$. We show the substitution in §5 is injective.

Let $A(z)$ be the coefficient of $y_j$ in $P$ with all other $y$ exponents zero. It is independent of $j$ and nonzero by the identity tensor. In total $y$-degree the lowest term of the derivative of $P_\ell$ with respect to $y_j$ is
$$
 \ell\eta_\ell A(\eta_\ell z^\ell)y_j^{\ell-1}.
$$
Therefore the lowest homogeneous part of the Jacobian determinant is
$$
 \left(\prod_{\ell=1}^N \ell\eta_\ell A(\eta_\ell z^\ell)\right)
 \prod_{i<j}(y_j-y_i),
$$
which is nonzero. The Jacobian criterion over $\mathbb C(z)$ gives algebraic independence and recovers the full cycle index. The empty product is separated by dimension after the same cancellation.

By [the forest theorem, §§1–4](../CycleIndexForests/README.md), the cycle index determines the entire forest of products and symmetric operations on one generator. The forest varieties for any integral quasi-projective model of $X$ have the same birational descriptions. In an integral linear relation of their classes modulo $\mathbb L$, replace the terms of greatest dimension by smooth projective models up to errors of smaller dimension. Their distinct stable birational classes cannot occur in those errors since they are non-uniruled. The [dimension argument and free ring construction](../CycleIndexForests/README.md) therefore prove the assertion for actual classes, and the differential independence criterion there applies to the resulting subring.

## 7. Passing through a maximal rationally connected quotient

Let $V$ be smooth connected projective with maximal rationally connected quotient having a smooth projective base model $B$ of dimension at least three. Then $[V]$ also freely generates a normalized pre-lambda subring even modulo $\mathbb L$.

Indeed $B$ is non-uniruled by [Graber, Harris and Starr](https://arxiv.org/abs/math/0109220). Replace the quotient map birationally by a morphism with general fibre smooth rationally connected. For every forest action $G$ the induced map
$$
 V^N/G\dashrightarrow B^N/G
$$
has rationally connected general fibre on smooth models. Over the open of distinct base points one can order a representative tuple, and the fibre there is the product of the corresponding fibres before quotienting. A product of rationally connected varieties is rationally connected. The base model on the right is non-uniruled by §5. Thus it is the maximal rationally connected base up to birational equivalence. Equivalently the fibres through very general points are rationally connected and no rational curve on the base passes through a very general point. This description is unchanged by multiplying the source by a projective space. Stable birational equivalence of forest models for $V$ therefore forces birational equivalence of the base models and recovers the forest by §6.

To pass to classes in this case use smooth projective models at every stage. For a smooth projective input its symmetric power agrees with a smooth resolution modulo $\mathbb L$ by [Shein, Theorem 1.4](https://arxiv.org/pdf/2508.15065). The symmetric operations descend modulo $\mathbb L$ by the multiplicity-stratum argument of [free symmetric operations, §1](../FreeSymmetricOperations/README.md). Induction over products and symmetric operations thus identifies every forest class with a smooth projective model modulo $\mathbb L$. The stable birational measure separates them. This proof uses smooth projectivity of $V$ or equality of its class with that of such a model modulo $\mathbb L$. Arbitrary open replacements in this uniruled case need not work, since $B\times\mathbb A^1$ has zero class modulo $\mathbb L$.
