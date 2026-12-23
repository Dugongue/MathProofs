# Complete invariants and exact recovery of polynomially many witnesses

## Theorem

Let $V(a,w)$ be a deterministic polynomial-time verifier. Suppose its witnesses have a polynomial-time computable polynomially bounded length and there is a fixed polynomial upper bound $t=t(|a|)$ on their number, for **every** parameter. Write $W_a$ for the witness set. One may encode shorter witnesses injectively at a common length.

There is an ordinary polynomial-time equivalence relation on binary strings, relating only equal lengths, with the following properties.

* Its block for $a$ is a binary vector space partitioned into translates of a subspace of dimension exactly $|W_a|$. In particular each class has size $2^{|W_a|}$.
* From any deterministic polynomial-time complete invariant for the relation, an exact polynomial-time quantum algorithm outputs the entire sorted list $W_a$. There is also a classical pair of polynomial-time samplers whose distributions are identical for nonempty $W_a$ and disjoint for empty $W_a$.
* From a polynomial-time canonical form for the relation one can list $W_a$ classically in randomized polynomial time with error at most $2^{-s}$ in time polynomial in $|a|+s$. Every reported witness is correct.

Consequently if all equal-length P equivalences have FP complete invariants, then $\mathrm{FewP}\subseteq\mathrm{EQP}\cap\mathrm{SZK}$ and every polynomially bounded #P function is exactly quantum polynomial-time computable. For each fixed $\varepsilon>0$ it suffices to assume this for relations with class size at most $2^{N^\varepsilon}$ on length $N$. With canonical forms in place of complete invariants one obtains $\mathrm{FewP}\subseteq\mathrm{RP}$. A complete invariant gives identical labels precisely on equivalent pairs. A canonical form additionally returns a member of the input class.

