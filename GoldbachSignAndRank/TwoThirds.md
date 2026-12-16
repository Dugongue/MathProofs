# A dimension-free lower bound for integral direct sums

Let $T_i$ be integer three-tensors and $r_i$ the rational dimension of the span of their third slices. Let $b$ count the summands whose integral rank exceeds $r_i$. The direct sum places blocks on disjoint coordinates in all three modes.

**Theorem.** For arbitrary formats,

$$
R_{\mathbb Z}\left(\bigoplus_i T_i\right)\ge \sum_i r_i+\lceil 2b/3\rceil .
$$

Given a decomposition of length $\sum_i r_i+h$, we can extract integral decompositions of length $r_i$ for all but at most $\lfloor3h/2\rfloor$ summands. In particular if each of two blocks requires one extra term, the direct sum requires both. For $n$ copies of a single gap-one tensor the excess is between $\lceil2n/3\rceil$ and $n$.

The proof uses two different counts. Blocks where both sides have at least two independent directions cost more in the [weighted dimension bound](Weighted.md). On the other blocks a substitution removes terms while preserving the entire remaining slice projection. This second count avoids any dependence on the largest format. For background on substitution in tensor additivity see [Rupniewski](https://arxiv.org/abs/2209.11040).

## Pure and mixed terms

Discard zero terms. Write each term's first two factors as a matrix $xy^t$. Call it pure if it lies in a single diagonal block, and mixed otherwise. Every mixed member has a nonzero off-diagonal block by rectangular support. Let $p_i$ count the pure terms in block $i$ and $m$ count the mixed terms. Use rational linear algebra for dimension estimates.

On the span of the mixed list take the map retaining all off-diagonal blocks, with rank $k$ and kernel $C$. Let $C_i$ denote the diagonal projection of $C$ to block $i$, with joint column and row dimensions $u_i,v_i$ and $w_i=\max(u_i,v_i)$. Call the $a$ indices with $C_i\ne0$ active. Among them call the $t$ with both $u_i,v_i\ge2$ thick. Write $J$ for the set of thick indices. The weighted lemma gives

$$
a+t\le 2k. \tag{1}
$$

On each global third slice, the mixed contribution is block diagonal since the pure terms and the slice itself are. Thus it belongs to $C$. This does **not** require independent control of the $C_i$.

## Substitution for a coupled space

For a set $S$ of blocks let $C|_S$ denote their joint projection. In fact for any $S$,

$$
m\ge\sum_{i\notin S} w_i+\dim(C|_S). \tag{2}
$$

To prove this, start with the mixed list spanning a space containing $C$. At each stage maintain a list of products spanning a space containing the projection of $C$ to the surviving blocks. Remove any $i\notin S$ still present. Suppose $u_i\ge v_i$, transposing if necessary. Write the current products as

$$
\binom{x_j}{y_j}(s_j^t,\ t_j^t),
$$

where the first part in each mode is block $i$ and the second contains all other surviving blocks. The $x_j$ span at least $u_i$ dimensions by projection to the local block. Choose a subset $I$ of $u_i$ independent ones. Extend $x_j\mapsto y_j$ for $j\in I$ to a linear map $F$ on the local left space by completing a basis.

For any represented element of the surviving projection of $C$, use its coefficients $c_j$. The upper right block vanishes, so

$$
\sum_j c_j x_j t_j^t=0,\qquad
\sum_j c_j y_j t_j^t
=\sum_{j\notin I}c_j(y_j-Fx_j)t_j^t .
$$

The same $F$ works for every slice combination. The new list therefore has at least $w_i$ fewer terms and still spans a space containing the required projection. Iteration, followed by the dimension bound for the final list, proves (2).

The joint projection $C|_S$ together with the pure matrices at indices of $S$ spans all original slices restricted to those blocks. The restricted slices have total dimension $\sum_{i\in S}r_i$ because their third coordinates are disjoint. Hence

$$
\dim(C|_S)\ge\sum_{i\in S}(r_i-p_i).
$$

In particular taking $S=J$ gives
$$
h\ge\sum_{i\notin J}(p_i+w_i-r_i). \tag{3}
$$

Choosing $S$ instead to discard exactly the positive summands gives the additional estimate $h\ge\sum_i\max(0,p_i+w_i-r_i)$.

## Recovering integral decompositions

For each $i\notin J$ restrict the pure terms at $i$ to its own third coordinates. Subtract them from $T_i$. The remaining slices are integer matrices in $C_i$. Their integer span has a lattice basis, obtained for example by Hermite normal form. Its rank is at most $w_i$ since one side of $C_i$ has dimension at most one. Every nonzero basis matrix has rank one, so it factors over the integers. Indeed, choose a primitive integral column direction. Every integral column in that line is an integral multiple of it by Bézout. Using the coefficients of the slices in the lattice basis as third factors gives at most $p_i+w_i$ terms.

Declare success at every such index with $p_i+w_i=r_i$. There is no smaller value by flattening. Count the rest, including all thick indices, as $b'$ failures. The extraction needs no integral rank oracle. It uses the original integral terms and the computed lattice bases. The rational substitutions were needed only for the estimate. By (3),

$$
b'\le h+t. \tag{4}
$$

For an inactive index $w_i=0$. Let $e=\sum_{i\ \mathrm{inactive}}(p_i-r_i)\ge0$. Then $b'\le a+e$. The mixed terms and the active pure terms together number at least $k+\sum_{i\ \mathrm{active}}r_i$. To see this, project their matrix coordinates to the off-diagonal and active diagonal blocks. The resulting span has off-diagonal image of dimension $k$ and kernel containing the active slice spaces on disjoint supports. Thus $k+e\le h$. With (1) this gives

$$
b'+t\le a+e+t\le2k+e\le 2h. \tag{5}
$$

Adding (4) and (5) yields $2b\le2b'\le3h$, as claimed.

**Equality constraints.** If $2b=3h$, all these inequalities must be tight. In particular $e=0$, $k=h$, $a=b'=b$ and $t=b/3$. Every active non-thick block has $p_i+w_i=r_i+1$, and every thick block has $p_i+w_i\le r_i$ by the positive-part estimate. If the active blocks are all thick, (5) gives $h\ge b'$ directly. If none are thick, the same follows from (4). The theorem does not assert exact additivity in the mixed case.

## Lean verification

The first assertion below checks the substitution identity for one column, uniformly in its coefficients, with $F$ as constructed above. Apply it to each column with coefficients including that column's entry of $t_j$. The second checks the final implication for the integer counts, writing $b$ for $b'$. The dimension estimates and the integral recovery are written proofs.

~~~lean
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.Linarith

theorem blockSubstitution {K U V I : Type} [Field K]
    [AddCommGroup U] [Module K U] [AddCommGroup V] [Module K V]
    [Fintype I] [DecidableEq I] (J : Finset I) (x : I → U) (y : I → V)
    (F : U →ₗ[K] V) (matchJ : ∀ i ∈ J, F (x i) = y i) :
    (∀ c : I → K, (∑ i, c i • x i) = 0 →
      (∑ i, c i • y i) = ∑ i ∈ Finset.univ \ J, c i • (y i - F (x i))) ∧
    (∀ b a t k e h : ℤ, 0 ≤ e → b ≤ a + e → a + t ≤ 2*k →
      k + e ≤ h → b ≤ h + t → 2*b ≤ 3*h) := by
  constructor
  · intro c hx
    have hzero : (∑ i, c i • F (x i)) = 0 := by
      simpa only [map_sum, map_smul, map_zero] using congrArg F hx
    have hall : (∑ i, c i • (y i - F (x i))) = ∑ i, c i • y i := by
      simp only [smul_sub, Finset.sum_sub_distrib, hzero, sub_zero]
    rw [← hall]
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i hi hnot
    have hj : i ∈ J := by
      by_contra hn
      exact hnot (Finset.mem_sdiff.mpr ⟨hi, hn⟩)
    rw [matchJ i hj, sub_self, smul_zero]
  · intro b a t k e h he hb ha hh ht
    linarith
~~~
