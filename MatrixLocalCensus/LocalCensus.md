# Uniform local tests for the matrix multiplication census

Use positive binary dimensions $(m,d,n)$ and nonnegative binary budgets $(r,s)$ for nonscalar multiplications and temporary scalar registers. Arithmetic is exact and division-free over $D=\mathbb Z$ or $\mathbb Q$. Input entries are read-only, outputs are write-only copies from registers, and additions and constant scalings are free in the product count. Write $G_D$ for global feasibility.

For definiteness, the cumulative census table at $H\ge0$ enumerates $2\le d\le H+1$, $0\le h\le H$, $k=h+d-1$, ordered outer dimensions $m,n\ge2$ with $\min(m,n)\le k/(d-1)$ and $\max(m,n)\le 2dk$, $r=mn+k$, and every $0\le s\le r+3$. The count $c_D(H)$ is the number of its globally feasible entries. The local tests below work for any finite list of tuples and apply individually outside this table as well.

**Uniform upper-count theorem.** From $H$ alone one can compute integers $u_{\mathbb Z}(H)$ and $u_{\mathbb Q}(H)$ with $c_D(H)\le u_D(H)$. These count exactly the tuples passing the local tests below at their original budgets. For the integral test one can also compute a single modulus $M(H)\ge2$ that detects every obstruction visible in any finite residue ring, for every candidate program pattern in the table. For the rational test one decides simultaneous local solvability at every completion of $\mathbb Q$. In each test a single pattern must pass at all places, while coefficient witnesses may vary with the place. No equality of the upper count with the global count is proved.

## Passing from a tuple to polynomial systems

Merge all free instructions between successive paid products or output writes into one affine transformation of the current register vector, the read-only inputs, and the constant one. There are at most $r$ product events and $mn$ relevant output events: only the last write to each output matters. Enumerate their finitely many orders, source labels and destination labels. Treat each affine block coefficient as a variable. Compute the resulting register polynomials formally in the raw input entries, and equate the coefficient of every monomial in every emitted polynomial to its specified coefficient in $AB$. This gives a finite integer polynomial system $F_\sigma=0$ per pattern $\sigma$. A counted product specializing to a free operation can only lower the actual cost.

Over either original domain this compilation is exact. A source program supplies a solution, since these infinite domains detect polynomial identities. Conversely the square state matrix of an integral affine block factors by Smith normal form into unimodular matrices and a diagonal matrix. Swaps, sign changes, diagonal scalar multiplications and integer shears can be executed in place; repeated addition implements a shear with no spare register. Add raw input contributions similarly. Over the rationals use elimination and invertible row scalings to implement a rational shear. These facts realize a solution at the original width. In finite rings we test the *coefficient equations* in that ring. Merely evaluating on all residue-valued matrix inputs could lose polynomial identity information.

## A single computable modulus over the integers

For a pattern, let $P_\sigma(q)$ mean that its coefficient system has a solution in $\mathbb Z/q\mathbb Z$. Derakhshan and Macintyre's theorem decides whether an arbitrary ring sentence holds in every $\mathbb Z/q\mathbb Z$, $q\ge2$. Apply it to the existential sentence for $F_\sigma$. For each pattern failing this universal test, enumerate $q=2,3,\ldots$ and exhaust the finite assignments until a failing modulus $q_\sigma$ is found. This search terminates for every pattern to which it is applied. Let $M(H)$ be the least common multiple of $2$ and these finitely many moduli. A solution modulo $M(H)$ reduces modulo every divisor, so each failed pattern still fails modulo $M(H)$. A pattern passing at every modulus passes there. Thus this one modulus reproduces the entire all-moduli test for the table. The Lean lemma proves the common-modulus existence principle independently of the decision theorem used for effectivity. [Derakhshan and Macintyre, *Decidability of the class of all the rings* $\mathbb Z/m\mathbb Z$](https://doi.org/10.1017/fms.2023.62)

Also require a real solution for that same pattern, decidable by real quantifier elimination. Count a tuple once if any one of its patterns passes both parts. This defines $u_{\mathbb Z}(H)$. Equivalently, the congruence part means that for each prime $p$ the pattern has a solution in $\mathbb Z_p$: for all $p^a$ the corresponding closed solution conditions on the compact space $\mathbb Z_p^t$ are nested and nonempty, and the reverse implication for general moduli uses the Chinese remainder theorem. Here $t$ is the number of coefficient variables.

## All completions over the rationals

