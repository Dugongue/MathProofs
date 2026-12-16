# Exact integral additivity at one term above flattening rank

For a three-way integer tensor $T$ write $R(T)$ for its rank with integral factors and $r(T)$ for the rational dimension of its space of third slices. A direct sum places the summands in disjoint coordinates in each of the three modes.

**Theorem.** For any finite collection of such tensors $T_i$, set $r_i=r(T_i)$ and $b=\#\{i:R(T_i)>r_i\}$. Then

$$
R\left(\bigoplus_i T_i\right)\ge\sum_i r_i+b.
$$

More precisely, given an integral decomposition of length $\sum_i r_i+h$, one can extract integral decompositions of length $r_i$ for all but at most $h$ of the summands. In particular,

$$
R\left(\bigoplus_i T_i\right)=\sum_i R(T_i)
\quad\text{if every }R(T_i)\le r_i+1 .
$$

This last assertion follows by concatenating decompositions for the upper bound. The general lower bound counts one extra term for each failing block regardless of its larger possible defect. It gives no general equality for summands of arbitrary rank. For results on additivity over fields see [Buczyński, Postinghel and Rupniewski](https://arxiv.org/abs/1902.06582). The integral statement matters, for instance, when every summand attains its flattening bound over the rationals.

## Proof by induction on the number of blocks

Discard zero terms and zero summands by restriction. Restoring a zero summand costs nothing, and removing terms can only reduce the excess. The empty case is immediate. Let there be $n$ nonzero blocks and put $r=\sum_i r_i$. It suffices to treat $h<n$. Write each term as a matrix $M_j=x_j y_j^t$ times a third factor. A pure matrix is supported on one diagonal block, and a mixed matrix is any other nonzero member. By rectangular support each mixed matrix has a nonzero off-diagonal part.

Let $k$ be the dimension over $\mathbb Q$ of the span of all off-diagonal parts. Write $E$ for the kernel of the map from $\mathbb Q^{r+h}$ giving the off-diagonal part of $\sum_j c_j M_j$ on coefficients $c$. The map

$$
f:E\longrightarrow \bigoplus_i \mathrm{Mat}_i,\qquad c\longmapsto \sum_j c_j M_j
$$

has image containing the original slice space $W=\bigoplus_i W_i$, where $W_i$ is the slice space of $T_i$ in its own block. Indeed the coefficient vector of each original slice is supplied by the third factors of the decomposition. Thus

$$
r\le\dim\operatorname{im}f\le\dim E=r+h-k,\qquad k\le h .
$$

**If $k<n-1$**, apply the [component lemma](Components.md) to the mixed list. This partitions the blocks into at least two nonempty classes. For every original slice the mixed contribution is block diagonal, since the pure matrices and the slice are. Consequently for each class the assigned mixed terms reproduce the restriction of that mixed contribution to the class with their original coefficients. Include the pure terms of the class and restrict all three factors to its coordinates. These are integral decompositions of the smaller direct sums. The lists used for distinct classes are disjoint. Their excesses are nonnegative and sum to at most $h$. Induction gives the desired total failure bound.

**Otherwise $k=h=n-1$.** Now $f$ is injective and its image is exactly $W$. This is the step where the tight dimension count removes an ambiguity in the pure terms. Write $A_i=f^{-1}(W_i)$, of dimension $r_i$. Let $P_i$ be the coordinate subspace spanned by standard vectors corresponding to pure matrices of block $i$, with dimension $p_i$. Those vectors lie in $E$, and their images are supported at $i$ and lie in $W$, so $P_i\subseteq A_i$.

Let $q_i$ on $E$ form the mixed contribution projected to block $i$. Since $q_i$ kills $P_i$,

$$
\dim q_i(A_i)\le r_i-p_i. \tag{1}
$$

Every actual slice coefficient vector of $T_i$ belongs to $A_i$. This is why (1) bounds the dimension needed for those particular integral coefficients, even if the full mixed space projects onto more directions at $i$.

For the mixed list let $C$ be the space of its block diagonal combinations over $\mathbb Q$, and $C_i$ its projection to block $i$. In particular $q_i(A_i)\subseteq C_i$. If all $n$ blocks had at least two independent column directions and at least two independent row directions in $C_i$, the [weighted dimension lemma](Weighted.md) would give $2n\le 2k$, impossible. Choose an index $i$ with one of these dimensions at most one.

Subtract the restricted pure terms of this block from $T_i$. The remaining slices are integral and lie in $q_i(A_i)$. The integer lattice they generate has a basis of at most $r_i-p_i$ matrices by (1), computable by integer row operations on the vectorized slices. Every nonzero such basis matrix has rank one since it lies in $C_i$. It factors over the integers by taking a primitive generator of its rational column line. Every integral column on that line is an integral multiple of the generator, by Bézout. Expressing the slices in this lattice basis supplies integral third factors. Together with the pure terms this gives at most $r_i$ terms, necessarily exactly $r_i$ by flattening. Thus at least one block succeeds, enough when $h=n-1$.

This finishes the induction. In particular the argument never requires an integral inverse for $f$ or an integral basis for an arbitrary rational span of rank-one matrices. Only the lattice of the actual residual slices is used.

## Consequences for independent searches

Take the [enumerator construction](Construction.md) for a computably enumerable relation $P(e,b)$, with flattening rank $r$ independent of $e$. For every list of inputs, with repetitions allowed, the direct sum rank is exactly

$$
nr+\#\{i : \text{there is no }b\text{ with }P(e_i,b)\}.
$$

Any decomposition of length $nr+h$ yields witnesses for at least $n-h$ inputs. In particular every minimum decomposition recovers a witness for every nonempty input, without being supplied their identities. Direct sums therefore count failures as well as testing whether a failure exists. Over each nonzero commutative local ring the rank of the same sum is always $nr$, by the local decompositions and split flattenings.

## Formal scope

The Lean theorem below verifies the dimension and injectivity step in the second case. Here $E$ is already the kernel of the off-diagonal map, $V$ is the ambient matrix space, $A$ and $P$ are the local coefficient and pure coordinate spaces, and $q$ is the local mixed projection. The separation, weighted dimension, induction and integer lattice arguments are written proofs.

~~~lean
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith

open Module

theorem saturatedCoefficientRecovery {K E V Z : Type} [Field K]
    [AddCommGroup E] [Module K E] [FiniteDimensional K E]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup Z] [Module K Z] (f : E →ₗ[K] V) (q : E →ₗ[K] Z)
    (W : Submodule K V) (P A : Submodule K E)
    (cover : W ≤ LinearMap.range f) (tight : finrank K W = finrank K E)
    (localize : P.map f ≤ A.map f) (pure : P ≤ LinearMap.ker q) :
    LinearMap.range f = W ∧ Function.Injective f ∧ P ≤ A ∧
    finrank K P + finrank K (LinearMap.range (q.comp A.subtype)) ≤ finrank K A := by
  have h₁ := f.finrank_range_add_finrank_ker
  have h₂ := Submodule.finrank_mono cover
  have hi : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot, ← Submodule.finrank_eq_zero]
    omega
  have hs : P ≤ A := by
    intro x hx
    obtain ⟨y, hy, eq⟩ := localize (show f x ∈ P.map f from ⟨x,hx,rfl⟩)
    exact hi eq ▸ hy
  refine ⟨(Submodule.eq_of_le_of_finrank_eq cover (by omega)).symm, hi, hs, ?_⟩
  let g := q.comp A.subtype
  let j : P →ₗ[K] LinearMap.ker g :=
    { toFun := fun x => ⟨⟨x.val, hs x.property⟩, pure x.property⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hj : Function.Injective j := by
    intro x y h
    exact Subtype.ext (congrArg (fun t : LinearMap.ker g => t.val.val) h)
  have hd := LinearMap.finrank_le_finrank_of_injective hj
  change finrank K P + finrank K (LinearMap.range g) ≤ _
  have ht := g.finrank_range_add_finrank_ker
  omega
~~~
