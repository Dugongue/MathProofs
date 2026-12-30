# Effective sums and signed inputs for symmetric operations

Let $\mathcal B$ be the multiplicative monoid of birational classes of smooth connected projective non-uniruled complex varieties, including a point. Work in the monoid ring $R=\mathbb Z[\mathcal B]$ with the normalized symmetric operations of [the maximal rationally connected base criterion](../MRCOperations/README.md). Write
$$
 a=\sum_B c_B e_B,\qquad Z_a(t)=\sigma_t(a)=1+\sum_{n\ge1}A_n t^n .
$$
Here $e_B$ is the basis element for $B$. For a nonzero input set $d=\max_{c_B\ne0}\dim B$.

**Theorem.** For every nonzero effective sum, meaning $c_B\ge0$, the following are equivalent.

1. $d\ge2$.
2. The positive coefficients $A_n$ are algebraically independent over $\mathbb Z$.
3. $Z_a$ is differentially transcendental over $\mathbb Q(t)$.
4. $Z_a$ is irrational over $R$, with denominators required to have invertible constant coefficient.

When $d\ge3$ there is a stronger conclusion. The input $a$ freely generates a normalized pre-lambda subring. This holds even with signed coefficients provided the top-dimensional terms do not all cancel after grouping by equality of their mixed tensor series defined in §2. In particular a nonzero sum $\sum_{\dim B=d}c_B$ suffices. In dimension two we prove the ordinary coefficient assertion for effective sums and their negatives, without claiming the full forest assertion for sums.

For the corresponding properties of the input, the results transfer to any lift through the maximal rationally connected base measure whenever asserting independence, freeness or failure of rationality. The converses are statements in $R$.

## 1. Passing to the greatest dimension

The basis element $e_B$ has degree $\dim B$. For $\dim B\ge2$ the symmetric power of degree $n$ is non-uniruled on a smooth model, of dimension $n\dim B$. This follows by pseudo-effectivity of the canonical divisor and the canonical singularities of the quotient, as in [the base criterion, §2](../MRCOperations/README.md). For curves the degree after taking the base is at most $n$, and points retain degree zero. Thus $\sigma^n$ takes elements of degree at most $D$ to degree at most $nD$, including for signed inputs by expanding products and inverses of series.

For $d\ge2$ write $a_d=\sum_{\dim B=d} c_Be_B$. In each operation $\sigma^n(a)$ the component of degree $nd$ is exactly $\sigma^n(a_d)$. Indeed a contribution involving a lower-dimensional input in any positive order has strictly smaller degree. Multiplication adds degrees, so this argument applies inductively to any forest expression. Recall that a tree is a leaf or the application of $\sigma^m$, $m\ge2$, to a nonempty forest. A forest is a finite multiset of trees with multiplication as evaluation. The expanded size is one for a leaf, additive on products and multiplied by $m$ under $\sigma^m$. For size $N$ the component of degree $Nd$ is the same expression on $a_d$. Thus linear independence of the desired homogeneous forest expressions suffices by taking the greatest expanded size in a relation.

## 2. The mixed tensor series

Assume $d\ge3$. For any basis variety $B$ of dimension at least three use the open $B^\circ$ obtained by deleting the divisors with positive asymptotic canonical multiplicity, as in [the mixed tensor theorem, §§1–4](../NonUniruledOperations/README.md). Use two infinite lists of variables $y_i,z_j$. On any finite lists take the polynomial
$$
 P_B(y,z)=\sum_{\mathbf u,\mathbf v}
 h^0\left(B^\circ,\,
 \bigotimes_i\Omega_B^{u_i}\otimes
 \bigotimes_j\bigwedge^{v_j}T_B\right)
 \prod_i y_i^{u_i}\prod_j z_j^{v_j}.
