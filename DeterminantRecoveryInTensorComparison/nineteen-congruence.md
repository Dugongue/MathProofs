# Removing an unknown congruence subgroup by ordinary tensor decisions

Let $k=\mathbb F_3$. On a based diagram of named spaces, linear and bilinear maps and vectors, let $M$ be the sum of the vertices, and let $H$ be the **rational** automorphism group as matrices on $M$. All assertions below concern finite groups. There are no smoothness or connectedness assumptions.

**First result.** For any given nilpotent associative matrix algebra $J\subseteq\operatorname{End}(M)$, ordinary ternary TI suffices to find generators of
$$
K=H\cap(1+J)
$$
in deterministic polynomial time. It also suffices to find one comparison constrained to any given coset $r(1+J)$, or certify emptiness. Neither the dimension nor the nilpotence class needs to be bounded. In particular this works for changes of splitting of arbitrary flags.

**Second result.** Suppose an invertible linear map $r:M\to M'$ and a unital algebra $R=S\oplus J$ are available with $S$ a unital subalgebra and $J$ a nilpotent two-sided ideal. Suppose the original comparison set is contained in $rR^\times$. There is an ordinary TI procedure to impose extra marks so that the remaining source group maps **injectively** into $S^\times$, while retaining feasibility and every fixed comparison sign. The image in $S^\times$ can shrink. For reversal we give a version that keeps track of all the discarded cosets.

The cost is $3^b\operatorname{poly}(N)$, where $b$ is the largest **codimension of the actual kernel image** in one layer of an admissible filtration of $J$, defined below, and $N$ includes the supplied algebra data. All layer images and the cost parameter can be found in deterministic polynomial time with ordinary TI. The reduction is polynomial for logarithmic $b$, even if the sum of the codimensions is large.

Consequently when $H\subseteq 1+J$ this gives a reduction to ordinary TI and a **single rigid sign query** for logarithmic $b$. The same holds if the remaining action in $S^\times$ consists of independently named block scalars of bounded binary rank, by scalar removal. Importantly $r$ need not be an actual comparison, and knowing an upper bound on the possible graded maps does not supply their values.

## Testing an algebra coset

For a unital algebra $A$ of endomorphisms of $M$ and an invertible $s:M\to M'$, impose $g\in sA^\times$ on the original comparison. Make $\dim M$ ordered copies of $M$ with forced action. In their sum view a matrix as an ordered tuple of columns in the given source coordinates. Mark the subspace $A$ on the source and $sA$ on the target by inclusions. The constraint is exactly
$$
g A=s A.
$$
Indeed acting on the identity gives $s^{-1}g\in A$, whose inverse belongs to $A$ by Cayley-Hamilton. Conversely any such unit works. All auxiliary maps are forced. In particular this tests membership in arbitrary unital associative matrix algebras without a double centralizer hypothesis.

For a possibly nonunital nilpotent algebra $I$, append one pinned line and use the unital algebra of operators $\operatorname{diag}(a1+x,a)$ for $a\in k,x\in I$. Extend $s$ by identity on the line. This tests $s(1+I)$ because the pinned action forces $a=1$. All marks reduce to ordinary tensor decisions by the packing described in [the split torus note](nineteen-split.md).

## Finding all kernel generators

Use successive powers $J^i$ until zero. Each quotient $(1+J^i)/(1+J^{i+1})$ is the additive space $J^i/J^{i+1}$. Between the two powers **every intermediate linear space is a subalgebra**, since all products drop to $J^{i+1}$. Refine to a chain with one-dimensional successive factors. For one such step $I\supset I'$ the three cosets of $1+I'$ in $1+I$ are explicit using multiples of a complementary vector.

Starting with a feasible coset, descend the chain by trying the three children at each step until the representative itself is a comparison. To generate $K$, work on self-comparison and at every step find a representative of each feasible child of the identity coset by the same descent. Successive cancellation proves generation. There are at most $\dim J$ steps, so even a fresh descent for every representative uses polynomially many ordinary tests. This proves the first result.

## Keeping the semisimple maps unknown

