# Three coordinates suffice by distributing a graph of a linear map

Consider finite sets of projective points over $F=\mathbb F_p$, with $p$ prime. The lists must include all coordinate axes. Complete each list by taking the common zeros of all homogeneous quadratics vanishing on it. Compare the completions by projective linear maps, forgetting the axes and original list.

**Theorem.** Lists of support at most three give exactly the polynomial-time many-one degree of ordinary trilinear tensor isomorphism over $F$. This holds for each fixed prime and uniformly in a binary prime. The reduction from tensors of positive dimensions $a,b,c$ uses ambient dimension $O(abc)$, with $O((abc)^2)$ points whose ordered square tensors can be taken linearly independent. The projective witnesses project onto all tensor witnesses with a composition-preserving section and explicitly sized fibers.

The upper reduction is [Completion, §2](../CurvatureComplexity/Completion.md). By §1 there the same conclusion applies to intrinsic homeomorphism of the four-density loci, taking witnesses up to isotopy. By [Cohomology](../CurvatureComplexity/Cohomology.md), allowing a variable prime captures ordinary tensors over general explicitly presented finite fields at the level of decision. The bounds and witness statements here apply directly to prime-field tensor inputs. Support two with the axes present gives the graph isomorphism degree by [Completion, §6](../CurvatureComplexity/Completion.md). These statements place both comparisons in the same geometric family and do not assert a reduction of unrestricted tensor isomorphism to graph isomorphism.

## 1. A subspace with sparse coordinate maps

Use a common, tie-broken ordering of modes for the two inputs, placing a smallest mode last. Write the tensors as bilinear maps $T:X\times Y\to Z$ of dimensions $a,b,c$ by dualizing the third mode. Set

$$
U=X\otimes Y,\qquad W=U\oplus Z,\qquad w=ab+c,\qquad
K=\{(u,T u):u\in U\}\subset W .
$$

Here $T u$ uses the linear extension. We compare only equal formats. A tensor witness is a triple $(A,B,C)$ of invertible maps with $T'(Ax,By)=CT(x,y)$.

Take $k=c+1$. In $W^{k+1}$, with coordinates numbered from zero, set

$$
R=\left\{(0,r_1,\ldots,r_k):\sum_{i=1}^k r_i\in K\right\},\qquad
D=\operatorname{diag}W\oplus R.
$$

Write $P_i:D\to W$ for coordinate projections. Thus $P_0$ extracts the diagonal component, every $P_i$ is onto, and $\dim D=kw+ab$. The requirement on $R$ is imposed on differences from coordinate zero. There is no division by $k$.


Choose the following basis of $D$.

1. Use the diagonal copies of the standard basis of $W$.
2. For each such basis vector $e$ and each $1\le i<k$, use $e$ in coordinate $i$ and $-e$ in coordinate $k$, with zero elsewhere.
3. For each standard basis vector $u$ of $U$, place $u$ in coordinate one and the individual entries of $T u$ times their basis vectors in the successive $c$ coordinates. Coordinate zero is zero.

The second group is a basis of the kernel of summation on $R$, and the third projects to a basis of $K$. Write $e^\Delta$ for the diagonal copy of $e$. Every column of every $P_i$ is zero or a multiple of a single basis vector. In particular $\ker P_i$ has a basis of support at most two. From each nondiagonal basis vector $v$ subtract $(P_i v)^\Delta$.

**Recovery lemma.** An isomorphism $J:D\to D'$ preserving the diagonal subspace, $\ker P_0$, and the family of the other kernels up to permutation has the form

$$
P'_{\sigma(i)}J=gP_i,\qquad 0\le i\le k,
$$

for a permutation $\sigma$ fixing zero and a single isomorphism $g:W\to W'$ satisfying $gK=K'$. Conversely all such pairs give these isomorphisms.

Indeed each corresponding quotient map induces an isomorphism on $W$, and restriction to the diagonal makes all of them identical. Since the sum on $R=\ker P_0$ ranges over $K$, the equality $gK=K'$ follows. The converse is immediate by applying $g$ in each coordinate and permuting the last $k$. The permutation is unique. For $i\ne j$ among positive coordinates, a nonzero vector of $K$ placed only at $i$ distinguishes the kernels. Each positive kernel differs from $\ker P_0$ by the same test.

## 2. The quadratic equations

Write

$$
V_0=F s_0\oplus X\oplus Y\oplus D,\qquad d=\dim V_0.
$$

Use coordinates $(s,x,y,h)$ with $s$ the scalar coefficient of $s_0$. In $V_0$ impose

$$
sP_0h=(x\otimes y,0)\in U\oplus Z=W . \tag{1}
$$

In the ambient basis use $s_0$ and the vectors $\widehat x_i=s_0+x_i$ in place of $s_0$ and the standard basis $x_i$ of $X$. Keep the standard $y_j$ of $Y$ and the above basis of $D$.

The zero set of (1) is a quadratic completion in support three. Take all ambient basis vectors of $V_0$ and the following list, omitting any repetitions.


* On each of $F s_0\oplus X$, $F s_0\oplus Y$ and $D$ take the pair sums of its indicated ambient basis.
* Use $x_i+v$ and $y_j+v$ for each basis vector $v$ of $D$. The former uses three entries because $x_i=\widehat x_i-s_0$.
* Use $s_0+v$ for every nondiagonal basis vector $v$ of $D$.
* Finally use $\widehat x_i+y_j+(x_i\otimes y_j)^\Delta$ for each $i,j$, identifying $U$ with its summand in $W$.

