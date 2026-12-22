# Split Laurent tails at all odd moduli

Put $S=\mathbb Z((u))$, $S_m=(\mathbb Z/m)((u))$. For either ring $R$ let $C(R)$ denote sequences whose lowest exponents tend to infinity (zero has order infinity), and $T(R)$ their quotient by sequences of finite support.

Let $M$ be a complete separated commutative filtered $S$-algebra with continuous operations and dense $S$-submodule $A$. Use an exhaustive decreasing integer filtration with $u^a F^b=F^{a+b}$ and each level stable under integral power series. Suppose

* $x_i\in A\cap F^{-b}$ for one fixed $b$ and all positive $i$, with $x_i x_j=0$ for every pair.
* Odd integers $d_j>1$ form a divisibility chain eventually divisible by every odd modulus. There are $S$-linear tests $D_j:M\to S_{d_j}$ with output order at least $a-c$ on $F^a$, uniformly in $j,a$. Each member of $A$ tests zero eventually.
* $D_j(x_i)$ equals the Kronecker delta.

**Theorem.** For every odd $m>1$, $T(S_m)$ splits off $B_m=M/(A+mM)$ compatibly under reduction. In the inverse limit of the $B_m$ a direct summand is

$$
 C(S)/\{f\in C(S):\text{ for each odd }m>1,\ f_i\in mS\text{ eventually}\}.
$$

Every element of this summand lifts to $M$, with all the indicated lifts mutually annihilating. Quotients are algebraic module quotients.

**Proof.** Send a sequence to $\sum_i \widetilde f_i x_i$ modulo $A+mM$, lifting coefficients integrally without decreasing order. The bound on $x_i$ gives convergence. Two lifts differ by $m$ times a null sequence since coefficientwise exact division preserves order. Finite changes land in $A$. This also gives linearity and compatibility. Products vanish by continuity.

Conversely reduce $D_j(z)$ modulo $m$ where possible, filling earlier places with zeros. Given $N$, approximate $z$ by a member of $A$ modulo $F^{N+c}$. After its last nonzero test every output has order at least $N$. Thus the sequence defines a tail. Its class kills $A+mM$ and commutes with reduction since discarded prefixes are finite. Continuity and the diagonal equations give the identity on tails.

Take limits of these sections and retractions. To identify the limit of tails, restrict to the cofinal chain of successive products of odd integers starting at three. Choose representatives $g^{(r)}$ at each level $r$. Inductively modify finitely many entries of the next representative to lift the preceding one exactly, possible by compatibility modulo finite support. Choose strictly increasing cutoffs $N_r$ beyond which (inclusively) $g^{(r)}$ has order at least $r$. On $N_r\le i<N_{r+1}$ lift its entries integrally preserving order, with zero before $N_1$. This single null sequence represents every prescribed tail. The kernel is exactly the displayed denominator. Summing against the $x_i$ proves the lifting assertion.

For instance $(u^i d_i)_i$ disappears despite infinite support. Conversely partition the indices into infinite sets $I_n$. Setting $f_i=u^i a_n$ on $I_n$ embeds $\prod_n\mathbb Z$ in the summand, since a nonzero coordinate survives some odd modulus infinitely often.

**Coupled tests.** Replace the diagonal equations by finite consecutive blocks with common modulus per block, zero responses across blocks and response matrices admitting left inverses over the respective Laurent rings with entry orders uniformly bounded below by $-h$. Apply these inverses to the test vectors. The new bound is $c+h$ by the minimum inequality for orders, independent of block size. Eventual vanishing persists since only finitely many blocks meet a finite support. This proves the conclusion for unbounded block sizes, including upper bidiagonal blocks with diagonal one and superdiagonal $u$, whose finite geometric inverses allow $h=0$.
