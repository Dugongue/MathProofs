# Two queries versus one across all polynomial time exponents with reconstructible traces

Use the fixed universal multitape convention of [Long intervals without succinct checkpoints](Checkpoints.md), with one extra write-only query stream, one reply bit and at most one call. For $d\ge2$ put $s=n^d$ and $L=\lfloor s^2/\lceil\log_2(s+2)\rceil\rfloor$. Advice is limited to $s$ bits. Run the computation with each of the two hypothetical replies. Retain an input if both computations halt by $2^s$, the query length is at most $n^{2d}$, and each computation has no checkpoint gap exceeding $L$. Include the hypothetical reply, the query status and the number of emitted bits as free metadata. The emitted bits are unavailable for rereading. If there is no query the two computations coincide.

**Theorem.** There exist two languages in space $O(s)$ complete for PSPACE under deterministic logspace many-one reductions such that two parallel queries to the second decide the first in linear time on a multitape machine. Yet for every fixed one-query program at all sufficiently large lengths, uniformly in its advice, on the $m>0$ retained inputs its absolute advantage over chance is at most

$$
 n^{O(1)}\left(m^{-1/8}+(2^{n/4}/m)^{1/4}\right).
$$

In particular an exact one-query reduction with the stated length and advice bounds, running in **any** polynomial time, must on all but at most $2^{n/4}n^{O(1)}$ inputs have a gap longer than $L$ on at least one hypothetical branch. The branch need not be the one followed with the true answer. The same pair of languages satisfies the unrestricted fast one-query lower bound of [the two-query construction](Lifting.md).

## Proof

Add a second class of rows to both sign selections of Section 4 of the two-query construction. Use the checkpoint verifier to determine retention, the two hypothetical outputs and the emitted query, one requested bit at a time. A segment can count emitted bits and report a designated one by an amortized linear scan or by recording the segment output on a fresh tape and scanning after the segment. The outer simulation combines counts and accumulates the desired bit. The write-only output never needs to be supplied to a new segment. The reply convention is a fixed flag. Thus the explicit segment time remains $O(L)$ and the virtual input simulation uses $O(s)$ space. Counters even for rejected traces fit this space. Compare two queries by recomputation. A query longer than the cap is detected by its count.

Set both coefficients in the expression $c(x)+a(x)B(f(x))$ to zero on discarded inputs, using a dummy query. Thus the original first signing is applied to the masked constant rows and masked fibers indexed by representatives. Program descriptions through length $s$ and advice through length $s$ still give only $2^{O(s)}$ rows. The second signing at target length $l$ can again process all source lengths $n\le4l$ in space $O(l^d)$, evaluating the first signing but never depending on any second signing. The proof of exact two-query recovery uses only the defining product identity and is unchanged.

Here are details of the loss for a partial domain. Before the sparse overwrites, the constant correlation is bounded by $n^{O(1)}m^{3/4}$ and each fiber of size $q$ within the retained domain contributes at most $n^{O(1)}q^{3/4}$. For the source overwrites add at most $2^{O(\sqrt n)}$ to the total absolute error. We may assume $m\ge 2^{n/4}$ since otherwise the claimed estimate is trivial. The vector of signed fiber sums then has one-norm at most $m$ and two-norm at most $n^{O(1)}m^{3/4}$ by summing the squares. For each long target length the four signed terms of the second signing increase the two-norm by at most two. The weighted signing bound therefore gives at most $n^{O(1)}m^{7/8}$ correlation per length. There are polynomially many lengths. Short targets and overwritten target columns together contain at most $O(2^{n/4})+2^{O(\sqrt n)}$ strings. By Hölder's inequality the sum of the $q^{3/4}$ over these fibers is at most their number to the one-quarter power times $m^{3/4}$. Dividing the combined estimates by $m$ proves the bound.

The result fixes a space exponent while allowing all polynomial time exponents for the restricted reductions. Unrestricted long stretches of configurations without short bounded-space decoders are outside its scope.

