# Decidable ordinary TI strictly above GI on binary inputs

**Theorem.** There is a single infinite algebraic extension $K$ of $\mathbb F_2$ with a computable presentation and polynomial-time field operations for which

$$
\mathrm{GI}\ \le_m^p\ \mathrm{TI}_{K,\{0,1\}}
\quad\text{and}\quad
\mathrm{TI}_{K,\{0,1\}}\ \not\le_T^p\ \mathrm{GI}.
$$

Here the inputs on the right are all pairs of explicit ordinary binary three-tensors. Basis changes are independent and invertible over $K$. The negative result holds even for bounded-error randomized uniform reductions with adaptive GI queries. Ordinary TI over $K$ is decidable in all dimensions, even with arbitrary field coefficients. The hard inputs can be pairs of symmetric concise binary cubes in the same geometric orbit. Neither a varying field nor long coefficient names occur in this hardness argument. The field itself is specially constructed, and is infinite.

More generally every computably enumerable Turing degree and every computably enumerable weak truth-table degree occurs for binary TI in this construction. Weak truth-table means that the oracle queries have a computable bound in terms of the input, without a polynomial time requirement.

## Fields and one-bit questions about their degrees

Let $\ell_i$ enumerate the odd primes in increasing order. For a computably enumerable set $A$ take the subfield

$$
K_A=\bigcup_d \mathbb F_{2^d}\subset\overline{\mathbb F}_2,
\qquad d=2^j\prod_{i\in E}\ell_i,\quad E\subseteq A\text{ finite},\quad j\ge0.
$$

Call these degrees allowed. They are closed under lcm and divisors. The field contains $\mathbb F_{2^{\ell_i}}$ exactly when $i\in A$.

Obtain a symmetric tensor over $\mathbb F_2$ by taking a basis of $L=\mathbb F_{2^{\ell_i}}$ and tabulating

$$
(x,y,z)\longmapsto\operatorname{Tr}_{L/\mathbb F_2}(xyz).
$$

Compare with the unit diagonal tensor of the same side. These arrays are computable from $i$ by finite search for a defining irreducible polynomial and finite arithmetic. The trace pairing is nondegenerate, so the first tensor is equivalent to the multiplication table by a third-mode change. The second is the multiplication of a product of copies of the ground field. Both are concise, since every nonzero argument pairs nontrivially for some choices of the other arguments.

If $i\in A$ the algebra splits as that product by separability. Otherwise the irreducible polynomial stays irreducible over every allowed finite stage, since its prime degree is coprime to the stage degree. It stays irreducible over the union. Multiplication in the resulting field has no pair of nonzero inputs giving zero, whereas multiplication in the product does. This property is preserved by all three basis changes. Thus the two tensors are isomorphic exactly when $i\in A$. They become isomorphic over the algebraic closure in every case.

## Deciding the full problem relative to the degree set

Fix two tensors with coefficients in an allowed finite stage $k=\mathbb F_{2^d}$. The variety $X$ of transporters is cut out by the tensor equations and inverse-matrix equations on the three changes of basis. It is affine of finite type over $k$. If nonempty geometrically, its geometric irreducible components are disjoint. Indeed its geometric points form a transitive space under the stabilizer of the target by left composition. Having a point in two components would put every point in two, impossible since finitely many distinct maximal components cannot cover one another by their proper intersections. This reasoning uses the reduced sets only.

