# Binary tests and the degree-one obstruction for hyperfinite unions

Let $X$ be a standard Borel space and $E=\bigcup_{m\ge1} E_m$ an increasing union of hyperfinite Borel equivalence relations. Hyperfinite means an increasing union of Borel equivalence relations with finite classes. The general Union Problem is Problem 2.12 of Gao and Xiao [1].

We prove an exact test by random binary projections, including a threshold for correcting incompatible choices of witnesses. We also compute the degree in which cohomological failure can occur and its minimum size at each prime. The methodological link to synthetic arithmetic comparison [2] is the use of auxiliary coefficients to detect an obstruction, retaining compatibility of the comparison maps. No arithmetic theorem is required.

## Separating cocycles

For any countably infinite abelian group $V$, on each $E_n$ fix a Borel map $c_n(x,y)\in V$, additive along composable pairs, zero only on the diagonal. Here and below the indexing begins at one.

For existence, exhaust the row by increasing finite equivalence relations starting at the diagonal. On each finite class assign distinct elements of $V$. At the next step translate the assignments on the constituent classes to make their finite images disjoint. This is possible because only finitely many translations are forbidden at each insertion. Order the constituent classes by the least elements of their finite sets in a fixed Borel linear order, and choose the first available translation in a fixed enumeration. These operations are Borel by enumeration of finite Borel sections. Differences, taken as the value at $y$ minus the value at $x$, persist at all later steps. Taking the first available difference defines $c_n$.

Extend $c_n$ by zero outside its row. We use the following observation repeatedly. Suppose for infinitely many indices $n$ we have homomorphisms $T_n:V\to W_n$ of countable abelian groups with finite kernels and Borel maps $a_n:X\to W_n$. If on each $xEy$ eventually along these indices

$$
T_n c_n(x,y)=a_n(y)-a_n(x),
$$

then $E$ is hyperfinite. Indeed, on $E_m$ impose all the indicated equations at the chosen indices $n\ge m$. These relations increase and cover $E$. Each is smooth since the first such $a_n$ has finite fibers inside each class, by separation and the finite kernel. Select the least available value in an enumeration and break the finite tie by a Borel linear order. Apply the countable hypersmooth theorem of Dougherty, Jackson and Kechris [3].

## A binary comparison with error tolerance

Take $V=\bigoplus_{i\ge1}\mathbb F_2$ and $K=\mathbb F_2^{\mathbb N}$ with fair product probability. Pair them by the dot product, which uses only finitely many entries at a time.

**Theorem 1.** Hyperfiniteness of $E$ is equivalent to the existence of jointly Borel binary functions $b_n(x,t)$ on $X\times K$ satisfying both tests below.

* For each fixed $xEy$ the probability over $t$ that

$$
b_n(y,t)+b_n(x,t)=\langle t,c_n(x,y)\rangle
$$

  tends to one.
* For each fixed $x$ the lower limit of the probability over independent $s,t$ that

$$
b_n(x,s+t)=b_n(x,s)+b_n(x,t)
$$

  exceeds $3/4$.

There is no common rate requirement across points. The witnesses need not be linear, and the first test only concerns probabilities at individual levels.

**Proof.** If $E$ is exhausted by increasing finite relations $L_n$, choose a Borel representative $u_n(x)$ of each $L_n\cap E_n$ class. Use $b_n(x,t)=\langle t,c_n(u_n(x),x)\rangle$. The second test is exact and the first holds identically for all sufficiently large $n$ on each pair.

Conversely let $f_{n,x}(t)=(-1)^{b_n(x,t)}$ and let $a_v$ denote its Fourier coefficient at $v\in V$ against $\chi_v(t)=(-1)^{\langle t,v\rangle}$. These coefficients are Borel in $x$. At fixed $n,x$, Parseval and the convolution identity give

$$
\sum_v a_v^2=1,\qquad \sum_v a_v^3=2\Pr[\text{second test succeeds}]-1.
$$

Indeed the second expression is the integral of $f(s)f(t)f(s+t)$. The character basis is complete because functions of finitely many bits are dense in $L^2$, and the sum of cubes converges absolutely.

