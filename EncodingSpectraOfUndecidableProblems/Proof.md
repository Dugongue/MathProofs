# Proofs

## 0. Definitions

An *instance space* is an infinite decidable set I with a computable bijection ν : N → I (a *numbering*). A problem is a subset P ⊆ I. Densities are taken in the numbering: for S ⊆ N,

ρ_N(S) = |S ∩ [0, N)| / N,  ρ̲(S) = liminf ρ_N(S),  ρ̄(S) = limsup ρ_N(S),

and ρ(S) is the common value when they agree. Through ν, P becomes the set A = ν⁻¹(P) ⊆ N; an *encoding* of P is any computable bijection ε : N → I, and the encoded problem is ε⁻¹(P).

For A ⊆ N (Jockusch–Schupp; Downey–Jockusch–Schupp; Hirschfeldt–Jockusch–McNicholl–Schupp):
- a *correct partial algorithm* for A is a partial computable φ with values in {0,1} such that φ(x) = χ_A(x) whenever φ(x) halts;
- A is *generically computable* if some correct partial algorithm has ρ(dom φ) = 1;
- α(A) = sup { ρ̲(dom φ) : φ correct partial algorithm } (generic computability bound);
- A is *absolutely generically undecidable* if every correct partial algorithm has ρ̄(dom φ) = 0;
- A is *coarsely computable* if there is a total computable f with ρ({x : f(x) ≠ χ_A(x)}) = 0.

A correct partial algorithm is the same thing as a pair of c.e. sets U ⊆ A, V ⊆ N \ A (U = φ⁻¹(1), V = φ⁻¹(0)); dom φ = U ∪ V. (Jockusch–Schupp.)

Fix R = { j² : j ≥ 0 } (decidable, density 0, ρ_N(R) ≤ N^{−1/2} + 1/N), let s(j) = j² enumerate R, and let r : N → N \ R be the increasing enumeration of the complement. When a faster rate is wanted one may take R = { 2^j } instead; nothing below depends on the choice except the error rates.

## 1. Spreading

**Lemma 1.** For S ⊆ N and any T ⊆ R put Q = r(S) ∪ T. Then ρ̲(Q) = ρ̲(S), ρ̄(Q) = ρ̄(S); Q is generically computable iff S is; α(Q) = α(S); Q is coarsely computable iff S is; and Q is absolutely generically undecidable iff S is. (T ⊆ R is arbitrary; only ρ(R) = 0 is used.)

*Proof.* Let M(N) = |[0,N) \ R| = N − O(√N). Then |r(S) ∩ [0,N)| = |S ∩ [0, M(N))| and |Q ∩ [0,N)| differs from it by at most |R ∩ [0,N)| = O(√N). Dividing by N and using M(N)/N → 1 gives the density statements. A correct partial algorithm φ for S gives φ′(r(n)) = φ(n), φ′ undefined on R; then dom φ′ = r(dom φ) and the densities agree. Conversely, from φ′ for Q put φ(n) = φ′(r(n)); dom φ = r⁻¹(dom φ′ \ R), and since R has density 0, ρ̲ and ρ̄ of dom φ equal those of dom φ′. The same transport works for total functions (coarse descriptions), the error sets corresponding under r up to a subset of R. ∎

## 2. Every c.e. profile is realised by every creative problem

**Theorem 2.** Let P ⊆ I be creative (equivalently, by Myhill, 1-complete: K ≤_1 P and P c.e., K the halting set) and let X ⊆ N be c.e. Then there is a computable bijection ε : N → I with

ε⁻¹(P) = r(X) ∪ s(K).

*Proof.* Q := r(X) ∪ s(K) is c.e., and n ↦ s(n) = n² is a computable injection with n ∈ K ⟺ s(n) ∈ Q (because s(n) ∈ R and r(X) ∩ R = ∅). So K ≤_1 Q and Q is 1-complete. The set A = ν⁻¹(P) is 1-complete as well. By Myhill's isomorphism theorem there is a computable permutation π of N with π(Q) = A. Put ε = ν ∘ π. ∎

