# Hilbert's tenth problem over tame fields: one transfer theorem

**Status: written proof, not independently audited.**

Hilbert's tenth problem over a field K, written H10(K), is the set of existential sentences in the language of rings without parameters that are true in K. Root(K) is the set of one-variable integer polynomials with a root in K. This package collects, proves and attributes the "tame side" laws: the classes of fields where H10 is computed from explicit algebraic and local data. Nothing here uses computation; all arguments are written proofs.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | K PAC, any characteristic: H10(K) ≡_tt Root(K); H10(K) depends only on the algebraic part of K. The imperfection degree is invisible | Proved here; isomorphism invariance known in substance (Fried–Jarden) |
| 2 | K PAC with constants from a finitely generated subfield E, K/E separable: H10_E(K) ≡_T Root_E(K) | Proved here (uses standard constructive algebra) |
| 3 | Same without separability: false. Two PAC fields with the same roots over E = F_p(s,t) differ on ∃z,w (w^p − s z^p = t) | Counterexample, proved here |
| 4 | K pseudo-S-closed (orderings and p-valuations of p-rank one, finitely many p; includes PAC, PRC, PpC, real and p-adically closed fields, fields of totally S-adic numbers): H10(K) ≡_tt LData(K), the algebraic part of K together with the places of it under the local closures of K | Proved here |
| 5 | For every set C of primes there is a PRC field K with Root(K) computable and H10(K) ≡_T C | Proved here. Refutes "PRC ⇒ H10 ≡ Root", "large ⇒ H10 ≤_T Root" and "H10 ≤_T Root′" outside algebraic fields |
| 6 | Equicharacteristic henselian K with residue field k: H10(K) ≤_T H10(k); equality of sets if k is large; H10(K) does not determine H10(k) | First part known (Anscombe–Fehm 2016); rest proved here |
| 7 | Mixed-characteristic analogue of 6 | False: Dittmann's example (known) |
| 8 | H10(F(X)) = H10(F) when X(F) is Zariski dense; sandwich law; Frac(k[[x_1..x_n]]) for k large; Frac(Q[[x,y]]); Frac(Z_p[[x]]) | Proved here (elementary; the F(t) case is folklore) |
| 9 | Tame transfer theorem: towers of henselian fields over a large bottom field, intermediate fields and function fields all have the H10 of the bottom; with a pseudo-S-closed bottom this is LData of the bottom | Proved here (composition of 1, 4, 6, 8) |
| 10 | Decidable H10 does not imply large | C(t), R(t) (plain language), proved here; full theory: Johnson–Ye (known). Algebraic and with-parameter versions open |
| 11 | If Q^solv is PAC then H10(Q^solv) is decidable. Q^ab lies outside every reduction known | Conditional / open |
| 12 | F_p((t)) with a constant for t; deeply ramified henselian algebraic fields | Known conditional results, open |
| 13 | Algebraic pseudo-S-closed K: is LData(K) ≤_T Root(K)? | Open; ≤_T Root(K)′ proved |

## What is known and what is new

Known and cited: the existential Ax–Kochen–Ershov principle of Anscombe–Fehm; Pop's characterisation of large fields as those existentially closed in K((t)); the decidability of real closed, p-adically closed and totally S-adic fields (Tarski; Ax–Kochen, Ershov; Fried–Haran–Völklein, Ershov, Fehm); isomorphism invariance of the existential theory of PAC fields (Fried–Jarden); Dittmann's mixed-characteristic example; the Johnson–Ye decidable non-large field; Frey's theorem that Q^ab is not PAC.

New, as far as the literature search went: the explicit truth-table equivalence H10(K) ≡_tt LData(K) for pseudo-S-closed fields together with the two existential formulas that make the local datum visible (Theorem 4); the independence of the local datum (Theorem 5), with its three consequences; the inseparable-parameter counterexample in the exact form of Law 3; and the packaging of Laws 1, 4, 6 and 8 into a single transfer theorem (Theorem 9).

## Open questions

1. Is there a non-large algebraic extension of Q with decidable H10?
2. For an algebraic pseudo-S-closed field K, is LData(K) ≤_T Root(K)?
3. For henselian K with non-large residue field k, is H10(k) ≤_T H10(K)?
4. With constants from an imperfect subfield E, is Root_E(K) plus the p-independence data of E inside K enough to compute H10_E(K) for PAC K?
5. Is Q^solv PAC (which would make H10(Q^solv) decidable)? Is Q^ab large, and is there a local-global principle over Q^ab that would place it under Theorem 4?
6. Mixed characteristic: which ramification hypotheses restore Law 6?

## Credits

Anscombe, Fehm (existential AKE, diophantine valuation rings); Anscombe, Dittmann, Fehm and Denef, Schoutens (F_q((t)) with uniformiser); Pop (large fields; totally S-adic fields; henselian implies large); Prestel (PRC fields); Fried, Jarden (PAC fields); Frey; Weissauer; Dittmann; Johnson, Ye; Kartas; Bary-Soroker, Fehm (open problems on ample fields); Tarski, Ax, Kochen, Ershov, Macintyre.

Full statements and proofs: [Proof.md](Proof.md).
