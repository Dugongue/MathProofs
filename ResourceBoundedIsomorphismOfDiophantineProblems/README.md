# ResourceBoundedIsomorphismOfDiophantineProblems

**Status: written proof, not independently audited.**

Myhill's theorem makes every Σ₁-complete problem computably isomorphic to the halting set. How far down does this collapse go for Hilbert's tenth problem and its relatives, under explicit natural encodings? All the way to first-order (Dlogtime-uniform AC⁰) isomorphisms. It stops at a point that is not a resource bound: the convention that the output length of a map depends only on the input length. Under that convention no isomorphism theorem of any strength holds, because the exact census of yes-instances at each length becomes an invariant. A second stop is a real encoding effect. For fixed-shape equations with unary coefficients the collapse stops at polynomial time, because that encoding is polynomially sparse.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | A universal representation with the parameter only in the constant term: w ∈ K₀ ⟺ ∃z ∈ Z^m, R(z) = val(1w), with R(0) = 0 (m = 15 via Sun's 11 unknowns) | PROVED (elementary variant of Putnam's positive-value form) |
| 1.2 | Fixed-shape single-equation H10 over Z with binary coefficients is complete for the c.e. sets under Dlogtime-uniform projections (the input bits are copied into the constant term) | PROVED |
| 1.3 | Systems over any computable ring with a positive-existential interpretation of (N, +, ·) are projection-complete (Horner chain whose only input-dependent coefficients are bits). This covers Z, every O_K, polynomial rings in characteristic 0, the product fragments H_n above the universal threshold, and Q assuming Bhargava–Burungale (arXiv 2611.16130) | PROVED (given the cited Diophantine definitions) |
| 1.4 | All of these encodings and K₀ are pairwise isomorphic by first-order (Dlogtime-uniform AC⁰) isomorphisms, hence by logspace and polynomial-time isomorphisms | PROVED from Agrawal's uniform AC⁰ isomorphism theorem |
| 2.1 | A bijection of {0,1}* whose output length depends only on the input length is length-preserving | PROVED (elementary) |
| 2.2 | Such isomorphisms preserve the census at every length | PROVED |
| 2.3 | For every projection-complete A, A and its one-bit padding {0,1}·A are first-order isomorphic, but not isomorphic by any length-determined bijection, even a non-computable one | PROVED |
| 3.1 | Fixed shape with unary coefficients is 1-complete (computably isomorphic to K₀) but polynomially sparse, so not p-isomorphic to K₀ | PROVED |

## Known versus new

Known and cited: the Berman–Hartmanis theorem. The isomorphism and gap theorems of Agrawal–Allender–Rudich and of Agrawal–Allender–Impagliazzo–Pitassi–Rudich. Agrawal's uniform theorem: for classes closed under TC⁰ reductions, complete under u-uniform AC⁰ reductions implies u-uniformly AC⁰-isomorphic. The DPRM theorem and Putnam's positive-value representation. Myhill's theorem. The application to the c.e. sets is routine once the reductions are shown to be first-order.

We did not find the following in the literature: the projection-completeness of fixed-shape equations through the constant term (1.1–1.2), the projection form of the Horner chain for rings interpreting arithmetic (1.3), the length-convention boundary (2.1–2.3) as a statement about where the isomorphism collapse stops, and the unary/binary dichotomy at fixed shape (3.1). Each is short. Lemma 2.1 is elementary and probably folklore.

## Weakest step

Corollary 1.4 depends on Agrawal's Theorem 7.1. We read its statement and closure hypothesis in the journal version but did not re-derive the proof. Theorem 1.3 uses the cited Diophantine definitions of Z: Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman for rings of integers, Denef for polynomial rings, and Bhargava–Burungale for Q.

## Open questions

- Can the isomorphisms be taken of depth two for these particular sets? (Agrawal–Allender–Impagliazzo–Pitassi–Rudich show that depth two fails in general.)
- Is fixed-shape H10 with unary coefficients complete under polynomial-time many-one reductions?
- Positive characteristic. For F_q(t) the known proofs interpret (N, +, |_p), and we did not check a projection reduction.

## Credits

L. Berman, J. Hartmanis; M. Agrawal, E. Allender, R. Impagliazzo, T. Pitassi, S. Rudich; J. Myhill; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich; Z.-W. Sun; P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; J. Denef; M. Bhargava, A. Burungale.

Files: Proof.md.