A rational solution can have a denominator divisible by $p$, so rejecting it using an integral congruence failure at $p$ would be unsound. Instead ask whether the same $F_\sigma$ has a solution in $\mathbb R$ and in every $\mathbb Q_p$. This is one decidable first-order question in the ring $\mathbb A_{\mathbb Q}$ of adeles. A minimal nonzero idempotent $e$ picks out a single place, and the ring $e\mathbb A_{\mathbb Q}$ is precisely its completion, with identity $e$. Minimality is first-order: $e^2=e\ne0$ and every idempotent $f$ with $ef=f$ is $0$ or $e$. Relativize the coefficient-system sentence to $ex=x$ and use $e$ for its unit. Universally quantify over such $e$. Solving one component at a time does not assert that its witnesses are components of one diagonal rational point. Decidability of the rational adele ring gives a terminating answer for each pattern, hence the integer $u_{\mathbb Q}(H)$. [Derakhshan and Macintyre, decidability and idempotents in the rational adele ring](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/decidability-of-the-class-of-all-the-rings-mathbb-zmmathbb-z-a-problem-of-ax/B5A2F8ED7CDB63DB1504C198880FD5CB)

A global witness passes every relevant local test. Thus enumeration of actual programs in parallel with the upper-count computation gives a certified exact answer if the number of distinct witnessed tuples reaches $u_D(H)$. The procedures terminate on every table for which each locally passing tuple has a global program. A converse to local solvability is not automatic for polynomial systems. For example,
$$(x^2-13)(x^2-17)(x^2-221)=0$$
has a real solution and a solution in every $\mathbb Z_p$, but has no rational root. For odd $p$ not dividing $13\cdot17$, one of $13,17,221$ is a nonzero square modulo $p$ by multiplicativity of the quadratic character, and a simple root lifts. At $p=13$ use $17\equiv4$, at $p=17$ use $13\equiv8^2$, and at $p=2$ use $17\equiv1\bmod8$. None of the three integers is a rational square. This example concerns general polynomial equations. It establishes no counterexample among ordinary matrix multiplication tuples.

## What an unrestricted halting reduction would produce

Write $P_D$ for the decidable set of tuples passing the same-pattern local test. Thus $G_D\subseteq P_D$. If a total computable many-one reduction $f$ from halting to $G_D$ exists, then from its code one can generate infinitely many distinct tuples in $P_D\setminus G_D$. This argument allows all five inputs to vary.

Given a finite list $B$ of previously generated tuples known to be in $P_D\setminus G_D$, use the effective recursion theorem to obtain a program with index $e$ that computes $x=f(e)$ and halts exactly when $x\notin P_D$ or $x\in B$. In either of those cases $x\notin G_D$, contradicting correctness of the reduction if $e$ halts. Hence the program diverges and $x$ lies in $P_D\setminus(G_D\cup B)$. The construction of the index and the evaluation of the total function $f(e)$ terminate without running $e$ to completion. Starting with an empty list yields the asserted effective sequence.

In fact, under such a reduction the local-to-global failures are co-computably-enumerable complete. Their complement is $P_D^c\cup G_D$, which is computably enumerable. To reduce nonhalting to the failures, compute $f(e)$. Keep it if it lies in $P_D$; otherwise replace it by the first verified-by-diagonalization failure just constructed. In the replacement case $e$ necessarily does not halt. This proves the many-one equivalence needed for the hardness assertion. Conversely, suppose nonhalting reduces to the failures by $g$. Keep $g(e)$ if it lies in $P_D$ and otherwise replace it by a fixed globally feasible tuple. Then $e$ halts exactly when the resulting tuple is globally feasible. These implications characterize a proposed encoding and do not construct one.

The exact unrestricted global census, the existence of local-to-global failures specific to this family, and the required halting encoding are not settled by these results.

## Common modulus theorem in Lean

```lean
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.Linarith

namespace MatrixLocalCensus

theorem simultaneous_modulus {ι : Type*} (S : Finset ι) (P : ι → ℕ → Prop)
    (reduce : ∀ i a b, a ∣ b → P i b → P i a) :
    ∃ M : ℕ, 2 ≤ M ∧ ∀ i ∈ S, P i M ↔ ∀ q : ℕ, 2 ≤ q → P i q := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨2, le_rfl, by simp⟩
  | @insert i S hi ih =>
    obtain ⟨m, hm, hS⟩ := ih
    by_cases ok : ∀ q : ℕ, 2 ≤ q → P i q
    · refine ⟨m, hm, ?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact ⟨fun _ => ok, fun h => h m hm⟩
      · exact hS j hj
    · push_neg at ok
      obtain ⟨n, hn, fail⟩ := ok
      have hmpos : 0 < m := by omega
      have hnpos : 0 < n := by omega
      have hmn : 2 ≤ m * n := hm.trans (Nat.le_mul_of_pos_right m hnpos)
      refine ⟨m*n, hmn, ?_⟩
      intro j hj
      refine ⟨?_, fun h => h (m*n) hmn⟩
      intro h
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (fail (reduce _ _ _ (dvd_mul_left n m) h)).elim
      · exact (hS j hj).mp (reduce _ _ _ (dvd_mul_right m n) h)

end MatrixLocalCensus
```
