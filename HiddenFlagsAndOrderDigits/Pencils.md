# Exact orders from a large Sylow subgroup in one projection

Write a dense three-tensor over $k=\mathbb F_q$ as a pencil $X:S\to\operatorname{Hom}(U,V)$. A comparison is a triple of invertible maps satisfying
$$
                     P X(s)=Y(fs)L .
$$
Dualizing modes is harmless for either group. Write $H_X\le\mathrm{GL}(S)$ for the projection onto $f$ of the **ordinary** stabilizer. For $n=\dim S$, $p=\operatorname{char} k$, put
$$
                 D_X=q^{\binom n2}/|H_X|_p .
$$
This is just the $p$-part of the index of the projected group.

**Theorem.** Fix a polynomial bound $D\ge1$ in explicit input size, and a specified label mode. The condition $D_X\le D$ is in UP. On that domain the full ordinary and special-linear source orders have unique polynomial-time transcripts. On pairs satisfying the condition on both sides, the **exact** comparison counts for both groups, including zero, have such transcripts, yielding promise $\mathsf{UP}\cap\mathsf{coUP}$. Over fixed fields the same results allow simultaneous equations on products of determinant powers. No flag, group generators, exact order or maximizing verifier is given. The field size in the ordinary and special-linear statements is unrestricted.

We use [the group argument](Flags.md), the [irreducible lemma](Irreducible.md), and the earlier [projective slice theorem, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Projective.md). The precise use of the latter is a count with a spanning list of prescribed line images. Over a fixed field the [triangular label theorem](../TensorDeterminantsBeyondTriangularLabels/Triangular.md) gives another implementation. Over the binary field neither project theorem is needed.

## 1. Fixed labels and short traversals

First take injective pencils. Membership of a given $f$ is ordinary equivalence of two matrix tuples. Solve the linear equations $P X_i=Y(f e_i)L$. The solution space is a right module over the algebra of self-intertwiners with label identity. If there is an invertible pair it generates this module, which has the dimension of the algebra. Check dimension and find a cyclic generator, testing it for invertibility. This works because, in a translate by a unit, all right generators differ from it by a unit. See [Chistov, Ivanyos and Karpinski, Theorem 1](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) and [the finite algebra formulas](../SingletonTestsAndTensorComparison/Units.md). This also finds a lift. The fixed-label kernel $K$ is the unit group of the self-algebra. Its order is
$$
                   q^{\dim J}\prod_i|\mathrm{GL}_{r_i}(k_i)|
$$
for radical $J$ and simple quotient factors $M_{r_i}(k_i)$. Its determinant image on each natural module is computed simultaneously by the norm characters of the factors raised to the corresponding composition multiplicities. The radical kernel contributes determinant one. We need this explicit image calculation only for polynomially bounded $q$, where one may enumerate the base field and the triples.

For a flag $F$ let $Q=U_F\cap H_X$. The traversal of [Flags, Section 1](Flags.md) uses generator lists of polynomial length even in large characteristic, taking elementary entries from a prime-field basis. It either rejects or returns a transversal of the cosets $uQ$ of size at most $D$. Every element of $Q$ has a lift with all determinants one. Indeed the determinant map on the ordinary stabilizer induces a homomorphism on $H_X$ into a quotient of $(k^\times)^3$ by the determinant image of $K$. This target has order prime to $p$. The homomorphism kills $Q$, so a kernel correction gives the desired lift.

## 2. All comparisons between two specified flags

Choose a fixed map $g$ carrying the source flag $F$ to the target flag. All permitted labels have unique expression $g d u$, with $d$ diagonal in the adapted source basis and $u\in U_F$. Iterate over the transversal of $uQ$. For a representative $u$, prescribe the images of the independent lines $k u^{-1}e_i$ to be $k g e_i$. This is exactly the test for labels $g d u$ with $d$ free. Its marks span, so the marked and full intertwiner algebras agree on both sides as required in [the projective slice theorem](../TensorComparisonBySliceRankAndSymmetry/Projective.md). The counts may include determinant specifications. Sum them and multiply by $|Q|$. Uniqueness of the diagonal and unipotent decomposition prevents double counting. Right composition by a determinant-one lift gives equality of counts for all members of each coset.

When $q$ is polynomially bounded we can also find an ordinary comparison on success. Find each ratio $d_i/d_1$ successively by trying the $q-1$ values $\lambda$ and additionally marking
$$
        k u^{-1}(e_1+e_i)\ \longmapsto\ k g(e_1+\lambda e_i)
$$
for $i>1$. Keep previous marks and choose the first successful value. Normalize $d_1=1$ since a common scalar can be absorbed by a second mode. Use the fixed-label test to lift. For self-comparison with $g=1,u=1$, successive ratio stabilizers give generators of the diagonal subgroup in $H_X$. At each level pin preceding ratios to one, realize one lift for each feasible value of the next ratio, and include common scalars. Together with $Q$ and one successful label for each feasible transversal representative these generate $H_X\cap B_F$. Indeed two successful diagonal choices for the same $u$ differ on the left by an element of the diagonal subgroup. The order of $H_X\cap B_F$ also follows by dividing the full flag count by $|K|$.

