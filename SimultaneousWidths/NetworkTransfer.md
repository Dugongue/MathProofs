# One scale for all prime alphabets in network-to-index transfer

Let $S$ be the set of feasible lengths, with zero included, of a balanced unit network on three pairs as in [Nunley, Feasible block lengths, section 1](https://hexagonmath.org/pdf/2612.05512v1), denoted N. In index coding let a successful width $t$ at base $b$ mean that $b^t$-letter messages can be served with at most $b^{3t}$ broadcast values. We consider single-unicast instances. A missing edge means that the two receivers lack each other's messages. Write $W_p$ for successful widths at prime base $p$, with zero included, and $W_p^{\rm lin}$ for widths requiring a linear encoder over the prime field.

We use [Nunley, Prime spectra](https://hexagonmath.org/pdf/2612.05482v2), denoted P, and [Nunley, The threshold of two](https://hexagonmath.org/pdf/2612.05480v2), denoted T. The problem of prescribing width monoids originates here with [Ganz, Finite attainment and prime spectra, section 16](https://hexagonmath.org/pdf/2612.03101v1). We allow a common multiplier of all generators, independent of the prime. The issue is that equations forcing extensions in small characteristic may enlarge the graph so much that the field-size requirement for symmetrizing it increases again.

## Theorem 1. A uniform scale at linear cost

For a unit network on at most $n$ vertices, one can construct a single undirected instance on $O(n)$ vertices with at most four missing neighbors per vertex, broadcast rate three, and

$$
W_p=W_p^{\rm lin}=3k S
\quad\text{for every prime }p,
\qquad k=O(\log(2+n)).
$$

The same $k$ works for every network of that size bound. At every integer base $b>1$, success holds exactly when $t v_p(b)\in 3k S$ for each prime dividing $b$.

### Pairing conditions depend on the distinct requests in a fit

In a linear fit of width $s$ and length $3s$, each receiver has an encoding column space $B$ of dimension $s$ and a complementary decoder kernel $P_0$ containing the interfering columns. Suppose there are at most $D$ distinct pairs $(B,P_0)$. Then the undirected construction of P, Proposition 18, has a fit at the **same width** over a finite field of order $q>6D+3$.

Here is the pairing argument for this variant of T, section 6. Choose a uniformly random linear map $\phi$ from the ambient space to its dual. Require it to be invertible. For each pair require perfect pairing between $\phi(P_0)$ and $P_0$. Put $D_0=\operatorname{ann}\phi(P_0)$, and let $A$ be the projection of $B$ onto $P_0$ along $D_0$. Require full dimension $s$ of $A$ and perfect pairing of $\phi(B)$ with each of $A,D_0,B$. For a fixed request, first expose the map on $P_0$. Its evaluations on $P_0$ and $B$ are two independent uniform matrices in adapted bases. Invertibility of the first and of the first $s$ rows of the second suffices for the first two local conditions. Conditional on this, the map on $B$ remains uniform, so each of the last three square tests is marginally uniform. A uniform square matrix is singular with probability at most $1/(q-1)$ by exposing its columns successively. The union bound including global invertibility gives probability of failure at most $(1+5D)/(q-1)<1$.

In T's private table in section 6.2 the normalized demand row is $(I,0,K)$ with $K,I+K$ invertible. Replace the two arm parameters by $T_0,-T_0^{-1}K$ where $T_0$ is a polynomial in $K$. All edge zeros use commutation and product $-K$. The diagonal tests there are invertibility of $R+K,R(R-I),R^2+K,R(R+K)$ on each arm $R$. Substitution reduces them to invertibility of $T_0,T_0-I,T_0+K,T_0^2+K$. Modulo each distinct irreducible factor of the minimal polynomial of $K$, choose a residue avoiding $0,1,-x$ and the at most two roots of $z^2=-x$. Combine by the Chinese remainder theorem. The four tested polynomials are coprime to the minimal polynomial. This proves the tests, and incidence splitting as in T, section 6.3, finishes the fit. The resulting graph depends only on the original graph. Its converse for arbitrary codes over any finite alphabet is P, Proposition 18(1).

### A dormant system has bounded cost in distinct pairs

Use P, Theorem 6, on a system of matrix wires with sum, product and identity equations. At an exact solution of dimension at least three over a finite field, its directed graph has a fit at equality. In fact P, Lemmas 10–12 and 14, apply over this field itself. The determinant-one difference lemma holds over any field and the finite-field commutator result used there has no exception in these dimensions.

Suppose the wire system is the sum of two independent systems on complementary idempotents. Such a sum uses separate local identities adding to the global identity, with orthogonal idempotent equations. Every local wire $X$ is required to obey $EX=XE=X$ for its local identity $E$. Integers inside a branch are made from that local identity. In a solution supported on the first branch, all second-branch wires including intermediate products are zero. If the first system has size $u$ counting wires and equations, one can choose the fit with $D=O(1+u)$ independently of the size of the second system.

To see the uniformity, extend the exact solution with the fixed number of guard wires of P, Lemma 14. In P, sections 3.3 and 4, use the same pair $I,I$ of determinant-one units for every zero wire. The unit products of an all-zero gate are identities. The three auxiliary pairs of slopes in equation (5) of P start with zero and are determined by the same two lists at every such gate. Choose the same commutator correction for identical starting slope pairs in the six comparisons, with common reference slopes fixed to identity. Thus all the gadgets for dormant wires, gates and their comparisons use just a fixed finite collection of local templates. More explicitly, output decoders use the coordinate projections, ordinary input decoders use the designated coordinate and invert their own coefficient, and test decoders use the observed-block linear forms of P, Lemma 10. Their columns and kernels depend only on the local slopes and the site choices. Changing the names or number of known inputs changes none of these maps. The active wires and gates each add only boundedly many templates. This proves the stated bound. We use the original graph of P, Theorem 6, without occurrence splitting before symmetrization.

### Two branches with the same target dimensions

First form a matrix system $P_S$ with dimension monoid $3S$ over every field. By N, Theorem 4, feasibility at length $m$ is existence of a nonnegative integral three-way table with the three prescribed pair margins multiplied by $m$. Discard entries touching a zero margin. Require three orthogonal idempotents of equal rank partitioning the identity. For each positive unit margin separately partition the first image by orthogonal idempotents indexed by its surviving entries. Match the ranks of copies of each entry. Equal ranks of idempotents $E,F$ are imposed by $X=FXE,Y=EYF,YX=E,XY=F$. Ranks give exactly the desired table, and coordinate partitions and isomorphisms give the converse. There are three commodities and at most three middle edges at each relay by balance, so this costs $O(n)$ wires and equations.

Fix $k=\lceil 2\log_2(n+n_0)\rceil$ for a sufficiently large absolute constant $n_0$. The ordinary branch requires $k$ equivalent orthogonal blocks partitioning its identity and runs $P_S$ on the first. Its dimensions are exactly $3kS$. It costs $O(n+k^2)$. Choose an integer $N_0=C(n+k^2+1)$ with a fixed integer $C$ large enough to exceed the bound $6D+3$ above for an ordinary-branch fit with the other branch dormant. The template estimate makes this choice independent of the other branch.

Let $M_0$ be the product of primes at most $N_0$. Choose a monic degree-$k$ integer polynomial $f$ irreducible modulo every prime dividing $M_0$, by choosing monic irreducibles separately over the finite fields and lifting their coefficients simultaneously to $[0,M_0)$. The second branch imposes

$$
M_0 E=0,\qquad f(Z)=0,
$$

where $E$ is its identity, and runs $P_S$ on the whole branch with every variable commuting with $Z$. At a prime greater than $N_0$ this branch must be zero. At other primes its prime-field models are precisely vector spaces over the degree-$k$ extension equipped with the system there. Indeed the polynomial quotient is a field acting by $Z$, and commutation makes the old maps linear for this action. Conversely a scalar root over the extension gives the entire model. Its prime-field dimensions are therefore again $3kS$. Taking the sum of the branches preserves this monoid by additivity.

The entire system has size $O(n+k^2)$. For details the bit length of $M_0$ is $O(N_0)$ by Chebyshev's bound, also obtained by bounding the product of primes in $(m,2m]$ by $\binom{2m}{m}$ and summing over dyadic intervals. In the second branch form all multiples of its identity up to $2^l$ by consecutive additions, where $l=\lfloor\log_2 N_0\rfloor$. Each of the $k+1$ large constants now uses $O(1+N_0/l)$ gates by Horner evaluation in base $2^l$. Since $k=O(\log N_0)$ this gives the bound. The graph of P, Theorem 6, has linear order and linearly many interference pairs by its construction. The number of outputs is three, and each test and ordinary input has boundedly many interferers. The undirected graph of P, Proposition 18, therefore still has linear order. The constants in the bound on directed order by a multiple of $n+k^2+1$ can be fixed independently of $n_0$. Thus choose $n_0$ so that $2^k$ exceeds six times this order plus three, uniformly in $n$.

At primes above $N_0$ any desired positive width in $3kS$ is realized by the ordinary branch using the distinct-pair bound. At primes at most $N_0$ work over the degree-$k$ extension at width $3m$ for $m\in S$ positive. Use the second branch with scalar root and first branch zero. This has width at least three, and the field is large enough even for the bound using all vertices. Symmetrize there, then restrict scalars, giving exactly $3km$ at the prime field. Conversely P, Proposition 18 and Theorem 6, force every successful width at a prime into this monoid even for unrestricted codes. At composite bases the same converse applies to each prime exponent of $b^t$, and separate codes on the prime components multiply to the asserted broadcast size.

Finally the triangle gives rate at least three. Even when $S$ is trivial, P, Theorem 6 and its proof, give linear codes at prime bases with one extra symbol at every width on the directed graph. By P, Proposition 18(2), their undirected versions have ratios tending to three. The limit transfers to any base by concatenation and alphabet injection with rounding at the input and output. This proves Theorem 1. ∎

## Theorem 2. Sharp order with no excluded primes

For each $M\ge2$ one may fix a single integer $c_M=O(\log(2+M))$ so that the worst minimum order of an undirected instance as in Theorem 1 realizing

$$
W_p=W_p^{\rm lin}=c_M S\quad\text{at every prime}
$$

over monoids generated by subsets of $[1,M]$ is $\Theta(M/\log(2+M))$. This holds also when restricted to cofinite monoids. The lower bound works for any common positive multiplier.

**Proof.** Use the network size bound of N, Theorem 3, and apply Theorem 1 with a common upper bound for $n$, taking $c_M=3k$. For the lower bound include generators $j=\lfloor M/2\rfloor,j+1$ and any subset of $[j+2,2j-1]$. These monoids are cofinite and all distinct since a sum of two positive members is at least $2j$. Multiplying by a fixed positive integer retains all distinctions. Already at base two these exponentially many choices need distinct graphs. At order at most $v$ there are only $\exp(O(v\log(2+v)))$ choices by listing at most four missing neighbors per vertex. ∎

## Theorem 3. Removing the multiplier for composite generators

There is an absolute constant $A$ with the following property. Let $S$ be generated by any subset of $[1,M]$ such that **each** chosen generator has a factorization $g=d_g h_g$ with $d_g\ge A\log(2+M)$ and $h_g\ge3$. Then one can take $W_p=W_p^{\rm lin}=S$ over all primes, with the same composite-base rule as Theorem 1 using $S$ in place of $3kS$. The graph has polynomial order in $M$, missing degree at most four and rate three.

**Proof.** Use an ordinary branch for the sum of the dimension monoids of systems partitioning the identity into $g$ equivalent blocks, one system per generator. Use a forced zero space for the empty sum. This has polynomial size and dimension monoid $S$. Choose $N_0$ polynomially large to cover the distinct-pair bound when the other branch is dormant. For each generator add an optional summand with the small-prime condition $M_0 E=0$ and a central operator satisfying a monic polynomial irreducible of degree $d_g$ at every small prime. Require $h_g$ equivalent blocks on this summand, with the idempotents and equivalence maps commuting with that operator. Thus the prime-field dimensions of this summand at every small prime are exactly the multiples of $g$. These polynomial and integer equations still have polynomial total size even by separate binary expansions, with a bound independent of $A$ since $d_g,h_g\le M$.

For each small prime realize each generator separately over the degree-$d_g$ extension at width $h_g$, using the scalar root on that summand and zero on all other summands. Increasing $A$ once ensures the field size exceeds six times the directed order plus three. The width is at least three. Symmetrization and restriction of scalars give exactly $g$. Different generators need no common extension, since the resulting prime-field codes concatenate on the same graph. The large primes, both converses and the rate follow as in Theorem 1. ∎
