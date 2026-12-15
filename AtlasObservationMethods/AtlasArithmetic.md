# Algebraic subsets of the supports of perfect sharing distributions

[ProofAtlas, edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), **problem 164**, asks whether every monotone access structure admits perfect sharing of a uniform bit with polynomial maximum share length. It allows arbitrary finite alphabets, nonlinear procedures and unlimited randomness.

We give a necessary condition on **all** perfect schemes, exponential lower bounds for two restricted families, and a matching exponent for a weaker problem. The unrestricted question remains open. These are informal counting arguments. They do not identify an explicit hard family.

## 1. Main result

Let $\mathcal A$ be a nonempty upward-closed family of coalitions of $[n]$, excluding the empty set. A uniform bit $S$ has conditional share distributions $\mu_0,\mu_1$ on tuples $(X_1,\ldots,X_n)$. For $A\in\mathcal A$ the two projected supports on $A$ must be disjoint. For $A\notin\mathcal A$ the projected **distributions** must coincide. Set
$$
 b=\max_i\left\lceil\log_2 |\operatorname{supp} X_i|\right\rceil.
$$

Consider a nonempty subset $C$ of either conditional support. Allow arbitrary injective relabeling separately for each party. We consider two descriptions of $C$.

* A **polynomial image of degree at most $d$** is the image of a map from an entire finite vector space $\mathbb F_q^r$, in which each output block consists of polynomials of total degree at most $d$. The field, number of variables and block widths are unrestricted.
* A **nilpotent orbit of class at most $d$** is the orbit of a tuple under a finite nilpotent group of class at most $d$ acting separately on the party alphabets. Stabilizers need not be normal.

No uniformity of probability on $C$ is required. The relabelings and descriptions can change with $C$.

**Theorem 1.** Put
$$
 M=\binom{n}{\lfloor n/2\rfloor},\qquad
 W=n(3b+\lceil\log_2(d+1)\rceil),\qquad
 D=16W(12W)^d.
$$
For all sufficiently large $n$, with at most $2^{M/2}$ exceptional access structures, the following holds simultaneously for every perfect scheme, both bits $s$, all $1\le d\le n$ and every $C\subseteq\operatorname{supp}\mu_s$ of either kind. If $D\le M/4$, then
$$
 \mu_s(C)<\frac{16n(n+1)(b+1)}{M}. \tag{1}
$$

There are at least $2^M-1$ labelled access structures, by choosing any nonempty subfamily of the middle layer as the minimal authorized sets. Thus the exceptional fraction tends to zero even when sampling only from that construction.

* With polynomial share lengths and fixed $d$, every such image or orbit has conditional probability at most $2^{-n+O(\log n)}$. Covering even half the mass by these sets requires $2^{n-O(\log n)}$ sets. This applies to an unrestricted dealer.
* If **one** conditional support is entirely a polynomial image or a nilpotent orbit, then for fixed $d$ almost every access structure forces
$$
 b\ge 2^{n/(d+1)-O_d(\log n)}. \tag{2}
$$
  This includes a dealer using degree-$d$ polynomials of arbitrarily many independent uniform field elements for one secret, with arbitrary reconstruction. Even degrees or classes $d=o(n/\log n)$ cannot suffice with polynomial $b$.

Indeed $M\ge2^n/(n+1)$. For a set of mass one either $D>M/4$ or the right side of (1) exceeds one. Both alternatives give (2).

## 2. A heavy subset determines the rule with a short list of samples

Suppose $C\subseteq\operatorname{supp}\mu_1$ has probability at least $\alpha>0$. There exist $m=\lceil(n+1)/\alpha\rceil$ tuples $z_1,\ldots,z_m$ from the other support such that
$$
 A\notin\mathcal A\quad\Longleftrightarrow\quad
 \exists j\le m\ \exists y\in C\quad (z_j)_A=y_A. \tag{3}
$$

