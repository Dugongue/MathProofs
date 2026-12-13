# Sparse fingerprint decoding and address permutations

How much nonlinear computation is needed to recover a bit from a linear fingerprint? We count binary AND gates, with XOR, constants and reuse free. The [setup](Setup.md) defines the class of $N=2^d$ bit truth tables of multilinear polynomials with arithmetic circuits of size at most $d^2$. An extension-field evaluation gives an injective fingerprint on that class with $h=\Theta(d^2\log d)$ bits.

## Exact recovery with one linear dependence

Suppose a linear fingerprint distinguishes all binary words of weight at most $t$, and its matrix has a one-dimensional kernel. Recovering the whole word costs exactly

$$
2t-\operatorname{popcount}(t)
$$

AND gates. Every individual linear label that changes along the kernel has the same cost. The proof solves a partial majority problem in which the middle Hamming layers can be filled in arbitrarily. For $t=2^j-1$ the AND count approaches twice the minimum degree. [Sparse lists and opposite balls](Sparse.md)

## Which bounds apply to which task?

* **Original checker.** Given a table and an address, compare the selected bit with the unique valid table having the same fingerprint. Signal a mismatch everywhere on empty fibers. The [occupancy argument](Addresses.md) gives at least $N-(1/4+o(1))h$ ANDs at the specified width. Whether this checker always needs more than $N$ remains open.
* **Permuted addresses.** The same valid tables and fingerprints admit a polynomial-size rule that swaps two addresses depending on the fingerprint. The resulting checker needs at least $N+d-2-k$ ANDs, where $k\sim d/\log_2 d$. The bound exceeds $N$ for large $d$. The proof also bounds how far this degree method can go. [Address permutations](Addresses.md)
* **Simultaneous requests.** Write $r=N-h$. For $m$ addresses supplied in parallel, the cost is at least $r+\min(m,r)-2+2t-\operatorname{popcount}(t)$ for a suitable $t=\Theta(h)$. This holds even if the answers outside occupied fingerprints are unrestricted. [Joint recovery](Joint.md)
* **Modified fingerprint.** Replacing one coordinate by a checksum can encode arbitrary labels on a common list. This gives a counting lower bound above $h$ for a fixed address, with extra information stored in the checksum. [One-coordinate changes](Checksum.md)

## Scope

The exact sparse list has a matching upper bound at most $h$. The modified fingerprint and the permuted checker answer different questions from fixed-address prediction for a single unmodified evaluation. A lower bound above $h$ for that original scalar prediction problem remains open here.

Under $\mathrm{NP}\subseteq\mathrm{P/poly}$ the original addressed cost is at most $N-h+d^{O(1)}$. None of the results proves a superpolynomial excess in $d$ for a single family meeting this hypothesis. P versus NP remains open.

These are written mathematical proofs with [finite checks](Checks.md). There is no Lean formalization or claim of priority.
