# The arithmetic complexity of invariant charge spectra

Assume ZF and the existence of a finitely additive probability on all subsets of the naturals vanishing on finite sets. Write $S(A)$ for the possible values of $\mu(A)$ as $\mu$ varies over **shift-invariant** finitely additive probabilities on all subsets of $\mathbb N$, starting at zero. Invariance means $\mu(A)=\mu(\{n:n+1\in A\})$. Such probabilities automatically vanish on finite sets.

Fix **any** nonzero bilinear map $B \colon \mathbb Z^a\times\mathbb Z^b\to\mathbb Z^c$. There is a single finite system

$$
\sum_{i,j} a_{rij} B(u_i,v_j)=b_r+e c_r+n d_r
$$

with fixed integer coefficients and fixed vector constants. Let $A_e$ consist of those $n$ for which the system has an integral solution. For every fixed rational $0<q<1$ the following index sets are complete under computable many-one reductions.

| Question about $S(A_e)$ | Complexity |
|---|---|
| Does some charge give at least $q$? | $\Pi^0_2$ |
| Does some charge give strictly more than $q$? | $\Sigma^0_3$ |
| Does every charge give strictly more than $q$? | $\Sigma^0_3$ |
| Does every charge give at least $q$? | $\Pi^0_4$ |
| Does some charge give exactly $q$? | $\Pi^0_3$ |

The weak inequalities also hold at $q=1$ and the strict ones at $q=0$. Exact attainment at zero is $\Pi^0_3$-complete and at one is $\Pi^0_2$-complete. The same $\Pi^0_3$ classification holds for simultaneous attainment of a specified constant interior rational value on countably many uniformly indexed sets by **one** charge, using a universal enumeration of arrays. These are written proofs.

## Choice-free interval tests

For $A$ write $l_L,u_L$ for the minimum and maximum densities on length-$L$ intervals. Then

$$
S(A)=[l,u],\qquad l=\sup_L l_L=\lim_L l_L,\qquad u=\inf_L u_L=\lim_L u_L .
$$

Indeed partition an interval of length $M$ into length-$L$ pieces and a remainder. Its density lies between $l_L-L/M$ and $u_L+L/M$. This proves convergence. For an invariant probability the integral over starting points of the length-$L$ density is its mass on $A$, so every mass obeys all the bounds.

For each $L>0$ take the uniform probability $P_L$ on the first minimizing interval. Put $\mu(E)=\int P_L(E)\,d\lambda(L)$ for every set $E$, where $\lambda$ is the given diffuse charge and $P_0$ is arbitrary. Integrate bounded sequences by uniform dyadic rounding and finite sums. The simple-function integral is linear, positive and bounded by the sup norm, so the limit exists by uniform approximation and retains these properties. It agrees with ordinary limits since finite sets have zero mass. Thus $\mu$ is a probability attaining $l$, and shifting the intervals by one changes each average by at most $1/L$, proving invariance. Maximizing gives $u$ and mixtures fill the interval.

For an array $(A_j)$ a vector $p$ is attainable exactly when for each positive $k$ the first $k$ coordinates of $p$ are within $1/k$ in sup norm of a finite rational convex combination of the corresponding density vectors on length-$k$ intervals, with strict inequality. Indeed, an invariant probability integrates those finite-range vectors to the target coordinates. Approximate the finitely many weights by rational probabilities. Conversely take the least natural number coding a successful combination for each $k$ and use the matching mixture of interval probabilities as $P_k$ in the preceding construction. Each coordinate converges, and the shift error remains at most $1/k$. Neither step uses countable choice.

## Index sets

First take $A_e=W_e$, a standard enumeration of computably enumerable sets with increasing finite approximations $W_{e,s}$. On a fixed interval a strict lower bound on density has an existential stage test.

* $u\ge q$ iff for every $L$ some interval of length $L$ reaches density at least $q$ at some stage. This is $\Pi^0_2$. The test for $u>q$ allows an initial existential rational threshold above $q$.
* $l>q$ iff some length has all its intervals eventually exceeding $q$. Each length admits only finitely many densities. This is $\Sigma^0_3$. Testing $l\ge q$ requires $l>q-1/k$ for every positive $k$, giving $\Pi^0_4$.
* Exact attainment requires $u\ge q$ and $\neg(l>q)$, giving $\Pi^0_3$. For arrays the successful combination above can be certified by giving the exact finite membership pattern on the intervals, the stages witnessing positive entries and a universal stage test for all negative ones. This gives $\forall k\exists\text{ certificate }\forall s$, also for uniformly computable rational targets.

Here are the matching reductions. All predicates $R$ below are decidable with a suppressed input parameter, and each construction enumerates its set uniformly. We use the fact that $u=1$ iff there are arbitrarily long full intervals, and $l=0$ iff there are arbitrarily long empty ones.

1. For $\forall i\exists s\ R(i,s)$, enumerate the initial segment of length $N$ once witnesses have appeared for all $i<N$. The union is everything or finite. This proves hardness for $u=1$.

2. For $\exists k\forall i\exists s\ R(k,i,s)$, allocate disjoint blocks of length $N$ for all pairs $(k,N)$, $N\ge1$, in computable order with the gap after block number $t$ of length $t+1$. Enumerate every $(k+1)$st point of that block, starting at its left endpoint, once witnesses for all $i<N$ appear. A good $k$ gives $u\ge1/(k+1)$. Otherwise, for each $K$ the contributing blocks with $k<K$ have bounded length $C_K$. In any interval of length $L$, blocks with $k\ge K$ contribute at most $L/(K+1)$ plus one per intersected block. The number of intersected blocks is uniformly $o(L)$ since beyond the first $D$ blocks the gaps are at least $D$, giving at most $D+2+L/D$ blocks in total. Thus $u\le1/(K+1)$ for every $K$. This proves hardness for $u>0$.