Draw the tuples independently under $\mu_0$. For an unauthorized $A$, a draw matches the projection of some member of $C$ with probability at least $\alpha$, by equality of the projected laws. The probability of missing at least one such $A$ is at most $2^n e^{-m\alpha}<1$. Authorized sets admit no match. This proves (3). If $C$ is the whole support, a single arbitrary tuple from the other support suffices. The argument is symmetric in the secrets.

If $C$ is specified only up to independent relabeling, number its coordinate projections canonically from its description. Each sampled entry needs just the number of its symbol or a special absent symbol, costing at most $b+1$ bits. Thus a description of $C$ up to relabeling and $mn(b+1)$ further bits determine the access structure. There is no time bound for decoding.

## 3. Compressing the support of a polynomial map

**Lemma.** The image of a degree-at-most-$d$ polynomial map $P$ from $\mathbb F_q^r$ into $\mathbb F_q^K$ is the image of a map of at most the same degree using at most $(d+1)K+1$ field variables. One may use an affine substitution. The probabilities of the outputs may change.

*Proof.* A nonempty fibre at $y$ has indicator
$$
 \prod_{i=1}^K\left(1-(P_i-y_i)^{q-1}\right).
$$
Reduce modulo $x_j^q-x_j$ in every variable. The resulting polynomial is nonzero, has individual degrees below $q$ and total degree at most $(q-1)dK$. If its lexicographic leading monomial has exponents $a_j$, it is nonzero at at least $\prod_j(q-a_j)$ inputs. Induct on the number of variables, first applying induction to the leading coefficient in the first variable and then using the univariate root bound. Concavity of $\log(q-u)$ on $[0,q-1]$ gives $q-a_j\ge q^{1-a_j/(q-1)}$. Thus every nonempty fibre has density at least $q^{-dK}$.

Put $h=(d+1)K+1$ and choose a uniformly random matrix and translation for an affine map from $\mathbb F_q^h$ to $\mathbb F_q^r$. Images of distinct inputs are pairwise independent uniform vectors, by subtracting the two evaluations and using the independent translation. For each nonempty fibre the number of hits has mean at least $q^{h-dK}$ and variance at most its mean. The probability of missing it is at most $q^{dK-h}$. A union bound over at most $q^K$ fibres gives failure probability at most $1/q$. Composition gives the claimed map.

**Encoding using actual share sizes.** If the image is a singleton, no description beyond this fact is needed. Otherwise some coordinate is a nonconstant function. Restrict it to a line joining two inputs with different outputs. Each output on this line occurs at most $d$ times, so $q\le d2^b$.

Write $\lambda=\log_2 q$. Map each output block linearly to $k=\lceil 2b/\lambda\rceil$ field coordinates. Such a map exists injective on the attained symbols in that block, since the expected number of colliding unordered pairs for a uniform random matrix is at most $\binom{2^b}{2}q^{-k}<1$. This preserves $C$ up to relabeling. For $K=nk$ we have $K\lambda\le W$.

The lemma leaves at most $h$ inputs. There are at most
$$
 \binom{h+d}{d}\le(e(h+d)/d)^d\le(12K)^d
$$
monomials per output. Store $q$ and then the coefficients in a canonical field of that size, padding inputs to $h$. Finite fields of the same order are isomorphic, and exhaustive search suffices to choose canonical tables. The list costs at most $2K\lambda(12K)^d$ bits by using $\lceil\lambda\rceil$ bits per coefficient. Including the field size and a singleton flag takes fewer than $D-2$ bits for fixed $n,b,d$.

This compresses the support data required by (3). It does not give a new dealer with the original probability law.

## 4. Compressing a nilpotent orbit

Suppose $C=Gx$ and $H$ stabilizes the tuple $x$. Then $[G:H]\le 2^{nb}$. We first replace $G$ by a subgroup generated by at most $r=nb$ elements which still has orbit $C$.

