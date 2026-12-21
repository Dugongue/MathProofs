# Evasiveness of pair-constant symmetric binary rank functions

Status: informal proof for independent review. Novelty beyond the cited character-sum analysis has not been established.

Let n=4k+1>=5, m=(n-1)/2, and N=n(n+1)/2. A symmetric n by n matrix A over F_2 has N upper-triangular input bits. Let phi:{0,...,n}->{0,1} be nonconstant and satisfy phi(2r)=phi(2r+1) for r=0,...,m. Put f(A)=phi(rank A).

**Theorem.** The deterministic decision-tree complexity of f is N. This answers the entire pair-constant evasiveness question left open in the existing symmetric-matrix query-complexity analysis, including its first case [rank A<=7] on Sym_9(F_2), where D=45.

**Proof.** For Q=sum_{i<=j}q_ij x_i x_j put chi_Q(A)=(-1)^(sum q_ij a_ij), lambda(Q)=sum_x(-1)^Q(x), and P_t(Q)=sum_{rank A<=t}chi_Q(A). The existing character-sum identity states P_{2r+1}(Q)=lambda(Q) Psi_r(m) whenever Q has polar rank 2m, where Psi_r(m)=(-1)^r 4^(r(r+1)/2) [m-1 choose r]_4. The Gaussian binomial is odd, so the 2-adic valuation of Psi_r is r(r+1), distinct for r=0,...,m-1.

Let Q0=sum_{i<=j}x_ix_j, the character of all input bits. Its polar matrix is I+J, whose radical is the all-ones line <u>. Since n=1 mod 4, Q0(u)=N=1 mod 2, so lambda(Q0)=0.

For every input bit e let Q_e be the character with that bit removed. If e is diagonal (i,i), Q_e=Q0+x_i^2. Its polar radical is still <u>, and Q_e(u)=0. If e is off diagonal (i,j), Q_e=Q0+x_ix_j. The polar matrix I+J+E_ij+E_ji has radical <e_i+e_j>: solving Bx=0 gives x_l=0 for l outside {i,j} and x_i=x_j. On this radical generator, Q_e has value Q0(e_i+e_j)+1=1+1=0. Thus in each case Q_e has polar rank 2m, vanishes on its radical, and the quadratic Gauss-sum formula gives |lambda(Q_e)|=2^(m+1)>0.

Abel summation and the pair-constant hypothesis give, for every such Q,
  sum_A f(A) chi_Q(A) = lambda(Q) S,
  S=sum_{r=0}^{m-1} (phi(2r+1)-phi(2r+2)) Psi_r(m).
Since phi is nonconstant, at least one coefficient in S is nonzero. Each is -1, 0, or 1; the nonzero summands have distinct 2-adic valuations, so S is nonzero. Consequently the full-bit signed count (Q0) is zero, while every coordinate-deleted signed count (Q_e) is nonzero.

For any first query e, restrict f to the branch e=0. The coefficient of its monomial containing all N-1 remaining bits equals the signed sum on that slice, namely one half of the sum of the Q0 and Q_e signed counts. It equals lambda(Q_e)S/2 and is nonzero. The restricted function therefore has real multilinear degree N-1 and needs at least N-1 further queries. Every decision tree has depth at least N, achieved by reading all bits. QED.

The character-sum identity and valuation formula are Theorems 2 and 3 of the existing symmetric/alternating matrix report. The proof here has not yet received an independent Lean audit. It establishes deterministic entry-query complexity, not complexity under matrix-vector queries or running time for a fully given matrix.

## Corollaries and direct degree calculation

For the all-bit character Q0, write P_k=P_k(Q0), with P_{-1}=0 and P_n=0. For any Boolean rank predicate f(A)=phi(rank A), Abel summation gives its full-degree signed coefficient as

  X(phi)=sum_{k=0}^{n-1} (phi(k)-phi(k+1)) P_k.

If X(phi) is nonzero, f has real multilinear degree N and is evasive. The character-sum identities stated above and the included even-part identities give the following values. Put Psi_r(t)=(-1)^r 4^(r(r+1)/2) [t-1 choose r]_4. Each defined Psi is nonzero and has 2-adic valuation r(r+1), because a Gaussian binomial at 4 is odd.

* If n=2m+1 is 1 modulo 4, then P_{2r}=Psi_r(m+1) for 0<=r<=m and P_{2r+1}=0 for 0<=r<m. Thus X(phi) is nonzero whenever some phi(2r) differs from phi(2r+1): among its nonzero terms the smallest 2-adic valuation occurs uniquely. Otherwise phi is pair-constant and the theorem above proves evasiveness.
* If n=2m is 2 modulo 4, then m is odd, P_{2r}=Psi_r(m), and P_{2r+1}=lambda Psi_r(m) for 0<=r<m, with lambda=±2^m. The valuations within each parity increase strictly. An even-index and an odd-index valuation could tie only if m=a(a+1)-b(b+1)=(a-b)(a+b+1). The two factors have opposite parity, so their product is even, contradicting odd m. Hence every nonconstant phi has a unique lowest-valuation term in X(phi), giving full degree.
* If n=2m is 0 modulo 4, the same formulas hold with even m. Every P_k for k<n is nonzero, so each nontrivial threshold [rank A<=k] has full degree, although sums for arbitrary phi may cancel.
* If n=2m+1 is 3 modulo 4, then P_{2r+1}=lambda Psi_r(m) for r<m, where lambda=±2^(m+1), and P_{2r}=2Psi_r(m)-Psi_r(m+1) for 0<=r<=m. The odd-index values are nonzero. For r<m, the two Psi terms in the even-index value have the same 2-adic valuation and odd normalized parts, so their difference in the displayed combination is odd after dividing by 2^(r(r+1)); it is nonzero. At r=m the value is -Psi_m(m+1), also nonzero. Thus every nontrivial threshold has full degree.

**All rank thresholds.** For every n>=1 and 0<=r<n, the entry-query decision-tree complexity of [rank A<=r] on Sym_n(F_2) is N=n(n+1)/2. The only thresholds not given full degree by the calculation above are n=1 mod 4 with odd r; these are pair-constant and are evasive by the theorem.

**All rank predicates in two residue classes.** If n is 1 or 2 modulo 4, every nonconstant Boolean phi(rank A) on Sym_n(F_2) is evasive, by the first two bullets. The argument does not settle arbitrary predicates when n is 0 or 3 modulo 4.
