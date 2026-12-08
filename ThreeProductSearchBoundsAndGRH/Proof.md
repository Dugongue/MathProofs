# Search bounds for three-product systems, and exactly where GRH enters: proofs

**Status: written proof, not independently audited; conditional results depend on the cited GRH statements.**
Informal mathematics; no computation is used.

GRH labels used here:
- **[D-GRH]**: GRH for Dirichlet L-functions, Lean-verified (L. Alpöge with Claude, November 2026), not human-checked.
- **[ERH]**: CONDITIONAL on the announced statement ExtendedRiemannHypothesis.lean (L. Alpöge and coauthor,
  December 2026; statement released without proof): RH for every Dedekind zeta function.

Packages cited: `FreeThreeProductSystemsDecidable` [Free], `ThreeProductTernaryFibresDecidable` [Ter],
`ThreeProductTernaryRealPlace` [Real], `ThreeProductTernaryRealQuadraticCase` [RQ], the product × Pell packages
`ProductPellLucasBranches`, `ProductPellNonLucasBranches`, `ProductPellNonLucasBadPrimes`, and
`ProductPellArtinHypothesisUnderAnnouncedERH`, `ProductPellArtinHypothesisFromAnnouncedERH` [ArtinERH].

## 1. The three auxiliary choices in the decision procedures

Every sufficiency proof in [Free], [Ter], [Real], [RQ] builds one fibre q = gP:

(a) **Local certificate.** For each ℓ in the finite bad set D, a point a_ℓ ∈ U_ℓ and a precision K_ℓ such that
    a_ℓ(1 + ℓ^{K_ℓ}Z_ℓ) ⊂ U_ℓ (and, in [RQ] shapes (i), (iii), carrying the chosen invariant). Put
    g = ±∏ ℓ^{v_ℓ(a_ℓ)}, M_0 = ∏_{ℓ∈D} ℓ^{K_ℓ + v_ℓ(a_ℓ)}.
(b) **Auxiliary steering modulus** (only in [Ter] and [RQ] shape (ii)): r² with r a Schur prime ([Ter] Lemma 3), or
    an inert prime ℓ_0 of Q(√δ) ([RQ] §1). Put M = M_0·r² (resp. M_0·ℓ_0, resp. M_0).
(c) **A prime P** in one invertible residue class modulo M (Dirichlet).

**Lemma 1.1 (the Schur prime is elementary and small).** Let u ∈ Z[t] be nonconstant, squarefree, and B a finite set
of primes with product β. There is a prime r ∉ B, r not dividing a fixed nonzero integer N_0, with a simple root of u
modulo r, and r ≤ |u(t_1)| for some t_1 ≤ (β N_0 |u(0)|)^{O(1)}·2.

*Proof.* Euclid–Schur argument. If u(0) = 0, u(t) = t·u_1(t) and any prime r ∉ B with r ∤ N_0 works with root 0
(simplicity: r ∤ u_1(0) after adding u_1(0) to N_0). Otherwise take t_1 = β N_0 u(0)²·m with m ≥ 1 the least
integer making |u(t_1)| > |u(0)|. Then u(t_1) ≡ u(0) (mod βN_0 u(0)²), so for every prime ℓ | βN_0,
v_ℓ(u(t_1)) = v_ℓ(u(0)) and u(t_1)/u(0) ≡ 1 (mod βN_0 u(0)); hence u(t_1)/u(0) ≠ ±1 has a prime factor r outside
B ∪ {primes of N_0 u(0)} (it is an integer since u(0) | t_1, and ≠ ±1 once |u(t_1)| > |u(0)| and the modulus is
≥ 3). Then r | u(t_1), r ∤ u(0), so t_1 is a root mod r; adding disc(u) to N_0 makes it simple. Since u is
nonconstant, |u(t_1)| = |u(0)| for at most 2·deg u values of m, so m ≤ 2 deg u + 1 suffices, and t_1, r are
polynomial in βN_0 and the height of u. ∎

