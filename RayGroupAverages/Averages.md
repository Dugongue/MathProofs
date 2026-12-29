# One function on all ray groups with completely normal averages

Fix a number field $K\subset\mathbf C$. Let $G$ be the inverse limit of its signed ray class groups. We use arithmetic reciprocity to identify it with $\operatorname{Gal}(K^{\rm ab}/K)$. For a finite intermediate field $E$ put $A_E=\operatorname{Gal}(E/K)$, and write $P_E$ for normalized Haar averaging over the kernel of $G\to A_E$.

**Theorem.** For each integer $r\ge1$ we construct one continuous function $f:G\to\mathbf C$ with the following properties.

1. For every such $E$, there is $x_E\in E$ with $(P_Ef)(a)=a(x_E)$ for all $a\in A_E$. The element $x_E$ is completely normal. Its conjugates over each intermediate field are a basis over that field. For $L\supset E$ one has
$$
\operatorname{Tr}_{L/E}(x_L)=[L:E]x_E .
$$
2. In the matrix
$$
M_E=\big((ab^{-1})(x_E)\big)_{a,b\in A_E}
$$
every principal minor is nonzero. Every square minor of size at most $r$ or of complementary size at most $r$ is nonzero. Section 4 gives a further criterion of unrestricted size.
3. The function itself is an ordinary Dirichlet series at $1$ with locally constant arithmetic coefficients on $G$. Its partial sums there converge uniformly. Each $P_E f$ is given by finitely many projected series, each holomorphic near $1$. No uniform continuation near $1$ is required.
4. At any finite list of distinct points of $G$ the values of $f$ are algebraically independent over $\overline{\mathbf Q}$.

Thus the single function has algebraic averages on every open coset, with transcendental values at the points. Division of $x_E$ by $[E:K]$ gives compatibility for ordinary traces. All claims concern one fixed choice of $r$. We make no assertion about all minors of arbitrary size simultaneously.

