# Exact joint similarity and arbitrary monotone observation rules

Use the [construction and normal model](Powers.md) of Theorem 1. An observer sees several labelled powers of $`N`$ in one unknown basis. For a finite set $`S`$ of positive exponents draw edges between integers in $`[0,L]`$ whose difference in absolute value belongs to $`S`$. Call length $`L`$ visible when $`0`$ and $`L`$ are connected.

**Theorem 2.** Over any field the simultaneous similarity class of the observed tuple is determined exactly by the list of ranks at visible lengths. When each visible length is a sum of observed exponents, over an algebraically closed field inclusion in the closure of another such orbit is exactly componentwise decrease of those ranks. Over any ring an invisible summand is simultaneously similar to its zero model by a polynomial change of basis.

### Erasure and detection

For erasure, apply the shear $`(u,c,v)\mapsto(u,c,v-Mu)`$ at all interior levels in the component of zero. It removes the initial perturbation, respects interior identities and leaves the final projection unchanged because every edge ending at $`L`$ starts outside that component.

For detection take a simple path $`0=h_0,\ldots,h_q=L`$. Let $`P_s`$ denote the observed operator. Form a linear map on $`q`$ copies of the whole ambient module with variables $`z_0,\ldots,z_{q-1}`$, putting $`z_q=0`$. Row $`i`$, for $`1\le i\le q`$, is
```math
 \begin{cases}
 P_s z_{i-1}-z_i & h_i-h_{i-1}=s>0,\\
 z_{i-1}-P_s z_i & h_{i-1}-h_i=s>0 .
 \end{cases}
```
Its rank is invariant under joint similarity. It splits by summand and integer offset $`t`$, with variable $`j`$ at level $`t+h_j`$ and row $`i`$ at level $`t+\max(h_{i-1},h_i)`$. Absent levels contribute zero modules.

In the length $`L`$ summand at offset zero the first and last steps are forward. Interior comparisons identify consecutive interior variables. Unit elimination leaves the full composite $`M`$ and fixed identity pivots. This includes the one-step case. Every other offset in this summand, and every offset in a longer summand, meets at most one endpoint. The corresponding matrices reduce to fixed identity and zero blocks. Indeed one can erase the initial perturbation wherever the final level is absent. In coordinates the remaining equations compare two scalar variables up to sign, pin one variable, or vanish. Unit elimination along the path gives the assertion, including rows for which one level is absent. Thus for a single visible summand this detector recovers all shifted minor ideals over rings.

Over a field, matrices of equal rank differ by invertible source and target transformations. Applying these on the end spaces and on their copies throughout the interior conjugates the normal models. This gives sufficiency. For necessity, use the detector in order of increasing visible length. The contributions from shorter summands agree by induction or erasure, and all longer ones are constant. Hence the current ranks agree.

### Orbit order

A rank decrease can be realized independently in each visible summand by diagonal degeneration of the end matrix in the normal model. Erase invisible summands first. This proves sufficiency even if the intermediate matrices are outside the parameter family. For the converse assume the stated sum condition. If a length is a sum of observed exponents, multiplication gives $`N^L`$ directly, so its rank is upper semicontinuous and detects just that end matrix by Theorem 1. This proves the full orbit-order assertion whenever every visible length is such a sum, including all observation rules constructed below.

### Prescribing access

**Theorem 3.** Let $`f_i`$ be any finite list of increasing Boolean functions of subsets of a finite population, each zero on the empty set. One distinct power per person, fixed by the population alone, suffices to make the visible indices for every coalition $`C`$ exactly those with $`f_i(C)=1`$. The same assignments work over every field. The closure order is the product rank order on precisely those indices. No bound polynomial in the size of the rules is asserted.

Reserve a distinct prime $`p_F`$ for each subset $`F`$ of the population. Give person $`u`$ the single exponent
```math
 d_u=\prod_{F\ni u} p_F .
```
These exponents are distinct by the singleton primes. For rule $`i`$ choose $`L_i`$ divisible by every reserved prime except those indexed by maximal losing sets of that rule, and coprime to those exceptions. There are arbitrarily large choices by multiplying the required product by fresh primes.

If $`C`$ loses, some $`F`$ contains it and its jumps are all multiples of $`p_F`$, which cannot connect the endpoints. If $`C`$ wins, the gcd of its jumps is the product of the primes indexed by supersets of $`C`$, none of which are losing. Hence it divides $`L_i`$. All sufficiently large multiples of that gcd are sums of the jumps. After dividing by the gcd, residues of nonnegative sums modulo the first generator form a subgroup of a finite cyclic group and generate the whole group. Choose one representative sum per residue and add copies of the first generator. There are only finitely many coalitions, so the lengths may be chosen sufficiently large for all, distinct and above the construction bounds. This proves the claim.

A single exponent $`d`$ sees exactly lengths divisible by $`d`$. Thus at large lengths prime to six, powers two and three separately give constant classes, and together recover the entire input rank. More generally even the full collection of losing coalitions may be prescribed for each of arbitrarily many independent tests.

### Integral consequence

Fix any finite list of computably enumerable subsets $`E_i`$ of the naturals. There is one integral affine family $`N(t,x)`$ and one fixed integral reference matrix $`Z`$ such that
```math
 \exists x\in\mathbb Z^a\quad
 (N(t,x)^s)_{s\in S_C}\ \text{is simultaneously integrally similar to}\ (Z^s)_{s\in S_C}
 \quad\Longleftrightarrow\quad
 t\in\bigcap_{i:f_i(C)=1} E_i .
```
Here $`S_C`$ is the union of the assigned exponents and the empty intersection is universal.

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) with independent witness tuples and replace natural witnesses by sums of four integral squares. Take the resulting scalar polynomials for $`M_i`$ and the direct sum of zero models for $`Z`$. Necessity follows over the rationals. For sufficiency the visible scalars vanish and all the changes in normalization and erasure are unimodular over the integers. This gives fixed instances of the observation format realizing arbitrary enumerable degrees, including undecidability, with any prescribed monotone authorization rule.

**Exact range of integral solvability profiles.** For fixed population the families of sets obtained this way are exactly all families $`A_C`$ of computably enumerable sets with $`A_\varnothing=\mathbb N`$ and $`A_D\subseteq A_C`$ for $`C\subseteq D`$. Necessity follows by enumerating integral witnesses and unimodular conjugators and by forgetting observations. For sufficiency take one rule for each nonempty $`D`$, giving access exactly when $`D\subseteq C`$, and use $`E_D=A_D`$. The intersection for $`C`$ then equals $`A_C`$ since it includes the factor $`A_C`$ and every other factor contains that set. In particular a different enumerable decision problem may be prescribed independently at each member of any antichain, with unrestricted sets below and intersections above.
