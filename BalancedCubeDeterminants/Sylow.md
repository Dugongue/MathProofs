# Determinants with an abelian Sylow three-subgroup and hidden composition factors

Work over $K=\mathbf F_4$ and write the nonzero scalars as $\omega^a$ for $a\in\mathbf F_3$. We strengthen Section 6 of [One determinant from lists of candidate subspaces](Implicit.md). The group on a layer can be nonabelian. Its irreducible factors, their bases and the action on them are unknown.

## 1. Statement

Use a system of based spaces over $K$ and named tensors of bounded order $d$ on these spaces and their duals. Include the tensors and spaces of any markings. For each source space give a flag with layers of dimension $O(\log N)$ for input length $N$. For each step give a polynomial list of candidate image subspaces containing every actual image under ordinary comparisons. As in the linked note one may try polynomially many source markings, with polynomial lists covering their possible target images. Without markings use the empty one.

**Theorem.** Suppose some source marking has stabilizer $G$ preserving all the flags and having an abelian Sylow three-subgroup. Then simultaneous prescribed determinants on any set of the named spaces reduce deterministically in polynomial time to one ordinary three-tensor isomorphism over $K$.

Equivalently, one can require abelian Sylow three-subgroups in all the layer images. Indeed the kernel of the action on the combined layers is a two-group by block unitriangularity. The hypothesis does not require the Sylow subgroup to be normal. For example all upper triangular groups over $K$ meet the group condition. So do their subgroups.

In the [single-cube problem](../SpecialUnitaryTensorDescent/OneCube.md) one can work just on the three original spaces with the cube and the Hermitian forms. The latter are tensors with one argument twisted by squaring. The component argument in Section 5 applies unchanged since the splittings there can be twisted along with that argument. For ordinary packing, auxiliary spaces realizing the twists by basis squares in symmetric squares can be introduced after specifying the test. They require no extra flags.

## 2. A polynomial system of local tests

Use the branches, adjacent pairs of candidate images, quotient frames and guards of Sections 1–4 of [the flag construction](Implicit.md). Thus all source markings must pass, with a choice of one target marking in each branch. Require an ordinary marked comparison on each chosen branch. Each observation on a layer specifies an adjacent candidate pair and is tested in the chosen quotient frames. A guard on several observations requires a **single** ordinary marked comparison realizing all of them.

