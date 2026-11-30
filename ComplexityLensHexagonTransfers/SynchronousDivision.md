# Synchronous division by primitive tree words

This develops the tree-word decomposition in §8 of Nuutti Kuosa's [Division by Two Cycles in Binary and Explicit Representations](https://hexagonmath.org/2611.01091v1). Kuosa uses the repetition identity to carry two-cycle division results to explicit targets with transient states. The change of variables below exposes an effective divisor for each word. It works for any number of divisor cycle lengths and gives separate polynomial-time regimes for feasibility, exact counts and indexed access to the quotient classes. A quotient class here is the isomorphism class of a finite self-map \(X\) satisfying \(A\times X\cong B\); the product advances both coordinates together.

## The effective divisor

A connected finite self-map component has one directed cycle. Delete the cycle edges and describe each attached rooted tree, including its root, by a canonical unordered rooted-tree string. The tree strings in successor order form a cyclic word. Its primitive root \(W\), taken up to cyclic rotation, and its repeat count \(m\geq1\) determine the component. Let \(r=|W|\), and encode a multiset of components of primitive word \(W\) by the cycle sum \(\sum_m b_{W,m} C_m\). The cycle length in the original functional graph is \(r m\), whereas its length in the cycle sum is \(m\). Explicit successor tables can be converted by sorting child codes from the leaves up and comparing the finitely many rotations and period lengths. A compressed target can instead give each primitive word explicitly by its tree codes and the positive pairs \((m,b_{W,m})\) in binary. These encodings can be canonically sorted, validated and combined in polynomial time in their respective written sizes.

Let \(A=\sum_a\alpha_a C_a\) be a nonempty permutation divisor, and let \(I_r A\) mean the \(r\)-th iterate of its permutation. Thus
\[
 I_r A=\sum_a \alpha_a\,\gcd(a,r)\, C_{a/\gcd(a,r)}.
\]
For each target word \(W\), let \(B_W=\sum_m b_{W,m}C_m\). Then there is a canonical bijection
\[
 \{[X]: A\times X\cong B\}
 \ \longleftrightarrow\
 \prod_{W\text{ in }B}\{[Z_W] : (I_{|W|}A)\times Z_W\cong B_W\}.
\tag{1}
\]
Both directions use sparse lists, even when the repeat counts are large.

For a component of \(X\) with cycle length \(r m\), its product with \(C_a\) has \(\gcd(a,r m)\) cycles of length \(\operatorname{lcm}(a,r m)\). Since a state of \(C_a\) has a unique predecessor, each backward tree at a product cycle vertex is a copy of the original tree at its second coordinate. Thus the primitive word is unchanged. Put \(e=\gcd(a,r)\). The elementary identities
\[
 \gcd(a,r m)=e\gcd(a/e,m),\qquad
 \operatorname{lcm}(a,r m)/r=\operatorname{lcm}(a/e,m)
\]
follow by separating prime exponents, or by observing that \(a/e\) is coprime to \(r/e\). These are exactly the product rule with \(eC_{a/e}\) on the repeat counts. Since \(A\) is nonempty, every primitive word of a quotient must occur in \(B\). Components from different words never mix, so collecting \(Z_W\) gives the forward map, and decorating a cycle of length \(m\) in \(Z_W\) by \(W^m\) gives its inverse. This proves (1) and hence exact multiplication of the sector counts. For explicit tables the product has \(|B|\) states for any reconstructed quotient. If a labeled isomorphism is wanted, match the canonical component types, align a cyclic rotation of the tree words and match equal child codes recursively. This constructs one map in polynomial time in the explicit sizes.