For each $x$ some $\delta_x>0$ gives $\sum_v a_v^3>1/2+\delta_x$ eventually. As this sum is bounded by $\sup_v a_v$, a coefficient exceeds $1/2+\delta_x$. For distinct $v,w$ one has $|a_v|+|a_w|\le1$ by integrating against the signed sum of the two characters, which has absolute value two on half the space and zero elsewhere. Thus the large coefficient is unique and separated from every competitor by at least $2\delta_x$.

Choose its index $q_n(x)$ by looking for a coefficient above $1/2$, using zero if none exists. The first test says that $f_{n,y}$ differs from $\chi_{c_n(x,y)} f_{n,x}$ in $L^1$ by a quantity tending to zero. Every Fourier coefficient changes by at most this quantity. Consequently $q_n(y)=q_n(x)+c_n(x,y)$ eventually on each pair. The observation above with identity maps finishes the proof.

In fact one can replace the second test by a positive lower limit for the gap between the two largest Fourier coefficients, choosing a maximizer whenever it exists. The same argument works. Without a gap the translation of a set of nearly maximizing indices need not determine a single index by this argument.

## The intermediate comparison is precisely Borel amenability

There is a relaxation that isolates the role of the second test. Use the same binary probes, but allow real unit vectors $f_{n,x}\in L^2(K)$ depending Borel measurably on $x$, and ask only that for every $xEy$

$$
\|f_{n,y}-\chi_{c_n(x,y)}f_{n,x}\|_2\longrightarrow0.
$$

**Proposition.** This condition is equivalent to Borel amenability in the following sense. There exist Borel probability assignments $x\mapsto\mu_n^x$ on $[x]_E$ with $\|\mu_n^x-\mu_n^y\|_1\to0$ for each $xEy$. In particular the first test alone in Theorem 1 implies this property. For the relaxed test, a positive lower limit at each point of the gap between the two largest **absolute** Fourier coefficients suffices to upgrade to hyperfiniteness.

**Proof.** Starting with the probabilities, first push each $\mu_n^x$ to $[x]_{E_n}$. Send $z\in[x]_E$ to the first point in a fixed Borel enumeration of $[z]_E$ belonging to $[x]_{E_n}$. For $xE_n y$ this is the same map for both measures, so the distance does not increase. Now send each point $u$ of that row to $c_n(x,u)$, producing a probability $p_{n,x}$ on $V$. On changing origin from $x$ to $y$ the labels translate by $c_n(x,y)$, since the field has characteristic two. Take Fourier coefficients $\sqrt{p_{n,x}(v)}$ to define $f_{n,x}$. These define a Borel unit vector by Parseval, and the required convergence follows from $(\sqrt a-\sqrt b)^2\le |a-b|$.

Conversely take the squared absolute Fourier coefficients as probabilities on $V$. By Cauchy–Schwarz the distance in $\ell^1$ after the indicated translation is at most twice the displayed norm. We must return from $V$ to the original points, since the separating cocycles need not be onto. For an index $v$ take the first $w$ in a fixed enumeration of $V$ such that $v+w=c_n(x,u)$ for some $uE_n x$, and return that unique $u$. The search is Borel by countable enumeration, and terminates since $c_n(x,x)=0$. On replacing $x$ by $y$ and $v$ by $v+c_n(x,y)$, the same $w$ and the same point are obtained. Thus the pushed probabilities are asymptotically invariant. Finally, the stated gap permits extraction of the unique largest absolute coefficient as in Theorem 1. This proves the proposition.

Consequently an affirmative solution can be separated into two tasks, constructing the relaxed comparison and ensuring it can be chosen with spectral separation. The first task already requires a single sequence of probabilities. The rowwise constructions alone supply a doubly indexed array with iterated limits.

### Ties and arbitrarily small maxima

The largest coefficient need not be isolated, or even bounded away from zero. Put $a_n(x,v)=|\widehat f_{n,x}(v)|$ and $M_n(x)=\max_v a_n(x,v)>0$. Assume on each $xEy$ that

$$
\sup_v |a_n(y,v+c_n(x,y))-a_n(x,v)|=o(M_n(x)).
$$

This holds for the relaxed comparison when $\liminf_n M_n(x)>0$. Let $D_x$ be the set of subsequential limits of $a_n(x,v_n)/M_n(x)$ with freely chosen indices $v_n$. If $D_x\ne[0,1]$ at every point, then $E$ is hyperfinite.