In a nilpotent group every proper subgroup $J$ is strictly contained in its normalizer. Indeed take the first term of the upper central series not contained in $J$. Its commutators with $J$ lie in the preceding term inside $J$, so it normalizes $J$. Start at $H$ and repeatedly adjoin one such normalizing element outside the current subgroup. Each step at least doubles its order. The adjoined elements generate a subgroup $L$ with $G=LH$, since at each step the new generator's powers times the old subgroup exhaust the enlarged group. Hence $Lx=C$.

Use the free nilpotent group $N$ of class at most $d$ on $r$ generators, padding the generators of $L$ by identities. Concretely this is the free group modulo the $(d+1)$st lower central subgroup. The orbit is specified up to coordinate labels by the inverse images $J_i$ in $N$ of the coordinate stabilizers in $L$. Indeed the model is
$$
 \{(gJ_1,\ldots,gJ_n):g\in N\},\qquad [N:J_i]\le 2^b.
$$

The group $N$ has a subnormal series with cyclic factors of length at most $\ell=\sum_{j=1}^d r^j$. In fact the $j$th lower central quotient is generated by iterated commutators of length $j$ in the generators. To see the induction, in the quotient modulo the next term the commutators of the preceding term with the group are central, so both arguments expand multiplicatively there. Altering the first argument by an element one term deeper has no effect. Refine each resulting abelian factor one generator at a time.

There are at most $2^{2b\ell}$ subgroups of index at most $2^b$ in this fixed group. To see this, move up the series. At a step $V\triangleleft U$ with cyclic quotient, suppose $J\cap V$ is known. The image of $J\cap U$ has index at most $2^b$ in $U/V$, so has at most $2^b$ possibilities since a cyclic group has at most one subgroup per index. Choose a canonical generator of the image. A lift in $J\cap U$ needs to be specified only modulo right multiplication by $J\cap V$, giving at most $[V:J\cap V]\le2^b$ possibilities. The lift and $J\cap V$ generate $J\cap U$. This proves the count, including infinite cyclic factors.

For $n\ge2$ the logarithm of the number of possible lists is at most $2bn\ell\le4(nb)^{d+1}<D-2$. This estimate does not involve the order of the original group.

**Field observations.** The degree-two case of *A fixed integer tensor can realize every decreasing information profile* suggests the following specialization. Let $L$ be a finite Galois extension of the rationals containing a quadratic field $B$. Draw a uniform automorphism, use its restriction to $B$ as the bit, and its restrictions to subfields $E_i$ as shares. A coalition's transcript is a coset of the subgroup fixing the compositum of its fields. If that subgroup fixes $B$ the bit is determined, and otherwise its two values are equiprobable on the coset. Thus this is a perfect scheme whenever the full set recovers the bit. One conditional support is the orbit under $\operatorname{Gal}(L/B)$ acting by postcomposition on embeddings. If its image in the joint permutation group is nilpotent of class at most $d$, (2) applies with $b=\max_i\lceil\log_2[E_i : \mathbb Q]\rceil$. In particular, restricting that class forces doubly exponential field degrees for some access rules at every fixed $d$.

## 5. Counting the exceptional rules

Fix $b,d$ with $D\le M/4$. The two counts above give at most $2^D$ possible sets $C$ up to relabeling. Apply (3) at the threshold $\alpha=16n(n+1)(b+1)/M$, skipping the vacuous case $\alpha>1$. The samples cost at most
$$
 mn(b+1)\le M/16+n(b+1)\le M/8.
$$
The last inequality follows from $D\le M/4$. Thus at most $2^{3M/8}$ rules violate (1) for these parameters. Since $b\le 2^n$ under this condition and $d\le n$, summing over all choices gives at most $2^{M/2}$ for sufficiently large $n$. The proof uses neither arithmetic assumptions nor any guarantee about running time.

## 6. Sharpness when overlap replaces privacy

Require two polynomial images, one per secret, with a common field and common coordinate alphabets. For authorized sets demand disjoint projections, and for unauthorized sets demand only that the projections intersect. This is the finite observation condition for a bit to be recoverable exactly on the authorized coalitions. It is weaker than perfect secrecy.

