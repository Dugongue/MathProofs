# Exact inversion of a uniformly mixing countable Markov channel

For every rational \(0<\delta<1\) there is one computable stochastic channel \(K\) on a countable alphabet with the following properties.

1. Every output coordinate has a positive lower bound uniform in the input symbol. Total variation distances contract by a factor at most \(\delta\). Iteration from any initial distribution converges effectively to the same stationary distribution.
2. Given a tree \(T\subseteq\mathbb N^{<\mathbb N}\) by its characteristic function, one can compute an output distribution \(y_T\). Its entire fibre of compatible input laws, in total variation, is affinely homeomorphic to the space of Borel probability measures on the branch space \([T]\), in its weak topology. The correspondence is computable in both directions relative to \(T\). Point masses identify individual branches with the extreme points of the fibre.
3. The range on probability laws is analytic-complete in total variation. Finding any compatible input law from a promised exact output is Weihrauch-equivalent to closed choice on Baire space. Some impossible output laws have infimum residual zero.

Here analytic-complete means complete for analytic sets of Baire space under continuous reductions. Closed choice takes a nonempty closed set presented by an enumeration of its open complement and returns one of its points. Computations on probability vectors use fast approximations in the \(\ell^1\) norm.

## Construction

Use distinct input symbols \(X_s,S_s\) for every finite sequence and one spare symbol \(*\). Use output symbols \((j,\pm)\) with \(j\ge0\). Fix computable bijections of both alphabets with the same countable state space for iteration. For a computable bijection \(e\) of nodes with the natural numbers, put \(\epsilon_s=2^{-e(s)-4}\), so their sum is \(1/8\). Write \(x_s=p(X_s)\) and \(s_s=p(S_s)\). Enumerate the following tests \(L_j\) and target values \(b_j\) effectively, with \(a=1/4\).

| Test | \(L_j(p)\) | \(b_j(T)\) |
|---|---|---|
| Root | \(x_\varnothing\) | \(a\) |
| Conservation at \(s\) | \(\sum_i x_{s i}-x_s/2\) | \(0\) |
| Membership at \(s\) | \(\epsilon_s x_s+s_s\) | \(\epsilon_s\mathbf1_T(s)\) |

All test coefficients on unit vectors are computable rationals of modulus at most one. With \(q_j=2^{-j-1}\), define
\[
 K_{(j,\pm),i}=\tfrac12 q_j(1\pm\delta L_j(e_i)),\qquad
 (y_T)_{j,\pm}=\tfrac12 q_j(1\pm\delta b_j(T)).
\]
In the matrix formula \(e_i\) denotes the unit mass at input \(i\). Pair sums show that each column and each target is a probability distribution. Truncating output pairs \(j\ge N\) incurs operator norm error at most \(2^{-N}\) on \(\ell^1\), by positivity and the fixed paired column sums. Finite input approximations have computable images with this tail estimate. Thus the operator is computable and compact. Every column lies coordinatewise between \((1-\delta)r\) and \((1+\delta)r\), where \(r_{j,\pm}=q_j/2\). In particular \(Kp=(1-\delta)r+\delta K'p\) on laws for a stochastic \(K'\). Total variation contraction follows. The probability simplex is complete in this metric and has diameter one, so iteration converges to the unique stationary law within total variation error \(\delta^n\) after \(n\) steps. The column bounds also give pure local differential privacy with parameter \(\log((1+\delta)/(1-\delta))\).

## Proof of the fibre theorem

For any input probability law, \(Kp=y_T\) is equivalent to all the displayed test equations. The membership tests force \(x_s=0\) off the tree. Define \(m_s=2^{|s|}x_s/a\). Then \(m_\varnothing=1\), \(m_s\ge0\), and \(\sum_i m_{s i}=m_s\). The level masses form consistent discrete probability laws. The extension theorem for countable products gives a unique probability measure \(\nu\) on Baire space with cylinder masses \(m_s\). Since the complement of \([T]\) is a countable union of zero-mass cylinders, this measure is supported on \([T]\).

Conversely any such \(\nu\) determines the full input by
\[
 x_s=a2^{-|s|}\nu([s]),\qquad s_s=\epsilon_s(\mathbf1_T(s)-x_s),
 \qquad p(*)=1-\sum_s(x_s+s_s).
\]
Here \([s]\) is a cylinder. The first series has sum \(2a=1/2\), and the slack series is bounded by \(1/8\), so all coordinates are nonnegative. Substitution gives every test equation. Both maps preserve convex combinations.