Indeed $M_n(y)/M_n(x)\to1$, so the normalized arrays converge to each other uniformly after translation. Thus $D_x=D_y$. These closed sets contain 0 and 1. Choose the first rational closed interval $[l,u]\subset(0,1)$ with $l<u$ disjoint from $D_x$. The choice is Borel, since disjointness is equivalent by compactness to eventual avoidance of some positive neighborhood of the interval by all normalized entries. It is constant on classes. The finite nonempty sets of indices with normalized entries above $(l+u)/2$ therefore correspond exactly under translation on each pair eventually. Return these indices to actual points by the preceding search with $w$. The resulting finite point sets agree eventually on every pair. Choose their least points in a Borel linear order. Equality of these choices at all levels $n\ge m$ gives increasing smooth relations covering $E$, since each chosen point is in its input's class. Apply [3].

For example, binary witnesses depending on at most a pointwise bounded number of bits at each level suffice under the first test alone, even if the positions of the bits vary freely. Their Fourier coefficients are dyadic with bounded denominator at the point, by summation over the relevant bits. Parseval bounds the maximum away from zero and the normalized spectrum is finite across levels at that point. More generally, for binary witnesses the lower limit in the second test can be reduced to any value strictly above $1/2$ if the normalized limit sets are proper, since the sum of cubes still bounds a positive coefficient from below.

### A different correction allowing flat spectra

Suppose $b_n(x,\cdot)$ is a polynomial over $\mathbb F_2$ in finitely many test bits, with no common bound on their number. Write $d_n(x)$ for its degree in multilinear form, taking zero for constants. If, for each $xEy$, the failure probability of the first test is eventually strictly below

$$
2^{-\max(1,d_n(x),d_n(y))},
$$

then $E$ is hyperfinite. In particular, a pointwise bound on degrees suffices under the first test alone. The claim also allows equalities with polynomials only almost everywhere in the test variable.

To prove it, a nonzero multilinear polynomial of degree $d$ is one with probability at least $2^{-d}$. For $d>0$ differentiate by flipping a variable in a monomial of top degree. The derivative has degree $d-1$ and wherever it is one, exactly one of the two original values is one. Induction from constants gives the bound, which is attained by a monomial. Thus the polynomial testing failure vanishes identically eventually on each pair. Taking the linear part of each witness supplies an exact choice of $q_n(x)$ as in Theorem 1. This extraction is Borel, since finite polynomials form a countable list and equality almost everywhere is a Borel test by integration. Unlike a test based only on large atoms, this argument still applies to a sum of an increasing number of products of disjoint pairs of bits. Its signed function on $2k$ such bits has all $2^{2k}$ Fourier coefficients of absolute value $2^{-k}$, by the two-bit computation and multiplication.

## Finite sets of tied frequencies suffice

The relaxed comparison admits a further upgrade. Let $p_{n,x}(v)$ be the squared absolute Fourier coefficients of the relaxed unit vectors, and let $a_{n,x,j}$ be the $j$-th largest mass, padded with zeros. These order statistics are Borel by countability. The following hypothesis suffices for hyperfiniteness:
$$
\text{for every }x\text{ some }j\ge1\text{ satisfies }
\liminf_n(a_{n,x,j}-a_{n,x,j+1})>0 .
$$
In particular it suffices that the ordered masses converge coordinatewise at each point with a nonzero limiting list. No simple top frequency is needed. Indeed a positive first limit forces a strict drop somewhere since every partial sum is at most one.

To prove this, the translated probability vectors on each pair approach each other in sup norm by the proposition. Sorting changes each order statistic by at most that error. Hence the least qualifying $j(x)$ is Borel and constant on $E$-classes. Take the set $S_n(x)$ of top $j(x)$ frequencies when the gap there is positive and use $\{0\}$ otherwise. For each fixed pair, eventually
$$
S_n(y)=S_n(x)+c_n(x,y).
$$
A translation carrying one nonempty finite set to another has only finitely many possible values. More explicitly, impose these identities for all $n\ge m$ on $E_m$. This gives increasing Borel equivalence relations covering $E$ by additivity. Within each class the map to $S_m(x)$ has finite fibers, since the stabilizer of a finite nonempty set under translations is finite and $c_m$ separates points. As in the opening observation these relations are smooth, proving the claim.