*Encoding caveat (added in audit).* The encoding ε = ν ∘ π is built from a Myhill isomorphism π. It is computable and bijective but has no relation to the size, shape or coefficients of the instances. Theorem 2 and Corollary 4 are therefore statements about SOME computable bijective encoding, never about the natural encodings (dense or sparse coefficient lists ordered by bit length or height). For the natural encodings of H10(Z) the generic status is not determined here (open question 2 of the README); Rybalov's results concern specific natural-type encodings and are not implied by, nor in conflict with, Theorem 2.

By Lemma 1 the encoded problem has exactly the asymptotic profile of X: the same densities, generic and coarse computability, α, absolute undecidability.

**Lemma 3.** (a) There is a simple set S of density 0; every c.e. set disjoint from S is finite. (b) There is a c.e. set X that is not coarsely computable.

*Proof.* (a) Post's construction with a budget: requirement e waits for an element x ∈ W_e with x > 2^e, enumerates the first such x into S and is then satisfied. S is c.e.; every infinite W_e meets S; and |S ∩ [0,N)| ≤ #{e : 2^e < N} ≤ log₂ N + 1, so ρ(S) = 0. S is co-infinite since it has density 0. 

(b) Split N into the blocks J_m = [2^m, 2^{m+1}) and give block J_m to the requirement e(m) := the 2-adic valuation of m + 1 (each e owns infinitely many blocks). For each m, once φ_{e(m)} has converged at every point of J_m, enumerate into X exactly the points x ∈ J_m with φ_{e(m)}(x) = 0. X is c.e. If φ_e is total, then on every block J_m owned by e it disagrees with χ_X at every point (value 0 ↦ x ∈ X; value 1 ↦ x ∉ X; any other value disagrees with both). The disagreement set contains J_m, which is half of [0, 2^{m+1}); its upper density is ≥ 1/2. Hence X is not coarsely computable. ∎

**Corollary 4.** Let P be any of: H10(Z); H10(O_K) for the rings of integers where it is known to be undecidable (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman); H10(Q) assuming Bhargava–Burungale (arXiv 2611.16130); H_n for n ≥ 99 (conditional on Sun's system); membership "d ∈ D(M,N)" with (M, N, d) as instance. Each is creative (the package MyhillCollapseForDiophantineProblems records this for the whole list). Hence there are computable bijective encodings in which

(a) P is generically computable, with O(√N) (or O(log N) with R = {2^j}) undecided instances among the first N — take X = N;

(b) P is absolutely generically undecidable yet coarsely computable — take X = S of Lemma 3(a);

(c) P is not coarsely computable — take X of Lemma 3(b).

*Proof of (b).* Q = r(S) ∪ s(K). A c.e. U ⊆ Q lies in r(S) ∪ R, of density 0. A c.e. V ⊆ N \ Q: the set r⁻¹(V \ R) is c.e. and disjoint from S, so finite; hence V ⊆ R ∪ finite has density 0. Every correct partial algorithm has domain U ∪ V of density 0. The constant 0 is a coarse description since ρ(Q) = 0. ∎

So the generic tier, the coarse tier and the bound α are **not invariants** of a problem, even among 1-equivalent (indeed computably isomorphic) problems. This is the expected collapse; Astor made the corresponding remark for generic computability and 1-degrees.

## 3. Natural one-parameter families realise every profile

**Theorem 5.** For every c.e. S ⊆ Z_{>0} there is a polynomial g(q, y_1, …, y_m) with integer coefficients and

g(Z^{1+m}) ∩ Z_{>0} = S.

*Proof.* S ∪ Z_{≤0} is a c.e. subset of Z, hence Diophantine over Z: there is P(q, y) ∈ Z[q, y] with S ∪ Z_{≤0} = { q ∈ Z : ∃ y ∈ Z^m, P(q,y) = 0 } (DPRM over N, transferred to Z by writing natural numbers as sums of four squares and splitting the sign). Put g = q − (q² + 1)·P(q,y)².
If P(q,y) = 0 then g = q, which is positive exactly when q ∈ S. If P(q,y) ≠ 0 then P² ≥ 1 and g ≤ q − q² − 1 < 0 for every integer q. So the positive values of g are exactly S. ∎

Theorem 5 is classical (H. Putnam, 1960: every Diophantine set of positive integers is the set of positive values of a polynomial). *Encoding (added in audit):* along the line the instance numbering a ↦ g − a is natural, but the polynomial g is constructed from S through DPRM; for the artificial sets S used below (spread sets r(S_0) ∪ s(K)) it is far from any polynomial anyone would write down.

The family F_a = g − a (a = 1, 2, 3, …) is a line in the coefficient space of polynomials of the shape of g (only the constant term moves), and F_a is solvable over Z iff a ∈ S. Ordered by a, the solvability problem along this line is the set S itself. Taking S = r(S_0) ∪ s(K) as in Corollary 4(b) (shifted to positive integers) gives one explicit-in-principle polynomial g whose value problem is creative and absolutely generically undecidable along its constant-term line, while taking S = Z_{>0} \ s(Z_{≥0}) ∪ s(K) gives a line along which H10 is creative but generically decidable. Rybalov (2025) found families of both kinds; Theorem 5 shows that every c.e. profile occurs.

**Corollary 6.** (a) Product systems: Sun's universal system, as transcribed in ProductThresholdSignSavings, receives its input in a right-hand side of a linear equation. Fixing the index of a c.e. set S and letting the input a vary gives a line of H_99 instances (conditional on Sun's system) whose yes-set is S. Hence all profiles of Corollary 4 occur along right-hand-side lines of H_n, n ≥ 99.

