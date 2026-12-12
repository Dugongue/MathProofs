# Unbounded slice rank from locally bounded matrix ranks

**Theorem.** Over a fixed finite field $k=\mathbb F_q$, consider trilinear forms $T$ on $X,Y,Z$ with independent mode maps. Suppose a polynomial-size family of subspaces $X_i\subseteq X$ spanning $X$ is computed from the entries, preserved as an unordered family by all comparisons. Let $r$ bound the matrix ranks
$$
 \operatorname{rank}T(x,-,-)\le r\qquad(i,\ x\in X_i).
$$
The rank bound concerns **rational** directions. Then the set of joint determinant triples reduces deterministically to ordinary tensor isomorphism (TI) over $k$ in $q^{O(r)}\operatorname{poly}(N)$ time. Here $N$ includes the explicit family. For $r=O(\log N)$ this is polynomial time. The subspaces can overlap and the maps inside them are unrestricted. Finding the family on unrestricted inputs is not asserted.

More generally, suppose an intrinsic filtration
$$
 0=X^0\subset X^1\subset\cdots\subset X^h=X
$$
is given. At each step allow an unordered family of subspaces spanning the next increment. The rank test is on the current **restricted** data legs as specified in Section 3, and may use a different family computed from those data. Only the largest local rank enters the exponent.

This is an informal sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Section 4 gives a raw-input class of unbounded slice and analytic ranks. The argument uses the [fixed quotient lemma](Pinned.md), with no dimension promise on the last kernels.

## 1. Canonical small quotients of a matrix space

Let $\mathcal B\subseteq\operatorname{Hom}_k(Y,Z^*)$ be a matrix space, and $\mathcal B(L)$ the span of all images of vectors in $L\subseteq Y$ under $\mathcal B$. Define
$$
 \rho=\min_L\left(\operatorname{codim}_Y L+\dim\mathcal B(L)\right).
$$
Equivalently $\rho$ is the least sum of codimensions of $L\subseteq Y$, $M\subseteq Z$ such that all forms of $\mathcal B$ vanish on $L\times M$. For a given $L$, take $M=\mathcal B(L)^\perp$. We claim that a canonical minimizing pair is computable in deterministic polynomial time, and if all rational matrices have rank at most $r$, then
$$
 \rho\le \frac{2q}{q-1}\,r. \tag{1}
$$

