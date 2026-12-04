# Exponent windows for equations in the Sol lattice

Informal proofs, for review. Not independently audited.

## 0. Setting

O = Z[φ], u = φ², G = O ⋊ ⟨t⟩ with t v t⁻¹ = u v. A relation is *definable* if it is the projection
of the solution set of a finite system of equations over G with constants. By the two-sorted
translation ([Proposition F](../Top100InformalProofs/82/solvable-equations.md)) such systems can
use linear equations between exponents in Z, linear equations in O, and the action (k, v) ↦ uᵏv.

Put δ_c = u^c − 1. From [the earlier note](../Top100InformalProofs/82/sol-logic.md):

- (F1) For c ≠ 0, δ_c divides δ_m in O iff c divides m.
- For odd a, δ_a is a unit times L_a, so δ_a O ∩ Z = L_a Z. (L_a is negative for negative odd a;
  only |L_a| matters.)
- A *virtual integer with denominator a* is an exponent b with a | b, read as m = b/a. Then
  D(a,b) = (u^b − 1)/(u^a − 1) is definable and D(a,b) ≡ m (mod δ_a).
- (Theorem M) For odd a, the relation "m₃ ≡ m₁m₂ (mod L_a)" between virtual integers with
  denominator a is definable. Addition of virtual integers is exact.

## 1. Lemma ER: exponential residues

**Lemma ER.** For odd a, and for each fixed parity of n, the relations

- a | b and b/a ≡ L_n (mod L_a),
- a | b and b/a ≡ F_n (mod L_a)

are definable, with n a plain exponent.

*Proof.* We have φ = u − 1 and √5 = 2u − 3. For n = 2c or n = 2c + 1:

| | n = 2c | n = 2c + 1 |
|---|---|---|
| L_n | u^c + u^(−c) | φu^c − φ⁻¹u^(−c) |
| √5 F_n | u^c − u^(−c) | φu^c + φ⁻¹u^(−c) |

For L_n, impose δ_a D = u^b − 1 and D − L_n = δ_a y with D, y ∈ O. For F_n, replace the second
equation by √5 D − √5 F_n = δ_a y. No L_a is divisible by 5, so √5 is invertible modulo δ_a, and
the equation says b/a − F_n ∈ δ_a O ∩ Z = L_a Z. ∎

**Corollary L′.** Let P be an integer polynomial in q₁,…,q_k and in F_{n_i}, L_{n_i}. Let Γ(a,n) be a
system of linear equations, congruences and divisibilities between linear forms, which also fixes
the parity of each n_i. One can effectively write a system over G that is solvable iff there are an
odd a, integers n satisfying Γ, and integers q with P(q, F_n, L_n) ≡ 0 (mod L_a).

*Proof.* Evaluate P by a straight-line program in virtual integers with denominator a: additions are
exact, products use Theorem M, and the inputs F_{n_i}, L_{n_i} are supplied by Lemma ER. The final
condition is that δ_a divides D(a, output). Divisibility between linear forms is expressed by F1. ∎

## 2. Exponential windows

Call a definable S ⊆ Z² an **exponential window** if for some fixed K:

- (W1) every (a,b) ∈ S has a odd, a | b, m = b/a odd, and |m| ≤ |L_a|^K;
- (W2) for all odd L, L′ there is (a,b) ∈ S with L′ | a and L | m.

**Proposition C′.** If an exponential window exists, then Hilbert's tenth problem over Z reduces to
solvability of systems over G.

*Proof.* Take (a,b) ∈ S with |a| ≥ a₀ (impose that a is a multiple of a large fixed odd number), and
put A = (2K+3)a, which is odd. The number m = b/a is the virtual integer with denominator A and
exponent (2K+3)b. Write the Diophantine instance as gates w_k = w_i + w_j, w_k = w_i w_j, w_k = 1.
Represent each w_k by an exponent e_k with A | e_k, and require

(2e_k + A) divides (2K+3)b,

that is, (2w_k + 1) | m. Since m is odd, m ≠ 0, so |w_k| ≤ |m|. Additive and constant gates are
imposed exactly. Product gates are imposed modulo L_A by Theorem M. Now

|w_i w_j − w_k| ≤ m² + |m| ≤ 2|L_a|^(2K) < |L_A|

for a₀ large, since |L_A| grows like φ^((2K+3)|a|). So product gates hold exactly.

Completeness: for a true solution, let L be the product of all 2w_k + 1, and use (W2) to choose
(a,b) ∈ S with L | m and a a multiple of the fixed odd number above. ∎

## 3. Theorem W

**Theorem W.** The following are equivalent.

1. The graph of multiplication on exponents is definable.
2. The relation W_div of the earlier note is definable.
3. An exponential window exists.

*Proof.* (1) ⇔ (2) is Theorem C of the earlier note.

(1) ⇒ (3). Take S = {(a, a²) : a ∈ 3(2Z+1)}. Here m = a is odd and |a| ≤ |L_a|. For (W2) take
a = 3LL′.