$$
These polynomials are symmetric separately in the two lists and compatible on setting extra variables to zero. Thus they give a series in two sets of symmetric functions completed in total degree. The proof in the cited theorem works for any finite number of tangent slots. In particular the series is a birational invariant with constant coefficient one and
$$
 P_{B\times B'}=P_B P_{B'},\qquad
 P_{\operatorname{Sym}^m B}=S_m(P_B),\qquad
 S_m(P)=\frac1{m!}\sum_{\tau\in\mathfrak S_m}
                  \prod_{j\ge1}(\psi_jP)^{c_j(\tau)} .
$$
We take smooth models in this notation. Here $c_j$ counts cycles of length $j$ and $\psi_j$ substitutes $(-1)^{j-1}y_i^j$ and $(-1)^{j-1}z_i^j$ in every slot. Indeed every additional exterior slot contributes its own interchange sign to the trace, and the same removal of exceptional divisors gives étale descent of the tensors. Dimensions stay at least three throughout the positive expressions under consideration.

The series $P_B$ has coefficient one at $(y_1z_1)^{\dim B}$ by the determinant pairing and $H^0(B^\circ,\mathcal O)=\mathbb C$. Its coefficient at $y_1z_1$ is positive by the identity tensor. For any one such $P=P_B$ the elements $\psi_1P,\ldots,\psi_NP$ are algebraically independent for every $N$. Restrict to $N$ cotangent slots and one tangent slot and use [the Jacobian argument, §6](../NonUniruledOperations/README.md). The lowest part of the Jacobian in the cotangent variables is a nonzero multiple over $\mathbb Q(z_1)$ of their Vandermonde determinant.

We will use the series as **labels**. Map a basis element $e_B$ to a formal basis element $[P_B]$ of the integral monoid ring of these series under multiplication, including the constant series one for a point. Work just on the subring generated additively by points and dimensions at least three. This is a ring homomorphism, and on labels set
$$
 \sigma_t([P])=1+\sum_{m\ge1}[S_m(P)]t^m.
$$
This prescription respects equality of labels by the displayed substitution formula. Extending by additivity makes the map compatible with symmetric operations. Keeping the formal basis distinguishes different series even if they satisfy additive relations as functions.

## 3. A specialization with large positive values

We construct an order on any finite list of labels adequate to identify a unique least term in products and symmetric operations. The argument needs a specialization at which the identity permutation dominates every other cycle type. We justify convergence here.

Over $\mathbb Q$ write the completed symmetric functions in the independent power sums
$$
 p_j=\sum_i y_i^j,\qquad q_j=\sum_i z_i^j,
$$
of weight $j$. Then $\psi_\ell(p_j)=(-1)^{j(\ell-1)}p_{j\ell}$ and likewise for $q_j$. We claim that the coefficients of each fixed monomial in the power sums of indices at least two are entire functions of $p_1,q_1$.

First the dimension of a space of sections in §2 of total tensor degree $s$ is bounded by $C^{s+1}$ for a constant depending only on $B$. Embed both tangent and cotangent bundles in a sum of $b$ copies of a fixed very ample line bundle $\mathcal O(A)$. Exterior powers embed in tensor powers in characteristic zero, so the bound reduces to $b^s h^0(B^\circ,\mathcal O(sA))$. Sections of the latter line bundle have pole orders bounded by a constant times $s$ for $s\ge1$. Here are details of the uniform version of [the pole bound, §2](../NonUniruledOperations/README.md). If the maximum pole order divided by $s$ were unbounded, write $E_i$ for the finitely many deleted primes with multiplicities $\sigma_i>0$ in the negative part and $n_i$ for the actual pole orders. The divisor of a nonzero section plus $\sum n_i E_i$ gives an effective $D\sim sA+\sum n_i E_i$ avoiding each prime with $n_i>0$. Along a subsequence fix $i_0$ minimizing $\sigma_i/n_i$ over positive $n_i$. Take rational $\lambda$ between one half and three quarters of this minimum, so $\lambda s\to0$. Choose effective $L_\epsilon\sim_{\mathbb Q}K_B+\epsilon A$ for $\epsilon\downarrow0$ approaching $\sigma_{i_0}$ at $E_{i_0}$. All its listed multiplicities are at least $3\sigma_i/4$ eventually. Hence
$$
 L_\epsilon-\lambda\sum_i n_i E_i+\lambda D
       \sim_{\mathbb Q} K_B+(\epsilon+\lambda s)A
