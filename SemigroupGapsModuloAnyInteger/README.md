# How unevenly can the gaps of a numerical semigroup fall modulo m?

**Status.** Complete informal proof, AI-assisted, with a brute-force check script ([verify.py](verify.py)). Not formalized in Lean and not refereed. Novelty is stated only relative to the literature searches listed below.

## 1. Definitions

A numerical semigroup S is a subset of N = {0,1,2,...} that contains 0, is closed under addition and has finite complement. Elements of N \ S are *gaps*, g = g(S) is their number, F(S) the largest one. PF(S) is the set of gaps x with x + s in S for every nonzero s in S. For an integer m >= 1 and 0 <= r < m let

    n_r = n_r(S) = number of gaps congruent to r mod m,   n(S) = (n_0,...,n_{m-1}).

**m is arbitrary; it need not lie in S.** If m is in S, then n_0 = 0 and (n_1,...,n_{m-1}) are the usual Kunz coordinates. In general n_0 = g(S/m), where S/m = {x : mx in S}. For A in Z/m write n(A) = sum of n_r over r in A.

## 2. Theorems

**Theorem A (gap vectors for an arbitrary modulus).** Let m >= 1. A vector (n_0,...,n_{m-1}) of nonnegative integers is the gap vector mod m of some numerical semigroup if and only if, for all 1 <= s,t <= m-1,

- (K1) n_s + n_t >= n_{s+t} when s+t < m,
- (K2) n_s + n_t + 1 >= n_{s+t-m} when s+t > m,
- (K3) n_s + n_t >= n_0 when s+t = m.

Each such vector is the gap vector of exactly one S with m in S or m in PF(S).

Equivalently (*compression*): in each residue class mod m, replace the gaps by the same number of smallest positive integers of that class. The complement of the new set is again a numerical semigroup. It has the same genus, its Frobenius number is no larger, and S is unchanged exactly when m is in S or PF(S).

**Theorem B (sharp concentration).** Let m >= 2 and let S have genus g >= 1.

1. (m+1) n_0 <= 2g, with equality for infinitely many S.
2. For 1 <= r <= m-1, put e = 1 if m and r are both even and e = 0 otherwise. Then
   m n_r <= 2(g - n_0) + (m-1-r) - e, with equality for infinitely many S, for every pair (m,r).
3. For nonempty A in Z/m let mu(A) = limsup of n(A)/g over numerical semigroups with g -> infinity. Then mu(A) <= 2|A|/m, and **mu(A) = 2|A|/m if and only if A lies in a coset r+H of a subgroup H of Z/m with r not in H.** In that case n(A) = 2|A|g/m holds exactly for infinitely many S.

So a nonzero residue class can hold about twice its fair share of the gaps, never more. Several classes can all reach double density only if they lie in one nontrivial coset. For prime m, no set of two or more classes can.

## 3. Proofs

### Proof of Theorem A

*Necessity.* Let G be the gap set, and G_r the gaps congruent to r. If a, b >= 0 and a+b is a gap, then a or b is a gap.

Counting principle: let h be a gap with h = s+t mod m, and let X be the set of a in [0,h] with a = s mod m. For a in X we have h-a >= 0 and h-a = t mod m, and a or h-a is a gap. Map a to a in the first copy if a is a gap, otherwise to h-a in the second copy. This is an injection of X into the disjoint union of G_s and G_t (two copies of G_s if s=t). Hence n_s + n_t >= |X|.

- (K1): put r = s+t < m, so s < r. If n_r = 0 there is nothing to prove. Otherwise let h = qm+r be the largest element of G_r. Then n_r <= q+1. X = {s+km : 0 <= k <= q} has q+1 elements because s < r. So n_s + n_t >= q+1 >= n_r.
- (K2): put r = s+t-m, so 1 <= r < s (since t < m). If n_r = 0 it is trivial. With h = qm+r as before, X = {s+km : 0 <= k <= q-1} has q elements because r < s < m. So n_s + n_t >= q >= n_r - 1.
- (K3): if n_0 = 0 it is trivial. Otherwise let h = qm be the largest multiple of m that is a gap. The gaps divisible by m lie in {m,...,qm}, so n_0 <= q (0 is not a gap). X = {s+km : 0 <= k <= q-1} has q elements, so n_s + n_t >= q >= n_0.

*Sufficiency.* Given a solution, let S consist of 0, the numbers km with k > n_0, and the numbers s+km with 1 <= s <= m-1 and k >= n_s. Its complement is finite with gap vector (n_0,...,n_{m-1}). For closure take two nonzero elements x, y of S.

- x = km, y = lm: k+l > n_0.
- x = km, y = t+lm with t >= 1: k+l >= l >= n_t.
- x = s+km, y = t+lm with s,t >= 1 and k >= n_s, l >= n_t:
  - s+t < m: x+y = (s+t)+(k+l)m and k+l >= n_{s+t} by (K1).
  - s+t > m: x+y = (s+t-m)+(k+l+1)m and k+l+1 >= n_{s+t-m} by (K2).
  - s+t = m: x+y = (k+l+1)m and k+l+1 > n_0 by (K3).