Weak convergence of probability measures implies convergence of masses of all clopen cylinders. On each countable level these coordinates sum to one, hence converge in \(\ell^1\) by finite truncation. The geometric weights control the sum over levels. The slack coordinates and the spare mass then converge in norm as well. In reverse, convergence of the input gives convergence of the cylinder masses to those of the limiting probability. This implies weak convergence, for instance by the open-set Portmanteau criterion applied to disjoint cylinder decompositions. Effectively, cylinder masses of a computable measure are computable because the cylinders are clopen. On each retained finite level search a finite set of nodes whose mass exceeds \(1-\eta\); the two summable tails, over levels and over slack codes, then give a norm approximation. Conversely any open set is an enumerable union of cylinders and its measure is lower semicomputable by finite union approximations. This computes the represented measure. The homeomorphism works also for empty fibres. A non-Dirac probability on Baire space has a cylinder of mass strictly between zero and one, and splits into its two conditional measures. The extreme points are therefore exactly the Dirac masses. On them the branch is computed successively by searching for its positive child.

## Range, selection and precision

The probability simplex is closed in the Polish space \(\ell^1\), so its continuous image is analytic. The computable continuous map \(T\mapsto y_T\) reduces ill-foundedness of trees to membership in that image. The classical completeness theorem for ill-founded trees gives analytic completeness. It is important here that the alphabet branches countably. Finitely branching trees with nodes at every depth always have a branch.

Given a nonempty co-c.e. closed set \(A\) of Baire space, take the decidable-relative-to-input tree of strings \(s\) for which none of the forbidden prefixes enumerated by stage \(|s|\) is a prefix of \(s\). This is prefix closed and has body \(A\). From any exact solution for \(y_T\), search at each step for a positive child of the current positive vertex. Countable summation guarantees termination, and strict positivity is semidecidable. This computes a point of \(A\) using one inversion call. For the reverse reduction enumerate a dense computable sequence of finitely supported rational probability vectors. Closed conditions on sequences of their indices enforce adjacent errors at most \(2^{-n}\) and errors to the given output under \(K\) at most \(2^{1-n}\) at stage \(n\). Failure of a condition is enumerable. Every exact preimage admits such a name by choosing sufficiently close approximations, and the limit of every admissible name is a preimage. One call to closed choice returns a name. This proves the equivalence.

For an example of an impossible query with zero residual, use the tree consisting of the empty string and strings consisting of the initial entry \(k\) followed by at most \(k\) zeros. Put \(x_s=a2^{-|s|}\) on the prefixes of one length-\(n\) node and zero elsewhere. Supply the same slack and spare coordinates as above. All tests hold except conservation at the terminal node, where the error is \(a2^{-n-1}\). The output norm error is at most \(\delta a2^{-n-1}\), yet the tree has no infinite branch. This exhibits the distinction between arbitrarily accurate approximate compatibility and existence of an exact input probability.

## Relation to earlier work

Unit flow on a tree and measures on its boundary are classical. The closed-choice framework and computable representations of probability measures are also established. The specific assertion proved here is their simultaneous realization as complete fibres of a single strictly positive, arbitrarily contractive countable channel. The matrix construction does not require rational curves. Any external construction that identifies a marked witness space with \([T]\) can use this same input \(T\) to identify the compatible priors with all probability laws on those witnesses. This assertion uses the full identification of witness spaces. An equivalence of yes/no answers alone gives only the corresponding decision reduction.

