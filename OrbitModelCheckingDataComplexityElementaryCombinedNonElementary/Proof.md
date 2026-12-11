# Proofs

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public), statement 40, for Result 1. Result 2 is unconditional modulo Meyer's theorem (cited by name, not opened).

tower_0(x) = x and tower_{k+1}(x) = 2^{tower_k(x)}. From the companion package SkolemAndSimplePositivityTowerHeightsAndHardness (Result 1, a reading of the Lean definitions) we use, for an integer recurrence of order N whose coefficients and initial values have absolute value ≤ M:

  (★) log₂ skolemExplicit(N, M) ≤ 2·tower_5(N! + 2N + 440) + 3·tower_2(4(N!)^2)·log₂(M + 2), and skolemPeriod(N) = P(N) ≤ tower_2(4(N!)^2).

P(N) = ((2·N!)^{N!+1})! is non-decreasing in N, and P(a) divides P(b) for a ≤ b, since both are factorials.

## 1. Result 1 (data complexity)

**Step 1: each atom is an integer recurrence.** Let q ≥ 1 be a common denominator of the entries of M and s, and write M = M'/q, s = s'/q with integer M', s'. For P = Σ_{|α|≤D} c_α X^α put

  v_k := q^{D(k+1)}·P(M^k s) = Σ_α c_α q^{(D−|α|)(k+1)} ((M')^k s')^α ∈ Z.

Then v_k = 0 iff P(M^k s) = 0. Let W = ⊕_{e=0}^{D} Sym^e(Q^d), with the monomial basis, and A = ⊕_e q^{D−e}·Sym^e(M'), an integer matrix of size N' := binom(d+D, D) ≤ 2^{d+D}. Then v_k = λ(A^k ω) for an integer vector ω and an integer functional λ, both read off from s', q and the c_α. By Cayley–Hamilton, v satisfies the integer recurrence whose characteristic polynomial is the characteristic polynomial χ_A, which is monic of degree N'. Bit sizes: the entries of Sym^e(M') are bounded by (d‖M'‖)^e·d^e. The coefficients of χ_A are bounded by 2^{N'}(N'·max entry)^{N'}. The initial values v_0, …, v_{N'−1} are computed exactly. All of these have bit length ≤ N'·poly(n). So each atom j gives an integer recurrence of order N'_j ≤ N' ≤ 2^n and height M_j with log₂(M_j + 2) ≤ 2^n·poly(n), computed in time 2^{O(n)}.

**Step 2: the characteristic word is ultimately periodic, with explicit preperiod and period.** By `skolemZerosPeriodic_explicit`, for k, k' > B_j := skolemExplicit(N'_j, M_j) with k ≡ k' (mod P(N'_j)), v^{(j)}_k = 0 iff v^{(j)}_{k'} = 0. Put B* = max_j B_j and L* = P(N'). Every P(N'_j) divides L*. For k > B*, the letter w(k) depends only on k mod L*, so w = u·v^ω with |u| = B* + 1 and |v| = L*.

Sizes: N'! ≤ 2^{n·2^n} ≤ 2^{2^{2n}}. By (★), log₂B_j ≤ 2·tower_5(2^{2^{2n}} + 2^{n+1} + 440) + 3·tower_2(4·2^{2^{2n+1}})·2^n poly(n) ≤ tower_7(2n + 2). So B* ≤ tower_8(2n + 2), and L* ≤ tower_2(2^{2^{2n+2}}) = tower_4(2n + 2), which is negligible.

**Step 3: compute w on [0, B* + L*].** Compute each v^{(j)} up to index B* + L* exactly, as in the companion package: time (B* + L*)^3·poly(N', n)·ℓ ≤ tower_8(2n + 3).

**Step 4: evaluate φ.** By Büchi's theorem, φ is equivalent to a deterministic Muller automaton 𝒜_φ. It is fixed, because φ is fixed. Run 𝒜_φ on u. Then run it on v repeatedly, recording the state at the start of each copy. A state repeats after at most |𝒜_φ| copies, and the set of states visited in the cycle of copies decides acceptance. The time is O((|u| + |𝒜_φ|·|v|)·|𝒜_φ|).

The total time is tower_8(2n + 3), so ALG-MSO is in 8-EXPTIME for each fixed φ.

**Fixed d and D.** Then N' is a constant and log₂(M_j + 2) ≤ poly(n). By (★), log₂B_j ≤ C_{N'} + C'_{N'}·poly(n), so B* ≤ 2^{poly(n)} and L* is a constant. Steps 3–4 take 2^{poly(n)} time: EXPTIME. ∎

## 2. Result 2 (combined complexity)

Take d = 1, M = (1), s = (1), ℓ = 0. The characteristic word is ∅^ω, and ALG-MSO asks whether (N, <) ⊨ φ. So the restriction of ALG-MSO to this single system is the decision problem of the MSO theory of (N, <). Weak MSO (quantification over finite sets) of (N, successor) embeds into it in linear time: relativise each set quantifier to finite sets, using "X is finite" ⟺ ∃y ∀x (x ∈ X → x < y), and define successor from <. By Meyer's theorem (cited by name, not opened), the weak MSO theory of one successor is not elementary-recursive: for every k it is not in DTIME(tower_k(n)). Hence ALG-MSO with φ in the input is not elementary-recursive, already on one fixed system. No arithmetic hypothesis can change this, because these instances involve no arithmetic. ∎

## 3. Result 3 and Result 4

Result 3: the automaton 𝒜_φ has size tower_{O(|φ|)} (Büchi's construction with iterated determinisation and complementation), and the data part takes tower_8(O(n)) by Result 1. Together this is tower_{O(|φ|)} ∘ tower_8(O(n)) as an upper bound. Result 2 shows the non-elementary dependence on |φ| is necessary.

Result 4: Theorems 2 and 3 of LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity contain the trivial system above, which is diagonalisable with no predicates, so Result 2 applies to both. For Theorem 3 with rational data, Result 1 gives elementary data complexity. Theorem 2 concerns semialgebraic predicates, and there the word need not be ultimately periodic. Example: the sign word of v_k = Re((3 + 4i)^k) is not ultimately periodic, because the argument of 3 + 4i is not a rational multiple of π. So Step 2 fails, and the data complexity is left open. ∎

## 4. Self-check

- Step 2 uses periodicity of zeros for all integer recurrences, which is exactly `skolemZerosPeriodic_explicit` (no simplicity assumption). The constant atom 0 = 0 (P = 0) is excluded by taking P_j ≠ 0. If P_j vanishes identically on the orbit, its recurrence is the zero sequence, whose zeros are all k, which is consistent with periodicity.
- Integrality of v_k: each monomial of degree |α| ≤ D contributes q^{−|α|(k+1)} (since (M^k s) = q^{−(k+1)}(M')^k s'), which is cleared by q^{D(k+1)}.
- Result 2 does not contradict Result 1: Result 1 fixes φ.