The effective divisor has a fixed point precisely when some original divisor length divides \(r\). On that sector, the product map on quotient classes is injective. To check this directly, the number of fixed points of the \(k\)-th iterate of a permutation \(Z=\sum_m z_m C_m\) is \(F_k(Z)=\sum_{m\mid k}m z_m\). The \(F_k\) are multiplicative under synchronous products, and separate cycle lists by induction on \(k\). A fixed point in \(I_r A\) makes \(F_k(I_r A)>0\) for every \(k\). Conversely, if there is no fixed point, put \(M\) equal to the product of the distinct primes dividing the lengths of \(I_r A\). The signed cycle sum \(D=\sum_{d\mid M}\mu(d)(M/d) C_d\) is nonzero and has \(F_k(D)=M\) for \(\gcd(k,M)=1\), and zero otherwise. Whenever \(F_k(I_r A)>0\), \(k\) has a prime factor in \(M\). Hence every mark of \((I_r A)D\) is zero. The positive and negative parts of \(D\) supply distinct effective quotient classes with identical products; decorating by \(W\) gives distinct original quotient classes. Thus a fixed word sector is universally cancellative if and only if a length of \(A\) divides \(|W|\). This is the sector version of the fixed-point cancellation theorem of [Naquin and Gadouleau](https://doi.org/10.1016/j.tcs.2024.114509).

## Descent through the gcd and every lift

Write \(P\) for any nonempty cycle-sum divisor, let \(g\) be the gcd of its lengths, and let \(P_0\) be obtained by dividing each length by \(g\), keeping multiplicities. Let \(S_g\) multiply lengths by \(g\), keeping multiplicities. Then on cycle lists
\[
 PZ=S_g(P_0 I_gZ).
\tag{2}
\]
For a length \(g a\) of \(P\) and a quotient length \(t\), write \(d=\gcd(g,t)\). The \(g\)-th iterate turns \(C_t\) into \(d C_{t/d}\). Since \(\gcd(g/d,t/d)=1\), the product rule gives \(\gcd(g a,t)=d\gcd(a,t/d)\) and \(\operatorname{lcm}(g a,t)=g\operatorname{lcm}(a,t/d)\). Both are exactly the coefficients and lengths in (2).

Suppose \(P\) contains a cycle of length \(g\). To divide a target \(T\) by \(P\), reject if any target length is not divisible by \(g\). Divide its lengths by \(g\) to obtain \(T_0\), and recover the unique candidate \(Y\) for \(P_0Y=T_0\). Since \(P_0\) has a fixed point, every length of \(Y\) occurs in \(T_0\). Process the observed target lengths \(m\) in increasing order, subtracting the known contributions from smaller quotient lengths. The weight of a new cycle of length \(m\) in the target equation at length \(m\) is
\[
 c_m=\sum_{a\mid m}\alpha'_a a>0
\]
for \(P_0=\sum_a\alpha'_a C_a\). All later quotient lengths are too large to contribute there. Reject a negative or nonintegral residual multiplicity, and after the scan compare the entire sparse product with \(T_0\), including any length absent from that target. This takes polynomial bit time for binary cycle lists: the scan has at most the number of target entries, and the product has at most the product of the two list sizes before equal lengths are merged. On a viable scan each recovered multiplicity is bounded by the corresponding target multiplicity. This is a binary implementation of the known pseudo-cancelable regime. [Porreca and Rolland, Algorithm 5](https://aeporreca.org/papers/solving-pseudo-injective-polynomial-equations-over-finite-dynamical-systems.pdf)

It remains to find every \(Z\) with \(I_g Z=Y=\sum_m y_m C_m\). Define \(g_m^\parallel\) to be the product of the full prime powers of \(g\) at primes dividing \(m\), and put \(g_m^\perp=g/g_m^\parallel\). A cycle of length \(m d\) contributes \(d\) cycles of length \(m\) under \(I_g\) exactly when
\[
 d=g_m^\parallel e,\qquad e\mid g_m^\perp.
\]
Indeed \(\gcd(g,md)=d\) requires \(d\mid g\), and is then equivalent to \(\gcd(g/d,m)=1\). Consequently \(g_m^\parallel\mid y_m\) for every \(m\) is necessary and sufficient for a lift. The numbers \(g_m^\parallel\) can be computed as \(\gcd(g,m^{\lceil\log_2(g+1)\rceil})\) using modular powers, without factoring \(g\). A canonical sparse lift uses only the smallest admissible \(d=g_m^\parallel\) for each \(m\). The full set of lifts is the product over \(m\) of the nonnegative integer vectors indexed by \(e\mid g_m^\perp\) whose weighted sum is \(y_m/g_m^\parallel\), with weights \(e\). Thus the number of lifts is exactly
\[
 \prod_{m: \,y_m>0}
 [z^{y_m/g_m^\parallel}]
 \prod_{e\mid g_m^\perp}(1-z^e)^{-1}.
\tag{3}
\]
Each vector specifies the number of root cycles of length \(m g_m^\parallel e\). Lengths used for distinct \(m\) cannot collide because the output length of the \(g\)-th iterate is determined by the root length. This proves the bijection and all multiplicities in (3). Formula (3) counts quotient isomorphism classes.

## Polynomial-time regimes across sectors

In (1), put \(g_0=\gcd\{a: \alpha_a>0\}\). At word length \(r\), the effective gcd is \(g_0/\gcd(g_0,r)\) by prime valuations. Suppose the shortest cycle length of \(I_r A\) equals that effective gcd for every observed \(W\). This sufficient condition can be checked from \(A\) and the compressed \(B\). Apply (2) and (3) independently in each sector. The answer and a canonical quotient when it exists take polynomial bit time, without a factoring oracle. If each observed \(r\) is divisible by at least one length of \(A\), then each effective divisor has an actual fixed point and every feasible instance admits exactly one quotient class. The choice of which length divides \(r\) can differ between sectors.

For explicit tables, formula (3) also gives a polynomial-time exact count with no restriction on \(g_0\). All relevant integers are at most the explicit state count. Small divisors can be found by trial division, and ordinary restricted-partition dynamic programming up to each \(y_m/g_m^\parallel\) computes the coefficients. The output count has polynomial bit length: there are at most quadratically many candidate component types in the explicit state bound and polynomially bounded multiplicities. Each counted quotient can be recovered in that encoding.

There is a further polynomial-bit count regime in the compressed encoding when every effective gcd is \(1\) or a prime power. The sets of allowed weights in (3) are then divisibility chains \(\{1,p,\ldots,p^a\}\), including the one-element case. The prime-power condition is recognizable by binary search for exact integer roots for all exponents up to the bit length and a deterministic primality test. It is also sufficient that \(g_0\) itself is \(1\) or a prime power. The following exact evaluation argument is included for clarity; the polynomial-time counting fact for divisible partitions is due to Pak and Yeliussizov, as reported in [Pak, Theorem 2.19](https://www.math.ucla.edu/~pak/papers/ICM-paper9.pdf).

Let \(F_{\mathcal D}(n)\) denote the count for a chain \(\mathcal D=(1,d_1,\ldots,d_j)\) whose successive ratios are integers. Parts larger than \(n\) can be suppressed. In the nontrivial case put \(p=d_1\) and \(\mathcal E=(1,d_2/p,\ldots,d_j/p)\). The nonunit parts have total \(p t\); after dividing them by \(p\) they form an \(\mathcal E\)-partition of \(t\), and the number of ones is forced. Hence \(F_{\mathcal D}(n)=\sum_{t=0}^{\lfloor n/p\rfloor}F_{\mathcal E}(t)\). Define moments \(S_{\mathcal D,d}(N)=\sum_{n=0}^N n^d F_{\mathcal D}(n)\), with \(0^0=1\), and let \(Q_d(T)\) be the degree-\(d+1\) polynomial whose values at nonnegative integers are \(\sum_{n=0}^T n^d\), extended by \(Q_d(-1)=0\). Write \(q=\lfloor N/p\rfloor\). Reordering finite sums gives
\[
 S_{\mathcal D,d}(N)
 =Q_d(N)S_{\mathcal E,0}(q)
  -\sum_{t=0}^{q} F_{\mathcal E}(t)Q_d(pt-1).
\]
The last sum is a linear combination of \(S_{\mathcal E,i}(q)\) for \(i\le d+1\), read from the coefficients of \(Q_d(p t-1)\). To evaluate a count use one moment of order zero at the next chain, then work along the single chain of divided arguments. At depth \(h\) only moments of order at most \(h\) are needed. The base chain \(\{1\}\) has moments \(Q_d(N)\). All \(Q_d\) can be computed by rational interpolation using their integer values at the consecutive nodes \(-1,0,\ldots,d\). There are only polynomially many moments, since the remaining chain has length \(O(\log(n+1))\). Moment values have polynomial bit length because there are at most \((n+1)^{j+1}\) feasible vectors and moment weights at most \(n^d\). The rational coefficients also have polynomial bit length, from interpolation at consecutive small integers and substitution of a binary integer of at most the input bit length. Summing a polynomial number of products adds at most the combined bit lengths of their denominators. Returned moments are integers. Thus each level and the entire evaluation take polynomial bit time, as does multiplying the resulting factors of (3).

In the same compressed regime the resulting count oracle gives polynomial-time rank and unrank of quotient classes under a canonical order. Order sectors, effective lengths and allowed weights canonically. With higher weights already fixed and remaining total \(M\), for the current largest remaining weight \(w\), the number of partitions using at least \(b\) copies of \(w\) is \(F_{\mathcal D}(M-bw)\) for \(0\le b\le\lfloor M/w\rfloor\). Subtracting \(b\) copies gives the bijection. Counts of prefixes therefore allow binary search for the chosen multiplicity without enumerating its range. Recurse on the smaller weights. Products over sectors and lengths use mixed-radix ranks. This yields exact indexed access to every quotient class even when the count is exponentially large.

## Two small illustrations and scope

For \(A=C_2+C_3\), the word of length two consisting of a bare root and a root with one leaf has effective divisor \(2C_1+C_3\). A target supported at that word alone is in the unique-quotient algorithm, even though \(A\) itself has no fixed point and the two lengths are incomparable. Words of length three are also cancellative for this divisor, with effective divisor \(C_2+3C_1\).

For \(A=C_4+C_6\), a primitive word of length three has effective divisor \(C_4+3C_2\). The normalized target with \(Y=4C_1\) gives \(B_W=12C_2+4C_4\); here the displayed lengths are repeat counts, so the actual target cycle lengths are six and twelve. Equation (3) gives exactly three quotient classes, corresponding to \(4=1+1+1+1=2+1+1=2+2\). Thus a single effective quotient can have several original lifts. Adding the bare-word sector of a permutation target returns the original divisor, so unrestricted binary division retains Kuosa's hardness results. [Division of Explicit Finite Dynamical Systems Is NP-Complete](https://hexagonmath.org/2611.00886v1)

These are written proofs. The comparison with prior work uses Kuosa's explicitly stated tree-word sectors, Naquin and Gadouleau's cancellation result, and Porreca and Rolland's pseudo-cancelable feasibility work. The contribution here is the effective iterate in each sector, the complete class-by-class lift formula, and their use for compressed count and indexed-access regimes. No priority claim is made for the primitive word decomposition, arithmetic powering identities or divisible-partition algorithm.
