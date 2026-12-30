# Isomorphism certificates on overlapping pieces

**Status.** AI-assisted informal proofs for review. The results cover restricted domains and sharpen the remaining question. General GI membership in UP and coUP remains unresolved here.

* [Theorems 1 and 2](Join.md) combine exact local cosets in time polynomial in the smaller relative index on an overlap. Yet the full unambiguous negative-certificate problem persists for joining just two star forests, even with the common automorphism groups supplied.
* [Theorem 3](Tree.md) uses a binary tree of partial maps modulo a proposed group. Checking the whole procedure on the target first forces a unique group certificate.
* [Theorem 4](OneSide.md) enumerates maps on only one side and transports neighborhood classes on the other. It avoids a factorial orbit on the matching example.
* [Theorem 5](Kernel.md) gives sufficient conditions for an order-$p$ translation to centralize the phase kernel. Bounded repetition of transitive types then gives a polynomial exclusion algorithm.
* [Theorem 6](Rigid.md) reduces the bounded-base supplied-group problem to rigid GI by using tuple orbits and their extensions.

The starting point is [exclusion of a single prime translation](../PrimeShiftCertificates/Shift.md). The negative side still requires a general method to rule out compatible maps when orbit searches are large. Even with a trivial kernel there may be many partial maps. Neither small local rank-width nor knowing the exact order of the common group bounds the cost of reconciling them.