All these vectors satisfy (1). For the reverse check, let $Q$ be a homogeneous quadratic polynomial vanishing on the list. The first group and the axes make its restrictions to the three stated subspaces identically zero by expansion of the pair sums. The second group removes all mixed terms of $X$ or $Y$ against $D$. The third removes mixed terms of $s$ against $R$. Thus

$$
Q(s,x,y,h)=s\ell(P_0h)+M(x,y)
$$

for a linear form $\ell$ and a bilinear form $M$. The final group forces $M(x,y)=-\ell(x\otimes y,0)$. Therefore every such quadratic vanishes on (1). This argument uses no division by two.

## 3. Making the subspaces recoverable

In $V_0$ single out the six subspaces

$$
F s_0,\quad X,\quad Y,\quad D,\quad U^\Delta,\quad Z^\Delta.
$$

Use two copies of each in this order to obtain $L_1,\ldots,L_{12}$. Put $L_{13}=\ker P_0$ and $L_{13+i}=\ker P_i$ for $1\le i\le k$, viewed in $D$. Each $L_j$ lies in the cone (1) and has a basis of support at most two in the chosen coordinates.

Add auxiliary coordinate spaces $B_j$ by direct sum to $V_0$ so that

$$
M_j=L_j\oplus B_j,\qquad
\dim M_j=d+\min(j,14).
$$

Write $V$ for the resulting ambient space. For each $j$ list the basis and pair sums of $B_j$, together with each sum of a basis vector of $B_j$ and a chosen sparse basis vector of $L_j$. These points have support at most three.

The completed cone in $V$ is precisely the union of the core (1) and the $M_j$. Indeed a quadratic vanishing on the extended list vanishes on the core by §2, and on every $M_j$ by the additional pair and mixed tests. Conversely the core equations pulled back by projection hold on the whole list. Products of coordinates from distinct $B_j$ vanish there as well. For any linear form on $V_0$ vanishing on $L_j$, its product with any $B_j$ coordinate vanishes there. These equations confine a point with nonzero $B_j$ component to $M_j$ and any remaining point to the core.


A linear subspace of this cone containing a vector with a nonzero $B_j$ component lies entirely in $M_j$. Otherwise adding a vector outside $M_j$ would violate the preceding equations. Thus the maximal linear subspaces of dimension greater than $d$ are exactly the $M_j$. They are recovered with the first thirteen individually distinguished and the remaining $k$ unordered. Intersecting the paired spaces in the first twelve recovers each of the six stated subspaces. The first four span $V_0$. Intersecting the remaining distinguished or unordered spaces with $V_0$ now recovers all the kernels.

## 4. Projection, section and exact fiber size

Let a projective equivalence of the completions be given. Its linear representative is uniquely normalized by requiring $s_0\mapsto s_0'$ since the scalar line is recovered. These normalizations respect composition. Its restriction to the core space acts blockwise as $(1,A,B,J)$ by the recovered subspaces. The recovery lemma yields $g,\sigma$, and $g$ preserves the two ordered blocks $U,Z$ via their diagonal copies.

On a point $(1,x,y,(x\otimes y)^\Delta)$ the image satisfies (1). Consequently $g|_U=A\otimes B$. Put $C=g|_Z$. Then $gK=K'$ states exactly that $(A,B,C)$ is a tensor witness. In particular the action on the *entire* output space is recovered, including when the tensor does not span it.

Conversely take any tensor witness. Use $g=(A\otimes B)\oplus C$ with identity permutation in the recovery lemma. The resulting map on $V_0$ preserves (1) and carries each $L_j$ to its namesake. Extend by the identity in the auxiliary coordinates. This gives a composition-preserving section, including a split surjection of automorphism groups.

Fix one tensor witness. There are $k!$ choices of the permutation, and each determines the full map on $V_0$ since the $P_i$ are jointly injective. Write $l_j=\dim L_j$ and $b_j=\dim B_j$. If $M_j$ maps to $M'_{j'}$, the extension on $B_j$ consists of any isomorphism to $B'_{j'}$ plus any linear map into $L'_{j'}$. Every such extension works by the union description of the cone, and all choices are independent. Thus the exact number of projective equivalences over a given witness is

$$
k!\prod_{j=1}^{13+k}\left(p^{l_j b_j}
\prod_{t=0}^{b_j-1}(p^{b_j}-p^t)\right),
$$

where the inner product over $t$ belongs to the factor indexed by $j$. For linear, unnormalized representatives there is a further factor $p-1$. These factors depend only on the field and format.


## 5. Size

Since $c\le\min(a,b)$, $w=ab+c\le2ab$, $k=c+1\le2c$ and $d=1+a+b+kw+ab=O(abc)$. Each of the first thirteen auxiliary spaces has dimension at most $d+13$. For $j>13$ we have

$$
b_j=d+14-(\dim D-w)=15+a+b+w .
$$

Thus $m=\dim V$ is $O(abc)$ as claimed. There are $O(m^2)$ listed points, since the mixed tests in §3 use at most $\sum_j b_j d\le m^2$ points and the same bound up to constants applies to all pair tests. The list uses $O(m^2(\log m+\log p))$ bits with sparse indices. The coefficients come directly from the tensor entries and the signed basis constructions in §1. All basis conversions for translating witnesses use polynomial bit cost by finite-field elimination.

If desired, keep every axis first, then retain only points whose ordered square tensors increase the span. This is polynomial in the stated input length and preserves both the completion and all its projective witnesses by the power-span description of [Completion, §1](../CurvatureComplexity/Completion.md). The four-density comparison therefore inherits the fiber formula for homeomorphisms modulo isotopy, despite the potentially exponential size of the expanded incidence graph.

