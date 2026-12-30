# When can a square automorphism order be verified uniquely?

**Status.** AI-assisted informal mathematical proofs for review. These results give unconditional algorithms on stated domains and an exact restricted target. They do not establish unrestricted SquareAut in UP or GI in UP and coUP. No priority claim is made.

Write $a(X)=|\operatorname{Aut}X|$. SquareAut asks whether $a(X)$ is an integer square. The [order-bit equivalence](../GraphIsomorphismAndOrderBits/Order.md) makes a universal UP verifier for this language sufficient and necessary for joint GI membership in UP and coUP.

## Results

| Proof | Main consequence |
| --- | --- |
| [Compression](Compression.md) | One graph quotient preserves the entire order up to an explicit factor. For every prime $p$ its size is at most $2p\,\nu_p(n!/a(X))+s_p(n)$, where $s_p$ is digit sum. This gives a polynomial-time high-symmetry case. |
| [Unique tables](Unique.md) | A quantitative test for missing automorphisms uses the loss of tuple orbits under a proper overgroup. A gcd test combines certified stabilizers. For any fixed polynomial budget the resulting square and nonsquare sublanguages are in UP. |
| [One large prime](Prime.md) | Even on prime graphs of diameter two with an odd number of spanning trees and connectivity at least $N/2-1$, the promise $a(X)=u^2$ versus $p u^2$ for a supplied prime $p>N^{1-\epsilon}$ and $p\nmid u$ retains the entire unambiguous negative-certificate question. |
| [Local groups](Local.md) | For locally regular orbit actions with bounded repetition of each point stabilizer and bounded local generator count, the full group has a unique verifiable table on the promise. The generator bound drops in the abelian case. A separate one-pin rule works without that promise. |

## Combining the tests

The unknown in each certificate is a single permutation group on the labeled input vertices. Its encoding is fixed by that group. The verifier can try compression with a polynomial cutoff, the orbit tests, and then a fixed deterministic choice between the one-pin and gcd steps. It never guesses which proof method succeeds. At a pin it computes the proposed child group from the parent. Acceptance forces the root table to describe the full group. Its order can then be read from the table.

This approach separates soundness and unambiguity from completeness. A polynomial budget gives a sound verifier with at most one witness on every input, but on some inputs no successful derivation is guaranteed. In particular the verifier cannot declare a group complete simply because it found no enlargement. The large-prime theorem specifies a narrower family on which a successful general argument would suffice.

The proofs cite their algorithmic inputs individually. The specialized use of the recent permutation-group closure preprint in Theorem 3 is optional. The compression, large-prime reduction and local normalizer calculation do not depend on that preprint.