$$
is effective with limiting upper multiplicity at $E_{i_0}$ at most $\sigma_{i_0}/2$, impossible. The linear bound embeds the sections into those of $s$ times a fixed divisor, hence of $s$ times a sufficiently ample divisor. This gives polynomial growth before multiplication by $b^s$.

Now fix a monomial in the higher power sums of weight $w$. The coefficient of that monomial times $p_1^u q_1^v$ is bounded in absolute value by
$$
 \frac{C_w^{u+v+1}}{u!\,v!}
$$
for a suitable constant. To see this expand separately in monomial symmetric functions. For a list of positive exponents $\lambda=(\lambda_1,\ldots,\lambda_l)$, the monomial symmetric function is the sum over distinct indices divided by the factorials of the multiplicities of equal exponents. Inclusion-exclusion on equalities of indices expresses the distinct-index sum as a sum over set partitions of the list, with factors $p_{\sum_{i\in D}\lambda_i}$ for blocks $D$ and coefficients $\prod_D(-1)^{|D|-1}(|D|-1)!$. The same holds for the second alphabet. To produce $p_1^u$ requires $u$ singleton blocks carrying ones. If there are $u+j$ ones, choosing the singleton ones and dividing by $(u+j)!$ leaves $1/(u!j!)$. All remaining exponents and blocks in both alphabets have combined weight $w$. There are boundedly many possibilities depending only on $w$. The preceding tensor estimate now proves the claim.

In particular
$$
 f_P(s,t)=P\big|_{p_1=s,\ q_1=t,\ p_{j\ge2}=q_{j\ge2}=0}
$$
is entire. Its coefficients are nonnegative since only singleton ones contribute, and its $st$ coefficient is positive. It tends to positive infinity as both arguments tend to positive infinity. At this specialization every $\psi_\ell P$ for $\ell\ge2$ has value one. Therefore
$$
 f_{S_m(P)}=L_m(f_P),\qquad
 L_m(x)=\frac1{m!}\sum_{\tau\in\mathfrak S_m}x^{c_1(\tau)} .
$$
The polynomial $L_m$ is strictly increasing for positive $x$ and has leading term $x^m/m!$.

## 4. Ordering and the least term

Consider any finite list of operations to be compared, as arises in a proposed finite relation among forests. Include the finitely many labels appearing at intermediate steps, all individual symmetric operations and split products in their expansions, and all pure forest evaluations on each possible input label. Choose $s,t$ sufficiently large positive, subject to the generic choices below.

Order the labels first by $f_P(s,t)$ in increasing order. For a tie use the expansion at those $p_1,q_1$ in the remaining power sums. Order monomials by increasing weight and then lexicographically within each weight, using a fixed enumeration of the variables. Compare the first differing coefficient by the usual real order. We take $s,t$ outside the zero sets of the finitely many nonzero analytic differences needed to detect the first formal differences of labels. Such choices exist in every sufficiently large open rectangle, since each weight has finitely many monomials and each nonzero coefficient function is real analytic. This gives a strict total order on distinct labels under comparison. Multiplication by any common label preserves it because the specialized constant coefficient of the multiplier is positive and the order on monomials is compatible with multiplication.

