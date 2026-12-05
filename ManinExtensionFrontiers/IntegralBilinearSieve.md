# Integral bilinear systems with thin rank-drop loci

Let \(x\) be an \(N\)-tuple of integer variables and consider a finite system
\[
 A_j(x)y_j=b_j(x)\qquad (1\le j\le s),
\]
where \(A_j\) is an \(r_j\)-by-\(n_j\) matrix and \(b_j\) an \(r_j\)-vector over \(\mathbb Z[x]\). Each vector \(y_j\) occurs in its own block. This includes bilinear equations in which a block shares arbitrary left variables but has private right variables. A solution is **full rank** if each \(A_j(x)\) has row rank \(r_j\) over the fraction field. Blocks with no equations may be dropped.

**Theorem 1.** Suppose that for each block at least one maximal row minor is nonzero and that its maximal row minors have gcd \(1\) in \(\mathbb Q[x]\), up to a nonzero constant. Then full-rank integral solvability is decidable. More precisely:

1. A full-rank integral solution exists exactly when a full-rank solution over \(\mathbb Z_p\) exists at every prime \(p\). Only an explicit finite set of primes needs testing. Each positive local test has a finite modular certificate. A successful test over all the exceptional primes yields an effective procedure to construct an integral witness.
2. Write \(\mu_p\) for the Haar probability of \(x\in\mathbb Z_p^N\) admitting full-rank local solutions. The density of integral \(x\) admitting full-rank integral solutions exists, equals \(\prod_p\mu_p\), and is positive exactly in the solvable case. The density can be approximated effectively to arbitrary prescribed absolute error.

The minor hypothesis checks that the rational rank-drop locus has codimension at least two, with the empty locus allowed. The theorem places no bound on the number of left variables, right variables, or equations.

## Local certificates and the finite prime set

At a prime \(p\), a certificate at precision \(e\ge1\) consists of a solution modulo \(p^e\) together with one \(r_j\)-column minor of each block that is nonzero modulo \(p^e\). Take any \(p\)-adic lift of the specified \(x\), and any lift of each provisional \(y_j\). If that minor is \(\Delta_j\), its valuation \(a_j<e\) is determined by the residue class. The residual error belongs to \(p^e\mathbb Z_p^{r_j}\). On the chosen columns multiply it by the adjugate divided by \(\Delta_j\), and add that correction to \(y_j\) on those columns. The correction is integral because \(p^e/\Delta_j\in\mathbb Z_p\). The lifted equations now hold, at full row rank. Conversely every full-rank local solution reduces to a certificate as soon as the chosen precision exceeds all its chosen minor valuations. In particular the set of admissible full-rank \(x\) is open.

