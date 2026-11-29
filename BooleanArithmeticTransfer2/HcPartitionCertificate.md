# Determinant partition certificates for Hamiltonian-cycle polynomials

Let \(G\) be a directed host on \(n\) vertices. Put an independent indeterminate on every permitted arc and zero on the other entries of \(X_G\). A supported permutation is one whose arcs all belong to \(G\). Its cycles induce a partition \(\rho\) of the vertices. Order the partitions by refinement, with one block at the top. For a partition \(P\), write
\[
D_P(X_G)=\prod_{B\in P}\det(X_G[B]).
\]

## Exact compiler on a promised host

A list of partitions \(P_1,\ldots,P_k\) and scalars \(a_i\) is sufficient for a division-free arithmetic circuit of size \(O(k\,\operatorname{poly}(n))\) for \(\operatorname{HC}_G\) if every supported permutation \(\pi\) obeys
\[
\sum_{i\,\colon\,\rho(\pi)\le P_i} a_i=\mathbf 1_{\{\rho(\pi)=\top\}}.
\tag{1}
\]
Indeed, Leibniz expansion gives the coefficient of \(\prod_j X_{j,\pi(j)}\) in \(D_P\) as \(\operatorname{sgn}(\pi)\) when \(\rho(\pi)\le P\) and zero otherwise. Distinct supported permutations have distinct monomials. Hence
\[
\operatorname{HC}_G=(-1)^{n-1}\sum_i a_i D_{P_i}(X_G).
\tag{2}
\]
The converse to the coefficient test follows from the same comparison. Determinants have polynomial-size division-free circuits over every field. [Berkowitz's algorithm](https://doi.org/10.1016/0020-0190(84)90018-8)

Suppose at most \(r\) distinct cycle partitions occur among supported permutations. There is an output-sensitive \(FP^{NP}\) algorithm which produces such a list with at most \(r\) terms, over any fixed finite field or over the rationals. Query for a supported permutation whose cycle partition is absent from the partitions found so far. A positive answer gives its bits by the usual prefix search. Enumerate until there are no more, then restrict the equations (1) to those realized partitions and use only those partitions as columns. In a linear extension of refinement the system is triangular with diagonal one. Solve it by back substitution. The integer recurrence uses additions and subtractions of at most \(r\) earlier integers at each step. In the worst case the absolute value grows by at most a factor two per processed partition when measured by the total absolute weight, so the coefficients have \(O(r)\) bits. The zero output covers a host with no realized top. Thus \(P=NP\) suffices for uniform polynomial-time symbolic compilation on the promise \(r=n^{O(1)}\). The algorithm enumerates partitions, which may be far fewer than the supported permutations.

For example, concatenate entry-to-exit gadgets in two nonempty chains. Each gadget has four vertices \(s,a,b,t\) and arcs \(s\to a,s\to b,a\to b,b\to a,a\to t,b\to t\). Inside a chain, connect each exit to the next entry. Allow the two terminal exits to connect to either chain's initial entry. In a cycle cover the local route uses all four gadget vertices in one of the two orders. If \(s\to a\) and \(a\to t\), for instance, \(b\) has no available incoming arc. The exit connections at the ends form either the identity matching of the two chains or the crossed matching. The former gives one cycle on each chain and the latter gives a single global cycle. With \(N\) gadgets there are \(2^N\) Hamiltonian cycles and \(2^N\) two-cycle covers. The two realized partitions suffice for (2).

An alternative sufficient condition allows exponentially many realized partitions. For a family of listed nontrivial cuts or partitions, suppose every non-Hamiltonian cycle cover refines at least one listed partition. Every Hamiltonian cycle refines none. Inclusion-exclusion gives (1), with the common refinement of a selected subfamily as its column. Accumulate signed multiplicities while adding the listed partitions one at a time. If the set of all common refinements has polynomial size, the computation has polynomial size even for large overlaps among the cuts. The empty subfamily uses the one-block partition. A prefix's refinements are a subset of the final set, so this promise bounds every intermediate dictionary.

More generally, if a \(k\)-term certificate (1) exists for polynomial \(k\), \(P=NP\) suffices to find one even without a list of realized partitions. Verification is universal over polynomial-length permutation descriptions. A violation has an NP certificate. Existence with a given certificate prefix is in \(\Sigma_2^P\), so solve it and fix the certificate bits under \(P=NP\). Over the rationals the certificate can use polynomial-bit coefficients. For any fixed \(k\)-term support a consistent system of zero-one equations has a rational solution selected using at most \(k\) independent columns and as many independent rows. Cramer's rule and the determinant bound for zero-one matrices give \(O(k\log(k+1))\) bits per numerator and denominator. Skip padded zero coefficients during verification.

## Sharp size on the complete host

On a complete directed host with loops, every set partition occurs as a cycle partition. On the loopless complete host, precisely the partitions with no singleton blocks occur. A partition having a singleton block contributes the zero polynomial in the loopless case. The relevant family of realized partitions is upward closed under coarsening in either case. The coefficient test on this family is triangular, so the determinant partition expansion is unique.

For a partition with \(j\) blocks, the unique coefficient is
\[
a_P=(-1)^{j-1}(j-1)! .
\]
For a row indexed by a partition with \(r\) blocks, the number of its coarsenings with \(j\) blocks is the Stirling number \(S(r,j)\). The sum of the displayed coefficients over those coarsenings equals the coefficient of \(t\) in \(t^r\), by \(t^r=\sum_j S(r,j)t(t-1)\cdots(t-j+1)\). This coefficient is one for \(r=1\) and zero otherwise. The formula agrees with the principal-minor cycle-sum identity. [Lin and Sturmfels, Proposition 4](https://arxiv.org/abs/0812.0601)

It follows that the exact minimum number of distinct nonzero terms in this representation is the number of eligible partitions with \(j\) blocks such that \((j-1)!\) survives in the field. All eligible partitions count in characteristic zero. In characteristic \(p>0\), precisely the eligible partitions with \(j\le p\) count. In particular every bipartition into two blocks of size at least two is forced on the loopless complete host. That gives \(2^{n-1}-n-1\) forced terms for \(n\ge4\) in every characteristic, even without counting the one-block term.

The same term count holds for the corresponding border representation. At fixed \(n\) the possible polynomials with at most \(k\) terms lie in a finite union of linear spans, one for each choice of up to \(k\) partitions. This union is Zariski closed over the algebraic closure. The lower bound is for sums of products of principal determinants of the host matrix. General arithmetic circuits may use different constructions.

## Place in the Boolean separation route

These results give a sufficient symbolic compiler based on the cycle partitions and determinants, independent of Boolean wire width. If \(P=NP\) the certificate search becomes polynomial time for a polynomial-size certificate. The full host has an exponential term requirement in this model, so proving \(P\ne NP\) would still require a representation outside this determinant dictionary, or another transfer to the formal hard polynomial. The research contribution here is the exact representation bound and output-sensitive compilation on promised hosts. Priority for those refinements is provisional.