Each $S_m$ preserves strict order on these comparisons. For unequal primary values use strict increase of $L_m$. If $P,Q$ have the same primary value, their entire constant functions in the higher power sums agree by genericity. Let $w>0$ be the least higher weight in $P-Q$. For $\ell\ge2$ the series $\psi_\ell(P-Q)$ begins in higher weight at least $\ell w$ since even the first power sums are sent into the higher ones. In $S_m(P)-S_m(Q)$ the weight-$w$ part is consequently that of $P-Q$ times $L_m'(f_P(s,t))>0$. This proves strict preservation also for ties.

For every split $m=n_1+\cdots+n_k$ with $k\ge2$ and $n_i\ge1$,
$$
 L_m(x)<\prod_{i=1}^k L_{n_i}(x)
$$
for sufficiently large positive $x$ because $1/m!<1/\prod_i n_i!$. There are finitely many comparisons, so choose $s,t$ making these all hold at the relevant primary values. If $[P]$ is the least label in a nonzero integral linear combination $b=\sum_Q c_Q[Q]$ of positive-dimensional labels, the least term of $\sigma^m(b)$ is exactly
$$
 c_P [S_m(P)] .
$$
Indeed in $\prod_Q\sigma_t([Q])^{c_Q}$ the contribution using a single positive-degree factor at order $m$ from label $Q$ is $c_Q[S_m(Q)]$, also for negative exponents by the binomial expansion. Every contribution using at least two positive orders has strictly larger primary value than $S_m(P)$ by the split inequality and monotonicity. Among the unsplit terms strict order distinguishes the least label. Multiplication of nonzero combinations likewise multiplies their least terms with nonzero coefficient. These statements apply to the finite operations under consideration and require no global ordering of the label monoid.

## 5. Freeness for signed inputs in dimension at least three

Map the homogeneous input $a_d$ from §1 into the formal monoid ring of §2. Suppose it is nonzero there, exactly the grouping condition in the theorem. For the finite list of forests in a proposed relation let $[P]$ be the least surviving input label in the order of §4. The least label of each forest evaluation is its pure evaluation on $[P]$, with nonzero coefficient by recursion.

The series of this pure evaluation is
$$
 C_F(\psi_1P,\psi_2P,\ldots),
$$
where $C_F$ is the permutation cycle index of the forest. This follows from the trace formula and the wreath substitution of [cycle indices of forests, §1](../CycleIndexForests/README.md), using $\psi_i\psi_j=\psi_{ij}$. Different forests give distinct polynomials $C_F$ by §§2–4 of that theorem. Their substitutions are distinct by the algebraic independence in §2 above. Thus the least labels of the different forests are distinct. The least among them cannot cancel in a nonzero linear relation. Passing back through §1 proves the free normalized pre-lambda assertion, using the forest basis of [the free ring construction](../FreeSymmetricOperations/README.md).

## 6. Effective sums in dimension two

It remains to distinguish monomials in the ordinary positive symmetric powers of an effective sum of surfaces. Work with the homogeneous input after §1. Every term in the expansion has positive coefficient. In $\sigma^n(a_2)$ the terms are products of symmetric powers obtained by allocating $n$ letters among the listed surfaces with their repetitions. We use additive or multiplicative birational invariants to select the extremal terms of such products.

Let $\kappa$ be the maximum Kodaira dimension of the surfaces present. All have nonnegative Kodaira dimension by the classification of non-uniruled surfaces. First maximize Kodaira dimension in each expansion. This retains precisely allocations to surfaces attaining $\kappa$. Indeed the Kodaira dimension of the order-$j$ symmetric power on a smooth model is $j$ times that of the surface. For even $r$ its plurigenus is
$$
 \binom{P_r(B)+j-1}{j},
$$
by [the plurigenus formula, §1](../IndependentSymmetricPowers/README.md). Growth on sufficiently divisible multiples gives the assertion, and Kodaira dimensions add on products. At fixed total expanded size this maximum criterion is the same for every monomial under comparison.

