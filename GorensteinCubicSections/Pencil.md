# A linear family for all homogeneous quadratic systems

Let $k$ be any characteristic-zero field. In this note a split formal smoothing of an algebra of length $L$ means structure constants over $k[[t]]$ reducing to the given table and giving $k((t))^L$ on the generic fibre. This is stronger than geometric smoothability over a nonclosed field.

**Theorem.** For $f$ homogeneous quadrics in $b$ variables there is an injective affine-linear map from their coefficient array to multiplication tables of local algebras with radical cube zero. The map is defined over the rationals with polynomial size and construction cost. For every specialization over $k$,

$$
\text{a nonzero common zero over }k
\iff \text{a split formal smoothing over }k.
$$

Over $\mathbb C$ this also characterizes ordinary smoothability. Over $\mathbb R$ it characterizes Euclidean approximation by split real algebras. A single map works for all these tests. Assume $b,f\ge1$, adding a zero equation if needed.

We use the [fixed frame](Frame.md), [diagonal extension](Configurations.md), [recovery theorem](Recovery.md) and [auxiliary construction](Assembly.md). The field arguments are detailed in [Descent](Descent.md).

## Linear checks with one extra square

Index a basis $S_j$ of symmetric $b$ by $b$ matrices by upper triangular positions, with ones in the indicated symmetric positions. Write $S=\sum_j a_j S_j$ and $q_i(x)=\sum_j p_{ij}a_j$ when $S=xx^t$. Use $m=f b(b+1)/2$ labels $(j,i)$, each with a scalar $z_{ji}$. Introduce a coordinate $e$ and a space of check coordinates. In that space put

$$
C(z)=\left(\left(\sum_j p_{ij}z_{ji}\right)_{i=1}^f,\ 
(z_{j,i+1}-z_{ji})_{j,1\le i<f}\right).
$$

Consider symmetric matrices consisting of the original block $\sum_j z_{j1}S_j$, the $ee$ entry $z_{11}$ (index $j=1$ denotes the first diagonal), and off-diagonal blocks $e C(z)^t+C(z)e^t$. All unspecified entries vanish. Denote the coefficient matrices by $P_{ji}$. Adjoin $ee^t$ as an independent generator. Independence follows first from the original block, then the difference checks, then the extra entry.

A square in this span has zero check coordinates since their diagonals are zero. With no cross entries between the original coordinates and $e$, it is either $ee^t$ up to scale or a solution square in the original block. Conversely every solution square occurs by taking $z_{ji}=a_j$ and subtracting $a_1 ee^t$. The point $ee^t$ is isolated with zero projective tangent, since all original and difference entries of a tangent there vanish, forcing all $z$ to vanish. Near a solution square the same description holds scheme-theoretically. A nonzero original pivot kills the $e$ and check components by the zero cross entries with the original block, and the remaining equations are precisely the quadrics after eliminating the differences.

## Lifting without quadratic parameter dependence

Use a private $c$-space per label and the frame $Y,D$ with $c=40,\ell=160$. Choose $X_{ji}$ on the original, extra and check rows such that

$$
X_{ji} D Y^t=0,\qquad X_{ji} D X_{ji}^t=P_{ji}.
$$

This can be done affinely with **only the row indexed by $e$ varying**. The orthogonal complement of the frame rows modulo those rows contains $c$ rational hyperbolic pairs by Witt decomposition for the split form. Use a separate pair for each symmetric off-diagonal entry, putting a fixed unit vector of the pair on the check row and the coefficient times its partner on the $e$ row. For a diagonal entry $a$ take the vector $(1,a/2)$ in a pair. The original block uses at most one pair, the extra diagonal at most one, and the check column at most three. Lift these fixed pairs to the complement. In particular a varying coefficient changes the $e$ row in a nonzero fixed direction.

For each column $l$ let $v_{jil}$ consist of the corresponding column of $X_{ji}$ and the column $y_l$ in its private block, zero elsewhere. Its square has only one possibly quadratic entry, at $ee$. As generators take

$$
ee^t,\qquad v_{jil}v_{jil}^t-(v_{jil})_e^2 ee^t.
$$

These are affine-linear in the input. Their span $W$ is unchanged from using the full squares. The mixed extra-private entries recover each varying coefficient since a changed column has nonzero $y_l$. Signed summation of the full squares within each label gives $P_{ji}$. By the unique dependence in each private block any combination vanishing on those blocks is such a signed sum plus the extra square. Hence the generators are independent.

The projective rank-one section consists of the $\ell m$ private points, the extra point, and the original solution scheme. To verify this, a symmetric rank-one matrix is a square up to scale, also in local pivot charts by the minors. Two different private components cannot both be nonzero because their cross block vanishes. With one private component nonzero, the frame lemma fixes it up to scale and the mixed entries then force the remaining components, since the signed relation has zero mixed part. For tangents the other private variations vanish by cross entries, and after subtracting the radial direction the active private variation vanishes by the frame lemma. All private diagonal blocks of the variation are now zero so all mixed blocks are zero, forcing the remaining variation to vanish. At an original or extra point the projection to private squares alone could allow infinitesimal private vectors. Here is the additional check. In a pivot chart let $J$ be the ideal generated by private vector entries in the local ring. The private diagonal blocks lie in $J^2$, so modulo $J^2$ the coefficients in each group are signed multiples. Thus mixed entries vanish modulo $J^2$, giving $J=J^2$ by the pivot and then $J=0$ by Nakayama. The previous description on the original and extra blocks applies.

## The tuple and the table

Put $d=\ell m+1$, $n=d+1$ and $a=b+1+f+(f-1)b(b+1)/2+cm$. Then $a\le\ell m/2$. Use on $k^n$ the metric pairing first and last $a$ coordinates hyperbolically, with the middle space consisting of $\ell m/2-a$ further hyperbolic pairs and two lines of norm $-1$. Insert the $d$ affine generators in the upper right $a$ by $a$ corner as operators $M_i$. They are self-adjoint with pairwise zero products. Apply [Assembly](Assembly.md) with this fixed form. The constant vector and its first images are wholly auxiliary, so the quotient is the fixed auxiliary quotient plus the original tuple space. Its variable forms are just the fixed metric times the operators on that summand. Consequently the final table remains affine-linear and injective on coefficients. The dimension is polynomial and all fixed rational data are obtained by the constructions in the accompanying notes.

The [descent argument](Descent.md) proves both implications and explains why the two final negative lines and the extra square are present.