For $q=2$ there is only one diagonal choice. Each representative is tested by the fixed-label algorithm alone, with $|K|$ lifts on success. For a fixed field one can alternatively apply the triangular theorem directly to the entire Borel coset.

## 3. Fields of size at most $D^{4096}$

Use [Flags](Flags.md) to obtain a unique accepting transcript on each qualifying object, giving full projected order and generators. A false guess cannot have a passing traversal when $D_X>D$. Multiplication by $|K|$ gives the ordinary order.

Given two passing objects, any ordinary comparison conjugates one projected group to the other. Correct it by a target automorphism so that it matches the selected Sylow subgroups. It then sends the selected source flag to a flag fixed by the target Sylow subgroup. The target list of [Flags, Section 1](Flags.md) includes that flag. Test this list for an ordinary comparison, retaining the first success. If the list fails the count is zero. Otherwise the ordinary count is the source order. To count with determinant constraints use lifts of the projected generators and the determinant image of $K$ to generate the full determinant image. Translate by the found comparison. Every attainable triple occurs equally often. This counts special-linear comparisons and simultaneous prescribed products, by enumeration of at most $(q-1)^3$ triples. All calculations are polynomial in input length on this branch. One need not correct the Sylow match while preserving prescribed determinants.

## 4. Larger fields

Here $\log_q D<\eta$. For any passing flag the sole complete flag fixed by $Q$ is $F$ by the inversion bound in [Flags, Section 1](Flags.md). The bound is mathematical and requires no enumeration of the field. Thus $Q$ is Sylow in $H_X$ since a containing Sylow fixes a flag. Every $H_X$-invariant subspace occurs in $F$ since it extends to a $Q$-fixed flag.

Take any composition series of $H_X$. In its refinement $F$ every interval has weight sum less than $\eta$, so no interval is selected in [Flags, Section 2](Flags.md). The projected action therefore contains independent special linear groups on all factors. In particular the composition cuts are exactly the invariant cuts. All complete refinements are transitive under $H_X$, even under labels lifting with all determinants one. For the latter claim lift an elementary transvection acting in a single factor with identities in the other factors. Taking the prime-to-$p$ part of the order of the lift as a power and then inverting that exponent modulo $p$ gives a $p$-element with the same projected action on the factors. Such an element lifts with determinant one by the argument of Section 1. These elementary actions generate the required special linear groups.

Identify an internal cut by testing whether $H_X$ sends $F$ to the flag obtained by swapping the adjacent basis vectors there. Invariant cuts forbid it, and all other cuts permit it by the preceding transitivity. Section 2 requires only counts, with no iteration over $k^\times$. Require the originally guessed flag to be the prescribed echelon refinement of the invariant cuts. This forces it uniquely. Existence follows by starting with a Sylow flag and applying transitivity. For a comparison the two invariant series must match in dimension, otherwise reject the pair with count zero. Count the comparisons sending the chosen source flag to the chosen target flag. Multiply by
$$
                  \prod_i\frac{|\mathrm{GL}_{m_i}(q)|}
                  {(q-1)^{m_i}q^{\binom{m_i}2}}
$$
where $m_i$ are the successive dimensions of the target series. Each possible flag image has the same count by determinant-one transitivity. This also works for self-comparisons.

## 5. Kernels of pencils

The zero pencil has the full ambient group. Otherwise pass to $S/\ker X$, rejecting unequal ranks in a comparison. With kernel dimension $r$, the projected group has arbitrary invertible kernel block and arbitrary shear of size $q^{r(n-r)}$ above the quotient projection. Thus $D_X$ is unchanged. Multiply the ordinary quotient count by $|\mathrm{GL}_r(q)|q^{r(n-r)}$. When $r>0$ impose only the two other determinant conditions on the quotient in the special-linear problem. The kernel block can always compensate the determinant, contributing $|\mathrm{SL}_r(q)|q^{r(n-r)}$. For general determinant conditions over a fixed field enumerate the quotient triples and the kernel determinant with this same uniform multiplicity. Choose bases deterministically, transporting determinant targets by the known basis changes or taking adapted bases of determinant one.

## 6. Scope

A polynomial bound here allows an exponentially large total index. Here is an example. Let $S=k^n$, $S_i$ the coordinate prefixes, $U=k^n$ and $V=\bigoplus_{i=0}^{n-1} S/S_i$. Let $X(s)$ send the $i$th basis vector (numbered from zero) to $s+S_i$ in its own summand. Its rank for nonzero $s$ is the last nonzero coordinate index of $s$ (numbered from one). Therefore the projected group preserves every prefix. Conversely every upper triangular map acts by its quotient maps on $V$ and lifts with identity on $U$. Thus $H_X=B_F$, $D_X=1$, whereas the total index is at least $q^{\binom n2}$. See [the separated case](Separated.md) for examples with exponentially large index even in the defining-characteristic part.

The theorem applies on a specified mode. It gives a promise algorithm on pairs for which both objects qualify. An unrestricted negative verifier cannot be inferred by guessing that an unrecognized target fails the promise.