Conversely a hyperfinite exhaustion gives the exact linear witnesses in Theorem 1, whose squared Fourier masses are concentrated at one frequency. Thus a hypothetical counterexample admitting the relaxed comparison would force every such comparison to have a point where every fixed ordered gap has lower limit zero. This does not imply that the gaps approach zero simultaneously.

## Where a counterexample would be detected

For an abelian countable coefficient group $V$ use the complex $C^j(E;V)$ of sequences of Borel $V$-valued functions on tuples of $j+1$ points in one class, modulo sequences eventually zero at each fixed tuple. Use the alternating deletion differential. Denote its cohomology by $H^j(E;V)$. The quotient is taken after forming the groups of Borel functions. No measurable choice of representatives of arbitrary orbits of a sequence space is involved.

**Theorem 2.** For this complex $H^j(E;V)=0$ for $j\ge2$. Put $A_m=H^0(E_m;V)$, the sequences of Borel functions on points eventually agreeing on each $E_m$ pair, modulo pointwise eventual zero. Then

$$
H^1(E;V)\simeq \frac{\prod_m A_m}
{\{(a_m-a_{m+1})_m:a_m\in A_m\}},
$$

where $A_{m+1}\subseteq A_m$. For every prime $p$, taking $V=\mathbb F_p[z]$ additively, this group is zero if $E$ is hyperfinite. Otherwise it contains a free copy of the ring

$$
\prod_n\mathbb F_p[z]\big/\bigoplus_n\mathbb F_p[z]
$$

as a module over that ring. In particular its dimension over $\mathbb F_p$ is then the continuum.

**Proof.** First any hyperfinite relation has zero cohomology in positive degrees in this complex. For a cocycle represented by $f_n$ in degree $j>0$, take a finite exhaustion $L_k$ starting with $L_0$ diagonal. At step $n$, on each point choose the largest $k\le n$ such that $df_n$ vanishes on all $(j+2)$-tuples in its $L_k$ class. If none works use $k=0$. These chosen classes partition the space, since eligibility is a class property and the classes are nested across levels. Each fixed finite exhaustion class eventually passes the test by finiteness. Thus each fixed tuple eventually lies in a common chosen class where the identity holds. Prepending the Borel representative of the chosen class of the first point to the arguments of $f_n$ defines a primitive modulo pointwise eventual zero, by the alternating identity.

There is a short exact sequence of complexes

$$
0\longrightarrow C^\bullet(E;V)\longrightarrow
\prod_m C^\bullet(E_m;V)
\xrightarrow{\ \Delta\ }\prod_m C^\bullet(E_m;V)\longrightarrow0
$$

with $\Delta u$ given by $u_m-u_{m+1}|_{E_m}$. Surjectivity follows by recursive extension of cochains by zero outside the smaller tuple domain. For the kernel, choose representatives on each row and use the first row containing each tuple. The adjacent equalities modulo eventual zero give the required equality on each later fixed row by a finite telescoping sum. Injectivity follows by checking each tuple in one row. The long exact sequence now gives the stated calculation because each row has vanishing positive cohomology.

Finally the separating $c_n$ form a cocycle since each triple eventually lies in one row. If a sequence of polynomial multipliers kills its class, at each index with nonzero multiplier the multiplication map has zero kernel. Infinitely many such indices would imply hyperfiniteness by the observation at the start. Hence for a nonhyperfinite union the displayed ring acts freely on this generator. Characteristic functions of the sets of initial segments of distinct infinite binary sequences, coding finite strings by integers, are linearly independent modulo finite support by pairwise finite intersections. This proves the dimension lower bound. There are at most continuum many Borel cochains, giving equality.

The argument identifies the remaining step in the binary formulation. One needs witnesses for the random projections that retain enough additivity in the projection parameter. Solving each projected problem separately would not on its own provide the second probability estimate. No unconditional construction of such witnesses is given here.

## References

1. S. Gao and M. Xiao, [An order analysis of hyperfinite Borel equivalence relations](https://arxiv.org/html/2404.17516v3), Problem 2.12.
2. OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, December 25, 2026, Theorems 1.5 and 1.7 on localization, auxiliary finite coefficients and the reduction maps.
3. R. Dougherty, S. Jackson and A. S. Kechris, *The structure of hyperfinite Borel equivalence relations*, Transactions of the American Mathematical Society 341 (1994), 193–225, Theorem 5.1.