For background, [Lundström, An infinite completely normal basis theorem](https://arxiv.org/abs/2610.22247) proves existence in great generality, following Lenstra's infinite normal basis theorem. For analytic normal bases on ray groups see [Qiyue Tang, Sections 5 and 7](https://hexagonmath.org/pdf/2612.09271v2). We use [Ray class projections](../RayClassValues/Projections.md), in particular its ordinary Dirichlet formula and finite bounds, as the arithmetic input. This is a refinement of that special-value approach to [ProofAtlas 15](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It uses cyclotomic auxiliaries and class field theory. No priority claim for Hilbert's question is intended.

## 1. An elementary choice avoiding infinitely many coincidences

The house of an algebraic number is the maximum absolute value of its conjugates. Suppose $P$ is a nonzero polynomial in $m$ variables of total degree at most $d\ge1$. Assume some common integer denominator makes all coefficients algebraic integers of house at most $B$. If $T$ is an integer greater than $1+B$, then
$$
P(T^{-1},T^{-(d+1)},\ldots,T^{-(d+1)^{m-1}})\ne0 .
\tag{1}
$$
Indeed, clear the denominator. Exponents stay distinct by positional notation. At **some** complex embedding the first nonzero coefficient in increasing order of the exponent of $T^{-1}$ has absolute value at least one, by its nonzero integral norm. At that same embedding the sum of later terms after factoring out the first power has absolute value at most $B/(T-1)$. This proves (1) uniformly even when the coefficient fields have unbounded degree.

Here is the application of that uniformity. At each finite stage construct a block of numbers $\alpha_\chi$ indexed by new characters of $G$. Each block will be a surjective complex linear function of fresh variables with algebraic entries before specialization. Write $C=(r!)^2$. We require

> No nonzero multiaffine polynomial in finitely many $\alpha_\chi$, with algebraic integer coefficients of house at most $C$, vanishes.

Multiaffine means degree at most one in each variable. To pass from the old blocks to one more block, group by monomials in the new block. A nonzero coefficient polynomial in the old blocks stays nonzero by induction, so substitution of the fresh linear map still gives a nonzero polynomial. A uniform denominator and coefficient bound as in (1) exist. Only finitely many old numbers and entries of the fresh matrix occur. For precision, if there are $n$ coordinates in total and all these constants become algebraic integers of house at most $U\ge1$ after multiplication by an integer $D\ge1$, one may clear by $D^n$ and use
$$
B=2^n C\, ( (m+1)(D+U) )^n .
$$
This bounds expansion of all $2^n$ possible monomials in the $m$ fresh variables. Use $d\ge n$. The initial block is handled by the same rule starting from the empty list. The argument works for arbitrarily large $T$ at each step.

## 2. The arithmetic blocks

Take an increasing cofinal tower
$$
K=L_0\subset L_1\subset L_2\subset\cdots\subset K^{\rm ab}
$$
with each step of prime degree. For example take the ray groups modulo $j!\mathcal O_K$ with all real places, refining the successive quotient maps by composition series of their kernels, including the starting map to the trivial group. Discard repeats. This description requires only finite ray groups and the maps between them. The tower is infinite by cyclotomic extensions. Write $A_i=A_{L_i}$, $n_i=|A_i|$, and $Q_i=P_{L_i}-P_{L_{i-1}}$ for $i>0$. Let $Q_0=P_K$. The Fourier block $X_i$ consists of characters factoring through $A_i$ for the first time, starting with the trivial character at stage zero.

At stage $i$ take $D_a(s)$ from (6) of [Ray class projections](../RayClassValues/Projections.md) for $A_i$, and write $D(s)$ for the function of $a$. For $i=0$ use $D(s)=1$. Form the block
$$
W_i(s,a)=\sum_{b\in A_i} Z_b\, Q_i(D(s))(ab).
\tag{2}
$$
At $s=1$ and before $Q_i$, the translates span all functions on $A_i$ since the full conjugate matrix is invertible. Thus at $1$ the functions (2) fill the space of functions of mean zero on each fibre over $A_{i-1}$ for $i>0$, and all constants for $i=0$. Their Fourier coefficients on $X_i$ give exactly the surjective linear map of Section 1. We use the convention $W_i(1,a)=\sum_{\chi\in X_i}\alpha_\chi\chi(a)$.

At each stage choose rational $Z_b$ by (1) in some fixed enumeration with $m=n_i$ and $d\ge n_i$, subject also to the finite conditions below. Then $W_i(1,a)=a(y_i)$ for a number $y_i\in L_i$, by reciprocity and the rational averaging operations. Put
$$
f_s(a)=\sum_{i\ge0}(2^i)^{1-s} W_i(s,a),\qquad f=f_1 .
\tag{3}
$$
The shifts guarantee that each integer index in the Dirichlet series receives only finitely many contributions and its coefficient belongs to a finite cyclotomic extension of $K$. Only ordinary sums in increasing integer order are used.

Here are detailed size conventions for all choices. They also ensure that the definition need not use a defining polynomial, generator or integral basis of any $L_i$.

* Uniform bounds for the values and denominators follow directly from (2), (4) and (6) in the finite construction. In its notation an upper bound for the house of each integral $D_a(1)$ is $bB\sum_j t^{(m+1)^j}$. In forming $Q_i$, averages and Fourier coefficients use only roots of unity and division by group orders. Add the rational denominators of earlier choices by taking common multiples. To bound any polynomial coefficient, expand with absolute values, using the house bound for each input, and clear the products of denominators. In particular all size tests below are on explicit upper bounds, even if some coefficients vanish.
* For (3) require that every partial sum of the shifted stage at $1$ have sup norm at most $2^{-i}$, and for $i>0$ that the sum of sup norms of its Dirichlet terms at $1+1/i$ be at most $2^{-i}$. These bounds can always be imposed by increasing $T$. Indeed, for the unscaled series in (2) the proof in Section 3 of the finite construction bounds partial sums at $1$ by dyadic shell sums. In detail, $W(q)\le 2\log q$ for the harmonic weight there. The sum of $\log q$ over prime ideals of norm at most $X$ is at most $4[K : \mathbf Q] X$ by the elementary Chebyshev bound for rational primes and the residue degree sum. Thus $\sum_{X/2<q\le X} W(q)/q$ is bounded by $16[K : \mathbf Q]$. The remaining finite prime weights are bounded by the size of each integral box times its house bound, and the binomial factors by sums of absolute Taylor coefficients, bounded by the prefactor in absolute value times $(1-|v|)^{-1}$. At $1+1/i$ sum the absolute prime terms by dyadic shells with the additional geometric decay and bound the factor $1-z$ by two. For a function on a finite group one may sum over all arguments to bound the supremum. The shift at $1$ just rescales the cutoff.

These estimates prove absolute convergence for $\Re s>1$ and uniform ordinary convergence at $1$ by bounding the total contribution to every partial sum from stages beyond a fixed one. A projection $P_E$ kills (2) at all stages after $E$ has appeared inside $L_i$, coefficient by coefficient. Hence $P_E f_s$ is a finite sum of functions holomorphic around $1$. Averaging their values at the identity gives $x_E\in E$ and the conjugate formula on all of $A_E$. Transitivity of averaging proves the trace rule.

## 3. Small and complementary minors

The Fourier variables in $M_E$ are precisely the $\alpha_\chi$ indexed by characters of $A_E$. For $N=|A_E|$ let $U=(\chi(a))_{a,\chi}$. Then
$$
M_E=U\operatorname{diag}(\alpha_\chi)U^* .
$$
For equal size row and column sets $I,J$ of cardinality $k$, the coefficient of the squarefree monomial indexed by a $k$-set $S$ of characters is
$$
\det U_{I,S}\ \overline{\det U_{J,S}} .
\tag{4}
$$
This is the two-sided Cauchy–Binet expansion, as in [the GLn minor identities](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/AbsoluteGrothendieckConjecture/DepthTwo/CuspRelations/CauchyBinetVanishing.lean#L88-L157). At least one coefficient is nonzero. Before the Fourier change, the matrix entries are independent symbols indexed by $ab^{-1}$. In any minor, greedily take all positions bearing the first symbol, then all available positions bearing the second and so forth. Occurrences of a symbol are in distinct rows and columns. This gives a unique lexicographically maximal permutation term as in Section 6 of the finite construction. The Fourier change is invertible.

Each coefficient is an algebraic integer of house at most $(k!)^2$. If $N-k<k$, use Jacobi's identity for complementary minors and $U^{-1}=U^*/N$. Apart from signs, the coefficients are then $N^{2k-N}$ times products of complementary minors, since $|\det U|^2=N^N$. Divide by this common scalar. The bound becomes $((N-k)!)^2$. Section 1 now proves the claim when $\min(k,N-k)\le r$.

## 4. Large minors and the tower

In the chain of fields $E\cap L_i$ every strict step has prime degree. Indeed the dual groups are intersections of the character group of $A_E$ with the increasing character groups of $A_i$, whose successive indices are prime. At a strict step write $A\to B$ for the corresponding quotient of finite Galois groups, with kernel $H$ of prime order $p$. Put $N=|B|$. The new characters on $A$ are those nontrivial on $H$.

Given rows $I$ and columns $J$ in $A$, pass to the subsets $I_0,J_0$ of $B$ consisting of points whose **whole fibre** lies in the respective set. Starting from $A_E$, repeat down to the trivial group, skipping repeats of fields. If the two cardinalities agree at every step, the minor is nonzero. This includes every principal minor.

We first prove the rank estimate used at one step. For a subset $S$ of the $(p-1)N$ new characters put $R_I(S)=\operatorname{rank} U_{I,S}$. Then
$$
R_I(S)\ \ge\ (|I|-|I_0|)\frac{|S|}{(p-1)N}.
\tag{5}
$$
Partition $S$ by its restriction to $H$, ordering the $p-1$ class sizes $s_1\ge\cdots\ge s_{p-1}$ and including zeros. Let $m_j$ count fibres containing at least $j$ points of $I$.

On adding class $j$, project on each of those $m_j$ fibres by a functional killing the preceding $j-1$ restrictions and taking the new restriction to one, in fixed fibre coordinates. This is possible by the prime Fourier minor theorem of Chebotarev, see [Tao, Lemma 1.3](https://arxiv.org/abs/math/0308286). Indeed any $j$ selected rows there give an invertible minor. On the other fibres use zero. The projected new columns form an $m_j$ by $s_j$ submatrix of the Fourier matrix of $B$, up to multiplication of rows by nonzero phases. This follows by dividing every character in the class by one fixed extension of its restriction. The rank gain is at least $m_j s_j/N$ by the squared Frobenius norm divided by the squared operator norm bound $N$. Summing the gains and using the inequality for similarly ordered sequences gives (5), because $\sum_j m_j=|I|-|I_0|$.

This use of column ranks is the finite dimensional case of the submodular column size in [the GLn polymatroid argument](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/SteinbergForms/Cycles/LineBundles/Formal/Polymatroid.lean#L14-L80). The needed simultaneous choice follows from Edmonds' matroid intersection theorem, in the rank form of [Schrijver, Chapter 41](https://page.math.tu-berlin.de/~felsner/Lehre/SemMatS/Literatur/1-A.3.b.pdf). If $|I|=|J|=k$ and $|I_0|=|J_0|=b$, (5) on $I,S$ and $J,S^c$ gives rank sum at least $k-b$. There is therefore a common independent set of $k-b$ new columns on $I$ and $J$. Denote this set by $S_*$.

The columns in $S_*$ span precisely the kernel of summation over the full fibres in each of the two coordinate spaces. They lie in the kernel by nontriviality on $H$, and its dimension is $k-b$. In (4), take the coefficient of the product of these $k-b$ new variables, keeping the old variables fixed. In the row determinant, choose coordinates whose last $b$ components sum over the full fibres. The new columns have independent first components and zero last components. Each old column has last components $p$ times the corresponding column on $I_0$. The analogous statement holds on $J$. Thus, on summing over $b$ old columns, the coefficient is a nonzero constant times the old minor on $I_0,J_0$. The column ordering signs cancel between the determinants. This also works for $b=0$, with empty determinant one.

By induction this old minor is nonzero. At the trivial group the only nonempty case is the nonzero constant from stage zero. The current minor is consequently a nonzero polynomial in the new block, and remains so after the surjective linear substitution in Section 2. When choosing $T$ impose (1) on these finitely many minors for **all** subfields of $L_i$ that first appear at stage $i$. The matrix entries are affine in the fresh variables with algebraic coefficients and degrees of determinants at most $n_i$. The denominator and house conventions of Section 2 supply the extra finite bounds for (1). This proves the assertion at every stage. Future blocks average away on these groups.

Taking $I=J$ to be a subgroup gives the embedding matrix for normality over its fixed field, up to column permutation. The nonzero determinant proves complete normality.

## 5. Ensuring independence of the point values

Write $f^{(i)}=\sum_{j\le i} W_j(1,\cdot)$. At stage $i\ge1$ consider all nonzero integer polynomials of total degree at most $i$, coefficients of absolute value at most $i$ and at most $i$ variables. Test each on all tuples in $A_i$ whose projections to $A_{i-1}$ are pairwise distinct. Each gives a nonzero polynomial in the new variables after substitution of $f^{(i)}$. Indeed, the single value requested in each fibre can be prescribed arbitrarily, compensating at another point in that fibre to enforce zero mean for the new block. Apply (1) to these tests as well with $d\ge\max(i,n_i)$.

There is an explicit positive lower bound $\delta_i$ on all these absolute values at the chosen embedding. If multiplying the tested values by $D$ gives algebraic integers in $L_i$ of house at most $U\ge1$, take
$$
\delta_i=D^{-1}U^{1-[L_i : \mathbf Q]}.
$$
Use the same expansion bounds as before with the rational variables now specialized. By Section 2 the arguments have absolute values at most two. On that polydisc a common Lipschitz bound for the tests in maximum norm is $B_i=(i+1)^i i^2 2^i$, by telescoping each monomial. Require each future stage $j>i$ to have sup norm at $1$ at most
$$
2^{-(j-i)}\delta_i/(2B_i).
$$
Only finitely many such upper bounds are active at each choice. Use the partial sum bounds of Section 2 to meet them. Then every test still has absolute value at least $\delta_i/2$ in the limit.

Distinct points of $G$ in any fixed finite tuple separate at a finite level. Any fixed nonzero integer polynomial on the tuple is therefore tested eventually. This proves algebraic independence over $\mathbf Q$ and hence over its algebraic closure. All choices above can be made by taking any integer exceeding the finitely many bounds at each step. This completes the construction.