(3) ⇒ (1). Fix plain exponents x, y, z. Choose (a,b) ∈ S, with |a| large as above, such that each of
4x+1, 4y+1, 4z+1 divides a. This forces |x|, |y|, |z| ≤ (|a|+1)/4. Let A = (2K+3)a.

1. By Lemma ER (even index), take a virtual integer v_x with denominator A and
   v_x ≡ F_{2x} (mod L_A).
2. Certify |v_x| ≤ |m| by (2v_x + 1) | m, as in Proposition C′. Since |2x| ≤ (|a|+1)/2, both v_x and
   F_{2x} are much smaller than |L_A| in the sense that |v_x − F_{2x}| < |L_A|. Hence v_x = F_{2x}
   exactly. Do the same for y and z.
3. The graph {(s, F_{2s}) : s ∈ Z} is Diophantine over Z (Matiyasevich; or by MRDP). Impose such a
   definition on virtual integers (x′, v_x), (y′, v_y), (z′, v_z), with every gate value certified
   as in Proposition C′. All gates are then exact.
4. So F_{2x′} = v_x = F_{2x}. As s ↦ F_{2s} is strictly increasing, x′ = x. Likewise y′ = y, z′ = z.
5. Impose z′ = x′y′ as one more product gate. It is exact, so it says z = xy.

Completeness: if z = xy, the Diophantine witnesses depend only on x, y, z. Let L be the product of
2w+1 over this finite list of gate values w, and L′ the product (4x+1)(4y+1)(4z+1) times the fixed
odd number that makes |a| large. Apply (W2). ∎

## 4. Bounds from a single divisibility

**Norm bound.** Let F, G be Laurent polynomials over O in r variables, and z ∈ Z^r with
G(u^z) ≠ 0 and F(u^z) | G(u^z). Then

|N F(u^z)| ≤ |N G(u^z)| ≤ C · u^(D · max|z_i|),

with C, D depending only on G.

*Proof.* The norm is multiplicative and a nonzero element of O has norm of absolute value at least
1. The second inequality is the size of G(u^z) in both real embeddings. ∎

**Consequence.** Suppose G does not involve X_j, and |N F(u^z)| ≥ c·u^(|z_j| − C′ M) whenever
|z_j| ≥ C′(1+M), where M = max over i ≠ j of |z_i|. Then |z_j| ≤ C″(1+M).

The condition on G is needed: u^z − 1 divides u^(2z) − 1 for every z.

## 5. Linear boundedness

**Conjecture LB.** Let R ⊆ Z² be definable with sup{|b| : (a,b) ∈ R} finite for every a. Then there
is C with |b| ≤ C(|a|+1) on R.

LB implies that multiplication on exponents is not definable, since {(a, a²)} is bounded in each
fibre and not linearly bounded. By Theorem W it also excludes exponential windows. LB is open. The
bound of §4 treats one atom; solvability of a system with module unknowns is not a conjunction of
such atoms.

**A limit on decision methods.** Exponent divisibility is definable (F1). Multiplication is
first-order definable in (Z, +, 1, |). So no expansion of (Z,+,1) with a decidable first-order theory,
such as Presburger, Büchi or Semënov arithmetic, can define all definable relations of G on
exponents. This says nothing about decidable existential fragments of richer languages.

## 6. Attempts at a window that failed

1. Forcing b/a = L_{2c} through Lemma ER fixes b/a only modulo L_a; bounding b/a is again a window.
2. Embedding an exponent k as k·1 ∈ O would give W_div directly. The exact maps found from
   exponents to O are Laurent polynomials in u^k. Derivative-type tricks need u − 1 to be a
   non-unit, but u − 1 = φ.
3. The set {k : δ_a² | δ_k} = a·L_a·Z (odd a) is definable, but its generator was not isolated.
4. Centralisers in G reproduce virtual integers and nothing more.
5. With two denominators a | a′, the residue transfers found go only from L_{a′} down to L_a.
6. Higher binomial expressions modulo powers of δ_a give no size bound.

## 7. The Baumslag–Solitar analogue (sketch)

For Z[1/p] ⋊ ⟨p⟩ one has (p^a − 1) | (p^b − 1) iff a | b for a > 0 (suitably read for other signs),
and (p^(ab) − 1)/(p^a − 1) ≡ b (mod p^a − 1). The arguments of §§2–3 are expected to carry over with
modulus p^a − 1, with residues b/a ≡ p^n in place of Lemma ER and the Diophantine graph of s ↦ p^s
in place of s ↦ F_{2s}. The device forcing m ≠ 0 needs changing when p = 2. The details have not been
written out.

## References

- R. D. Gray, A. Levine, *Decidability of equations and first-order theory in Seifert 3-manifold
  groups*, [arXiv 2512.07690](https://arxiv.org/abs/2512.07690).
- Yu. Matiyasevich, 1970 (Davis–Putnam–Robinson–Matiyasevich theorem).
- [Lucas-modular arithmetic and equations in Sol lattices](../Top100InformalProofs/82/sol-logic.md).
- [Equations in solvable groups](../Top100InformalProofs/82/solvable-equations.md).
- [Exponent divisibility](../Top100InformalProofs/86/exponent-divisibility.md).

Priority for the statements above has not been searched exhaustively.