Write $\sigma$ for the $2^d$-power Frobenius. It permutes the components. There is a $K_A$-point exactly when some cycle length $c$ satisfies that $dc$ is allowed. Necessity follows because a point over an allowed extension of $k$ lies on a unique component fixed by the corresponding power. For sufficiency the component descends to $\mathbb F_{2^{dc}}$. For example the unique reduced Gröbner basis of its ideal for a fixed term order is invariant under $\sigma^c$, so its coefficients belong to this field. A geometrically irreducible variety over a finite field has points over all sufficiently large finite extension degrees by [Lang–Weil, as presented by Mustaţă](https://websites.umich.edu/mmustata/zeta_book.pdf#page=62). In dimension zero the reduced component is a single rational point. We can always multiply $dc$ by arbitrarily large powers of two.

Here are details making the set of queries computably bounded, without requiring a bound on a Lang–Weil constant. Over the algebraic closure enumerate finite partitions of $X$ into nonempty closed pieces permuted by $\sigma$, specified by polynomials over finite extensions and a permutation. Allow the empty partition for empty $X$. All partition conditions are decidable by algebraically closed field elimination, or the Nullstellensatz with auxiliary variables for inequations. For every proposed partition search concurrently for the following finite certificates. For each cycle of length $c$, require a point on one of its pieces over $\mathbb F_{2^{dc2^h}}$ for some $h\ge0$. This search does not consult $A$. The actual irreducible components provide such a partition by the preceding argument. Stop at any certified partition.

For the partition found, necessity still holds by disjointness, and the finite certificates prove sufficiency because powers of two are free. Factoring the finitely many integers $dc$ now gives a finite positive Boolean combination of membership tests in $A$, with impossible odd prime powers discarded. All queries can be computed before any answers are known. In particular both binary TI and full TI in the presentation below have exactly the Turing and weak truth-table degrees of $A$.

## Field operations

Run a fixed enumeration of $A$. Build a chain of finite extensions using successive factors two, interleaved fairly with one factor $\ell_i$ per newly seen index, ignoring repetitions. Each finite step uses an irreducible polynomial found by exhaustive finite search. Extend the old binary basis by the power basis, placing the old coordinates first. Compute the binary multiplication table for the extended basis. These steps give a computable realization of the indicated union by uniqueness of finite fields and their subfields.

For precision about running times, serialize this construction by a discrete machine. Name an element by the first stage containing it, the entire binary coordinate vector there, and the unary step number when that stage was completed. Check the indicated completion by simulation and check minimality by the final coordinate block. Use an initial completion for the prime field. Two names can be lifted to the later stage by zero extension. The recorded table gives multiplication by bilinearity, and inversion of a nonzero element is a binary linear solve. The shortest containing stage and its completion time are read off from the same simulation. This gives unique names with polynomial costs. The presentation may have substantial padding, but the binary restriction uses only the initial two names and the proof of its upper bound works directly over the prime field.

## Choosing a decidable field that separates the problems

Enumerate every randomized polynomial-clocked GI-oracle machine with a fixed bound on random bits supplied by its clock. For index $i$ construct the two binary arrays above, simulating the corresponding machine on this actual pair. Enumerate all coin strings and decide each GI query exhaustively. Put $i$ into $A$ exactly when the machine accepts on less than half of these strings. This defines a decidable set. The trace construction uses no information about $A$, so there is no circularity. The machine has success at most one half on its own input. No efficiency in producing that input from the index is needed. The previous section gives decidability of full TI over this fixed field. The two-edge graph construction in [Full cubes](Schedules.md) gives the forward reduction over every field using binary arrays alone.

Alternatively take $A$ computably enumerable complete. Then even binary TI is computably enumerable complete, so no computable Turing reduction to GI exists.

## Index consequences

With $A=W_e$ in a standard enumeration, the comparison preorder of the binary TI problems under Turing reducibility is exactly the Turing comparison preorder of the $W_e$. Likewise for weak truth-table reducibility. By [Ianovski, Miller, Ng and Nies, Theorems 4.17 and 5.1](https://arxiv.org/pdf/1302.0580), these preorders are respectively $\Sigma^0_4$-complete for Turing comparison and $\Sigma^0_3$-complete for weak truth-table comparison under computable componentwise reduction. Thus one can encode every preorder at the corresponding level by a computable map of indices. This application uses those computability theorems as external inputs.