So step (b) never needs Chebotarev, effective or not. (Proving Schur's theorem with a least-prime bound via the
Chebotarev theorem would need GRH for the Dedekind zeta function of the splitting field of u, which for a non-abelian
cubic is [ERH]; the elementary argument makes this unnecessary.) The inert prime ℓ_0 of [RQ] is the least prime
outside a finite excluded set S with Kronecker symbol (δ/ℓ_0) = −1. Unconditionally it is ≤ (|disc F|·∏S)^{O(1)}
(Burgess–Vinogradov; even the trivial bound from a non-principal character sum over one period suffices for
polynomiality); under [D-GRH] it is O((log(|disc F|·∏S))²) (Ankeny; Bach), and [D-GRH] suffices because the
Kronecker symbol is a Dirichlet character. KNOWN-IMPLICATION.

**Lemma 1.2 (least prime in the progression).** For gcd(b, M) = 1 the least prime P ≡ b (mod M) satisfies
- unconditionally P ≪ M^5 with an effective constant (Linnik; exponent 5 by Xylouris);
- under [D-GRH], P ≤ (φ(M) log M)² for M ≥ 4 (Lamzouri–Li–Soundararajan, explicit; earlier Bach–Sorenson). This
  needs GRH only for the Dirichlet L-functions mod M, so [D-GRH] suffices. KNOWN-IMPLICATION.
Avoiding the finitely many excluded primes (numerators of E, ℓ_0, r) costs at most a bounded factor in either bound
(apply the bound to the progression modulo M times a fixed product, or note the excluded set has size O(1)).

## 2. Fibre solutions are polynomially small

**Lemma 2.1 (Dietmann; Kornhauser for N = 2).** If Q(X) = F(X) + L(X) + A ∈ Z[X_1..X_N], F nonsingular, has an
integral zero, it has one with |x| ≪_N |Q|^{2100} (N = 3), |Q|^{84} (N = 4), and |Q|^{5N+19+...} (N ≥ 5);
for N = 2 only an exponential bound (28|Q|)^{10|Q|} holds, which is sharp in kind (Pell). QUOTED from
R. Dietmann, Proc. London Math. Soc. 86 (2003), as stated in L. Fukshansky's survey (arXiv:1204.1938, Thm 6.1).

**Theorem 2.2 (search bound).** Let I be an H_3 instance of height H in the free stratum of [Free] or in the ternary
stratum of [Ter], [Real], [RQ] (α ≠ 0, h ≢ 0), and suppose its decision criterion holds with a local certificate of
modulus M as in §1 (equivalently: I is solvable on some non-exceptional fibre). Then I has an integer solution with

    log |solution| ≤ C_0 · (log H + log M),

with C_0 absolute and effective. Under [D-GRH] the contribution of the prime P to C_0 drops from 5 to 2 + o(1); the
remaining constant comes from Lemma 2.1 and is unchanged by any Riemann hypothesis.

*Proof.* By §1, q = gP with |q| ≤ |g|·P ≤ M^{O(1)} (Linnik) or M^{2+o(1)}·|g| ([D-GRH]). On the fibre q the
sufficiency proofs produce, via Colliot-Thélène–Xu, an integral point; so the following integer problem is solvable:
x in the lattice coset Λ_q := {x : (p, q, x) ∈ Ω for p := (L(x) + c_1)/(γq) ∈ Z-coset} (Λ_q is a coset of a full
lattice of index ≤ (γ q N_Ω)^{O(1)}, N_Ω the level of Ω), with G_q(x) := q·[Q_3(x) − βq − c] − (α/γ)(L(x) + c_1) = 0
in the ternary case (respectively the rank-4 fibre quadric in the free case). Choose a basis of Λ_q with entries
≤ index and substitute x = x_* + By: the quadratic part becomes q·BᵀGB, nonsingular, and the height is
(H M)^{O(1)}. Lemma 2.1 (N = 3 or 4) gives y, hence x and p, of size (HM)^{O(1)}. ∎