*Uniqueness.* The S just built satisfies s'+m in S for every nonzero s' in S. If n_0 = 0 then m is in S, and if n_0 >= 1 then m is a gap, hence in PF(S). Conversely let m be in S or PF(S). Then s'+m is in S for every nonzero s' in S. So in each class the nonzero elements of S are closed under adding m, and the gaps of the class are its n_r smallest positive members. Hence S is determined by its gap vector and is the S built above.

*Compression.* By necessity the gap vector of any S satisfies (K1)-(K3), so the set built from it is a semigroup with the same gap vector, hence the same genus. In each class the largest of the n_r smallest positive members is at most the largest gap, so F does not increase. The fixed points are described by the uniqueness argument. QED

### Proof of Theorem B(1),(2)

*(1)* Add (K3) over s = 1,...,m-1: 2(g-n_0) >= (m-1) n_0.

*(2)* Fix r. For s = 1,...,r-1, (K1) with t = r-s gives n_s + n_{r-s} >= n_r. For s = r+1,...,m-1, (K2) with t = m+r-s (also in r+1,...,m-1) gives n_s + n_{m+r-s} >= n_r - 1. Adding all of them,

    2(g - n_0 - n_r) >= (r-1) n_r + (m-1-r)(n_r - 1) = (m-2) n_r - (m-1-r),

which is the claim without e. If m and r are both even, m n_r and 2(g-n_0) are even and m-1-r is odd, so the inequality improves by 1.

*Equality in (1).* For k >= 1 the vector (2k,k,...,k) satisfies (K1)-(K3), and 2g = 2(m+1)k = (m+1) n_0.

*Equality in (2).* Take R >= 5 with R = r mod 2, and set n_0 = 0, n_r = R. For s with 0 < s < r pair s with r-s and choose values with sum R. For s > r pair s with m+r-s and choose values with sum R-1. Within a pair of distinct indices use the two values floor and ceiling of half the sum. For an index paired with itself use half the sum, except in the case below.

- r odd (R odd): no s < r is self-paired. Sums R split as (R-1)/2, (R+1)/2. For s > r the sum R-1 is even, so all values are (R-1)/2, including a self-paired index.
- r even (R even): for s < r all values are R/2. For s > r the sum R-1 splits as R/2-1, R/2. A self-paired index s = (m+r)/2 exists only if m is even. Then give it R/2, so that 2n_s = (R-1)+1.

Then 2(g-n_0) = 2R + (r-1)R + (m-1-r)(R-1) + e = mR - (m-1-r) + e, which is equality. Now check (K1)-(K3). (K3) holds since n_0 = 0. In (K1),(K2) with target r the pair sums were chosen to satisfy them. With a target other than r: if one summand is n_r = R, the left side is at least R, which is at least every value. Otherwise the left side is at least 2h, where h is the least of the values used, and 2h >= R-2, while the target is at most (R+1)/2. Since R >= 5, R-2 >= (R+1)/2. By Theorem A these vectors come from semigroups. QED

### Proof of Theorem B(3)

Take semigroups S_i with genus g_i -> infinity and n(A)/g_i -> mu(A). By compactness pass to a subsequence with n_r(S_i)/g_i -> f(r) for all r. Dividing (K1)-(K3) by g_i gives a function f >= 0 on Z/m with sum 1 and f(s)+f(t) >= f(s+t) for all s,t in Z/m (if s or t is 0 this is trivial because f >= 0). For every r,

    f(r) <= (1/m) sum_s ( f(s) + f(r-s) ) = 2/m.                  (*)

So mu(A) = f(A) <= 2|A|/m.

Suppose equality holds. Then f(r) = 2/m for every r in A, and (\*) is an equality termwise: f(s) + f(r-s) = 2/m for all s and all r in A. Taking s = 0 gives f(0) = 0. For r, r' in A we get f(r-s) = f(r'-s) for all s, so f has period r-r'. Let H be the subgroup generated by A-A. Then f is constant on cosets of H, and f = f(0) = 0 on H. As f(r) = 2/m is not 0, r is not in H, and A lies in r+H.

Conversely let A lie in r+H with r not in H. For even R >= 2 put n_s = 0 on H, n_s = R on r+H, and n_s = R/2 elsewhere. This is subadditive on Z/m. Let x+y = z. If z is in H, n_z = 0. If z is not in H, then x and y are not both in H. If exactly one is in H, the other lies in z+H and the sum equals n_z. If neither is, the sum is at least R >= n_z. A nonnegative integer subadditive function satisfies (K1)-(K3), so by Theorem A it is a gap vector. The coset r+H and the subgroup H average to R/2, so g = mR/2 and n(A) = |A|R = 2|A|g/m. Let R -> infinity. QED