Suppose $\kappa>0$. At each sufficiently divisible order $r$ take the minimum $u_r$ of $P_r(B)$ among the surviving surfaces. These integers tend to infinity along common multiples, by the existence of two independent sections at a common order. Minimize the order-$r$ plurigenus among the retained terms. For a block of size $n$ the minimum is exactly $\binom{u_r+n-1}{n}$, attained by putting the entire block on a minimizing surface. For a split allocation the product of the corresponding binomials is at least this large. Indeed multiplying monomials of the prescribed sizes in $u_r$ variables reaches every monomial of degree $n$. Hence the minimum for a monomial with multiplicities $b_n$ is the value at $u_r$ of
$$
 \prod_{n\ge1}\binom{x+n-1}{n}^{b_n}.
$$
Distinct multiplicities give distinct polynomials by comparing root multiplicities at $x=1-j$, which are $\sum_{n\ge j}b_n$. Choose a common large order separating the finite list of polynomials. The smallest minimum is attained in only one monomial and cannot cancel.

Suppose $\kappa=0$. Use the maximal torus dimension on a finite étale splitting cover and the multiset of dimensions of its nonflat irreducible factors for the products of Hilbert schemes of minimal surfaces. These are birational invariants on these products by [the common-cover and tangent-projector argument, §§2–3](../TorsionSurfaceOperations/README.md). Indeed the products are smooth with torsion canonical bundle, so a birational comparison is an isomorphism in codimension one. Common finite étale refinements of splitting covers preserve the torus dimension and the ranks of the nonflat primitive central projectors. The two data add under products, using multiset union in the second component.

Order these data first by increasing torus dimension, then increasing number of nonflat factors, then lexicographically by the multiplicities of the various nonflat dimensions. This is translation invariant under products. The splitting table of the cited result gives the following minima.

* If a K3 or Enriques surface occurs, a block of size $n$ has minimum torus dimension zero. Among these allocations the minimum number of nonflat factors is one, attained by an unsplit block with nonflat dimension $2n$.
* If only abelian and bielliptic surfaces occur and some bielliptic surface occurs, every block of size $n>1$ has minimum torus dimension one, attained only by an unsplit bielliptic block with nonflat dimension $2n-1$. A singleton has torus dimension two and no nonflat factor.
* If only abelian surfaces occur, the minimum torus dimension per block is two, attained only by an unsplit block. The nonflat dimension for $n>1$ is $2n-2$, and a singleton has no nonflat factor.

In each case the minimum for a product recovers all block sizes with multiplicity. In the last two cases recover the singletons by subtracting the known torus contributions of larger blocks. Distinct monomials therefore have distinct minima, and positivity prevents cancellation within a minimum. This proves the ordinary coefficient independence. Negating the entire input inverts the series, an invertible triangular change of its positive coefficients.

## 7. Rationality and differential equations

Independent positive coefficients imply differential transcendence even over the rational function field in $t$ with constants the fraction field of their polynomial subring. Indeed for a hypothetical relation of least degree in the jets, differentiate coefficientwise with respect to a sufficiently late independent coefficient $A_m$. This kills the coefficients of the relation and sends the series to $t^m$. After division by $t^m$, the chain rule gives a polynomial identity in $m$ with the evaluated partial derivatives multiplied by the distinct falling factorials times powers of $t^{-1}$. All partial derivatives would vanish on evaluation, contradicting minimality in characteristic zero. Irrationality over the ambient ring follows from the [late Hankel determinant argument](../MRCOperations/README.md).

For $d\le1$ even a signed sum gives a rational series. Each curve contributes a series with an eventually constant tail by Abel–Jacobi after taking the maximal rationally connected base. Products and inverses preserve rationality with numerator and denominator having constant coefficient one. For an effective sum multiplying by a sufficiently large power of $1-t$ gives a polynomial, so sufficiently many differentiations give a differential equation over $\mathbb Q(t)$. Its coefficients satisfy a fixed recurrence, excluding their algebraic independence. This completes the equivalences.
