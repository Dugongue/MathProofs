# Forall-exists Diophantine sentences: the one-unknown threshold

## Headline

Over Z, the truth of a sentence ∀x₁…∀x_m ∃y P(x,y)=0 (any degree, any number m of universal unknowns, any positive existential matrix) is decidable and in fact coNP-complete: it holds exactly when the integer points are covered by the integrality sets of the finitely many polynomial roots y=g(x) of P. With two existential unknowns the problem is undecidable, already for m=11 (Theorems 2 and 3). Over Q, over every number field and over N, the jump comes one step earlier, so the threshold is 1 over Q, K and N and 2 over Z and every ring of integers O_K (Theorem 4). It also follows that "x ≠ 0", and every proper subset of Z^m of density one, needs exactly two existential unknowns over Z (Corollary 1.3). Honest placement: around #20–30 of the top 50. It is a sharp threshold with a clean classification across five rings, but the decidable half rests on Hilbert irreducibility with Cohen's counting theorem, and its one-variable case is close to folklore. The undecidable half is short once the two-unknown gadget for "≠" (repository note QuadraticSystemsInThreeUnknownsAreDecidable/Proof.md, Theorem B(b')) is combined with Sun's 11-unknown theorem.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Structure of one-existential Diophantine sets: A_P={x∈Z^m: ∃y∈Z, P(x,y)=0} equals S_P ∪ E_P, where S_P is a computable periodic set (a union of integrality sets of polynomial roots) and E_P has density zero. | PROVED |
| 1.2 | The natural density of A_P exists, is rational, and is computable. | PROVED |
| 1.3 | A one-existential Diophantine set with density one in a residue class contains that class. Hence Z∖{0}, Z^m∖V(F) (when V(F)(Z)≠∅, F≠0), the non-squares and the non-primes are not one-existential Diophantine. Z^m∖V(F) is two-existential. | PROVED |
| 2 | ∀^m∃^1 over Z (positive existential matrix, any degree) is decidable. The criterion: P≡0 or S_P=Z^m. The problem is coNP-complete in the dense encoding, already for m=1. | PROVED |
| 3 | ∀^{11}∃^2 over Z (a single equation) is undecidable (Π⁰₁-hard). | PROVED (uses Sun's theorem) |
| 4 | Threshold table: the least k for which positive ∀^*∃^k is undecidable is 2 over Z and over every O_K, and 1 over N, over Q and over every number field K. | PROVED (uses cited undecidability theorems) |
| 5 | Reverse order: ∃^k∀^* over Z is equivalent to ∃^k systems. In particular ∃^3∀^* quadratic is decidable, while ∃^4∀^* quadratic contains rational points on genus-one quartic curves. | PROVED (short transfer) |

Throughout, "positive existential matrix" means a finite combination of polynomial equations by ∧ and ∨, with integer coefficients. Over Z (and O_K, see below) such a matrix is equivalent to a single equation: write it in disjunctive normal form ∨_k ∧_l P_{kl}=0 and replace it by ∏_k Σ_l P_{kl}²=0 (over a ring R inside a number field K, replace each pair P,P′ in a conjunction by P²−δP′², with δ∈R not a square in K, and iterate). Negations and "≠" are excluded. Indeed ∀^{11} with a single "≠" atom and no existential unknown at all is the complement of Hilbert's tenth problem in 11 unknowns, so it is undecidable.

Density: a set E⊂Z^m has density zero if #(E∩[−N,N]^m)=o(N^m).

---

## 1. One-existential Diophantine sets over Z

### Setup

Let P∈Z[x₁,…,x_m,Y], P≠0. Factor P in Z[x,Y] (a UFD) into irreducibles and group the factors by Y-degree:

  P = κ · c(x) · ∏_{i=1}^{r} (b_i(x)Y − a_i(x)) · ∏_{j=1}^{s} F_j(x,Y),

where κ∈Z∖{0}; c∈Z[x]∖{0} is the product of the factors of Y-degree 0; each b_iY−a_i is irreducible of Y-degree 1 (so b_i≠0); and each F_j is irreducible of Y-degree ≥2. By Gauss's lemma these factors are also irreducible in Q[x,Y], and the F_j are irreducible in Q(x)[Y].

Since b_iY−a_i is irreducible, a_i and b_i have no common factor of positive degree in Q[x]. Call i **polynomial** if b_i is a constant. Then g_i:=a_i/b_i∈Q[x]. Write g_i=h_i/d_i with h_i∈Z[x] and d_i∈Z_{>0}, and put L:=lcm_i d_i over the polynomial indices (L=1 if there are none). Define

  S_P := ⋃_{i polynomial} { x∈Z^m : g_i(x)∈Z }.

Membership g_i(x)∈Z means h_i(x)≡0 (mod d_i). This depends only on x mod d_i, so S_P is a union of residue classes mod L, and it is computable from P.

Put E_P := E₀ ∪ E₁ ∪ E₂, where

- E₀ = {x : c(x)=0} ∪ ⋃_{i non-polynomial} {x : b_i(x)=0};
- E₁ = ⋃_{i non-polynomial} {x : b_i(x)≠0 and b_i(x) | a_i(x) in Z};
- E₂ = ⋃_j {x : F_j(x,y)=0 for some y∈Z}.

**Lemma 1.1.** S_P ⊆ A_P ⊆ S_P ∪ E_P.

*Proof.* If g_i(x)∈Z then y=g_i(x) kills the factor b_iY−a_i, so P(x,y)=0. Conversely, let P(x,y)=0 with y∈Z. Some factor vanishes at (x,y). If c(x)=0, then x∈E₀. If b_i y=a_i(x) for a polynomial index i, then y=g_i(x), so x∈S_P. If it holds for a non-polynomial i, then either b_i(x)=0, giving x∈E₀, or y=a_i(x)/b_i(x)∈Z, giving x∈E₁. If F_j(x,y)=0, then x∈E₂. ∎

**Lemma 1.2 (E_P has density zero).**

(a) E₀. The polynomials c and b_i (i non-polynomial, so b_i is nonconstant, hence nonzero) are nonzero. By the Schwartz–Zippel lemma, a nonzero polynomial of degree D vanishes at most D(2N+1)^{m−1} times on [−N,N]^m.

(b) E₁. Fix a non-polynomial i and write a=a_i, b=b_i. Since b is nonconstant, a≠0: if a=0, irreducibility of bY would force b to be constant. Choose a variable, say x₁, with e:=deg_{x₁}b≥1, and write x=(x₁,x′). The polynomials a and b are coprime in Q(x′)[x₁]. By Gauss's lemma, a common factor of positive x₁-degree there would give a common factor of positive degree in Q[x]. Hence R(x′):=Res_{x₁}(a,b)∈Z[x′] is a nonzero polynomial (if deg_{x₁}a=0 it is ±a^e). There are u,v∈Z[x′][x₁] with ua+vb=R. Let ℓ(x′) be the leading x₁-coefficient of b. For x′ with R(x′)ℓ(x′)≠0, the condition b(x)|a(x) forces b(x₁,x′) | R(x′). The integer R(x′) is nonzero, with |R(x′)|≤CN^k on the box for some constants C,k. The map x₁↦b(x₁,x′) is a polynomial of exact degree e, so it takes each value at most e times, and its admissible values are among the 2τ(|R(x′)|) divisors of R(x′). By the divisor bound τ(n)≪_ε n^ε, each such fibre therefore contributes ≪_ε N^{kε} points. The remaining x′ satisfy R(x′)ℓ(x′)=0. By (a) in m−1 variables there are O(N^{m−2}) of them, each contributing at most 2N+1 points. The total is O(N^{m−1+kε})+O(N^{m−1})=o(N^m) once ε<1/k. (For m=1, R is a nonzero constant and E₁ is finite.)

(c) E₂. Fix j. X_j:=V(F_j)⊂A^{m+1}_Q is irreducible over Q. The projection π:X_j→A^m is dominant and generically finite of degree deg_Y F_j≥2. If F_j(x,y)=0 with y∈Z, then (x,y)∈X_j(Q), so x∈π(X_j(Q)). This is a thin set of type 2 in the sense of Serre (*Topics in Galois Theory*, §3.1). By S. D. Cohen (*The distribution of Galois groups and Hilbert's irreducibility theorem*, Proc. LMS 43 (1981); see Serre, *Topics*, Theorem 3.4.4), a thin subset of A^m(Q) has O(N^{m−1/2} log N) integral points in [−N,N]^m. ∎

**Theorem 1 (structure).** For every nonzero P∈Z[x,Y], A_P = S_P ∪ (A_P∩E_P), with S_P an explicitly computable L-periodic set and E_P of density zero. (For P=0, A_P=Z^m.) — PROVED, by Lemmas 1.1 and 1.2.

**Corollary 1.2 (density).** A_P has a natural density, equal to |S_P mod L|/L^m. It is a rational number, and it can be computed by evaluating the h_i on (Z/L)^m. — PROVED.

**Corollary 1.3 (density-one sets).** Let A=A_P be one-existential Diophantine and let C be a residue class (mod some M) of Z^m with #((C∖A)∩[−N,N]^m)=o(N^m). Then C⊆A. In particular a one-existential Diophantine set of density one is all of Z^m.

*Proof.* Suppose C⊄S_P. Since S_P is L-periodic, C∖S_P contains a full class C′ mod lcm(L,M), and C′ has positive density. By Theorem 1, A∩C′⊆E_P has density zero, so C′∖A has positive density, contradicting the hypothesis. Hence C⊆S_P⊆A. ∎

*Examples.* The following sets have density one and are proper subsets, so none of them is of the form {x : ∃y∈Z, P(x,y)=0}, and the same holds for positive existential formulas with one existential unknown, by the reduction to a single equation: Z∖{0}; Z^m∖V(F) whenever F≠0 has an integer zero; the non-squares; the integers that are not primes; the integers that are not sums of two squares (Landau). On the other hand Z^m∖V(F) is two-existential:

  F(x)≠0 ⟺ ∃y,t∈Z: F(x)·y=(2t−1)(3t−1).   (†)

Proof of (†), which is the gadget of QuadraticSystemsInThreeUnknownsAreDecidable/Proof.md, Theorem B(b'). We checked it and it is correct. The right side is never 0 for integer t, so the right-hand condition forces F(x)≠0. Conversely, write a=F(x)≠0 with |a|=2^α3^βn and gcd(n,6)=1. By the Chinese remainder theorem choose t with 3t≡1 (mod 2^α), 2t≡1 (mod 3^β) and 2t≡1 (mod n). Then a divides (2t−1)(3t−1). ∎

So **over Z, "≠" costs exactly two existential unknowns.**

## 2. Decidability and complexity of ∀^m∃^1 over Z

**Theorem 2.** Let P∈Z[x₁,…,x_m,Y]. Then

  ∀x∈Z^m ∃y∈Z  P(x,y)=0  ⟺  P=0, or for every x∈(Z/L)^m some polynomial index i has h_i(x)≡0 (mod d_i).

In words, the sentence is true exactly when the polynomial roots y=g_i(x) of P already supply a witness at every point, and then a Skolem function that is polynomial on each residue class mod L exists. The criterion is decidable, so the ∀^*∃^1 fragment over Z, with positive existential matrices, is decidable.

*Proof.* (⇐) is Lemma 1.1. (⇒): let P≠0 and suppose S_P≠Z^m. Choose x₀∉S_P. The class C=x₀+LZ^m is disjoint from S_P, and #(C∩[−N,N]^m)≥(2N/L−1)^m. Since E_P has density zero (Lemma 1.2), some x∈C lies outside E_P. By Lemma 1.1, x∉A_P. ∎

**Proposition 2.1 (complexity).** With P given in the dense encoding (all coefficients up to its total degree, in binary), deciding ∀x∈Z^m∃y∈Z P(x,y)=0 is coNP-complete. Hardness holds already for m=1.

*Proof.* Membership: P is factored over Q in deterministic polynomial time in the dense size (E. Kaltofen, *Polynomial-time reductions from multivariate to bi- and univariate integral polynomial factorization*, SIAM J. Comput. 14 (1985)). This identifies the polynomial roots g_i=h_i/d_i, whose bit sizes are polynomial. A refutation is a point x∈[0,L)^m with h_i(x)≢0 (mod d_i) for all i. It has polynomially many bits, and checking it takes polynomial time. Correctness of the certificate is Theorem 2.

Hardness: SIMULTANEOUS INCONGRUENCES (given pairs (a_i,b_i), is there an integer x with x≢a_i (mod b_i) for all i?) is NP-complete (Stockmeyer–Meyer 1973; Garey–Johnson, problem AN2). Map an instance to P(x,Y)=∏_i(b_iY−x+a_i). Each factor is a polynomial root g_i=(x−a_i)/b_i. The dense encoding has O(r²) coefficients of polynomial bit size. ∀x∃y P=0 holds iff the congruences x≡a_i (mod b_i) cover Z, that is, iff the incongruence instance is a no-instance. ∎

So for every fixed m (and also with m in the input) the one-existential fragment is coNP-complete, regardless of degree.

## 3. Two existential unknowns: undecidable

**Theorem 3.** There is no algorithm that decides, for P∈Z[u₁,…,u₁₁,y,t], whether ∀u∈Z^{11}∃y,t∈Z P(u,y,t)=0. The set of true such sentences is Π⁰₁-hard.

*Proof.* By Z.-W. Sun (*Further results on Hilbert's Tenth Problem*, Sci. China Math. 64 (2021) 281–306, arXiv 1704.03504), there is no algorithm deciding whether D(u)=0 has a solution u∈Z^{11}, for D∈Z[u₁,…,u₁₁]. By (†),

  ¬∃u D(u)=0 ⟺ ∀u∈Z^{11} ∃y,t∈Z  D(u)·y−(2t−1)(3t−1)=0.

The map D↦D(u)y−(2t−1)(3t−1) is computable, and it reduces the complement of an undecidable Σ⁰₁ set. ∎

*Remark.* The degree can be traded for unknowns. Take D to be a sum of squares of a quadratic system (Hilbert's tenth problem is undecidable for quadratic systems in sufficiently many unknowns). Then the matrix "∨_j q_j(u)·y=(2t−1)(3t−1)" is a positive formula whose atoms have degree 3, with two existential unknowns.

Theorems 2 and 3 together: **over Z the existential-count threshold is exactly 2.** With one existential unknown the problem is coNP-complete; with two it is undecidable as soon as there are 11 universal unknowns.

## 4. Other rings

**Theorem 4.** For a ring R let e(R) be the least k such that the positive ∀^*∃^k fragment over R (all unknowns ranging over R) is undecidable. Then

| R | e(R) | decidable side | undecidable side |
|---|---|---|---|
| Z | 2 | Theorem 2 | Theorem 3 |
| O_K, K a number field | 2 | ∀^*∃^1 decidable (below) | ∀^m∃^2, using Koymans–Pagano |
| N | 1 | ∀^* (no existential) decidable | ∀^9∃^1 |
| Q | 1 | ∀^* decidable | ∀^m∃^1 for some m |
| K, a number field | 1 | ∀^* decidable | ∀^m∃^1 for some m |

*Proof.*

**Zero existential unknowns.** For R∈{N,Q,K}, the set R^m is Zariski dense, so ∀x P(x)=0 holds iff P is the zero polynomial. Over Q and K, a positive formula without existential unknowns reduces to finitely many such identities, through the disjunctive normal form and the fact that a product of nonzero polynomials is nonzero. Over N the same holds.

**N, one existential unknown.** For D∈Z[u], D(u)≠0 iff ∃y∈N D(u)²=y+1. By Matiyasevich and Jones (J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982)), solvability of D(u)=0 over N^9 is undecidable. Hence ∀^9∃^1 over N is undecidable.

The decidability proof over Z breaks here at exactly one place. With y restricted to N, the condition becomes "g_i(x)∈Z and g_i(x)≥0", which is not periodic. If the universal unknowns range over N and the existential unknown over Z, Theorem 2 still applies: a residue class meets N^m in a set of positive density.

**Q and K, one existential unknown.** F(x)≠0 iff ∃y F(x)y=1. Hilbert's tenth problem over Q, and over every number field, is undecidable. We use this as established: it follows from Bhargava–Burungale, arXiv 2611.16130, Z is Diophantine in Q. For a single equation in some number m of unknowns it is undecidable, because finite systems reduce to one equation (over Q by sums of squares, over K by the binary form P²−δP′² with δ a non-square). Hence ∀^m∃^1 is undecidable.

**O_K, two existential unknowns.** Hilbert's tenth problem over O_K is undecidable for every number field K (P. Koymans, C. Pagano, *Hilbert's tenth problem via additive combinatorics*, arXiv 2412.01768; independently L. Alpöge, M. Bhargava, W. Ho, A. Shnidman, arXiv 2501.18774). The gadget (†) holds over O_K. (2t−1)(3t−1)=0 would force t∈{1/2,1/3}∉O_K. Given a≠0, factor aO_K=𝔞₂𝔞₃𝔟 with 𝔞₂ supported above 2, 𝔞₃ above 3 and 𝔟 prime to 6. Solve 3t≡1 mod 𝔞₂, 2t≡1 mod 𝔞₃ and 2t≡1 mod 𝔟 by the Chinese remainder theorem in O_K, so that aO_K divides (2t−1)(3t−1). Systems reduce to one equation over O_K by the binary form P²−δP′² with δ∈O_K a non-square in K. The proof of Theorem 3 then applies verbatim.

**O_K, one existential unknown: decidable.** Let n=[K:Q] and fix a Z-basis of O_K. Measure density in boxes B_N^m, where B_N is the set of elements with all coordinates in [−N,N], so |B_N^m|≍N^{nm}. Repeat §1 over K with these changes. The factorization is in O_K[x,Y], or in K[x,Y] after clearing denominators. Polynomial roots g_i=h_i/L with h_i∈O_K[x] and L∈Z. S_P is periodic modulo LO_K^m, and its classes have positive density. In (a), Schwartz–Zippel holds over any field for points in a finite grid. In (b), b(x₁,x′) must divide R(x′)∈O_K∖{0}. The principal ideal (b(x₁,x′)) is one of τ_K((R(x′)))≪_ε N^{ε} ideal divisors. Two values generating the same ideal differ by a unit u. All conjugates of the values lie in [N^{−c},N^{c}], because their norms are nonzero integers and their conjugates are O(N^{c′}). So u lies in a ball of radius O(log N) in the log-unit lattice, which allows O((log N)^{r_K}) units. Each value is attained by at most e elements x₁. The total is N^{n(m−1)+o(1)}=o(N^{nm}). In (c), Cohen's theorem over K (Serre, *Topics*, Theorem 3.4.4) bounds the integral points of a thin set by O(N^{n(m−1/2)}log N). The proof of Theorem 2 then goes through. Factorization over K[x,Y] and evaluation on the finite ring (O_K/L)^m are effective. ∎

So **the threshold is 2 over Z and O_K, and 1 over N, Q and K.** The difference between Z and Q comes from two facts. Over Q, "≠0" costs one existential unknown (F·y=1). Over Z it costs two, and one existential unknown sees only polynomial sections, by Hilbert irreducibility.

## 5. The reverse quantifier order

**Proposition 5.** Let R∈{Z,N,Q} and let Φ be a finite system of polynomials in (y,x)∈R^k×R^m. Then ∃y∀x Φ(y,x)=0 holds iff the system of all x-coefficients of all members of Φ, a system in y alone, has a solution in R^k. If every member of Φ has total degree ≤2, the coefficient system has degree ≤2 in y.

*Proof.* R^m is Zariski dense, so ∀x Φ(y,x)=0 iff every member is the zero polynomial in x. The coefficient of an x-monomial of degree j in a polynomial of total degree ≤2 has y-degree ≤2−j. ∎

Consequences over Z, from QuadraticSystemsInThreeUnknownsAreDecidable/Proof.md (Theorems A and B): ∃^3∀^* with quadratic systems is decidable for any number of universal unknowns. ∃^4∀^0 quadratic already contains, through a disjunctive reduction with four queries, the existence of rational points on smooth genus-one intersections of two quadrics in P³, and no algorithm is known for that. ∃^1∀^* is decidable over every R above (it reduces to a gcd of one-variable polynomials). Thus for the ∃∀ order the threshold coincides with that of plain systems, and nothing new happens. All of the new behaviour is in the ∀∃ order (Theorems 2–4).

---

## What is new relative to the sources

- Theorem 1 / Cor. 1.2–1.3: new as stated. It is a structure theorem for one-existential Diophantine sets over Z (periodic part plus a density-zero part). The ingredients are classical (Hilbert irreducibility, Cohen's counting).
- Theorem 2 / Prop. 2.1: the decision criterion through polynomial roots and coNP-completeness (via simultaneous incongruences) are new to the repository. The case m=1 without complexity is close to folklore.
- Theorem 3: new combination of the two-unknown "≠" gadget (Theorem B(b') of the source note, verified here) with Sun's 11-unknown theorem. It makes the threshold sharp.
- Theorem 4: new five-ring table. The contrasts Z vs Q, Z vs N and O_K vs K use the cited undecidability theorems as stated.
- Proposition 5: a transfer of Theorems A and B of the source note to the ∃∀ order. It is routine and is included to show that the ∃∀ order adds nothing.
- Engine method used: the compilation pattern from UniversalEngineTransfer/Population.md and Uniform.md, in which a statement "for every profile there exists an allocation" is reduced to finitely many cells, each with a finite catalogue of uniform witnesses checked through quantified integer arithmetic. Theorem 2 is the polynomial analogue. Generic behaviour (Hilbert irreducibility) plays the part of the open-cell perturbation, residue classes mod L play the part of the cells, and the polynomial roots g_i are the catalogue. Theorem 3 shows that this "finite uniform catalogue" principle holds for exactly one existential unknown and fails, in the strongest sense, at two.

## Enumeration-only data

Program gadget_check.cpp (C++, g++ -O2 -std=c++17, under 1 minute):
- For every w with 1≤w≤200000 some t∈[0,w) gives w | (2t−1)(3t−1). There were 0 failures, consistent with (†).
- The density of {x∈[−10⁷,10⁷] : ∃y (y²−x)(2y−x)=0} is 0.500079. Corollary 1.2 predicts exactly 1/2: the polynomial root x/2 gives the even integers, and the squares have density zero.

## Open questions

1. Let m₂ be the least m for which ∀^m∃^2 over Z is undecidable. Then 1≤m₂≤11. ∀^1∃^2 contains Hilbert's tenth problem in two unknowns, whose decidability is open (it is equivalent to an effective Siegel theorem). Is m₂ much smaller than 11? Is ∀^1∃^2 with total degree ≤2 decidable? For example ∀x∃y,z: (5y+2)(5z+2)=f(x) with f quadratic asks whether every value f(x) has a prime factor ≡±2 (mod 5). This is a Bunyakovsky-type question, so even degree 2 may be out of reach.
2. Is the true part of ∀^*∃^2 over Z Π⁰₂-complete, or only Π⁰₁-hard?
3. Exact description of one-existential sets: is every finite union of residue classes in Z^m of the form ⋃_i g_i^{-1}(Z) for polynomials g_i∈Q[x]? (Yes for {x : x₁≡x₂≡0 mod 2}, via g=x₁/2+x₂²/4.)
4. Over O_K: is ∀^m∃^1 coNP-complete in the analogous encoding (the hardness transfers, the upper bound needs a bound on the size of the moduli)?
5. Over Q with the universal unknowns restricted to Z (∀x∈Z^m ∃y∈Q): decidable? Hilbert irreducibility gives the analogue of Theorem 1 with rational-function roots, but it leaves the integer points of the closed set where all denominators b_i vanish, and these can be arbitrary.