**Theorem 2.** At every fixed $d\ge2$, the worst-case maximum share length for this relaxed degree-$d$ model is $2^{n/(d+1)+O_d(\log n)}$ bits.

*Lower bound.* Compress the two images by Section 3, choosing the same linear maps for both outputs in each block, injective on the union of the attained symbols. The union has size at most $2^b$. If both images are singletons it suffices to record which coordinates agree. Otherwise one nonconstant coordinate bounds $q$ as before. The two coefficient lists determine the whole rule by intersection, so the number of possible rules for fixed $n,b,d$ is at most $2^{2D}$ for sufficiently large $n$. Comparing with $2^M-1$ gives the lower bound.

*Upper bound.* Work over $\mathbb F_2$. Split the parties into $d+1$ blocks with at most $w=\lceil n/(d+1)\rceil$ members each. Pad each block with dummy entries to size $w$. Index subsets of each padded block by $t=2^w$ indices. Let $T(j_1,\ldots,j_{d+1})$ be 1 if their union, ignoring dummy entries, is unauthorized, and 0 otherwise.

One secret gives all zeros. For the other, take unrestricted variables for $d+1$ vectors $z_g$ of length $t$ and a further vector $y$ of length $t$. Every party receives the same list of residuals of the following equations, meaning left side minus right side.

1. In each vector $z_g$ require exactly one 1. Use $\sum_j z_{g,j}=1$ and $z_{g,j}\sum_{i<j}z_{g,i}=0$ for each $j$. A second 1 would violate its own equation.
2. For every $j$ require
$$
 y_j=\sum_{j_1,\ldots,j_d} T(j_1,\ldots,j_d,j)\prod_{g=1}^d z_{g,j_g}.
$$
3. Require $\sum_j y_j z_{d+1,j}=1$.

Each party receives one additional bit, 1 minus the sum of the $z_g$ entries indexing subsets containing that party in its own block. The output degree is at most $d$ and each party receives $O_d(t)$ bits. The coefficient table may be large. There is no computational restriction on the dealer.

For a nonempty coalition to see all zeros, all common residuals must vanish. The selected subsets then encode an unauthorized union, and the individual bits vanish precisely on that union. Such a union can contain the coalition exactly when the coalition is unauthorized. Conversely every unauthorized coalition can select itself, with $y$ set by the table. The empty coalition always sees identical empty tuples. This proves the theorem. The residuals frequently signal the second secret even to an unauthorized party, so this construction supplies no perfect upper bound.

As a finite check, the subset selection and final table contraction were tested for all 166 labelled nonempty proper downward-closed families containing the empty set on four parties, at both $d=2$ and $d=3$. The test also checked the quadratic one-entry equations on every candidate block vector. The general proof does not depend on the test.

## Context

The earlier *Spherical curvature, limit shapes and algebraic witnesses* table for rank 164 records the rational feasibility test for fixed supports. Equation (3) uses the probabilities in the opposite direction, obtaining a short description of the rule from just part of one support.

[Beimel's survey](https://eprint.iacr.org/2025/518) gives the general problem. [Paskin-Cherniavsky and Radune, *On Polynomial Secret Sharing Schemes*](https://doi.org/10.4230/LIPIcs.ITC.2020.12), study the randomness needed for polynomial sharing. The support lemma above bypasses exact distributional randomness reduction for the purpose of counting access structures. [Beimel, Othman and Peter, *Quadratic Secret Sharing and Conditional Disclosure of Secrets*](https://doi.org/10.1109/TIT.2023.3296588), distinguish polynomial sharing from polynomial reconstruction. Our restriction in the polynomial case is solely on the support of the dealer's outputs. The orbit calculation uses the coset viewpoint of [*On Group-Characterizability of Homomorphic Secret Sharing Schemes*](https://eprint.iacr.org/2019/576). No claim of priority is made.