Use a chain $J=I_1\supset\cdots\supset I_{m+1}=0$ of $S$-bimodules with $JI_i+I_iJ\subseteq I_{i+1}$. Powers suffice, and they can be refined by any supplied $S$-bimodules between successive powers. Unlike in the first result an arbitrary linear refinement need not work. Put
$$
G_i=(S+I_i)^\times=(1+I_i)S^\times,\qquad
K_i=H\cap(1+I_i).
$$
These equalities for units follow by reduction modulo the nilpotent ideal. Use the first result separately for each $I_i$ to compute generators for $K_i$. Let $L_i=I_i/I_{i+1}$ and let $B_i$ be the image of $K_i$ there, subtracting identity. This is a vector space because the field is prime. Define $b=\max_i\dim(L_i/B_i)$, taking zero for an empty chain.

Keep the feasible set in the form
$$
r G_i t,\qquad t\in 1+J,
$$
starting with $t=1$. Partition it into $rG_{i+1}(1+x)t$ indexed by $x\bmod I_{i+1}$ in $L_i$. Indeed $G_i=S^\times(1+I_i)$ and $G_{i+1}\cap(1+I_i)=1+I_{i+1}$. Every such restriction is a single algebra coset test, since for $t'=(1+x)t$ one has
$$
rG_{i+1}t'=rt'\big((t')^{-1}(S+I_{i+1})t'\big)^\times.
$$

Putting the unipotent parameter **on the right** is essential. Precomposition by $1+z\in K_i$ changes $x$ to $x+z\bmod I_{i+1}$ because $tzt^{-1}=z\bmod I_{i+1}$. No unknown matrix in $S^\times$ acts on this shift. Thus feasibility is constant on each coset of $B_i$. Try a transversal of size at most $3^b$, retain any feasible choice and update $t$. Only one path needs to be followed. Rebuild each query directly from the original diagram to keep the size polynomial.

At termination mark the restriction $r S^\times t$. The source automorphisms of this marked pair are exactly $H\cap t^{-1}S^\times t$ on the original vertices. Projection along $J$ is injective there. When $H\subseteq 1+J$ the marked pair is rigid. For the block scalar variant take the blocks in the conjugated coordinates and split the original arrows accordingly, using the matched target blocks transported by $rt$ in the original coordinates. Here the specified blocks in the $S$ coordinates are required to be $S^\times$-invariant, their images under $t^{-1}$ and $r$ must refine the respective original vertex decompositions, and the surviving source action on the resulting blocks must be scalar. The coset mark can be encoded by its individual column-space submodule, as detailed below.

For example, when a supplied basis of the projected subgroup of scalar signs is unavailable, solve directly for all assignments of block scalars on the original vertices preserving the source diagram and the extra subspace mark. The former give binary equations on nonzero components. For the latter use the repeated block coordinates on the ordered tuple of columns. In reduced row echelon form of a basis of the subspace, the sign on each pivot must equal the signs on the support of that row. This follows by reading the pivot coordinates and suffices. The action on the subspace vertex is now also explicit. Split all auxiliary vertices into joint eigenspaces, matching them by ordinary pins, which is possible since all comparisons transport the group. Apply [bounded-rank scalar removal](nineteen-centralizer.md) with the usual frame corrections.

## All signs with one final automorphism group

For a constant number of signs, suppose the sign image of $H\cap S^\times$ can be determined. This is the self-comparison with the restriction to $S^\times$. Put $H_i=H\cap G_i$. We need only a polynomial number in $3^b$ and $N$ of additional **fixed-sign** questions, even when $H\to S^\times$ has large image.

For every $i$ test on self-comparison all the restrictions $G_{i+1}(1+x)$ for representatives of $L_i/B_i$. For each success complete one path as above, retaining the terminal coset $S^\times t$ for that path. Conceptually choose any actual automorphism $g_{i,x}$ there. Then
$$
H_i=\bigcup_{x\ \mathrm{retained}} H_{i+1}g_{i,x}K_i .
$$
Indeed every element can be moved by right multiplication by $K_i$ to one of the tested parameter values. Two automorphisms at that value differ by left multiplication by $H_{i+1}$. Conversely every product displayed lies in $H_i$. This reasoning does not assume $H_{i+1}$ is normal.

All $K_i$ have trivial signs by unipotence, since the automorphisms are block diagonal on the original named vertices and unipotent on the sum. The terminal coset of each path has the **same target automorphism group** $H\cap S^\times$. Thus for any character annihilating its sign image, every retained terminal query has a fixed sign. Read these bits for a basis of the annihilator. They determine the sign of each representative modulo the known terminal image, sufficient by the displayed union to generate the full sign image of $H$ (assuming ordinary feasibility so $H\subset R^\times$). The number of terminal questions is polynomial in $3^b$ and $N$.

Finally orient the original comparison **toward** the object with automorphism group $H$. If $f$ is a comparison in the original direction then $f^{-1}r\in R^\times$. Use the target diagram pulled back by $r$ on the original sum as the new source for this descent, or equivalently test $G_i t r^{-1}$ in the reversed comparison. The layer spaces to use on the right now come from $(r^{-1}H'r)\cap(1+I_i)$, where $H'$ denotes the other automorphism group. They have the same dimensions since $r^{-1}H'r$ is conjugate to $H$ by $r^{-1}f\in R^\times$ and the $I_i$ are two-sided ideals in $R$. The first result computes them using the corresponding conjugated cosets on the other object. All auxiliary matrix constraints act on the total sum, even when the prescribed linear identification $r$ is not itself vertex preserving.

The final coset $S^\times t r^{-1}$ therefore has left group $H\cap S^\times$ again. Reading characters annihilating the now known sign image of $H$ gives precisely the required translate since inversion preserves ternary signs. If $H\cap S^\times=1$, **every terminal sign query can be rigid**, even if $H$ was not initially promised to lie in $1+J$. For this version the direction of the final comparison matters.

## A refinement that can handle large codimension

One need not try every parameter in $L_i/B_i$. The relevant parameter is a **quadratic** function of a comparison and its inverse. For a current feasible prefix write
$
p=r^{-1}g t^{-1},\qquad q=tg^{-1}r,\qquad
x=\pi(q)p-1 \pmod {I_{i+1}},
$
where $\pi:R\to S$ is projection. Extend all linear projections arbitrarily to the ambient matrix spaces. Since $p=a(1+x)$ for an unknown $a\in S^\times$, $\pi(q)=a^{-1}$ and the expression gives exactly the required parameter. It works also with any left and right references in a self-comparison or a reversed comparison.

Call its coordinates modulo $B_i$ the vector $z$. In the comparison equations with the current restriction take a normalized moment relaxation through any fixed degree at least four. Explicitly use a linear functional on polynomials through this degree, sending one to one and annihilating all equations and monomial multiples within the budget. Project to the values on $z$ and on the products $z_j z_l$. Every actual comparison supplies one such functional by evaluation. Apply [the sparse quadratic criterion](nineteen-rigid.md) to list candidate parameters. Each candidate gives a restriction tested by a single ordinary decision, even though the individual quadratic coordinates need not be available as pins. For every realized parameter the entire coset of $B_i$ is feasible by the right translation argument.

Thus logarithmic codimension may be replaced by logarithmic degeneracy of those quadratic nonpivot graphs, or by quadratic fiber dimension $O(\log^2 N)$, at all tested prefixes. For the sign-image version the self-comparison levels start afresh with identity prefixes, and each retained representative is completed along just one feasible path. Polynomial cost requires the stated bounds along those paths as well. These are sufficient conditions, and no arbitrary low-degree relaxation is assumed to be exact.

## Scope

For a family illustrating the filtration parameter, use $m$ named two-dimensional spaces with bases $e_i,f_i$. On each pin $e_i$ and mark the line of $e_i+f_i$. Equivalently include the projection onto that line along the first basis vector as a named operator. The automorphisms have matrices
$$
\begin{pmatrix}1&b_i-1\\0&b_i\end{pmatrix},\qquad b_i=\pm1 .
$$
Use the product of the upper triangular algebras, the diagonal complement and the strictly upper triangular ideal. On self-comparison $r=1$ suffices. The group has order $2^m$, meets both the diagonal complement and the unipotent kernel trivially, and has independent determinant signs. The whole ideal has codimension defect $m$ in one step, but deleting one coordinate at a time gives $b=1$. The example illustrates the difference between preserving one feasible comparison and accounting for reversal.

A source of candidate algebras is the bounded-degree comparison construction in *Joint signs from bounded-degree transporter equations*. The present bounds apply whenever the reference and algebra decomposition are available. They can also be used directly for any supplied pair of matching flags, taking the adapted-frame identification and the full block triangular algebra. Existence of a small-defect filtration is a separate issue. For a two-block algebra with full diagonal factors, the off-diagonal rectangle is a simple bimodule. If the actual kernel is trivial its whole dimension is the one-step defect. And for $J=0$ the theorem leaves the original semisimple restriction untouched. These two phenomena prevent inferring a general reduction to ordinary TI from the congruence subgroup calculation.
