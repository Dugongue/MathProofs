# Multiplicative complexity of fingerprint decoding

How many AND gates does it take to check one addressed bit against a compressed truth table? Consider the truth tables of multilinear polynomials on $d$ variables computed by at most $d^2$ arithmetic gates over $\mathbb F_2$. A single extension-field evaluation distinguishes these tables using $h=\Theta(d^2\log d)$ bits.

For an arbitrary $N=2^d$ bit input, the checker compares the requested bit with the corresponding bit of the unique table carrying its fingerprint. It signals a mismatch at every address if there is no such table. XORs and constants are free.

The [proof](Proof.md) eliminates $N-h-1$ AND gates and recovers a predictor for each fixed address from the remaining circuit. A sparse family of monomials then gives the unconditional bound

$$
M(H)\ge N-h+\Omega(d^2\log d).
$$

If NP is contained in P/poly, the cost is at most $N-h+d^{O(1)}$ for every valid evaluation fingerprint in the construction. A superpolynomial lower bound in $d$ on the excess above $N-h$ would separate NP from P/poly. The bound proved here does not reach that threshold or establish a lower bound above $N$.

**Status.** Written mathematical proof with [reproducible finite checks](Checks.md). No Lean formalization or claim of priority. P versus NP remains open.
