# When do all fast computations admit locally reconstructible implementations?

One may rearrange a computation entirely, switch algorithms independently at different inputs, and guess the descriptions only of sparse intermediate configurations. For deterministic time classes the resulting universal threshold nevertheless agrees with that for random access to **every** original computation's history. The equality is at a specified space budget up to constants.

## 1. Three forms of compression

Use deterministic multitape time with initially blank work tapes and a read-only input. Fix an integer $k\ge2$ and a rational $d\ge1$. Put $s=\lceil n^d\rceil$, $L=\lfloor s^2/\lceil\log_2(s+2)\rceil\rfloor$. Both time and space bounds permit machine-dependent constant factors.

**Theorem.** The following assertions are equivalent.

1. Every language in $\mathrm{DTIME}(n^k)$ is in $\mathrm{DSPACE}(s)$.
2. For each fixed machine running in $O(n^k)$ time there is an $O(s)$-space decoder of its exact configuration at every step, returning any requested symbol, head position bit or state bit given input, time and address. No extra information is supplied.
3. Every language in $\mathrm{DTIME}(n^k)$ has the following implementation property. Fix a deterministic polynomial-time computation with an extra string of at most $Cs$ bits. It may abstain, but every answer on every string must be correct. For each sufficiently long input **some** string leads to an answer along a run with checkpoint gaps at most $L$. Count start and finish as checkpoints. At each internal checkpoint a fresh code of at most $Cs$ bits describes the work tapes by a common decoder using at most $Cs$ work bits. It has access to the input, extra string, time, state, head positions, code and requested address. The constant $C$ and all machines may depend on the language. The auxiliary string and checkpoint codes need not be supplied by any effective function.

The time exponent in item 3 is unrestricted among polynomials. Soundness for all strings is essential.

**Proof.** For 1 implies 2 use the decision language of configuration bits. Pad a halted run with idle steps, and bound times and positions by a fixed polynomial clock $T(n)=O(n^k)$ large enough for this machine. With binary address data and self-delimiting parameters the valid query length is $n+O(\log(n+2))$. Simulate the fixed machine on separate tracks until the requested step, using an amortized constant-cost binary countdown. Mark origins initially and locate any requested cell by a final scan. Distances can be counted in amortized linear time. Malformed queries are checked by length and binary arithmetic. Hence the bit language lies in the same time class on its own input length. Apply 1 and supply the virtual query from the original input and logarithmic scratch. This step incurs no exponent overhead. Item 2 immediately gives 3 with empty codes, no auxiliary string and a checkpoint at every step.

For 3 implies 1 enumerate all auxiliary strings. For each, search forward from the initial blank configuration. From a verified checkpoint, one can recover any one bit at any offset up to $L$ in space $O(s)$. Indeed on explicit initial windows of radius $L$ around the fixed number of heads, a segment simulation takes $O(L)$ time. A requested cell can be marked in advance, as can a proposed final position for testing head displacement. For a work cell outside the window retain its old value. Use fixed-length padding and unary offset, so the explicit input has length $\Theta(L)$. The [Williams square-root simulation](https://arxiv.org/abs/2502.17779) therefore costs $O(\sqrt{L\log L})=O(s)$ space. Recompute every requested symbol of the virtual input as needed via the decoder or original read-only data. Its scratch adds to the simulation space. No nested old decoder is needed.

Try offsets in increasing order. Stop on halt. At each earlier offset recover the metadata and enumerate codes, comparing each proposed symbol to the recovered one throughout the polynomially bounded tape range for this run. Termination of the decoder within the space cap is checked by the configuration count with $O(s)$ counter bits. Replace the current checkpoint at the first match, discarding the old code. Early replacement cannot block a valid sequence, since any next valid checkpoint that was reachable before replacement is still reachable or already passed, and a verified code specifies exactly the true configuration. Discard the auxiliary string if no match or halt occurs within the permitted gap, or if the overall clock expires. Every returned answer is correct and some answer is found. Finitely many short lengths can be hardwired. This proves 1.

The same equivalence holds if each checkpoint code may be in error at up to $O(s/\log(n+2))$ cells. Append explicit corrections with $O(\log(n+2))$-bit addresses and enlarge the constant. Neither the total length of codes across checkpoints nor the number of corrections across the entire run is constrained to $O(s)$.

## 2. A quantitative transfer

Let $\rho(k)$ be the infimum of rational exponents $d\ge1$ for which item 3 holds. The proof gives the same infimum for 1 and 2. In particular
$$
 1\le\rho(k)\le k/2
$$
by Williams, allowing an arbitrarily small increase in exponent to absorb logarithms.

For any integers $2\le j\le k$ we have
$$
 \rho(k)/k\le\rho(j)/j.
$$
Indeed pad any input of length $n$ to length $\Theta(n^{k/j})$ with uniquely readable original data. The padded language is in time $O(N^j)$ on length $N$ by checking the format and running the original machine. Simulate its space decider using virtual padding, then apply the equivalence. This is an inequality of infima and does not drop a logarithm at an endpoint.

Let $U$ be deterministic bounded-space acceptance on a fixed binary work alphabet, with unary cap and rejection on overflow or repetition. A linear-size configuration and counter put $U$ in linear space. Write $\tau$ for the infimum of rational time exponents at least one for $U$, infinite if none exist. Then
$$
 \lim_{k\to\infty}\frac{\rho(k)}k\ \ge\ \frac1\tau
$$
with reciprocal infinity interpreted as zero.

Indeed if $U$ is in time $O(n^c)$ for rational $c\ge1$, every language in $\mathrm{DSPACE}(n^a)$ with rational $a\ge1$ lies in $\mathrm{DTIME}(n^{ac})$ by writing the fixed machine and unary cap with constant-factor slack. Use fixed binary tape conventions or encode the fixed alphabet by constant-size blocks. Unary lengths for rational powers can be computed in binary by integer roots in polylogarithmic time and written using an amortized counter. For $ac\le k$ this implies $\rho(k)\ge a$. Otherwise some admissible $d<a$ would place all of $\mathrm{DSPACE}(n^a)$ in $\mathrm{DSPACE}(n^d)$, contradicting the deterministic space hierarchy theorem. Take $a=k/c$ for large $k$, then take the supremum over admissible $c$. The hierarchy and bounded-space completeness arguments are standard, see [Arora and Barak, space complexity](https://theory.cs.princeton.edu/complexity/bookWebNov06.pdf).

Consequently even a subsequence of time exponents tending to infinity with $\rho(k)=o(k)$ would separate P from PSPACE. It suffices to find locally reconstructible implementations in the permissive sense of item 3 along that subsequence. Conversely, if P equals PSPACE, some finite $c$ works, and for every large $k$ and rational $1\le d<k/c$ a language in time $O(n^k)$ admits **no** implementation of type 3 at exponent $d$. No unconditional sublinear bound on $\rho$ is obtained here.