This extends the unique-witness argument of [Fortnow and Grochow, *Complexity Classes of Equivalence Problems Revisited*](https://arxiv.org/abs/0907.4775). Their single possible nonzero translation is replaced by a span. The issue is that testing membership in a span of unknown witnesses could itself require search. Here every proposed difference discloses exactly the subset needed to check it. No isolation promise is imposed on the algorithm computing the relation.

## A decodable translation space

Increase $t$ to at least one. Embed witness strings of length $k$ by zero extension in a binary field $K$ of degree $m$ the smallest power of two at least $\max(1,k)$. For clarity, construct the field by repeated quadratic extensions. In each current field of degree $d$ find a basis element $b$ with absolute trace one. The trace polynomial $\sum_{j<d} X^{2^j}$ is nonzero of degree less than the field size and defines a binary linear functional. Thus such a basis element exists. The polynomial $X^2+X+b$ has no root since $z^2+z$ has trace zero. This gives the next quadratic extension and a binary basis. Tower arithmetic and the basis scans cost polynomial time in $m$.

In $K^{2t}$ put
$$
c(z)=(1,z,\ldots,z^{2t-1}),\qquad
H_a=\operatorname{span}_{\mathbb F_2}\{c(w):w\in W_a\}.
$$
Any at most $2t$ distinct columns are independent even over $K$, by the Vandermonde determinant. The dimension claim follows, and every vector has at most one expression as the sum of at most $t$ distinct columns.

Here is a full membership test. For $y=(y_0,\ldots,y_{2t-1})$ compute the nullspace over $K$ of
$$
M=(y_{i+j})_{0\le i<t,\ 0\le j\le t}.
$$
If $y=\sum_{z\in S}c(z)$ with $|S|\le t$, this matrix factors into a $t$-row Vandermonde matrix on $S$ times evaluation of degree-at-most-$t$ polynomials on $S$. The first factor has full column rank. Thus the nullspace consists exactly of multiples of $\prod_{z\in S}(X-z)$ in this degree range, including the case $S=\varnothing$. Find the monic polynomial of smallest degree there by linear systems, trying degrees from zero up. The nullspace is always nonzero.

Split this polynomial by successively taking gcds with
$$
\sum_{j<m}(bX)^{2^j}
$$
for each binary basis element $b$, keeping both gcd and quotient when nonconstant. Compute the trace polynomials modulo each current factor by repeated squaring. Distinct roots in $K$ differ on some trace coordinate because multiplication by a nonzero difference is bijective and the absolute trace is nonzero. On valid inputs this leaves distinct linear factors. Reject unless the resulting factors are distinct linear factors, all roots decode to valid witnesses, and their columns sum to $y$. The constant polynomial one supplies an empty list. These final checks give soundness for arbitrary $y$.

Encode $(a,x)$ by a self-delimiting parameter followed by exactly $D=2tm$ binary coordinates. Two such records are related precisely for the same parameter and difference in $H_a$. Other strings are singletons. This is a P equivalence by the test above. Appending checked zero padding of length $t^C$ for any fixed integer $C\ge 1/\varepsilon$ enforces the claimed class bound without changing any argument.

## Three readouts

Fix a polynomial-time complete invariant $f$ and write $f_a(x)$ for its output on a record. Use a fixed-width reversible encoding with the output length included.

**Exact list.** Apply binary Hadamards to a zero $D$-bit register, evaluate $f_a$ coherently into a fresh register, then apply Hadamards to the first register again. The distribution of its measurement is uniform on $U=H_a^\perp$. Indeed for a frequency $u$ and each label the amplitude is $2^{-D}$ times the sum of $(-1)^{u\cdot x}$ over its coset. This vanishes off $U$ and otherwise has absolute value $|H_a|2^{-D}$.

For completeness, the exact sampling step follows [Brassard and Høyer, *An Exact Quantum Polynomial-Time Algorithm for Simon’s Problem*](https://arxiv.org/abs/quant-ph/9704027). Maintain the span $B$ of the frequencies already found. For each basis vector $v$ of $B^\perp$, mark outcomes with $u\cdot v=1$ and an independent Hadamard bit equal to one. The marked probability is zero or exactly one quarter. Flip the marked phase and reflect about the prepared state by undoing the preparation, reflecting about zero and preparing again. At probability one quarter the normalized marked and unmarked amplitudes were $(1/2,\sqrt{3}/2)$, and these two reflections give $(1,0)$. At zero the state is unchanged. Thus measurement tests existence exactly and, on success, produces a frequency outside $B$. Restart with the enlarged span. If every test fails, $U\subseteq(B^\perp)^\perp=B$. There are at most $D$ enlargements and at most $D$ tests per pass.

Compute a basis of $U^\perp=H_a$ by binary linear algebra. Decode each basis vector by the membership test and take the sorted union. Every witness appears because omitting one independent column would leave the basis inside a proper subspace. This also handles the zero space. The circuit uses reversible classical operations and Hadamards with polynomial worst-case cost.

**Classical distributions.** Sample $x$ uniformly with its first field coordinate of prescribed bit parity, using the binary coordinate of the constant basis element as the parity bit. Output $f_a(x)$. For the two choices of this bit the distributions coincide whenever a witness exists, since translation by its column interchanges the halves without changing the label. Otherwise the labels are injective and the supports disjoint. Thus the complement has a reduction to Statistical Difference with gap one. The SZK conclusion uses the statistical difference characterization of Sahai and Vadhan and closure under complement of Okamoto.

**Canonical representatives.** For uniform $x$, subtract its canonical representative within the block. Conditional on each coset the difference is uniform on $H_a$. Its decoded subset therefore includes each given witness with probability one half. The union from $s+\lceil\log_2 t\rceil$ independent samples misses some witness with probability at most $2^{-s}$ by a union bound. One can take at least one sample. No invalid witness enters the output.

The sorted-list theorem implies the counting assertion by representing accepting paths with unique padded descriptions. Its hypothesis concerns ordinary equivalences with a global ambiguity bound. It gives no unrestricted NP collapse from complete invariants alone.
