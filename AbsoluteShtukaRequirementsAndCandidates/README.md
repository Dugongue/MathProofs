# What an "absolute shtuka" has to be

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

An announcement (L. Alpöge and coauthor, December 2026) lists effective abc, Szpiro, Mordell, Vojta, Zilber–Pink,
ERH/Artin/Dedekind "via Stepanov", and "a plausible candidate notion of absolute shtuki", all from one proof whose
key was "the right definition". Only Lean statements were released. This package asks what that definition must
do, kills several candidates, and proposes the most constrained one. Details in [Proof.md](Proof.md).

## Results

| item | statement | status |
|---|---|---|
| Constants | Released arithmetic BMY / Szpiro / abc constants (2g-2, 4g+2, 6, 1, with log disc in the role of 2q-2) are exactly the characteristic-0 function-field Kodaira–Spencer constants | KNOWN comparison |
| F1 | No non-zero additive derivation on O_F; a polynomial-defect absolute derivative is a Frobenius lift (Joyal, Buium) | KNOWN |
| F2 | Perfect (perfectoid, characteristic-one) settings have Frobenius but no derivation | KNOWN; tension between the two jobs |
| F3 | Fermat-quotient Wronskian a·δ_p b − b·δ_p a = ab(a^{p−1} − b^{p−1})/p: the λ-structure of Z alone is degenerate | PROVED; KILLED as source |
| F4 | Borger and Durov self-products Z ⊗_{F_1} Z collapse to Z | KNOWN; KILLED as surface |
| F5 | [n]_q = Σ C(n,k+1)(q−1)^k: the λ-operations of Z are the Taylor coefficients of q-integers; n' = C(n,2) = −δ_2(n) | PROVED |
| F6 | log Φ_n(1) = Λ(n): on Spec Z[q], (q=1 · Φ_n=0) = Λ(n), so ψ(x) is an intersection number of the diagonal with Frobenius preimages | KNOWN identity, new reading |
| F7 | θ∘F_m^* = m F_m^*∘θ (θ = q d/dq, F_m: q ↦ q^m) gives Cartier d∘F = 0 in char p, Fontaine's Nφ = pφN p-adically, the scaling relation archimedeanly | PROVED; proposed core relation |
| F8 | Prismatization has a Frobenius and a Sen operator along the leg at each p; Habiro/q-de Rham glues primes and q = 1 | KNOWN |
| F9 | Arithmetic KS vanishes exactly on Frobenius-liftable objects; over number fields everything relevant is non-isotrivial | KNOWN; predicts no exceptional sets |
| F10 | Height/degree mismatch kills Mason transported along the q-line | KILLED |
| Definition | Bundle on a Habiro-type stack "Spec O_F ×_{F_1} Spec O_F" with Adams Frobenii φ_m, a log-connection N with Nφ_m = mφ_mN, legs at q = 1, Hodge metric at infinity; residue of N = absolute Kodaira–Spencer | RECONSTRUCTION, ~0.40 |

## Known versus new

Known: function-field Szpiro and Bombieri–Stepanov, Buium's p-derivations, Borger's λ-rings, prismatization,
Habiro cohomology. New here: the observation that the released constants pin down a Kodaira–Spencer proof; the
reading of ψ(x) as a diagonal/Frobenius intersection on Spec Z[q]; the single relation Nφ_m = mφ_mN unifying the
Cartier input of Stepanov with Fontaine's monodromy relation; the candidate table with kills; the interface axioms
(trace, Riemann–Roch, Cartier, Kodaira–Spencer) isolating where the definition is load-bearing.

## Weakest step

Interface axioms A2 (an F_1-Riemann–Roch with height control) and A3 (Cartier-type divisibility with sup-norm
control) are assumed, not constructed; the whole Stepanov side rests on them.

## Open questions

Does any existing construction (Scholze's analytic Habiro stack, Connes–Consani absolute curve) satisfy A2? Is the
released κ equal to ω² up to O(1) in its exact normalisation? Does the transported argument reproduce Szpiro's
characteristic-p inequality with its Frobenius-height term when specialised to F_q(t)?

## Credits

L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz. Classical
inputs: Szpiro, Parshin, Vojta, Bombieri, Stepanov, Buium, Joyal, Borger, Durov, Fontaine, Faltings, Bhatt–Scholze,
Bhatt–Lurie, Fargues–Scholze, Scholze, Garoufalidis–Scholze–Wheeler–Zagier, Connes–Consani, Deninger, Tan.