Put $b$ equal to a fixed integer at least one and at least the bound in Theorem 1 of [Burness and Shalev, *Permutation groups with restricted stabilizers*](https://arxiv.org/pdf/2012.12818#page=1) at the excluded section $A_9$. Its use is justified below. On each source layer $E$ take the following sites.

* Every ordered tuple of at most $b$ vectors of $E$ is a site, observed by its actual vector images in the target quotient.
* Each projective point $L$ is a site. Write $L$ as a one-dimensional vector subspace. Choose representatives $u_L$ and $u'_Y$ at the two endpoints by the **same** rule in their respective quotient coordinates. Observe the line $Y$ and the exponent $c$ such that the induced comparison sends $u_L$ to $\omega^c u'_Y$.

Use separate names for the two kinds of sites. Let $M$ be the largest power of three dividing some $4^j-1$ for $1\le j\le r$, with $r$ the maximum layer dimension. Zero-dimensional spaces can be handled directly. On every nonempty set of at most $\max(d,2)$ sites use weights in $\mathbb Z/M$ on their joint observations. They must total one, vanish unless the joint guard succeeds, and give the specified singleton weights on each individual site by summing over the others. Weights are ring elements and need no positivity condition.

For each layer and every target line $Y$ in the standard coordinates of that dimension, require that the sum over **all** source lines, adjacent pairs and exponents of the singleton weights sending a source line to $Y$ be one. Use for the layer exponent $x_E$ the sum over all line sites of their weighted exponents $c$, reduced modulo three. Use these $x_E$ in the overall determinant equations, including both frame determinants, of Section 3 of the flag construction.

There are polynomially many sites and observations because $4^r$ is polynomial and $b,d$ are constants. Also $M\le 4^r$. All the conditions, including reduction modulo three, use additive equations and ordinary guards as in the flag construction. Candidate frames are handled by its arithmetic branching programs. This gives one ordinary instance. No step constructs any group or composition series.

## 3. Reading the determinant and the hidden actions

For a single invertible matrix in a common coordinate convention, the sum of the exponents on all projective points equals the determinant exponent. This sum is a homomorphism by permutation of the points. It kills elementary transvections since these have order two. On $\operatorname{diag}(\omega,1,\ldots,1)$, normalize the points outside the first-coordinate hyperplane to have first coordinate one. Each of those $4^{\dim E-1}$ points contributes one, and the others contribute zero. The sum is independent of the common representative rule by cancellation. This proves the identity on generators, including in dimension one.

Consequently an actual comparison with the prescribed determinants supplies a solution by unit point masses, on every marking with the appropriate target choice. For the converse fix a successful branch on a good marking, an ordinary comparison $f$ there and write all comparisons as $fg$ for $g\in G$. All successful observations on each layer use the same adjacent pair since $G$ preserves the flags.

In the proof only, refine every layer by a $G$-composition series over $K$. Index the resulting simple sections by $j$, denote them by $V_j$ and write $H_j$ for the action of $G$ on $V_j$. In every layer containing $V_j$ one tuple site $T_j$ determines the whole action of $g$ on $V_j$ from an observation of $fg$.

Indeed adjoin $K^\times$ as central scalars to $H_j$. This enlarged group has abelian Sylow three-subgroups by taking a quotient of a direct product. It has no section $A_9$ since this property of Sylow subgroups passes to all sections, while three disjoint three-cycles and a cyclic permutation of their triples generate a nonabelian three-subgroup of $A_9$. The enlarged group acts irreducibly over $\mathbf F_2$ since every invariant additive subspace is stable under the scalars. Its affine group is therefore primitive on $V_j$. Apply the cited theorem to that group with the enlarged group as a point stabilizer. A base of at most $b$ vectors also determines an element of $H_j$. Lift those vectors from the section to the corresponding subspace of the original layer. Knowing their images under $fg$ allows one, in the proof, to remove $f$ and pass to the quotient. This proves the assertion. One can use a zero vector for a trivial group.

## 4. Compatibility across arbitrarily many sections

At a successful observation $o$ of $T_j$, denote the action just determined by $a_j(o)\in H_j$. Write $w_j(o)$ for the singleton weight at that tuple. For a layer $E$ let $f_E$ be the map induced by $f$ in the standard quotient frames. We claim that in $\mathbf F_3$
$$
 x_E-\log_\omega\det f_E
  =\sum_{j\text{ in }E}\sum_o w_j(o)\log_\omega\det a_j(o).
 \tag{1}
$$
Only successful observations are included in weighted formulas.

Pull every line observation back through $f_E$. Subtract the phase of $f_E$ at the resulting line from its original exponent. The total subtracted is precisely $\log_\omega\det f_E$ because target column totals are one. We are left with a weighted system of source-to-source observations with both row and column totals one. Changing a source representative by a scalar at a line now changes the total by zero, since the same change is used at both ends.

Choose representatives adapted to the hidden composition series. For each line use the first step containing it, and normalize its vector to project to the chosen representative of the corresponding quotient line. The phase of any image under $g$ depends only on the action on that simple quotient and the quotient line. Joint weights on the line site and $T_j$ therefore give exactly the same weighted phase as averaging the quotient phase using the singleton weights of $T_j$. This uses both marginal equations. Each line of the simple quotient occurs $4^a$ times where $a$ is the preceding subspace dimension, by adding arbitrary vectors of that subspace to one normalized lift. Since $4^a=1\bmod 3$, summing first on each quotient gives (1) by the projective identity. No joint test on an unbounded number of sections was used.

## 5. Assembling one automorphism

Let $P$ be an abelian Sylow three-subgroup of $G$ and let $P_j$ be its image in $H_j$. The action on the combined simple sections is faithful on $P$ by unitriangularity. Its exponent divides $M$, since the action on each section is semisimple and each eigenvalue there lies in an extension of degree at most $r$.

For a group $H$ with abelian Sylow three-subgroup $Q$ define a function $\rho_H:H\to Q$ as follows. Take the three-primary part of an element, meaning its three-power-order component in the primary decomposition of its cyclic subgroup. Conjugate this part into $Q$ and average its conjugates under $N_H(Q)/Q$ in the abelian group $Q$. Division by the averaging index is valid since that index is prime to three. Conjugate elements of $Q$ are conjugate under its normalizer. Indeed if $y=hxh^{-1}$ with $x,y\in Q$, then $hQh^{-1}$ and $Q$ are Sylow subgroups of the centralizer of $y$. Conjugating one to the other there adjusts $h$ as required. Hence the average is well defined. Every character into $K^\times$ is unchanged by this procedure.

Use these functions with $G,P$ and $H_j,P_j$. For the projection $\pi_j:G\to H_j$ we have
$$
 \pi_j\rho_G(g)=\rho_{H_j}(\pi_j g).
 \tag{2}
$$
Indeed $N_G(P)$ maps onto $N_{H_j}(P_j)$. Lift a normalizer element to $G$, adjust by an element of $\pi_j^{-1}(P_j)$ using Sylow conjugacy there, then correct the discrepancy in $P_j$ by an element of $P$. Thus projection of the average gives the full average, with equal fiber sizes. The three-primary part itself commutes with projection. This proves (2) without needing multiplicativity of the functions.

Split the refined flags by $P$-invariant complements over $K$, possible by averaging since $|P|$ is odd. On the summand for $V_j$ use the action
$$
 h_j=\prod_o \rho_{H_j}(a_j(o))^{w_j(o)}\ \in P_j.
$$
Exponents are well defined modulo $M$. By (1) and character preservation the direct sums of these actions correct all layer determinant exponents from those of $f$ to the specified $x_E$.

To verify the original tensors, take any component on a list of simple summands or their duals. It is $P$-fixed because the projections commute with $P$. Take the joint weights on the distinct tuple sites for its at most $d$ summands. For each successful joint observation choose one realizing comparison $fg$. Multiply its $\rho_G(g)$ with those from the other observations, using the joint weights as exponents. By (2) and the marginal equations this element of $P$ acts by exactly $h_j$ on every involved summand. This applies also if several summands use the same tuple. Hence the direct sums preserve the component. Doing this for all components proves that the direct sums form one automorphism in $G$. Composing it with $f$ realizes the prescribed determinants simultaneously. This proves the theorem.

## 6. Two filtered modes suffice on a balanced cube

Assume the ordinary one-cube promises. Use the empty marking, or markings involving only the two retained spaces with no new spaces. It suffices to give the flags and candidate lists on **mode one and either other mode**, and to require the abelian Sylow hypothesis on the good marked stabilizer. There is no bound on the product of the two layer widths.

Indeed omit the third mode for notation. View the cube as a matrix $A$ from the dual of mode three to the product of modes one and two. Balance gives $A^*A=I$, where the star denotes conjugate transpose. Replace the cube by the tensor $AA^*$ on the product and its dual, keeping the two Hermitian forms. If $U=g_1\otimes g_2$ is unitary on the product, then
$$
 UAA^*U^{-1}=A'A'^*
 \quad\Longleftrightarrow\quad
 UA=A'R\quad\text{for some unitary }R .
$$
In the forward direction the image equality determines $R=A'^*UA$, and the isometry equations give $R^*R=I$. The converse follows by multiplication. Restoring the omitted map as $R^{-\mathsf T}$ gives the unique full comparison. Thus this replacement preserves the marked stabilizer up to isomorphism, and the measured map is unchanged. Apply the theorem to the resulting bounded-order system.

There is also a version when only modes two and three have flags. Write $A$ for the flattening from the dual of mode one. On the product of modes two and three use the lexicographic flag whose steps for given flags $F_i,D_j$ are
$$
 L_{ij}=F_{i-1}\otimes V_3+F_i\otimes D_j .
$$
Use the inverse images $A^{-1}(L_{ij})$ on the dual of mode one, omitting repeats. The test applies if these inverse-image layers have logarithmic dimension. In particular this holds if the product of the maximum widths of the two supplied flags is $O(\log N)$, since the corresponding product layer bounds the dimension increase by injectivity of $A$.

In fact $UA=A'g_1^{-\mathsf T}$ shows that these inverse images are transported to the inverse images for the actual target flags, with $U=g_2\otimes g_3$. Each target step can be listed by taking just two adjacent candidates on mode two and one on mode three, then pulling back by $A'$. Discard malformed candidates and duplicates. Annihilators in reverse order give the required flag and lists on mode one. The good stabilizer preserves the induced flag. This proves the assertion without a supplied flag on the measured space.

These applications require actual covers of the relevant subspace images and the group hypothesis. Balance alone has supplied only the isometry and the elimination of one mode.