(b) Degree sets: by the symmetric realisation theorem (package SymmetricComputablyEnumerableDegreeSets), for every c.e. A ⊆ Z_{≥0} with 0 ∈ A there are closed oriented manifolds M, N with D(M,N) = A ∪ (−A). Along d = 1, 2, … at this fixed pair, membership is A ∩ Z_{>0}. So every c.e. profile occurs at a single fixed pair.

## 4. Hard cores and sparsity

**Proposition 7.** Let P ⊆ I be c.e. and F ⊆ I an infinite c.e. set of instances. There is an infinite decidable F′ ⊆ F on which P is constant.

*Proof.* Every infinite c.e. set contains an infinite decidable subset (enumerate it and keep each new element larger than all kept ones). If F ∩ P is infinite, apply this to F ∩ P. Otherwise take an infinite decidable F″ ⊆ F; F″ ∩ P is finite, and F′ = F″ minus that finite set works. ∎

*Corrected:* the summary "hard cores do not exist" is too broad. Proposition 7 excludes only c.e. families. Non-c.e. cores do exist: if P is c.e. and undecidable, choose c_0 < c_1 < … in the complement of P with c_n outside W_0 ∪ … ∪ W_n for those i ≤ n with W_i disjoint from P (possible because a finite union of c.e. subsets of the non-c.e. complement leaves infinitely many elements). Then C = {c_n} is an infinite set of no-instances, and every correct partial algorithm (U ⊆ P, V disjoint from P, both c.e.) halts on only finitely many elements of C. So the precise statement is: no infinite c.e. family is a hard core.

So "a c.e. family on which P is undecidable on every infinite computable subfamily" (an immunity-type hard core) never exists for c.e. problems; this is the reason generic tiers have to be defined with densities rather than subfamilies. For creative P (all of ours) the complement also contains infinite decidable sets, so both answers occur on decidable infinite subfamilies.

**Proposition 8.** For every infinite decidable T ⊆ Z_{>0} there is a polynomial g whose value problem restricted to a ∈ T is creative.

*Proof.* Let t enumerate T increasingly and apply Theorem 5 to S = t(K). ∎

Thus thinness of the parameter set is not a tier either. The thinnest *algebraic* families that can carry undecidability are lines (finite sets of instances are decidable); this is taken up through the undecidability locus in the package GenericDecidabilityAtFixedShape.

## 5. Weakest steps

- Corollary 6 relies on two outside packages: the input of Sun's system entering through a right-hand side (as stated in ProductThresholdSignSavings), and the symmetric degree-set realisation theorem. Neither was re-checked here.
- Lemma 3(b) is a standard diagonalisation; we did not find it stated in exactly this form but did not search exhaustively.