For the canonical choice maximize $\delta(L)=\dim L-\dim\mathcal B(L)$ and then maximize $\dim L$. The identity for sums and the inclusion $\mathcal B(L\cap L')\subseteq\mathcal B(L)\cap\mathcal B(L')$ give
$$
 \delta(L+L')+\delta(L\cap L')\ge\delta(L)+\delta(L').
$$
Hence there is a unique largest maximizer, the sum of all maximizers. This argument works over the algebraic closure. Its largest maximizer is Frobenius invariant and thus defined over $k$, as seen by taking a reduced row echelon basis. The optimum is therefore unchanged by any extension of scalars. Both spaces of the pair are transported by every comparison of matrix spaces.

To compute the two objectives in a single call let $m=\dim Y+1$. Make a rectangular matrix space from $Y^{\oplus(m+1)}$ to $(Z^*)^{\oplus m}$ with every block independently in $\mathcal B$. For any trial domain subspace let $L$ be the sum of its coordinate projections. Its image span is $\mathcal B(L)^{\oplus m}$ by independence of the blocks. Enlarging the trial space to $L^{\oplus(m+1)}$ leaves that image unchanged. Thus maximizing the new difference is equivalent to maximizing
$$
 m\,\delta(L)+\dim L,
$$
as required. Pad to a square space by zero rows or zero columns. Extra input coordinates belong to every maximizer and can be removed afterwards.

Use [Ivanyos, Qiao and Subrahmanyam, Theorem 7](https://drops.dagstuhl.de/storage/00lipics/lipics-vol067-itcs2017/LIPIcs.ITCS.2017.55/LIPIcs.ITCS.2017.55.pdf#page=7) to compute a maximum-deficiency subspace. Work over a polynomial-size extension large enough for that algorithm. Construction and arithmetic are deterministic in polynomial time in fixed characteristic. In the full-rank case the zero subspace already has maximum deficiency zero. Uniqueness for the weighted construction means the answer descends by row reduction. Empty dimensions can be handled directly.

## 2. Why rational ranks suffice

Let $R$ be the maximum rank over the algebraic closure. Choose a basis of $\mathcal B$ and a nonzero $R$-minor of the generic linear combination, a polynomial $P$ of degree $R$ in $a=\dim\mathcal B$ variables. We may assume $R>0$. At every rational point its vanishing multiplicity is at least $R-r$, by expanding a translated determinant in columns, since more than $r$ constant columns are dependent.

For clarity, the sum of the multiplicities of a nonzero polynomial of degree $D$ at all points of $k^a$ is at most $Dq^{a-1}$. In one variable this is the root bound with multiplicities. For induction write the polynomial in the last variable with leading exponent $b$ and leading coefficient $P_b$. At a fixed point in the first variables let $s$ be the multiplicity of $P_b$. In the expansion about this point choose a degree-$s$ monomial in the first variables having nonzero coefficient in the leading term. Its coefficient polynomial in the last variable has degree $b$. At each value of the last coordinate, total multiplicity is at most $s$ plus the multiplicity of that coefficient polynomial there. Sum over the last coordinate and apply induction to $\deg P_b\le D-b$. This proves the bound. Therefore $q(R-r)\le R$ and $R\le qr/(q-1)$.

Choose a matrix $B$ of rank $R$ over the algebraic closure. For each $C$ in the extended matrix space,
$$
 C(\ker B)\subseteq\operatorname{im}B.
$$
Indeed put $B$ in rank normal form and consider minors of size $R+1$ of $B+tC$. Their linear coefficients give the complementary block of $C$, which vanishes by maximality. The statement is immediate at maximal rectangular rank. Thus $\ker B$ has codimension $R$ and its image span has dimension at most $R$. By the descent in Section 1 this proves (1). This part of the proof requires no algorithm for finding $B$ or verifying maximum ordinary rank.

## 3. Restriction and pinning

Put $Y^0=Y$, $Z^0=Z$. Inductively assume
$$
 T(X^{j-1},Y^{j-1},Z^{j-1})=0 .
$$
Then the current tensor restricts to a well-defined tensor on $X^j/X^{j-1},Y^{j-1},Z^{j-1}$. Suppose it admits the stipulated family of subspaces spanning its first mode with the rank bound there. It is enough that every original comparison matches these families. For each member compute the canonical pair of Section 1 on the other two modes of the restricted tensor. Their intersections over the family give $Y^j\subseteq Y^{j-1}$ and $Z^j\subseteq Z^{j-1}$. These are transported under every original comparison. By the spanning condition
$$
 T(X^j,Y^j,Z^j)=0 .
$$
This proves the induction. The one-family theorem takes $h=1$.

For a fully effective test use the largest value $\rho_{\max}$ of Section 1 directly. Check spans and vanishing and decline if a required value exceeds the chosen logarithmic cutoff. Equation (1) bounds the cost for inputs with local rank at most $r$, without a need to know $r$. The families can be supplied by an explicitly covariant construction or by a promised list. With promises, the comparisons whose determinant set is requested must all transport the lists.

At each level take the distinct annihilators of the separate $Y$-subspaces in $(Y^{j-1})^*$, and similarly for $Z$. Each has dimension at most $\rho_{\max}$. Enumerate all its vectors and take the union as a set. These sets are transported under the contragredient maps. Their spans are precisely the duals of $Y^{j-1}/Y^j$ and $Z^{j-1}/Z^j$ because an intersection of subspaces has annihilator the sum of their annihilators. Thus each graded dual has a transported spanning list of size at most the family size times $q^{\rho_{\max}}$.

Use [the covector pinning procedure](Heavy.md), allowing the polynomial number of flag levels. For clarity, pin the images of basis covectors from these sets one at a time, trying every listed image. This determines the graded maps on $Y/Y^h$ and $Z/Z^h$. In adapted bases matching the graded maps, the remaining quotient maps are upper unitriangular. Their entries can be prescribed successively in order of increasing superdiagonal by marking their maps on flag intervals. All entries on a given interval have already been prescribed except its corner. Each test retains the original tensor, subspace inclusions, quotient projections and earlier pins. A polynomial number of named spaces and arrows is packed into a constant number of tensors as in [Classical, Section 2](Classical.md), then compiled into ordinary TI over $k$ by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4).

Use one source stabilizer chain on the graded covectors. With preceding marks fixed try all possible images of the next one. Complete a single feasible continuation for each successful choice, including the quotient maps. Also complete a base comparison to the target if one exists, and include the source task with both quotient maps the identity. The residual quotient action fixing all graded covectors is unitriangular, so powers divisible by a large power of the characteristic and congruent to one modulo $q-1$ kill that action without changing the determinants. The number of tasks is bounded by the sum of the numbers of graded choices plus two.

Now $T(X,Y^h,Z^h)=0$ and the two quotient maps are fixed. The third quotient $X/X$ is zero. Apply [the fixed quotient lemma](Pinned.md) to each completed task using the original tensor and these quotient maps. Earlier conditions are intrinsic or are forced by those maps. The returned source triples generate exactly the true source determinant image by successive removal of coset representatives and the unitriangular observation. A returned cross tuple translates that image. The resulting time is $q^{O(\rho_{\max})}\operatorname{poly}(N)$.

## 4. Raw inputs with large analytic rank

Here is one choice of intrinsic family. Compute the pair adjoint algebra
$$
 \mathcal A=\{(P,Q):T(Px,y,z)=T(x,Qy,z)\},
$$
using opposite multiplication on the second coordinate. Take the images in $X$ of the primitive idempotents of its **center**, using the original space action. They sum to all of $X$ and form a transported family, since conjugation by every genuine comparison identifies the algebras. This is a polynomial-time construction over fixed $k$ by linear equations for the center and [finite-algebra decomposition](https://arxiv.org/pdf/1708.03495#page=18). In a commutative algebra the primitive idempotents modulo the radical lift uniquely. For example iterate $x\mapsto3x^2-2x^3$ to square the idempotency error ideal, and note that two commuting idempotents with the same residue have zero cross differences $e(1-f),f(1-e)$ because those are nilpotent idempotents. More generally take this construction on successive layers of the radical filtration of any covariantly computed label algebra.

Take arbitrary integers $d\ge3$, $s\ge1$ and $d$ by $d$ matrices $C_i$ of minimal polynomial degree at least three. Use
$$
 X=\bigoplus_{i=1}^s k^d,\qquad
 Y=\bigoplus_{i=1}^s(k^d\oplus k^2),\qquad
 Z=k^s\oplus k^d .
$$
Write the arguments as $(x_i)_i$, $(y_i,a_i,b_i)_i$, $(z_1,\ldots,z_s,v)$, respectively. Define
$$
 T=\sum_{i=1}^s\left(
 z_i x_i^t y_i + a_i x_i^t v + b_i x_i^t C_i v
 \right).
$$
The $i$-th label block has matrix rank at most three at every direction, since its terms use one $z$ coordinate and two scalar coordinates on the other side. Both $d$ and $s$ can tend to infinity.

The pair adjoint above consists exactly of scalar pairs on the respective blocks. Indeed the coefficient of each $z_i$ implies that $P$ preserves each $x$ block and that the $y_i$ output of $Q$ is $P_i^t y_i$ on block $i$ with no other terms. The $v$ coefficients for each $x_i$ then give
$$
 P_i^t(a_i I+b_i C_i)=(Qy)_{a_i} I+(Qy)_{b_i} C_i ,
$$
where $y$ here includes all scalar inputs. Consequently $P_i^t$ and $P_i^t C_i$ lie in the span of $I,C_i$. Independence of $I,C_i,C_i^2$ forces $P_i$ scalar, and then the remaining outputs of $Q$ are the corresponding scalars on $a_i,b_i$. This proves the claimed intrinsic recovery. Neither the $C_i$ nor the decomposition need be supplied.

Finally the zero probability of $T(x,y,-)$ for independent uniform $x,y$ is at most the probability that every $x_i^t y_i=0$, namely
$$
 \left(q^{-d}+(1-q^{-d})q^{-1}\right)^s.
$$
Thus analytic rank grows at least linearly in $s$. Slice rank is at least analytic rank, since a vanishing triple of total codimension $u$ gives zero probability at least $q^{-u}$ by first choosing a label in its designated subspace and then solving the other linear equations. More explicitly, if the three codimensions are $a,b,c$, choose $x$ in the first and $y$ in the second subspace. The output now lies in the $c$-dimensional annihilator of the third, so the conditional probability of zero for fixed $x$ and uniform such $y$ is at least $q^{-c}$. This proves the claimed unboundedness while the algorithm stays polynomial.

This argument removes a bound on global analytic and slice ranks in the presence of localized families. It does not give such families for unrestricted tensors.
