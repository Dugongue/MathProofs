# Exact path bits and comparison counts

We give two applications of [Cheraghchi and Lyu (CL)](https://hexagonmath.org/2612.12960v1). The first separates the bit representation issue from the time bound. The second gives a deterministic test on unmarked pairs of tensors. Its contractions can use different intermediate ranks and different orders at different primes. Both simulations use the preliminary results specified in [Network](Network.md). The combinatorial encoding and modular reductions are independent of those results.

## 1. Realizing quotient parity by a binary bit

Let $z$ denote a stabilizer order or the positive count of [Digit](Digit.md). Use one binary string of length $b$ for the matrices, choosing canonical fixed-width coordinates and rejecting invalid strings. Checking the target set means one membership test. It does not create a target-label witness. Thus $z\le2^b$. To read $\lfloor z/Q\rfloor\bmod2$, with $Q=q^m$, take
$$
       k=b+\lceil\log_2 Q\rceil+2,\qquad a=\lceil 2^k/Q\rceil .
$$
Guess an additional $k$ bits and require the represented integer to be below $a$. This uses $Q\ge2$. The new accepting count is $az$ and
$$
        0\le az/2^k-z/Q\le 2^b/2^k<1/Q .
$$
Since $z/Q$ lies on the mesh $1/Q$, even at exact divisibility the two floors agree. This is **one** accepting-count bit. It does not require approximating a real threshold or knowing any stabilizer order.

With a fixed multitape verifier, deterministic work between guesses and a supplied polynomial time horizon $T$ covering every path and at least the input length, [CL, Corollary 5](https://hexagonmath.org/pdf/2612.12960v1) therefore suffices in space $O(T/\log(2+T))$. One may also use Theorem 4 directly by reading the $b+k$ guess bits first on every path and shifting the requested bit by $T-(b+k)$ to account for unused bits. This is a deterministic space bound. A polynomial horizon does not yield a polynomial-time unambiguous verifier this way.

## 2. A test using ranks of intermediate tables

Use the full bit length $N$ of the two dense tensors, field and any prescribed determinant equations. Fix a polynomial $P$ allowing tables of at most $P(N)$ entries, a polynomial budget of local transformations and a deterministic polynomial-time rule for selecting them. All its choices can use the actual tables. No bound below is an assumption about finding an optimum. We give particular rules after the proof.

**Theorem 2.** Assuming the [contraction inputs](Network.md), the following is a polynomial-time test, with exact deterministic polynomial-time comparison counts on passing instances, including zero. It works for ordinary and SL comparison and arbitrary simultaneous prescribed products of determinant powers.

1. Form the local network below. For each of the specified outer primes independently, perform the chosen sequence of table operations, retaining the scalar factors. It is permitted to return immediately with a known residue at a prime.
2. Erase singleton wire alphabets before taking the remaining connected components. Let $w$ be the total remaining bit width there. Either of these conditions suffices, with fixed constants. In each case the incident bound is $O(\sqrt H)$.
   * $w\le H$ with $H$ a constant multiple of $\log(2+N)\sqrt{\log\log(4+N)}$.
   * $w\le H$ with $H$ a constant multiple of $\log(2+N)\log\log(4+N)$, bounded simple degree and the pattern condition of [Network, Corollary 2](Network.md), in an order and coloring selected by the rule. The direct hierarchy test in Section 6 there is also sufficient in place of the pattern condition.
3. Require success on every remaining component for every outer prime. Width is per component and per prime. In particular the same entry need not vanish at two different primes.

There is a total version returning a distinct symbol for failed tests. The associated languages, rejecting outside the test, are in $\mathsf P$. The result is about a test on the pair in its given bases. It does not require a decomposition or a marked correspondence as additional input.

**Local network.** Work with bit wires, or with a finite alphabet of size $r$ at cost $\lceil\log_2 r\rceil$ by rejecting out-of-range codes. The three matrix strings use exactly $b$ bits in all. Require field elements in their unique encoding, invertibility, tensor equality in the given action and the prescribed determinant equations. A deterministic polynomial-size Boolean circuit suffices, for example by arithmetic in the supplied field and elimination with first available pivots, and binary powering for the characters. There is no extra determinant sign choice or choice of pivots. Put a truth table at each bounded fan-in gate, copy bits by equality trees, supply constants and force the final acceptance bit. Every comparison has exactly one internal assignment and every accepting assignment gives one comparison. Thus the integer contraction is the required count.

Use enough distinct primes $\ell$ of $O(\log N)$ bits that their product exceeds $2^b$. For instance take $b+1$ distinct small primes as in CL Lemma 32. For each work over $\mathbb F_\ell$ on **counts**. The field encoded by the tensor input never changes. This includes primes equal to its characteristic.

**Local operations.**

* Merge any chosen group of tables by summing over their internal wires when both the enumeration and its explicit output fit the polynomial budgets. Loops are local sums. Bundle parallel wires by taking a product alphabet.
* On an edge joining two distinct vertices, arrange the endpoint tables as matrices $A(u,i)$ and $B(i,v)$ with all other incident ends left open. Let $r$ be the rank of $M=AB$ over $\mathbb F_\ell$. For zero rank the contraction vanishes modulo this prime. Otherwise take a deterministic rank factorization $M=CD$ of inner dimension $r$, for instance by first independent columns, and replace the endpoint tables by $C,D$. This agrees at **every** open assignment, even when some of those ends will be identified later. The new alphabet has size $r$. For $r=1$ remove the edge entirely, leaving the two vector factors. Old dimensions were polynomial so the intermediate matrix can be formed in polynomial time.
* A table may itself be split by the same rank factorization at any specified bipartition of its ends. Only moves within the stated budgets are used. All ranks are ranks of explicit local arrays. There is no request for the rank of an implicitly contracted global table.

These operations preserve the indicated residue. Lift the final tables to integers between zero and $\ell-1$ and use Theorem 1 of Network on the lifted components. Equivalently this is the inner reconstruction of its Section 4 for a specified outer prime. Reduce each answer modulo $\ell$ before multiplying the components and omitted scalars. In particular one must not run inner-prime rank tests on the lifts and assume they give the outer ranks. Chinese remaindering recovers the answer, which lies in $[0,2^b]$.

All logarithmic cutoffs can be rounded by taking binary bit lengths, and using the next integer square root where needed. This changes only fixed factors. Check degrees and all forbidden patterns explicitly. This proves Theorem 2. $\square$

**Examples of rules.** Work in gate order, with ties settled by the original vertex indices. In each pass bundle parallel edges and factor every remaining edge that offers an alphabet decrease. Then contract the affordable neighboring pair with smallest external alphabet product, if any, retaining its earlier index. Stop at the fixed budget or at a pass making no change. A rule may instead try a polynomial list of orders and budgets, for instance forward and backward passes starting in each slot order, taking the first successful one **at each prime**. None of these decisions uses a guessed successful sequence.

At a common interface the rank operation can be stronger than counting the number of distinct compatible strings. For example if $A(u,i)=a(u)c(i)$ and $B(i,v)=d(i)b(v)$, every interface string can contribute but the interface disappears at once, with scalar $\sum_i c(i)d(i)$. More generally, taking $A=\begin{pmatrix}1&1\\1&-1\end{pmatrix}$ and $B=I$ gives rank one in characteristic two and two at every odd prime. Local ranks concern representations of the counts, so positivity of the original gate tables is unnecessary after the first operations.

## 3. Combining exact local counts with contraction

The local tests need not be individual Boolean gates. Suppose a deterministic preprocessing divides the equations and variables into regions, with a specified list of shared variables and all remaining variables private to one region each. Each equation is assigned once. For fixed values of the shared variables at that region, use its exact count of private completions as its table. Shared variables occurring more than twice can be linked by equality trees. In particular a pencil equation on private spaces with specified values on all shared maps can be absorbed as a single table when its local count is available. An unrestricted private endpoint pair with a fixed slice transformation uses the module calculation and determinant fibers in [Ordered, Section 5](Ordered.md).

If each region has polynomially many boundary assignments, all those tables can be formed explicitly. For each global assignment the number of private completions is the product of the entries, since private variables are disjoint. Summing over the boundary proves equality to the original count. With unique polynomial-time regional computations, including on all infeasible assignments, the entire test and count have a unique polynomial transcript on the domains of Theorem 2. Require a fixed deterministic partition or one recovered by a total uniquely verified computation. There is no existential choice of a partition in this assertion.

The roles of the two savings are different. A component with $\Theta(\log N\log\log N)$ independent binary wire positions has a superpolynomial number of raw assignments. The ordered bound handles this budget even with interleaving wires when the indicated pattern tests pass. Nothing here shows that every tensor pair admits such a contraction.
