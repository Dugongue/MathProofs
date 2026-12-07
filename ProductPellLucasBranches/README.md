# Product × Pell, Lucas branches: general d, complete decision

Status: **written proof, not independently audited.** Informal mathematics; no computation is used in any proof.

Setting: the product × Pell stratum of three-product systems (H_3), pq = L(r, t) + c, r² − dt² = up + vq + w with
congruence conditions, left open by ThreeProductSystemsStrata and partly decided (d = 2, L = r) in
ProductPellBrauerManinAndDivisorClasses. Here: the sub-stratum u = v = 0, c = 0, w = 1, L ∈ {r, t}, for every
non-square d > 1 and every residue class of (p, q, r, t) modulo m with p, q units mod m.

| Result | Statement | Status |
|---|---|---|
| Lemma 1 | ℓ ∤ 2d divides t_k iff ord(ε mod ℓ) divides 2k; divides r_k iff v_2(ord) = v_2(k) + 2 and the odd part of ord divides k | PROVED-informal (classical) |
| Lemma 2 | Odd primes never obstruct: inside any Chebotarev class of Q(ζ_M, √d, ε^{1/2^s}) there are infinitely many ℓ with ord(ε mod ℓ) prime to a given odd n | PROVED-informal |
| Theorem C | **t-branch** pq = t, r² − dt² = 1, (p,q,r,t) ≡ (a,b,r_0,t_0) mod m: solvable iff t_0 ≡ ab and the Pell equation has a point ≡ (r_0, t_0). The product adds no obstruction | PROVED-informal |
| Theorem D | **r-branch** (m even): solvable iff r_0 ≡ ab and a ∈ ±⟨C_ν⟩ for some admissible ν, where C_ν = classes of primes with v_2(ord ε) = ν and ν is fixed by the 2-adic part of the index progression | PROVED-informal |
| Theorem E | The sets C_ν are given by a finite Kummer–cyclotomic check (entanglement level ≤ 2, by Schinzel's theorem) and are constant for ν ≥ ν*; hence the r-branch is decidable | PROVED-informal |
| Check | d = 2 recovers the mod 2^{e+2} obstruction of ProductPellBrauerManinAndDivisorClasses | PROVED-informal |

Answer to "are size + congruences + reciprocity complete on product × Pell?": on these Lucas branches yes; size plays
no role, odd primes impose nothing, and the only reciprocity is the 2-adic Kummer condition defining C_ν. On the
t-branch even that disappears: composite divisors (e.g. 85 = 5·17 ≡ 13 mod 24 dividing t_9 for d = 3) defeat the
prime-by-prime obstruction.

## Open questions

- General linear forms L = αr + βt not proportional to a shifted r_k or t_k: prime divisors in residue classes become
  an Artin-type problem (density known only under GRH in comparable cases). Decidability open.
- c ≠ 0, several Pell orbits (w ≠ 1) with such forms, and u, v ≠ 0 (fibres can be infinite).
- Non-unit residue classes for p or q.
- Whether the obstructions C_ν for ν ≥ 4 are Brauer–Manin (they need classes of order 2^{ν−2}).

## Credits

Lemma 1 is of the classical Lucas-sequence type (J. C. Lagarias, Pacific J. Math. 118 (1985); P. Moree, Pacific J.
Math. 186 (1998)). Lemma 5 uses A. Schinzel's theorem on abelian binomials (Acta Arith. 32 (1977)). Context:
P. Moree and P. Stevenhagen on prime divisors of the Lagarias sequence. Chebotarev, Kummer, Capelli, Dirichlet:
standard. Full proofs in [Proof.md](Proof.md).