[Lyons and Peres, Probability on Trees and Networks](https://rdlyons.pages.iu.edu/prbtree/), [Brattka, de Brecht and Pauly, Closed choice and a uniform low basis theorem](https://arxiv.org/abs/1002.2800), [Hoyrup and Rojas, Computability of probability measures and Martin-Löf randomness over metric spaces](https://arxiv.org/abs/0709.0907), [Kechris, Classical Descriptive Set Theory, §27](https://doi.org/10.1007/978-1-4612-4190-4), [Duchi, Jordan and Wainwright, Local privacy and statistical minimax rates](https://arxiv.org/abs/1302.3203).

## A computable observation requiring a non-hyperarithmetic prior

Take a recursive tree on the naturals with a branch and with no hyperarithmetic branch (a Kleene tree). Its query is a computable, feasible probability law. The positive-child procedure computes a branch from *any* compatible prior. A hyperarithmetic name for such a prior would therefore give a hyperarithmetic branch. Consequently even allowing any hyperarithmetic prior is insufficient for this particular computable observation. For each rational tolerance one can nevertheless compute a finite rational approximate prior: enumerate finitely supported rational laws and semidecide that their output error is strictly below the tolerance. Existence of an exact prior and density ensure termination. Thus there is an entirely effective sequence of increasingly good fits even on this instance. [Gregoriades, Classes of Polish spaces under effective Borel isomorphism](https://arxiv.org/abs/1701.03735)

The infinite input alphabet has a precise role. With finitely many input symbols the prior simplex is compact, and the output range of any continuous channel on it is compact, hence closed in a metric output space. The same argument applies to any compact admissible prior set, including norm-closed uniformly tight families on a countable alphabet. The channel above has uniformly tight *outputs* by its geometric paired tail. This shows why imposing an output tail bound alone does not restore closedness or Borel range membership.

## Why an infinite output alphabet matters too

For *any* countable-input channel with \(h<\infty\) output symbols, every achievable output is achieved by a prior supported on at most \(h\) symbols. Its attainable set is a countable union of compact polytopes and hence \(F_\sigma\). To see this, let \(p\) achieve \(y\), let \(S\) be the columns used with positive mass, and let \(D\) be their closed convex hull. Then \(y\in D\) by finite approximations. If \(y\) lay on the relative boundary of \(D\), a proper supporting hyperplane there would put all of \(S\) in one closed half-space and some point of \(S\) strictly inside. Its positive weight would force the average to be strictly inside too. Hence \(y\) is in the relative interior. Every such point lies in \(\operatorname{conv}S\): in positive affine dimension take a small simplex in \(D\) surrounding \(y\) in its relative interior and approximate its vertices by elements of \(\operatorname{conv}S\), retaining that inclusion. The dimension-zero case is immediate. Carathéodory's theorem now gives at most \(h\) columns, since the output simplex has affine dimension \(h-1\). Taking the union of convex hulls over all finite choices gives the claimed Borel bound. This finite-dimensional reduction is also an instance of Richter's theorem. [Di Dio and Schmüdgen, The multidimensional truncated moment problem](https://arxiv.org/abs/1809.00584)

The impossible output from the finite-path example makes the boundary sharper. **Every finite set of its output coordinates can be matched exactly by a finitely supported rational prior.** Given the coordinates, choose a path in the displayed well-founded tree longer than the depths of all the conservation tests among them. Use the path masses from the approximation proof. Set the prescribed membership slacks only at the finitely many queried nodes and put the remaining probability at the spare symbol. The terminal conservation error lies at an unqueried node. Every selected output coordinate is therefore exact. Thus an infinite collection of individually compatible finite experiments can specify an impossible output even though the forward channel contracts uniformly.

## Formal statement and proof of the tree-flow equivalence

The following Lean proof treats successive labels as prepended to a list. It verifies the equivalence of an infinite branch and a nonnegative conserved unit flow for an arbitrary predicate on the nodes.

```lean
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic

theorem branch_iff_conserved_flow (T : List ℕ → Prop) :
    (∃ p : ℕ → List ℕ, p 0 = [] ∧ (∀ n, T (p n)) ∧
      ∀ n, ∃ k : ℕ, p (n + 1) = k :: p n) ↔
    ∃ m : List ℕ → ℝ, m [] = 1 ∧ (∀ v, 0 ≤ m v) ∧
      (∀ v, ¬ T v → m v = 0) ∧
      ∀ v, HasSum (fun k : ℕ => m (k :: v)) (m v) := by
  classical
  constructor
  · rintro ⟨p, hroot, hmem, hstep⟩
    let m (v : List ℕ) : ℝ := if v = p v.length then 1 else 0
    refine ⟨m, by simp [m, hroot], ?_, ?_, ?_⟩
    · intro v
      dsimp [m]
      split <;> norm_num
    · intro v hv
      have hne : v ≠ p v.length := fun eq => hv (eq.symm ▸ hmem v.length)
      exact if_neg hne
    · intro v
      obtain ⟨k, hk⟩ := hstep v.length
      have hoff (i : ℕ) (hi : i ≠ k) : m (i :: v) = 0 := by
        apply if_neg
        intro h
        change i :: v = p (v.length + 1) at h
        exact hi (List.cons.inj (h.trans hk)).1
      have hon : m (k :: v) = m v := by
        simp [m, hk]
      exact hon ▸ hasSum_single k hoff
  · rintro ⟨m, hroot, hnn, hmem, hsum⟩
    have child (v : List ℕ) (hv : 0 < m v) : ∃ k : ℕ, 0 < m (k :: v) := by
      by_contra! h
      have he : (fun k : ℕ => m (k :: v)) = fun _ => 0 :=
        funext (fun k => le_antisymm (h k) (hnn _))
      have hz := hsum v
      rw [he] at hz
      exact (ne_of_gt hv) (hz.unique hasSum_zero)
    let V := {v : List ℕ // 0 < m v}
    let root : V := ⟨[], by rw [hroot]; norm_num⟩
    let next (v : V) : V :=
      ⟨(child v.1 v.2).choose :: v.1, (child v.1 v.2).choose_spec⟩
    let path (n : ℕ) : V := Nat.rec root (fun _ v => next v) n
    refine ⟨fun n => (path n).1, rfl, ?_, ?_⟩
    · intro n
      by_contra h
      exact (ne_of_gt (path n).2) (hmem _ h)
    · intro n
      exact ⟨(child (path n).1 (path n).2).choose, rfl⟩
```