**Remark (all limiting distributions).** The same argument shows that the limit points of n(S)/g as g -> infinity form exactly the polytope of subadditive f >= 0 on Z/m with sum 1. Given such f, the vectors ceil(N f(s)) are subadditive (ceiling is monotone and subadditive), hence gap vectors, and after normalising they tend to f.

## 4. Worked examples

*Compression.* S = <4,9> has gaps 1,2,3,5,6,7,10,11,14,15,19,23 (g = 12, F = 23). For m = 6, which is not in S, the gap vector is (1,3,2,2,1,3). (K3) reads 3+3, 2+1, 2+2 >= 1. Compression gives the gaps 1,...,9,11,13,17: again a numerical semigroup, genus 12, F = 17, and 6 is in its PF.

*Equality in B(2).* m = 5, r = 2, R = 6: the vector (0,3,6,2,3) has g = 14 and 5·6 = 30 = 2·14 + (5-1-2).

*B(3).* m = 6, H = {0,3}, A = {1,4}: the vector (0,R,R/2,0,R,R/2) puts exactly 2/3 of the gaps in the classes 1 and 4. For m = 5 and A = {1,4}, the limiting share is strictly below 4/5.

## 5. Computer verification (verify.py, under a minute)

Semigroups are enumerated from the definition (counts match OEIS A007323 up to genus 14).

- Theorem A: the set of gap vectors equals the solution set of (K1)-(K3) for m <= 5, g <= 14; m = 6, g <= 12; m = 7, 8, g <= 10. Uniqueness, compression and the fixed points were checked on the same range. F does not increase for g <= 14, m <= 12.
- Theorem B(1),(2): the inequalities for all S with g <= 14 and 2 <= m <= 12. The equality families for all m <= 10 and all r, with closure tested directly.
- Theorem B(3): all integer subadditive functions with values <= 4 (m <= 5) or <= 2 (m = 6, 7), against all subsets A. This tests the bound and the equality criterion on small values only; the general case rests on the proof.

## 6. Related work

Theorem A for m outside S and Theorem B(2),(3) did not turn up in the searches below (December 2026). That is not proof that they are new.

- m in S: Theorem A is the classical Kunz / Rosales et al. description by Kunz coordinates (see Kaplan-O'Neill, https://arxiv.org/abs/1912.03741). The additions are (K3), arbitrary m, and the normal form with m in PF(S).
- Even gaps: Torres and Bernardini-Torres, https://arxiv.org/abs/1612.01212, have 2g >= 3 n_0 for m = 2, which is B(1) with m = 2. Bernardini, https://arxiv.org/abs/1906.07310, defines semigroups with a given number of gaps divisible by d and gives Kunz-type systems for d = 2 with S/2 fixed.
- B(1) is not claimed as new. It also follows from Strazzanti's minimal genus of a d-fold, g(T) + ceil((d-1)F(T)/2), https://arxiv.org/abs/1512.00638, because F(T) >= g(T) for T other than N.
- Adeniran et al., https://arxiv.org/abs/1809.09360, give an exact formula for g(S/d) through roots of unity, using gap counts per class, with no inequalities.
- Shor, https://arxiv.org/abs/2101.01760, and Shor-Sim, https://arxiv.org/abs/2503.10826, study when gaps are *equi*distributed mod m. Theorem B is the opposite extreme.
- Numerical semigroups with fixed quotient, https://arxiv.org/abs/2605.14775, computes class counts for two families only.
- The averaging step (\*) is standard for subadditive functions on groups (Gomory's group problem). The proofs here are short; the content is the statement for arbitrary m and the classification.

Search phrases: distribution of gaps in residue classes modulo m with Kunz coordinates and quotient; gaps equidistributed modulo m; semigroup polynomial at roots of unity with a genus bound; counting by genus and gaps divisible by d; Kunz coordinates for any modulus not in S; m a pseudo-Frobenius number and integer points; Weierstrass gaps in a residue class, at most 2g/n; subadditive functions on cyclic groups, Gomory and Kunz cone; extremal distribution of gaps in congruence classes. Several papers were consulted only through abstracts or automated summaries, not the full text.

## 7. Open questions

1. **Conjecture (not proved).** Let P_S(x) = (1-x) * sum_{s in S} x^s, let z be a primitive m-th root of unity, m >= 2, r = floor(m/2). Then
   |P_S(z)| <= |1-z| * C_m * (g + (m-1)/2), with C_m = sin(pi r/m) / ( r(m-r) sin^2(pi/m) ).
   By Theorem A the function f(s) = n_s + s/m is subadditive on Z/m, and P_S(z) = (z-1) sum_s f(s) z^s, so this is a question about subadditive functions. Evidence only: floating-point linear programs for 2 <= m <= 16 on a grid of 12m phases, and all S with g <= 12, m <= 12. These exploratory computations are not included here.
2. Compute mu(A) for sets A not contained in a nontrivial coset.
3. Which invariants besides genus and F behave monotonically under compression?