**Corollary 2.3 (what is and is not polynomial).**
(i) Non-exceptional solvability has witnesses of bit length O(log H + log M). Whether log M (the precision of the
    local certificate at the bad primes) is polynomial in log H is not proved here: it needs an effective bound on
    the radius of a ball inside a nonempty definable open subset of Q_ℓ^k with k ≤ 6 fixed; OPEN as stated, expected
    by effective p-adic quantifier elimination for a fixed number of variables.
(ii) Exceptional fibres are H_2 instances, which contain Pell equations; their minimal solutions can have bit length
    exponential in log H. So the stratum as a whole has no polynomial witness bound; the decision procedures are
    criteria, not searches, there.
(iii) No version of GRH changes (i) or (ii) qualitatively. [D-GRH] improves one exponent; [ERH] is never needed.

## 3. Product × Pell: which GRH, exactly

**Proposition 3.1.**
(a) Lucas branches (pq = r or t, r² − dt² = 1, congruences): decided unconditionally (qualitative Chebotarev for
    Kummer–cyclotomic fields only). No GRH involved.
(b) Non-Lucas branches (pq = αr + βt): sufficiency of the 2-adic Kummer criterion needs the Artin-type hypothesis (H)
    — CONDITIONAL on [ERH] by [ArtinERH].
(c) [D-GRH] does not suffice for (H) by the Hooley–Lenstra method. The method needs a lower bound for primes in a
    Chebotarev class of M·K(ζ_q, ε^{1/q}) uniformly in odd q, with error terms from the zeros of ζ of these fields.
    For odd q ≥ 3 the Galois group of K(ζ_q, ε^{1/q})/Q contains (Z/q) ⋊ (Z/q)^* acting faithfully (ε is not a
    q-th power in K(ζ_q), Schinzel), which is non-abelian; so ζ of this field is not a product of Dirichlet
    L-functions, and Kronecker–Weber cannot reduce the needed zero-free region to [D-GRH]. PROVED (as a statement
    about the method; an unconditional or [D-GRH]-only proof of (H) by other means is not excluded).
(d) Even under [ERH] the procedure gives no polynomial witness bound: solutions contain Pell solutions, whose
    minimal size is the fundamental unit, of bit length up to about √d. KNOWN (Pell).

So, for the question "does GRH close the full product × Pell completeness question": no. [ERH] closes the
non-Lucas pure branches; constant terms c ≠ 0, Pell equations with linear terms up + vq + w, and non-unit residue
classes remain OPEN, and their obstructions are not of Frobenius type (fibres can be infinite, [ThreeProductSystemsStrata]
Prop 7), so no form of GRH addresses them directly.

## 4. Weakest steps

- Lemma 2.1 is quoted from a survey statement, not re-read in Dietmann's paper; the precise exponents are irrelevant
  to every qualitative conclusion.
- Theorem 2.2's reduction to a single quadratic polynomial on a lattice coset (index of Λ_q polynomial in q and the
  level of Ω): routine but not written in coordinates.
- Corollary 2.3(i): the polynomiality of log M is left open.

## 5. Sources

- R. Dietmann, Small solutions of quadratic Diophantine equations, Proc. London Math. Soc. (3) 86 (2003) 545–582;
  S. Kornhauser (N = 2, N ≥ 5); C. L. Siegel (effective search bound); L. Fukshansky, Heights and quadratic forms:
  on Cassels' theorem and its generalizations, arXiv:1204.1938, Theorem 6.1.
- U. V. Linnik; T. Xylouris (exponent 5); E. Bach, J. Sorenson; Y. Lamzouri, X. Li, K. Soundararajan, Conditional
  bounds for the least quadratic non-residue and related problems, Math. Comp. 84 (2015).
- N. C. Ankeny; E. Bach (least non-residue under GRH).
- I. Schur (1912). C. Hooley (1967); H. W. Lenstra Jr. (1977); P. Moree, P. Stevenhagen (2000); A. Schinzel.
- J.-L. Colliot-Thélène, F. Xu, Compositio Math. 145 (2009).
- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