3. For $\forall i\exists j\forall s\ R(i,j,s)$ allocate separated blocks indexed by $(N,j_0,\ldots,j_{N-1})$ of length $N\ge1$. Enumerate all gaps and fill a block on finding any $i<N,s$ with $\neg R(i,j_i,s)$. If true there are arbitrarily long empty blocks. If false all surviving empty blocks have bounded length, since a failed requirement rules out all longer bundles. Hence $l=0$ is $\Pi^0_3$-hard and $l>0$ is $\Sigma^0_3$-hard.

4. For $\forall k\exists i\forall j\exists s\ R(k,i,j,s)$ allocate the same kind of separated blocks, indexed by $(k,N,j_0,\ldots,j_{N-1})$, of length $N\ge1$. Enumerate everything except every $(k+1)$st point in the block, starting at its left endpoint. Fill these holes if some $i<N$ and $s$ satisfy $R(k,i,j_i,s)$. A failed $k$ leaves blocks with hole density at least $1/(k+1)$ at every length, by choosing finitely many counterexamples. If all requirements hold then for fixed $k$ any block with holes has length at most the least successful $i$. The estimate in step 2 applied to holes gives them upper Banach density zero. This proves hardness for $l=1$.

For $q=a/b$ with $0<a<b$, replace each input bit $x$ by a block of $b$ bits containing $a$ fixed ones and one further bit $x$, the rest zero. This transforms both endpoints by $t\mapsto(a+t)/b$. Using $a-1$ fixed ones instead gives $t\mapsto(a-1+t)/b$. Boundary fragments cost at most $2b$ points per interval and aligned intervals give the reverse bounds. The first transformation transfers comparisons and equality at zero to $q$, the second transfers comparisons at one. Repeating one set on all coordinates proves array hardness.

## Why even a fixed bilinear system suffices

We give the parameter-preserving version of the adjoint-ring construction for [Manin's Conjecture 7.2](https://arxiv.org/abs/2007.10632). Mere undecidability of a ring's existential theory would not suffice for this step.

Quotient the two input lattices by their radicals. These are saturated kernels of maps to free abelian groups. The induced pairing $\beta:U\times V\to W$ has zero radicals, and systems lift and descend by taking representatives. Fix bases $e_i,f_j$ and introduce unknown frame columns $Ae_i,Df_j$ with
$\beta(Ae_i,Df_j)=\beta(e_i,f_j)$.
Both maps are invertible over the rationals by zero radicals. In fact they are unimodular. The injection $u\mapsto\beta(u,-)$ has a rational linear left inverse with fixed denominator $M$. Since $\beta(A^{-t}u,-)=\beta(u,D^t(-))$ for $t\ge1$, all matrices $MA^{-t}$ are integral. Their determinants force $|\det A|=1$. Interchanging sides gives the other assertion. Applying the inverse frame to every variable preserves all outputs, so in checking solvability we can use the standard frame.

Let $H$ be the ring of integral pairs $(L,R)$ with $\beta(Lu,v)=\beta(u,Rv)$, with multiplication $(L,R)(L',R')=(LL',R'R)$. Both projections are injective. Its center $C$ is a commutative ring free of finite positive rank over $\mathbb Z$. Represent an unknown $X$ by columns $x_i=L_Xe_i,y_j=R_Xf_j$. Impose the adjoint identities on basis pairs. For every element $E$ of a fixed additive basis of $H$, impose
$\beta(x_i,R_E f_j)=\beta(L_E e_i,y_j)$.
Moving the right operator to the left gives exactly commutation by zero radicals. Addition is enforced by pairing left column sums against each $f_j$. Multiplication $Z=XY$ is enforced by $\beta(x_i^Y,y_j^X)=\beta(x_i^Z,f_j)$. Constants are fixed by pairing their left columns against the right frame. All fixed input vectors in these rules stand for fixed linear combinations of unknown frame columns, and bilinearity expands every equation into the required form. In particular the scalar parameters $e1_C,n1_C$ can be fixed by right sides $e\beta(e_i,f_j),n\beta(e_i,f_j)$.

Choose a proper ideal of largest dimension in the nonzero finite-dimensional algebra $C\otimes\mathbb Q$. The quotient is a number field $K$, and the image $T$ of $C$ is an order since its elements are integral and it spans $K$. Equations in $T$ lift to equations in $C$ by expressing a zero residual as a sum of fixed kernel ideal generators times unknowns. Such generators exist because the kernel is a subgroup of a finite-rank lattice. To express equations in $\mathcal O_K$ over $T$, write each unknown as $\sum h_i z_i$ for an integral basis $h_i$ of $\mathcal O_K$ and $z_i\in T$. These expressions range over exactly $\mathcal O_K$. Expand and multiply by a fixed nonzero integer clearing all coefficients into $T$. The scalar parameters retain their ordinary integer values at every step.

By [Koymans and Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768), the integers are Diophantine in $\mathcal O_K$. Restrict integer variables accordingly and express nonnegative integers by four squares. The Davis–Putnam–Robinson–Matiyasevich theorem applied to the universal enumeration relation $n\in W_e$ now gives the fixed system claimed above. For arrays use a universal relation with one additional coordinate parameter, fixed in the same way. All reductions vary only the enumeration index. This is an existence result for each fixed pairing and requires no uniform procedure to find number-field definitions.

For clarity on foundations, the external arithmetic theorems needed here can be used in ZF by applying their ZFC proofs inside the constructible universe. Number fields, the finite systems and algorithms in question have finite integer codes. For each such presentation the assertion that a proposed system defines the intended relation quantifies only over natural numbers, and is therefore absolute. The argument about charges is in the ambient universe.
