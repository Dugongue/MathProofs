# Local descent for binomial matrix multiplication program identities

Fix positive dimensions and two caps, one on nonscalar products and the other on temporary scalar registers. Inputs are read-only, and an output is a copy from a register. For a fixed order of product and output events, let the variables be the coefficients in the free affine blocks. Composing the blocks and equating formal coefficients of the matrix entries gives finitely many polynomial identities over the integers. A solution describes a program with the specified caps. Indeed a square matrix of affine register coefficients factors by Smith normal form over the integers, or by elimination over the rationals. Implement the elementary changes, diagonal scalings and swaps in place, then add the raw-input and constant contributions. A swap can use addition and subtraction. In a shear, an integer multiple can be added by repetition. For a rational multiple one can scale the source by the nonzero multiplier, add, and restore the source. These operations require no spare register.

**Finite-place descent theorem.** Let a fixed event pattern have a system of coefficient identities in its affine variables with an equivalent presentation by monomials and binomials over the rationals. Equivalence here means equality of zero sets in every characteristic-zero field, including when assignments are restricted to an integral subring. Clear scalar denominators. Write each two-term equation as $aX^u=bX^v$ with nonzero integers $a,b$. Let $T$ be the prime divisors of all the reduced ratios $b/a$, counting prime factors of both numerators and denominators. For $D=\mathbb Q$ the following suffices for a global program at the original caps: one real solution and a solution over $\mathbb Q_p$ for each $p\in T$. For $D=\mathbb Z$ use a solution over $\mathbb Z_p$ for each $p\in T$. In either case the condition is also necessary. The criterion includes equivalent presentations obtained by elimination with a polynomial reconstruction over $D$ and the corresponding local rings.

**Proof.** Choose a solution at each indicated place and let $S$ consist of the coordinates nonzero in every chosen solution. A monomial is nonzero in a domain exactly when all variables occurring in it are nonzero. For a binomial equation the left and right monomials survive at exactly the same places. Consequently after setting coordinates outside $S$ to zero the two sides still survive or vanish together at every place. A monomial required to vanish still does so. Constant monomials have empty variable support, so this also treats equations with nonzero constant terms.

For $j\in S$ let $\epsilon_j$ be the sign of coordinate $j$ at the real place, and put $k_{pj}=v_p(x_{p,j})$. Define
\[
x_j = \epsilon_j\prod_{p\in T}p^{k_{pj}} \quad (j\in S),\qquad x_j=0\quad(j\notin S).
\]
For each surviving equation, the real solution gives the sign of $x^{u-v}=b/a$. At each $p\in T$ the local solution gives $\sum_j(u_j-v_j)k_{pj}=v_p(b/a)$. All prime valuations outside $T$ vanish on both sides by construction. Sign and all prime valuations determine a nonzero rational number uniquely. This proves the equation. In the integral case all the exponents $k_{pj}$ are nonnegative, so every constructed coordinate is an integer. The same pattern realizes the reconstructed coefficients.

**Effective witnesses.** Enumerate coordinate supports. Reject a support if a monomial required to vanish survives or if exactly one side of a binomial survives. For each remaining support, put the exponent differences of the surviving equations in the rows of an integer matrix $W$. Solve the sign equations modulo two. For each $p\in T$ solve $Wk_p=(v_p(b_i/a_i))_i$ over the integers, requiring $k_p\ge0$ coordinatewise for the integral problem. Linear integer feasibility is decidable and exhaustive enumeration after a positive decision recovers a witness. The formula above returns coefficients and therefore a computable height for one successful trace whenever it applies. If every ratio is $1$ or $-1$, the real test alone suffices and all coefficients in the binomial presentation can be taken in $\{0,1,-1\}$. Polynomial back-substitution, when used, may increase the recovered heights.

**A test on unrestricted ordinary patterns.** Expand every integral coefficient equation as a signed list of monomial occurrences, using repetitions for integer multiplicities. Given a real trace, suppose that in each equation the nonzero signed occurrences can be paired to cancel. Replacing every affine coefficient by its sign preserves each zero and each cancelling pair, because the sign of a monomial is the product of the signs of its factors. The resulting trace is integral at exactly the same caps. Conversely any solution with coefficients in $\{0,1,-1\}$ admits such pairings by matching its positive and negative occurrences. This criterion is a finite test on a pattern and does not assert that every real trace admits such pairings.

For a finite census table count a tuple once if any pattern passes the all-place tests. Every tuple having a passing binomial presentation as above contributes equally to the upper and global counts. If every locally surviving tuple has at least one such passing presentation, equality follows for that table. For general program identities several nonzero monomials can cancel by addition. No argument here supplies a binomial presentation for every surviving tuple, and no tuple with a proven local-to-global failure is exhibited.

The arithmetic proof is given above. The accompanying Lean statement checks the common-support equivalence for a family of arbitrary integral domains.


```lean
import Mathlib.Algebra.BigOperators.Ring.List

namespace MatrixBinomialDescent

theorem common_support_equivalence {ι V : Type*} {R : V → Type*}
    [∀ w, CommRing (R w)] [∀ w, IsDomain (R w)]
    (x : ∀ w, ι → R w) (u v : List ι) (a b : ∀ w, R w)
    (ha : ∀ w, a w ≠ 0) (hb : ∀ w, b w ≠ 0)
    (h : ∀ w, a w * (u.map (x w)).prod = b w * (v.map (x w)).prod) :
    (∀ i ∈ u, ∀ w, x w i ≠ 0) ↔ (∀ i ∈ v, ∀ w, x w i ≠ 0) := by
  have nz (w : V) (l : List ι) :
      (l.map (x w)).prod ≠ 0 ↔ ∀ i ∈ l, x w i ≠ 0 := by
    induction l with
    | nil => simp
    | cons j l ih => simp [mul_ne_zero_iff, ih]
  have atPlace (w : V) :
      (∀ i ∈ u, x w i ≠ 0) ↔ (∀ i ∈ v, x w i ≠ 0) := by
    have e : (a w * (u.map (x w)).prod ≠ 0) ↔
        (b w * (v.map (x w)).prod ≠ 0) := by rw [h w]
    simpa [mul_ne_zero_iff, ha w, hb w, nz] using e
  constructor
  · intro hu i hi w
    exact (atPlace w).mp (fun j hj => hu j hj w) i hi
  · intro hv i hi w
    exact (atPlace w).mpr (fun j hj => hv j hj w) i hi

end MatrixBinomialDescent
```
