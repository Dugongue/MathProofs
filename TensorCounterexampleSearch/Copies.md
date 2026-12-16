# Recovering witnesses when terms mix across copies

For an integer three-tensor $T$ write $r(T)$ for the rational rank of its third flattening. A direct sum places each summand on separate coordinates in **all three modes**. This differs from the grouped products used for counting witnesses.

**Theorem.** Let $T_1,\ldots,T_n$ be arbitrary integer three-tensors, $r_i=r(T_i)$ and $r_*=\sum_i r_i$. From any integral decomposition of $\bigoplus_i T_i$ of length $r_*+h$ one can extract length-$r_i$ integral decompositions for at least $n-2h$ distinct summands. Extraction uses support tests, restriction and verification. In particular, if $b$ summands have $R_{\mathbb Z}(T_i)>r_i$, then

$$
R_{\mathbb Z}\left(\bigoplus_i T_i\right)\ \ge\ r_*+\lceil b/2\rceil .
$$

This is useful even when every summand has rational rank exactly $r_i$. Over fields there are exact additivity results for small excess, including [Buczyński, Postinghel and Rupniewski](https://arxiv.org/abs/1902.06582). Here all returned factors must remain integral. We use rational linear algebra only to count which summands can be affected.

## How many blocks can mixing affect?

Discard zero terms. Write the first two vectors of each remaining term as a matrix $xy^t$. Call it pure if it lies in one diagonal block. Every other such matrix has a nonzero off-diagonal block, by the rectangular support of an outer product. Call these matrices mixed.

Project the mixed list onto the off-diagonal blocks. Choose $k$ members whose images form a basis of this projection over $\mathbb Q$. From each mixed matrix subtract a rational combination of those $k$ matrices to kill its off-diagonal blocks. Denote each resulting block diagonal matrix by $D$. Call a block active if it is nonzero in some $D$. Every block diagonal linear combination of the mixed list is a combination of these residuals, by independence of the selected projections.

**Claim.** There are at most $2k$ active blocks.

Compress each row block and each column block to one coordinate with independent rational linear forms, using the same maps throughout the list. Require that every nonzero factor block stays nonzero and that every nonzero residual block gives a nonzero scalar. Each requirement excludes the zero set of a nonzero polynomial. Their finite product is nonzero and the field is infinite, so such maps exist. Only the analysis uses this choice.

Let $X,Y\subseteq\mathbb Q^n$ be the respective spans of the compressed left and right vectors of the $k$ selected members. For any compressed mixed member $xy^t$ its compressed residual has the form

$$
\operatorname{diag}(d_i)=xy^t-B,\qquad
\operatorname{col}(B)\subseteq X,\quad \operatorname{col}(B^t)\subseteq Y.
$$

Consequently $y_i x-d_i e_i\in X$ and $x_i y-d_i e_i\in Y$ for each $i$.

Start with no marked indices. For an unmarked active $i$ take a residual with $d_i\ne0$. If $e_i$ lies in either space, mark $i$ and retain that vector in the corresponding summand of $X\oplus Y$. Otherwise $x_i,y_i$ are both nonzero. By mixing, some $j\ne i$ has $x_j\ne0$ or $y_j\ne0$. Transpose if necessary to have $x_j\ne0$. Then $d_j\ne0$, since otherwise $y\in Y$ and hence $e_i\in Y$. Eliminating $x$ and $y$ gives

$$
e_i-\frac{x_i d_j}{d_i x_j}e_j\in Y,\qquad
e_j-\frac{y_j d_i}{d_j y_i}e_i\in X .
$$

Mark $i$ and $j$. Retain the first vector, and retain the second if $j$ was unmarked. Each retained vector is independent of the previous ones because it has a nonzero coordinate on a newly marked index, and the two vectors added together lie on separate sides. All earlier vectors are supported on previously marked indices. Thus the number marked is at most $\dim X+\dim Y\le2k$. This proves the claim.

## Counting actual integral terms

Let $A$ be the active set. For each third-mode slice the mixed contribution is block diagonal because both the slice and the pure contributions are. It therefore vanishes outside $A$. For $i\notin A$ keep only the pure matrices of block $i$ and restrict their third factors to that summand. They give an integral decomposition of $T_i$ using $p_i\ge r_i$ pure terms. No rational elimination enters this decomposition.

All mixed terms together with the active pure terms number at least $k+\sum_{i\in A}r_i$. Indeed restrict their matrix coordinates to all off-diagonal blocks and the active diagonal blocks. Their span projects onto a $k$-dimensional off-diagonal space, and its kernel contains all the active slice spaces on disjoint supports. It follows that

$$
h\ \ge\ k+\sum_{i\notin A}(p_i-r_i).
$$

At most $2k+(h-k)\le 2h$ blocks are active or use extra pure terms. The extraction can simply try the pure lists of size $r_i$ and verify their restrictions. This proves the theorem.

## Consequences for search

For $n$ copies of the [single Goldbach tensor](README.md), failure of Goldbach gives rank $nr$, whereas truth gives rank between $nr+\lceil n/2\rceil$ and $nr+n$. Every decomposition with fewer than $nr+\lceil n/2\rceil$ terms exposes an actual counterexample by extraction. This turns the exact comparison into a test tolerant of extra terms. It does not prove which case holds.

More generally use a fixed-format family encoding program halting, with lower rank $r$. Even on direct sums of identical members no total algorithm can approximate integral rank on all these inputs to additive error $o(n)$. For a sufficiently large fixed $n$, thresholding the estimate at $nr+n/4$ would decide halting. Existence of one such hardwired $n$ suffices for this contradiction. Likewise no uniform computable height bound for decompositions of length below $nr+\lceil n/2\rceil$ on the halting instances is possible, since a bounded search would decide halting.

## Formal scope

The following Lean lemma verifies the two eliminations in the quotient spaces, including zero cases. Its vectors $u,i'$ are the classes of $e_i,e_j$ modulo $X$, and $v,j'$ are the classes modulo $Y$. The scalars $(a,b,c,d,s,t)$ are $(x_i,y_i,x_j,y_j,d_i,d_j)$. The remaining dimension and tensor arguments are written proofs.

~~~lean
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.FieldSimp

theorem diagonalSupportPair {K U V : Type} [Field K]
    [AddCommGroup U] [Module K U] [AddCommGroup V] [Module K V]
    (x u i' : U) (y v j' : V) (a b c d s t : K)
    (hs : s ≠ 0) (hc : c ≠ 0)
    (hx : b • x = s • u) (hx' : d • x = t • i')
    (hy : a • y = s • v) (hy' : c • y = t • j') :
    u = 0 ∨ v = 0 ∨ ∃ p q : K, v = p • j' ∧ i' = q • u := by
  by_cases hb : b = 0
  · left
    rw [hb, zero_smul] at hx
    exact (smul_eq_zero.mp hx.symm).resolve_left hs
  by_cases ht : t = 0
  · right
    left
    rw [ht, zero_smul] at hy'
    have hy0 := (smul_eq_zero.mp hy').resolve_left hc
    rw [hy0, smul_zero] at hy
    exact (smul_eq_zero.mp hy.symm).resolve_left hs
  right
  right
  refine ⟨a * t / (s * c), d * s / (t * b), ?_, ?_⟩
  · calc
      v = s⁻¹ • (s • v) := by rw [smul_smul, inv_mul_cancel₀ hs, one_smul]
      _ = s⁻¹ • (a • ((c⁻¹ : K) • (c • y))) := by
        rw [← hy, smul_smul (c⁻¹) c, inv_mul_cancel₀ hc, one_smul]
      _ = _ := by
        rw [hy']
        simp only [smul_smul]
        congr 1
        field_simp
  · calc
      i' = t⁻¹ • (t • i') := by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]
      _ = t⁻¹ • (d • ((b⁻¹ : K) • (b • x))) := by
        rw [← hx', smul_smul (b⁻¹) b, inv_mul_cancel₀ hb, one_smul]
      _ = _ := by
        rw [hx]
        simp only [smul_smul]
        congr 1
        field_simp
   
~~~