For each \(j\) choose any nonzero maximal row minor, and let \(P\) be their product. Write \(d=\deg P\) and let \(c>0\) be its content. If \(p>d\) and \(p\nmid c\), some \(x\bmod p\) satisfies \(P(x)\ne0\) by the polynomial root bound over a finite field. Every block there is onto modulo \(p\), so its local equations have a certificate of precision one. For the remaining primes, the condition of full-rank local solvability is an existential sentence in the valued field \(\mathbb Q_p\), requiring \(x,y_j\in\mathbb Z_p\), the given equations, and a nonzero minor in each block. The decidability of the \(p\)-adic field with valuation ring decides these finitely many sentences. For positive cases enumerate the finite certificates above. This local algorithm may be expensive. [Denef, Macintyre’s quantifier-elimination theorem](https://arxiv.org/abs/1108.6237) · [Uniform definability of valuation rings](https://arxiv.org/abs/1306.1802)

## The density argument

Here is the required form of the geometric sieve, with an elementary estimate for the polynomial matrices. Let \(Z\subset\mathbb A^N_{\mathbb Z}\) be the union of the rank-drop loci of the blocks. For any block, if it has a nonzero constant minor, omit the finitely many primes dividing that constant. Otherwise choose a nonzero minor \(F\) and an integer linear combination \(G\) of all the minors that is coprime to \(F\) over \(\mathbb Q\). Such a combination is found by enumeration. For each irreducible factor of \(F\), the combinations it divides are a proper linear subspace of the coefficient space, because the gcd of all the minors is \(1\). A finite union of proper rational subspaces cannot contain all integer coefficient vectors. It suffices to bound reductions where \(F=G=0\).

Perform a unimodular linear change of variables so both polynomials, as polynomials in the last variable \(t\), have nonzero constant leading coefficients. To find the last direction, test integer vectors with first coordinate \(1\) until the highest-degree homogeneous parts of both polynomials are nonzero. Their product restricted to that affine hyperplane is nonzero, and a vector with first coordinate \(1\) extends to a unimodular basis. The other coordinates are denoted \(u\). The resultant \(R(u)=\operatorname{Res}_t(F,G)\) is nonzero. Indeed coprimality over \(\mathbb Q[u,t]\) gives coprimality over \(\mathbb Q(u)[t]\) by Gauss's lemma. Constant polynomials can instead be handled by excluding the primes dividing the constant.

For primes outside the finitely many divisors of the leading coefficients and content of \(R\), any simultaneous zero has \(R(u)=0\bmod p\). For each such \(u\), there are at most \(\deg_t F\) roots in \(t\). For \(N\ge2\), the polynomial root bound in \(N-1\) variables gives at most \(\deg R\cdot\deg_t F\cdot p^{N-2}\) simultaneous zeros, with no zeros when \(R\) is a nonzero constant modulo \(p\). For \(N=1\) the resultant is a nonzero integer and can be treated as a constant. Taking a union over blocks gives, for all sufficiently large \(p\), an explicit bound \(C/p^2\) for the fraction of \(\mathbb F_p^N\) in \(Z\).

The corresponding estimate for integer points also holds. After a unimodular change the original box \([-H,H]^N\) is contained in a box \([-H',H']^N\), with \(H'\le C_0H\) for an explicit constant. For \(T<p\le H'\), each residue occurs at most \((1+(2H'+1)/p)^N\) times, so summing the preceding estimate costs \(O(H^N/T)\). For \(p>H'\), fix \(u\) with \(R(u)\ne0\). The bound \(|R(u)|\le C_1(1+H')^{\deg R}\) gives a bounded number of prime divisors greater than \(H'\), uniformly for \(H'\ge2\). At each such prime there are at most \(3\deg_t F\) possible \(t\) in the interval. The remaining \(u\)'s with \(R(u)=0\) number \(O(H^{N-2})\) when \(R\) is nonconstant, by the polynomial root bound on a grid. Allowing all \(t\) there contributes \(O(H^{N-1})\). Thus, once \(T\) exceeds the finitely many excluded primes,
\[
 \#\{x\in[-H,H]^N\cap\mathbb Z^N:
          x\bmod p\in Z(\mathbb F_p)\ \text{for some }p>T\}
 \ \le\ C_2 H^N/T+C_3H^{N-1}\qquad(H\ge2).
\]
The constants can be computed from the coordinate changes, degrees and coefficient bounds above. The case \(N=1\) has no large-prime contributions and the case of no \(x\) variables is just integer linear algebra. This is the affine codimension-two sieve used in local-to-global density arguments. [Poonen and Stoll, *A local-global principle for densities*](https://math.mit.edu/~poonen/papers/pennstate.pdf) · [Bhargava, *The geometric sieve*](https://arxiv.org/abs/1402.0031)

At each prime, the set of \(x\) admitting any local solution is compact, by projection of a closed subset of a finite product of copies of \(\mathbb Z_p\). Its intersection with the full-rank locus is open by the modular lift. The difference between its closure and interior for the full-rank problem is contained in the rank-drop locus over \(\mathbb Q_p\), which has Haar measure zero because a nonzero polynomial vanishes there. Thus finite sets of local tests have integer-box density \(\prod_{p\le T}\mu_p\) by approximation with residue classes and the Chinese remainder theorem.

For a full-rank integer \(x\), an equation \(A_j(x)y_j=b_j(x)\) is solvable over \(\mathbb Z\) if and only if it is solvable over every \(\mathbb Z_p\). The Smith form over \(\mathbb Z\) reduces this to the divisibility of the transformed right-hand side by each nonzero diagonal entry. Rank is unchanged under field extension. Failure of a local test at \(p>T\) requires rank drop after reduction modulo \(p\), since a unit minor would solve the equation. The sieve therefore bounds the upper density of the omitted failures by \(C_2'/T\). Letting \(T\) tend to infinity gives the density formula.

At large primes \(\mu_p\ge1-C/p^2\), so the product is positive as soon as every local measure is positive. Each nonempty local admissible set is open and has positive measure. This proves the equivalence of integral and local solvability. Following positive decision, enumerate integral \(x\) in boxes, and for each \(x\) use integer normal form to test full rank and solve for \(y_j\). Positive density proves termination.

For effective density approximation take \(T\) larger than the excluded primes and the explicit tail bound divided by the desired error. Approximate each \(\mu_p\) from below by residues admitting the finite certificates, and from above by residues \(x\bmod p^e\) admitting an arbitrary modular solution to all blocks. The compact sets of \(p\)-adic \(x\) underlying the latter tests decrease to the locus of local solvability. Its rank-deficient part has measure zero. The two measures therefore converge from opposite sides to \(\mu_p\); a finite exhaustive search reaches any requested gap. The product tails are bounded by \(\sum_{p>T}(1-\mu_p)\le C/T\).

The codimension hypothesis cannot be reduced to one for a theorem of this generality. The affine pencil
\[
 \begin{pmatrix}-t&1\\2&t\end{pmatrix}
 \begin{pmatrix}y\\z\end{pmatrix}
 =\begin{pmatrix}0\\1\end{pmatrix}
\]
gives \((t^2+2)y=1\), impossible over \(\mathbb Z\). It has a unit determinant over every \(\mathbb Z_p\), taking \(t=0\) at odd primes and \(t=1\) at \(p=2\). Its rational rank-drop locus is a hypersurface.

## Dot-product systems on observation graphs

Take a finite bipartite graph with left vertices \(u\), right vertices \(v\), and equations
\[
  x_u\cdot y_v = b_{uv},\qquad x_u,y_v\in\mathbb Z^r.
\]
Suppose every right degree is at most \(k\le r-1\). For any right vertex of degree \(h\), the block is a generic \(h\)-by-\(r\) matrix in the coordinates of its independent left neighbors. The rank-\((h-1)\) locus has codimension \(r-h+1\ge2\). One can see the dimension by choosing a basis of \(h-1\) rows and recording the \(h-1\) coefficients of the remaining row in that basis, and covering by all choices of basis rows. Lower ranks have strictly smaller dimension by the same calculation. Theorem 1 therefore applies to full-rank completion of arbitrary edge labels on this graph.

A stronger goal is a single assignment of all the \(x_u\)'s that works for every integral edge labeling. This is equivalent to every block with those \(x_u\)'s being onto over \(\mathbb Z\). For \(k\le r-1\) it holds if and only if, at every prime, there is an assignment of vectors over \(\mathbb F_p\) in which the rows around each right vertex are independent. In one direction reduce the surjections. In the other, take the good \(x\)-sets to be the residues with all blocks onto modulo \(p\), and apply the same finite CRT and large-prime sieve proof. Surjectivity over \(\mathbb Z\) follows from the Smith form.

If the maximum left degree is \(D\), the last finite-field tests are automatic for \(p^{r-k+1}>D\). Assign left vectors in any order. Each previously exposed neighbor set forbids its span, of size at most \(p^{k-1}\), for the next vector. There are at most \(D\) such spans, so if \(Dp^{k-1}<p^r\) one may choose outside their union. In particular every edge labeling works with the same left assignment if \(D<2^{r-k+1}\).

**Theorem 2.** For \(r\ge2\) and right degrees at most two, there is a common left assignment for every edge labeling exactly when the graph joining the two left neighbors at every right vertex of degree two is \((2^r-1)\)-colorable. This characterization includes \(r=2\).

Necessity follows modulo \(2\): two neighboring rows of an onto two-row block are distinct nonzero binary vectors. An isolated left vertex can receive any color. For sufficiency assign the \(2^r-1\) colors to the distinct nonzero vectors in \(\{0,1\}^r\). Every single row has a coordinate equal to \(1\). Any two distinct nonzero binary rows have a two-by-two minor equal to \(1\) or \(-1\). If the supports are incomparable use one element of each difference. If one is properly contained in the other use one element of the smaller support and one of the difference. These unit minors solve all right equations by two-coordinate Cramer's rule, with the remaining right coordinates zero. Given a coloring and binary-encoded labels, this is a polynomial-bit-time witness algorithm.

For each fixed \(r\ge2\) this also gives an NP-complete ordinary feasibility subclass with no rank or universality premise in the input. Given a simple graph, for each edge make two right vertices joined to its endpoints, and prescribe right-hand-side vectors \((1,0)\) and \((0,1)\) at the two right vertices. Any feasible solution makes the common two-row matrix onto, since both coordinate vectors lie in its image. Conversely a coloring supplies the binary left rows and a solution. This is a reduction from fixed \((2^r-1)\)-colorability, and a coloring is a polynomial-size certificate. Hardness of \(q\)-colorability for fixed \(q\ge3\) follows from 3-colorability by adjoining a clique of \(q-3\) new vertices adjacent to every original vertex. [Garey, Johnson and Stockmeyer, *Some simplified NP-complete graph problems*](https://doi.org/10.1016/0304-3975(76)90059-1)

These are written proofs. Lean independently checked the modular correction identity and the binary unit-minor lemma. An independent exact enumeration checked the graph solver on all graphs with five labeled vertices in dimension two and all pairs of distinct nonzero binary three-vectors.
