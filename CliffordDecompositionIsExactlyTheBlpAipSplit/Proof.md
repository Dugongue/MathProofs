# Proof: the Clifford decomposition is exactly the BLP / AIP split

Written proof, not independently audited.

## 0. Setting and cited tools

M is a finite monoid. **Eqn(M)** is the CSP template with universe M, the ternary relation R = {(x, y, z) : xy = z} and a singleton unary relation {c} for every c ∈ M. Every equation system over M in the format of the Clifford law (two-sided, constants, coefficients in binary) is a pp-formula over Eqn(M) of polynomial size (introduce one auxiliary unknown per partial product; a binary coefficient a·x costs O(log a) doublings). Conversely Eqn(M) is a special case of that format. So CSP(Eqn(M)) is LIN(M) up to polynomial-time reductions in both directions, and the two have the same polymorphisms.

Cited characterisations (A a finite structure, Pol(A) its polymorphisms):

- (BLP) The basic LP relaxation solves CSP(A) iff Pol(A) has a symmetric polymorphism of every arity n ≥ 1. (Kun, O'Donnell, Tamaki, Yoshida, Zhou, ITCS 2012; Barto, Bulín, Krokhin, Opršal, J. ACM 2021, for PCSPs.)
- (AIP) The affine integer relaxation solves CSP(A) iff Pol(A) has an *alternating* polymorphism of every odd arity 2k+1: f is invariant under permutations of the odd-indexed coordinates and of the even-indexed coordinates, and f(x_1, …, x_{2k−1}, y, y) does not depend on y. (Barto, Bulín, Krokhin, Opršal 2021.)
- (BLP+AIP) The combined relaxation solves CSP(A) iff for every L ≥ 1, Pol(A) has a (2L+1)-ary polymorphism that is *2-block-symmetric* with blocks of sizes L+1 and L. (Brakensiek, Guruswami, Wrochna, Živný, SIAM J. Comput. 2020.)
- (BW) For a core with all constants, CSP(A) has bounded width iff Pol(A) has a weak near-unanimity (WNU) polymorphism of every arity n ≥ 3 (Maróti–McKenzie 2008; Barto–Kozik, J. ACM 2014). Width 1 (arc consistency) holds iff Pol(A) has totally symmetric polymorphisms of every arity (Feder–Vardi 1998; Dalmau–Pearson 1999).
- (FS) The idempotent algebra (A; Pol(A)) has few subpowers iff it has an edge term (Berman, Idziak, Marković, McKenzie, Valeriote, Willard, Trans. AMS 2010); a k-edge term is a (k+1)-ary e with e(y,y,x,x,…,x) = x, e(y,x,y,x,…,x) = x, and e(x,…,x,y,x,…,x) = x with y in position i, for 4 ≤ i ≤ k+1. A Maltsev term is a 2-edge term.
- (T) Pol(A) is Taylor iff it has a cyclic polymorphism of every prime arity p > |A| (Barto–Kozik, LMCS 2012).
- (LŽ) Larrauri–Živný (ICALP 2024; arXiv 2402.08434): (Lemma 4) polymorphisms of Eqn(M) are exactly the monoid homomorphisms f: Mⁿ → M with f(c, …, c) = c for all c; (Thm 11) Eqn(M) has a cyclic polymorphism of arity ≥ 2 iff M is commutative and a union of groups; (Cor 2) BLP+AIP solves Eqn(M) iff M is commutative and a union of groups, and Eqn(M) is NP-hard otherwise.

Everything below that is not one of these citations is proved here.

**Reduction to the commutative Clifford case.** Each of the following implies that Pol(Eqn(M)) is Taylor: BLP solvability (symmetric terms are cyclic), AIP or BLP+AIP solvability (these imply BLP+AIP solvability, hence tractability and, by (LŽ) Cor 2, commutativity and regularity), bounded width (WNUs are Taylor), an edge term (edge terms are Taylor). By (T) and (LŽ) Thm 11, M is then commutative and a union of groups. So in every theorem below the "only if" direction may assume M commutative and Clifford whenever it starts from one of these properties; we write M additively from now on.

## 1. The polymorphism clone of a commutative monoid

**Lemma 1.** Let M be a finite commutative monoid. The n-ary polymorphisms of Eqn(M) are exactly the maps

  f(x_1, …, x_n) = φ_1(x_1) + … + φ_n(x_n),

where φ_1, …, φ_n are monoid endomorphisms of M with φ_1 + … + φ_n = id_M (pointwise sum).

*Proof.* By (LŽ) Lemma 4 (or directly: preserving R is being a semigroup homomorphism Mⁿ → M, and preserving every {c} is f(c,…,c) = c, which gives f(0,…,0) = 0). For a homomorphism, x = Σ_i (0,…,x_i,…,0) gives f(x) = Σ φ_i(x_i) with φ_i(t) = f(0,…,t,…,0), an endomorphism. Idempotence reads Σ φ_i(c) = c. Conversely a map of that form is a homomorphism because M is commutative, and it is idempotent. ∎

**Lemma 2 (identities collapse coefficients).** In the notation of Lemma 1:
(a) if f is invariant under some permutation τ of its coordinates, then φ_i = φ_{τ(i)} for all i;
(b) if f satisfies f(y, x, …, x) = f(x, y, x, …, x) = … = f(x, …, x, y) (WNU), then all φ_i are equal.

*Proof.* Put y in coordinate i and 0 elsewhere: f gives φ_i(y), while the permuted or shifted side gives φ_{τ(i)}(y) (resp. φ_j(y)). ∎

**Lemma 3 (regularity).** For a finite commutative monoid M:
(a) an element x lies in a subgroup iff x = x + y + x for some y; then x lies in G_{π(x)}, where π(x) is the idempotent in the cyclic submonoid of x;
(b) there is c_0 ≤ |M| such that c·y lies in a subgroup for every y ∈ M and every c ≥ c_0;
(c) a sum of elements that lie in subgroups lies in a subgroup;
(d) M is Clifford iff it is a semilattice Y of abelian groups G_α, and π: M → Y is a homomorphism with π(c·x) = π(x) for c ≥ 1; the map ι(x) = inverse of x in G_{π(x)} is an endomorphism of M.

*Proof.* (a), (b): standard for finite cyclic semigroups (index ≤ |M|). (c): if x ∈ G_e, y ∈ G_f, then x + y + (x' + y') = e + f is idempotent and (x+y) + (e+f) = x+y, so x+y ∈ G_{e+f}. (d): Clifford's theorem; ι(x+y) = ι(x)+ι(y) because both are inverse to x+y in the abelian group G_{e+f}, and ι(0) = 0. ∎

## 2. The arity spectrum (Theorem A)

**Theorem A.** Let M be a finite commutative monoid and n ≥ 2. The following are equivalent:
1. Eqn(M) has a symmetric polymorphism of arity n;
2. Eqn(M) has a cyclic polymorphism of arity n;
3. Eqn(M) has a WNU polymorphism of arity n;
4. the map σ_n: x ↦ n·x is a bijection of M;
5. M is Clifford and gcd(n, |G_α|) = 1 for every subgroup G_α.
When they hold, f_n(x_1, …, x_n) = σ_n^{−1}(x_1 + … + x_n) is a symmetric polymorphism.

*Proof.* 1 ⇒ 2 and 1 ⇒ 3 are trivial (symmetric idempotent maps are cyclic and WNU). 2 ⇒ 4 and 3 ⇒ 4: by Lemma 2 all φ_i equal some φ, and nφ = id by Lemma 1. Then φ(n x) = n φ(x) = x, so σ_n is injective, hence bijective since M is finite.

4 ⇒ 5: σ_n is a permutation of a finite set, so σ_n^r = id for some r ≥ 1, i.e. n^r x = x with n^r ≥ 2. Then x = x + (n^r − 2)x + x, so x lies in a subgroup by Lemma 3(a). Thus M is Clifford. σ_n maps G_α into itself (π(nx) = π(x)) and is injective there, so n·: G_α → G_α is a bijection, i.e. gcd(n, |G_α|) = 1.

5 ⇒ 1: σ_n restricts to a bijection of every G_α, and M is their disjoint union, so σ_n is a bijective endomorphism; its inverse is an endomorphism. f_n = σ_n^{−1}(Σ x_i) has φ_i = σ_n^{−1} for all i and Σ φ_i = n σ_n^{−1} = id, so by Lemma 1 it is a polymorphism; it is clearly symmetric. ∎

**Corollary A1 (Taylor = Clifford; known).** Pol(Eqn(M)) is Taylor iff M is commutative and Clifford. (Taylor ⇒ cyclic of a prime arity p > |M| ⇒ Clifford by Theorem A; Clifford ⇒ for p > |M| prime, p ∤ |G_α|, so a cyclic term of arity p exists.) This recovers (LŽ) Thm 11 and, with the CSP dichotomy, the Klíma–Tesson–Thérien dichotomy for commutative monoids.

**Corollary A2 (binary symmetric).** Eqn(M) has a binary commutative idempotent polymorphism iff M is commutative, Clifford, and every subgroup has odd order. (Theorem A with n = 2, plus the reduction of §0 for non-commutative M.)

## 3. BLP and bounded width (Theorem B)

**Theorem B.** For a finite monoid M the following are equivalent:
1. BLP solves CSP(Eqn(M));
2. CSP(Eqn(M)) has bounded width;
3. CSP(Eqn(M)) has width 1 (arc consistency decides it);
4. M is a semilattice (commutative and idempotent).

*Proof.* 4 ⇒ 3: f(x_1,…,x_n) = x_1 + … + x_n is a polymorphism by Lemma 1 (all φ_i = id, Σ = n·id = id because M is idempotent) and is totally symmetric (its value depends only on the set {x_i}, since x + x = x). By (BW) width 1 follows. 3 ⇒ 2 is trivial. 4 ⇒ 1: the same f gives symmetric polymorphisms of all arities; apply (BLP).

1 ⇒ 4: by §0 M is commutative Clifford. By (BLP) and Theorem A, gcd(n, |G_α|) = 1 for every n ≥ 1, so every G_α is trivial and M = Y is a semilattice.

2 ⇒ 4: by §0 M is commutative Clifford. By (BW), WNUs of every arity n ≥ 3 exist, so by Theorem A, |G_α| is coprime to 4 and to every odd prime. Hence |G_α| = 1. ∎

## 4. AIP and few subpowers (Theorem C)

**Theorem C.** For a finite monoid M the following are equivalent:
1. AIP solves CSP(Eqn(M));
2. Pol(Eqn(M)) has a Maltsev polymorphism;
3. the algebra (M; Pol(Eqn(M))) has few subpowers (an edge term);
4. M is an abelian group.

*Proof.* 4 ⇒ 2: m(x,y,z) = x − y + z (φ = id, −id, id, sum id) is a polymorphism and Maltsev. 4 ⇒ 1: f(x_1,…,x_{2k+1}) = Σ_odd x_i − Σ_even x_i is a polymorphism (coefficients sum to id), alternating, and f(…, y, y) = f(…, 0, 0). 2 ⇒ 3 is trivial.

3 ⇒ 4: by §0, M is commutative Clifford. Write the k-edge term as e = Σ_{i=1}^{k+1} φ_i(x_i). For i ≥ 4, e(x,…,y,…,x) = x with y in position i and x = 0 gives φ_i(y) = 0, so φ_i = 0. The first identity e(y,y,x,…,x) = x with y = 0 gives φ_3 = id (the φ_i with i ≥ 4 vanish); with x = 0 it gives φ_1 + φ_2 = 0. The second identity e(y,x,y,x,…,x) = x with y = 0 gives φ_2 = id; with x = 0 it gives φ_1 + φ_3 = 0, i.e. φ_1 + id = 0. So every x has the inverse φ_1(x): M is a group.

1 ⇒ 4: by §0, M is commutative Clifford. Take the alternating polymorphism of arity 3 = 2·1+1. By Lemma 2(a) it is f = φ(x_1 + x_3) + ψ(x_2) with 2φ + ψ = id. Cancellation f(x_1, y, y) independent of y, at x_1 = 0, gives φ(y) + ψ(y) = φ(0) + ψ(0) = 0. Then x = 2φ(x) + ψ(x) = φ(x) + (φ(x) + ψ(x)) = φ(x) for every x, so φ = id, and x + ψ(x) = 0, so ψ(x) is an inverse of x. M is a group. ∎

## 5. BLP+AIP and the level-2 collapse (Theorem D)

**Theorem D.** For a finite commutative monoid M the following are equivalent (for an arbitrary finite monoid, 1 ⇔ 2 ⇔ 5 still holds by the citations):
1. BLP+AIP solves CSP(Eqn(M));
2. for every L ≥ 1, Pol(Eqn(M)) has a 2-block-symmetric polymorphism with blocks L+1, L;
3. Pol(Eqn(M)) has a 2-block-symmetric polymorphism with blocks 3, 2 (arity 5);
4. for some L ≥ 2, Pol(Eqn(M)) has a 2-block-symmetric polymorphism with blocks L+1, L;
5. M is commutative and a union of groups (Clifford).
The equivalence 1 ⇔ 5 is (LŽ) Cor 2; 1 ⇔ 2 is (BLP+AIP). New here: 3 and 4, i.e. the hierarchy of block identities collapses at L = 2, while L = 1 is satisfied by every finite commutative monoid.

*Proof.* 5 ⇒ 2: f = Σ_{block 1} x_i + Σ_{block 2} ι(x_i), with ι the inversion endomorphism of Lemma 3(d). Coefficient sum: (L+1)x + L ι(x) = x + L(x + ι(x)) = x + L·π(x) = x + π(x) = x. By Lemma 1 this is a polymorphism, and it is 2-block-symmetric. 2 ⇒ 3 ⇒ 4 trivially.

4 ⇒ 5: by Lemma 2(a), f = φ(Σ block 1) + ψ(Σ block 2) with

  id = (L+1)φ + Lψ.  (∗)

Substitute (∗) into itself k times, using that endomorphisms commute with multiplication by integers and distribute over sums:

  id = Σ_{w} c_w · w,

where w ranges over the words of length k in {φ, ψ} (composed as endomorphisms) and c_w is a product of k factors from {L+1, L}, so c_w ≥ L^k ≥ 2^k. Choose k with 2^k ≥ c_0 (Lemma 3(b)). Then every term c_w·w(x) lies in a subgroup, and by Lemma 3(c) so does their sum x. Hence every element of M lies in a subgroup: M is Clifford. ∎

**Remark (L = 1 is vacuous).** For every finite commutative monoid, φ = 0 (the endomorphism with value 0) and ψ = id satisfy 2φ + ψ = id, so f(x_1, x_2, x_3) = x_3 is a (2,1)-block-symmetric polymorphism: the first block is simply ignored. So level L = 1 of the block hierarchy holds for every finite commutative monoid, and level L = 2 already decides the whole hierarchy. Example: for T = {0,1,∞} (Eqn(T) is 1-in-3-SAT), level 1 holds and level 2 fails.

## 6. The new case: multiplicative equations modulo 15

Let M = (Z/15, ·). By the Chinese remainder theorem M ≅ (Z/3, ·) × (Z/5, ·), a product of two finite fields' multiplicative monoids, hence commutative Clifford. Its subgroups are the unit groups of the four idempotent components: F_3^× × F_5^× (order 8), F_3^× × {0} (order 2), {0} × F_5^× (order 4), {(0,0)} (order 1).

**Proposition E.**
(a) Eqn(Z/15, ·) has a symmetric polymorphism of arity n iff n is odd. In particular f(x, y, z) = (xyz)³ mod 15 is a ternary symmetric polymorphism.
(b) It has no binary commutative idempotent polymorphism, so BLP does not solve it and it does not have bounded width.
(c) It has no Maltsev polymorphism, so AIP does not solve it and its polymorphism algebra does not have few subpowers.
(d) BLP+AIP solves it, with the explicit 5-ary witness g(x_1,…,x_5) = x_1 x_2 x_3 (x_4 x_5)³ mod 15.

*Proof.* (a) Theorem A: the subgroup orders are 1, 2, 4, 8, and gcd(n, 8) = 1 iff n is odd. For n = 3, σ_3^{−1} is the map x ↦ x³: x⁹ ≡ x mod 3 (x³ ≡ x) and mod 5 (x⁵ ≡ x, so x⁹ = x⁵x⁴ ≡ x·x⁴ = x⁵ ≡ x), hence x ↦ x³ is its own inverse on M and f = (xyz)³ is the polymorphism f_3 of Theorem A. (b) n = 2 is even; Theorem B (M is not idempotent: 2² = 4 ≠ 2). (c) Theorem C: 0 has no inverse. (d) Theorem D, 5 ⇒ 3, with ι(x) = x³. Every subgroup has exponent dividing 4 (F_3^× ≅ Z/2, F_5^× ≅ Z/4), and x⁴ is idempotent: mod 3, x⁴ = x² ∈ {0, 1}; mod 5, x⁴ ∈ {0, 1}. So x⁴ is the identity of the subgroup containing x, and ι(x) = x³ is the inverse of x there. Then g = x_1x_2x_3 · ι(x_4)ι(x_5) is the witness of Theorem D, and directly g(x,…,x) = x³·x⁶ = x⁹ = x by (a). ∎

So the CSP of multiplicative equations modulo 15 sits strictly inside "BLP+AIP but neither BLP nor AIP", is not bounded width and not few subpowers, and its symmetric-arity spectrum is exactly the odd numbers. By Theorem A the spectrum of (Z/n, ·) for squarefree n = p_1⋯p_r is {m : gcd(m, p_i − 1) = 1 for all i}; for n = 15 this is the odd numbers, for n = 7 it is {m : gcd(m, 6) = 1}, for n = 6 it is the odd numbers, and for n = 2 it is every m ≥ 1 ((Z/2, ·) = {0, 1} is a semilattice, the Horn case).
