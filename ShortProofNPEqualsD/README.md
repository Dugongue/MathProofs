# A short proof of NP = D, with a small exponent

> **Status.** NP = D is proved in Lean 4, with no `sorry` and only the standard axioms (§8). The rest is informal, self-checked and for review: the exponents, soundness over all of Z, and Theorem 3. The theorem NP = D is due to Jingyang Yu ([hexagon 2612.00279](https://hexagonmath.org/pdf/2612.00279v1)). This note gives a different, shorter proof with a small witness length. It borrows from Yu the Pell description of powers and, only for soundness over all of Z, the height bound on the curve 37a1. A light search found no earlier proof of this kind; no novelty is claimed for the individual tools.

ℓ(x) is binary length. Õ hides factors (log n)^{O(1)}. For natural numbers, a ⊆ b means that every set bit of a is set in b.

## 1. Results

**Theorem 1.** There is one integer polynomial F(a,b,w) such that for all a, b ≥ 0:
a ⊆ b ⟺ F(a,b,·) has an integer zero ⟺ F(a,b,·) has an integer zero of Õ(n⁸) bits, n = max(1, ℓ(a), ℓ(b)).

Yu proves this with some polynomial bound. His estimate for the intermediate numbers has an exponent above 10^{599000}, and he leaves open how small an exponent another representation could attain.

**Theorem 2.** Let L ⊆ N be accepted by a nondeterministic one-tape machine in time t(n), t a fixed polynomial with t(n) ≥ n. There is one polynomial F_L(x,w) such that x ∈ L ⟺ F_L(x,·) has an integer zero ⟺ it has one of Õ(t(ℓ(x))^{16}) bits. In particular NP = D.

**Theorem 3 (binomial coefficients and factorials).** The relations z = C(T,U) and z = U! have fixed Diophantine representations over Z, with witnesses polynomial in U and ℓ(T).

Plan: powers (§2) → logarithms to very high precision (§3) → (1+1/B)^T, hence C(T,U), for T of polynomially many bits (§4) → inclusion (§5) → NP (§6). No threshold logic, no iterated-multiplication theorem, no Fourier analysis.

All conditions below are equations, inequalities, congruences and quotients with remainder in a fixed number of integers; they become one polynomial equation by four squares and a sum of squares.

## 2. Powers y = g^e

For C ≥ 4 the integer pairs 0 ≤ s < t with s² − Cst + t² = 1 are exactly (u_j, u_{j+1}), where u₀=0, u₁=1, u_{j+2} = Cu_{j+1} − u_j (descent (s,t) ↦ (Cs−t, s)). Also u_j ≡ j mod C−2 and (C−1)^j ≤ u_{j+1} ≤ C^j. Call (s,t) *a pair at C of index j*.

For g ≥ 2 and e, y ≥ 0 require, with a guard number V ≥ 2^{1024} common to all powers in the system:
- a pair (s₀,t₀) at c = g+e+5 with s₀ ≡ e mod c−2; A = t₀+g²+y+e+V+10; m = Ag−g²−1;
- a pair (s,t) at A with s ≡ e mod A−2 and y ≡ t+(g−A)s mod m;
- **(guard)** the index j of (s,t) is less than A−2.

Then y = g^e: the first index is ≥ e, so t₀ ≥ g^e; m > A > max(g^e, y); j ≡ e mod A−2 and the guard give j = e; and u_{j+1}+(g−A)u_j ≡ g^j mod m, because both sides start 1, g and g² ≡ Ag−1. Conversely, if y = g^e, index e works in both places. The unknowns have O(e·ℓ(A)) bits, and ℓ(A) = O(e·ℓ(g+e) + ℓ(V)).

**The guard, two ways.**
(i) *Budgeted (enough for NP = D).* If F is only tested on witnesses of at most Q(ℓ(x)) bits, Q a polynomial, no condition is needed: take V = x+κ with κ so large that Q(ℓ(x)) < x+κ for all x. As t ≥ 2^j, the index satisfies j ≤ ℓ(t) ≤ Q(ℓ(x)) < A−2. (The honest lengths grow only by a factor polynomial in log κ, so Q and κ can be chosen consistently.) This uses no elliptic curve.
(ii) *Sound over Z.* Add one rational point R on y²+y = x³−x with V·H(R) ≤ H(R+P) ≤ V²·H(R), P = (0,0), H the height of x, and require t ≤ H(R) in every power. By Yu's Lemma A.2, for every V ≥ 2^{1024} such R exist, and all of them satisfy ½(log₂V)² ≤ log₂H(R) ≤ 45(log₂V)². So j ≤ log₂t ≤ 45(log₂V)² < V−2 < A−2. If all honest t have at most Λ bits, choose ℓ(V) ≈ √(2Λ). One window serves all powers, and costs O(Λ) bits. (Yu uses two windows per power.)

*Cost.* A power costs Õ(e·(ℓ(y)+ℓ(V))) bits, when g ≥ e or up to logarithms otherwise.

## 3. Logarithms

For ν ≥ 1 and integers a ≥ 1, b ≥ 1 let p_ν(a,b) = Σ_k C(ν,k)² a^k (a+b)^{ν−k}. It is the coefficient of s^ν in ((1+as)(1+(a+b)s))^ν. So with R = ((1+a)(1+a+b))^ν + 1,
 ((R+a)(R+a+b))^ν = hR^{ν+1} + p_ν R^ν + l, 0 ≤ p_ν < R, 0 ≤ l < R^ν, h ≥ 0:
p_ν is determined by finitely many powers. (p₀ = 1.)

**Lemma 4.** Let ν ≥ 1, a > 2^{7ν}b, and either b = 1, or a odd and b > 2ν a power of two. Let L, q, q' be integers with
 1 ≤ L ≤ 4^ν, ν(p_{ν−1}q − p_νq') = 2L b^{2ν−1}, 0 ≤ q ≤ (b/a) L p_ν.
Then λ = q/(L p_ν) satisfies 0 < log(1+b/a) − λ < (b/a)^{2ν+1}. Such L, q, q' exist.

*Proof.* Put y = a/b, and let P_ν(t) = (1/ν!)(d/dt)^ν[t^ν(1−t)^ν] = Σ C(ν,k)²(−t)^k(1−t)^{ν−k}. Integrating by parts ν times,
 ε_ν := ∫₀¹ P_ν(t)/(y+t) dt = ∫₀¹ t^ν(1−t)^ν/(y+t)^{ν+1} dt ∈ (0, y^{−ν−1}).
Write P_ν(t) = P_ν(−y) + (y+t)S(t,y), with S integral of total degree < ν. So ε_ν = π_ν log(1+1/y) − κ_ν, where π_ν = P_ν(−y) = b^{−ν}p_ν(a,b) ≥ y^ν, and κ_ν = −∫S dt is a polynomial in y of degree < ν with coefficients in (1/ℓ)Z, ℓ = lcm(1,…,ν) ≤ 4^ν (Hanson: ≤ 3^ν). Next,
 π_{ν−1}κ_ν − π_νκ_{ν−1} = π_νε_{ν−1} − π_{ν−1}ε_ν
is a polynomial in y, and for y → ∞ tends to C(2ν,ν)·(ν−1)!²/(2ν−1)! = 2/ν. So it equals 2/ν. Hence, with q_i = b^iκ_i, the choice L = ℓ, q = ℓq_ν, q' = ℓq_{ν−1} satisfies the equation; and 0 ≤ q_ν ≤ p_ν log(1+b/a) ≤ p_νb/a (κ_ν > 0, since π_ν log(1+1/y) > y^{ν−1}/2 > y^{−ν−1}). For this choice λ = κ_ν/π_ν, and log(1+b/a) − λ = ε_ν/π_ν, as required.

*Uniqueness of λ.* For any solution, (q − Lq_ν, q' − Lq_{ν−1}) = σ·(p_ν, p_{ν−1}) with σ rational. ℓ times the left side is integral, so ℓgσ ∈ Z for g = gcd(p_ν, p_{ν−1}). From ν(p_{ν−1}ℓq_ν − p_νℓq_{ν−1}) = 2ℓb^{2ν−1} we get g | 2ℓb^{2ν−1}. If b = 1, g ≤ 2ℓ. If b > 2ν is a power of two and a is odd, then p_ν ≡ C(2ν,ν)a^ν mod b, and the 2-part of C(2ν,ν) is at most 2ν < b; so the 2-part of g is at most 2ν, the odd part divides ℓ, and g ≤ 2νℓ. Thus σ = 0 or |σ| ≥ 1/(2νℓ²). But q and Lq_ν both lie in [0, Lp_νb/a], so |σ| ≤ Lb/a < 4^ν/2^{7ν} ≤ 1/(2νℓ²). So σ = 0. ∎

What happens here: a Padé numerator is pinned down by the denominators alone, through a determinant identity; the integers L, which should be lcm(1,…,ν), need not be certified.

## 4. Binomial coefficients of long numbers

Let W(T) = W_{U,B}(T) = Σ_{j≤U} C(T,j)B^{U−j}. If B > T^U, then C(T,U) = W(T) mod B.

**Lemma 5.** For U, T ≥ 1 and B ≥ (2^{16}T)^{U+2}, the number W(T) is determined by a fixed system: with ν = U+1,
(1) λ₁ from Lemma 4 for (B, 1);
(2) a odd, b > 2ν a power of two, b²B ≤ a², and λ₂ from Lemma 4 for (a, b);
(3) |λ₂ − Tλ₁| ≤ B^{−U−1};
(4) |B^U(1+b/a) − W| < 1/2.

*Proof.* B > 2^{7ν} and a/b ≥ B^{1/2} > 2^{7ν}, so Lemma 4 applies. Let z = 1+b/a, z* = (1+1/B)^T. Then |log z − log z*| ≤ B^{−U−1} + B^{−U−3/2} + T·B^{−2U−3} ≤ 3B^{−U−1}. As z, z* < 2, |z − z*| ≤ 8B^{−U−1}, so B^U|z−z*| < 1/8. And B^Uz* − W(T) = Σ_{j>U}C(T,j)B^{U−j} ∈ [0, 2T^{U+1}/B] ⊂ [0, 1/8). So the integer nearest to B^Uz is W(T).

*Existence.* T/B ≤ z*−1 ≤ 2T/B. Take b ≥ B^{U+3} a power of two and a odd with |a − b/(z*−1)| ≤ 1. Then |b/a − (z*−1)| ≤ 1/b, b/a ≤ 3T/B ≤ B^{−1/2}, and |λ₂ − Tλ₁| ≤ B^{−U−3} + B^{−U−3/2} + T·B^{−2U−3} ≤ B^{−U−1}. ∎

*The power of two b.* Any will do for soundness, so b = 2^f with f an unknown suffices for Theorem 3. In §5 we take b = 2^{4096U⁵}, written as b₅ with b₀ = 2^{4096}, b_{i+1} = b_i^U.

**Factorial.** For U ≥ 2 and T₀ = U^{U+3}, U! = ⌊T₀^U / C(T₀,U)⌋, since T₀^U/C(T₀,U) = U!∏_{i<U}(1−i/T₀)^{−1} ∈ [U!, U!(1+U²/T₀)] and U!·U² < T₀. This proves Theorem 3. (T = 0, U = 0 and U = 1 are trivial cases.)

## 5. Inclusion: proof of Theorem 1

Unknowns U ≥ 2, M, n ≥ 1, and w = 2U, k = w², Q = M^{2k}. Conditions:

**(A) Rows.** gcd(M, U!) = 1. There is T' ≥ 1 with C(T',U) ≡ 0 mod Q and T'+U ≡ 0 mod M. Put P = T'+U.

Let p be a prime dividing M, p^v exactly. Then p > U, so p is odd and U! is a unit. Q | C(T',U) gives p^{2k} | ∏_{i<U}(T'−i). At most one factor is divisible by p, so T' ≡ i mod p^{2k} for some 0 ≤ i < U, and p^v | i+U (as v < 2k·v, also mod p^{2kv}). As 0 < i+U < 2U < 2p, we get i+U = p and v = 1. So: *M is a product of distinct primes between U and 2U, and P ≡ p mod p^{2k} at each of them.* No primality test was needed. By CRT, integers mod Q are "wires" with one value mod p^{2k} in each row p.

**(B) Labels.** There are T ≥ 1 and B ≥ (2^{16}T)^{U+2} with **B ≡ 1 mod Q** and C(T,U) ≡ 0 mod Q. Put E = W_{U,B}(T).

As in (A), T ≡ i_p mod p^{2k} with 0 ≤ i_p < U. For j ≤ U < p, C(T,j) is a polynomial in T with p-integral coefficients, so E ≡ Σ_{j≤U}C(i_p,j) = 2^{i_p} mod p^{2k}. *So E is a power of two, 2^{i_p}, in each row.*

**(C) Sums.** Let 2H ≡ P^w − 1 mod Q. For a wire G write Σ(G) = τ if there are c, Y with
 c ≡ G·H^w, Y·P^k ≡ c·M^k (mod Q), 0 ≤ Y < M^k, (τ−1)M^k < 2^wY ≤ τM^k.

**Lemma 6.** If G ≡ g_p mod p^{2k} with integers 0 ≤ g_p < 2^U, then Σ(G) exists and equals Σ_p g_p.
*Proof.* At row p, c ≡ c_p := g_p((p^w−1)/2)^w, and dividing the second congruence by p^k, Y ≡ c_p(M/p)^k mod p^k. So Y ≡ Σ_p c_p(M/p)^k mod M^k. The right side equals M^k·2^{−w}Σ_p g_p(1−p^{−w})^w, as k = w². There are fewer than U rows, so Σg_p < U·2^U ≤ 2^w; so it lies in [0, M^k) and equals Y. Finally 0 ≤ Σg_p − 2^wY/M^k ≤ Σ_p g_p·w·p^{−w} < 2^w·w·3^{−w} < 1, as w < (3/2)^w for all w ≥ 1. Existence: this Y and c. ∎

**(D) Inclusion.** There are s, s' with s² ≡ s, s'² ≡ s', s·s' ≡ s mod Q, and
 Σ(1) = n, Σ(E) = 2^n − 1, Σ(sE) = a, Σ(s'E) = b.

*Soundness.* By Σ(1) = n there are n rows. The n powers of two 2^{i_p} add up to 2^n−1, a number with n binary ones. A sum of n powers of two has n ones only if they are distinct. So the 2^{i_p} are 1, 2, …, 2^{n−1}, each once. In each row s and s' are 0 or 1, so they are the binary digits of a and b at position i_p, and ss' = s says a ⊆ b.

*Completeness.* By Chebyshev there is U = O(n log n), U ≥ 2, with n primes in (U, 2U) and U ≥ n. Let M be their product, T' ≡ p−U and T ≡ i_p with i_p = 0,…,n−1 in some order, s, s' the digits; T, T' ∈ [1,Q]. B is the least admissible number.

*Length.* In powers of n, up to logarithms: U, w, n are ~n, k ~ n². M | C(2U,U), so ℓ(M) ≤ 2U+1 and ℓ(Q), ℓ(T), ℓ(T') ~ n³. ℓ(B) ~ n⁴ (precisely (U+3)·log₂B < 4096U⁵, so b is large enough). ℓ(a), ℓ(b), ℓ(W) ~ n⁵ (a, b of Lemma 5). p_ν(a,b) and R have n⁶ bits, ((R+a)(R+a+b))^ν has n⁷. This power has exponent ν ~ n, so its Pell numbers have n⁸ bits. The other powers are cheaper: P^k has n⁵ bits and exponent n², the rest have exponent ~n and at most n⁶ bits, M^{2k} has n³ bits and exponent n². The guard number has ℓ(V) ~ n⁴ and the window n⁸. Total Õ(n⁸). ∎

*Numbers fixed by the input, such as 2^n, are powers as in §2. The bases 0, 1 do not occur.*

## 6. NP: proof of Theorem 2

Let I = 2^m − 1. For words u, v ⊆ I: u∧v = 0 ⟺ u ⊆ I−v; and z = u∧v ⟺ z ⊆ u, z ⊆ v, (u−z)∧(v−z) = 0. All are inclusions.

Let N be a one-tape machine for L, running in fewer than S−3 steps, where S = t(n)+n+4 and n = ℓ(x) is certified by 2^{n−1} ≤ x < 2^n (x = 0 is treated separately). Write its computation as S rows of S cells; cell i of row r is number rS+i. A cell holds a symbol from a finite alphabet: # in cell 0 of each row, a tape symbol, or a tape symbol with a state. Put m = S². For every symbol σ take a word X_σ ⊆ I, whose bit j says that cell j holds σ. Conditions:
- the X_σ are pairwise disjoint and add up to I; X_# = (2^{S²}−1)/(2^S−1);
- for every forbidden window (σ₀,σ₁,σ₂;σ₃), σ₁ ≠ #: 2^{S+1}X_{σ₀} ∧ 2^SX_{σ₁} ∧ 2^{S−1}X_{σ₂} ∧ X_{σ₃} = 0 (with I enlarged); this says that cell j is not σ₃ when cells j−S−1, j−S, j−S+1 are σ₀,σ₁,σ₂;
- first row: in cell 1 a blank with the start state; in cells 2,…,n+1 the digits of x, i.e. X₁∧4(2^n−1) = 4x and X₀∧4(2^n−1) = 4(2^n−1−x); in the rest of the row blanks;
- X_{acc} ≠ 0 for the sum X_{acc} of the X_σ with accepting state.

Nondeterminism needs a remark: windows alone must not let two neighbouring cells choose different transitions. Let the chosen transition be written into the symbol of the head cell; then the three-cell window determines the next cell except for the choice written at the new head position, and that choice is made in one cell. So accepted tableaux are exactly the accepting computations. There are boundedly many inclusions, between words of O(S²) bits. By Theorem 1 the witnesses have Õ(S^{16}) bits. The Pell guard is common to all of them. For t polynomial, NP ⊆ D; D ⊆ NP is trivial. ∎

**Remark (not needed).** The last factor n in n⁸ is the exponent in the Pell pair for x^ν. If U+1 = v^r for a fixed r, x^ν can be formed by r powers with exponent v, and the bound of Theorem 1 becomes n^{7+1/r} up to logarithms; the other power occurring at that size, with exponent ν−1, is treated by x^{ν−1}·x = x^ν.

## 7. Scope

- With the length budget kept outside the equation (guard (i) of §2), the proof of NP = D is self-contained apart from Chebyshev's theorem on primes in (U, 2U) and the bound lcm(1,…,ν) ≤ 4^ν. No elliptic curve is needed.
- Soundness over all of Z (guard (ii)) uses Yu's Lemma A.2, hence that the rational points of 37a1 form the group generated by (0,0). An elementary replacement, using only gcds and a descent on t² = s⁴ − 2d⁴, is in [BoundedArithmeticNPEqualsD](../BoundedArithmeticNPEqualsD/Window.md).
- The steps most worth checking: uniqueness of λ in Lemma 4; the rounding in Lemma 5 with B prescribed modulo Q; the length count in §5; the nondeterministic windows in §6.
- Open: whether the exponent 8 can be lowered substantially (no lower bound above the trivial one is known here); random-access machines instead of one tape in Theorem 2.

## 8. The Lean proof

Run `lake exe cache get` and `lake build` in this folder (Lean and Mathlib v4.33.0). The main theorem, in [ShortNPD/Equal.lean](ShortNPD/Equal.lean), is

```lean
theorem ShortNPD.np_eq_d (L : Set ℕ) : InNP L ↔ InD L
```

The definitions are in [ShortNPD/Machine.lean](ShortNPD/Machine.lean).
- `InNP L`: some nondeterministic Turing machine with one two-way infinite tape and some polynomial p satisfy: x ∈ L if and only if a run on the binary digits of x accepts within p(ℓ(x)) steps.
- `InD L`: some integer polynomial F in finitely many variables and some polynomial p satisfy: x ∈ L if and only if F(x, w) = 0 for some natural numbers w below 2^{p(ℓ(x))}.

`ShortNPD.lean` checks that the theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. The development is independent of Yu's. It does not cover the exponents 8 and 16, soundness over all of Z, or Theorem 3.

NP ⊆ D follows §§2–6, with these simplifications.
- **Logarithms without analysis.** Lemmas 4 and 5 are replaced by a B-adic statement. Two explicit polynomial sequences P = P_n(z), S = S_n(z) satisfy (1+z)(S′P − SP′) = P² − (n!)²z^{2n}, so S/P agrees with log(1+z) up to order 2n. If all prime factors of B exceed 2n, b ≡ 0 mod B and k ≤ 2n+1, then S(b)/P(b) ≡ T·S(B)/P(B) mod B^k if and only if 1+b ≡ (1+B)^T mod B^k. There is no real logarithm, no integral and no bound on lcm(1,…,ν).
- **Choice of B.** B = g^m + 1, with m a power of two and g even. Every prime factor of B exceeds 2m, so it is prime to the small factorials. If Q divides g, then B ≡ 1 mod Q, as §5(B) needs.
- **Primes.** The primes come from the factorisation of central binomial coefficients, with U of order n² instead of n log n.
- **Machine runs.** Instead of windows, the tableau uses linear equations and bitwise inclusions only. Both directions are proved by removing one row at a time.
- **Guard.** Version (i) of §2, with V = x + κ.

**D ⊆ NP.** The machine must guess w and check F(x, w) = 0 and the bound on w. It keeps a vector u of numbers, starting from 0. In each step every entry is replaced by c·u_i + a with small constants: digits are appended to x and w, and n, 2^n − 1 are counted up together. The tape holds in binary all monomials in u of bounded degree. A step is a linear map on these, so one sweep of a finite automaton with carries carries it out, and the final polynomial conditions are linear equations between monomials. No multiplication is ever performed.

| Module | Content |
|---|---|
| `Basic`, `PowGadget`, `Family` | polynomial equations with short solutions; powers |
| `LogSeq`, `LogPure` | the sequences P and S; (1+B)^T modulo B^k |
| `BinPure`, `CenGadget`, `BinGadget` | binomial coefficients |
| `Bits`, `InclPure`, `Incl2`, `InclGadget` | bitwise inclusion |
| `Machine`, `Tableau`, `Main` | Turing machines; NP ⊆ D |
| `Sweep`, `Monom`, `Equal` | D ⊆ NP; the theorem |
