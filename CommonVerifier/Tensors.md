# One verifier for overlapping tensor certificates

Fix two dense trilinear forms $T_0,T_1$ of the same format over an explicit finite field $k=\mathbb F_q$. The prime may be in binary. Write a comparison as
$$
T'(f_1x,f_2y,f_3z)=T(x,y,z)
$$
with three invertible maps. We use the **ordinary** paired group $H$. An element permutes the two objects and specifies a comparison from each object to its indicated destination. The permutation is called the orientation. Both determinant-one and ordinary answers will be extracted from this same group.

**Theorem.** Allow a polynomial-size directed acyclic graph of sets of pins as in §1. A successful path can mix pins from all three modes. It must finish a projective frame in just one mode, which can vary with the path. Each step requires a short orbit and a successful exclusion test. Let $D$ mean that **some** path succeeds.

There is a polynomial-time verifier with exactly one word on $D$ and none off it. That word gives the numbers of actual ordinary and determinant-one comparisons, including zero. Hence each comparison and its negative, separately conjoined with $D$, has a single verifier satisfying both the EP and MNP count conditions. The only positive power of two that is also of the form $2^j-1$ is one.

This is a union result. Paths may overlap and their number may be exponential. A proof on one path must allow us to tell whether a different path would succeed. We do this with a stabilizer calculation retaining an algebra of maps at the end of the first path. Its unit group can be large and need not be normal. No generators for the full tensor group, preliminary choice of mode, or prescribed winning path are supplied.

## 1. Paths of mixed pins

A pin uses a mode and a positive integer $r$ of polynomial size. On each object choose a line in the direct sum of $r$ copies of that mode, equivalently the common projective class of an ordered nonzero tuple of $r$ vectors. The mode map acts on all copies at once. The pin is the unordered pair of these tagged lines. Image pairs are always written in output order. In particular an exchange may fix a pin.

A fixed polynomial-time rule produces a polynomial list of pins and a directed acyclic graph of polynomial size. A vertex carries a set $S$ of pin indices. Start at the empty set. Each edge adds one index $x$ and carries its own test and polynomial size limit at most $B$, for a fixed polynomial $B$ in the input length. Mark terminal vertices, each with a named mode for which its pins include a projective frame on both objects. We can use the basis lines and the line of their sum in that mode. One line on the tuple of all basis vectors also suffices. The requirement is checked from the specified pins.

Write $H_S$ for the subgroup fixing the pins in $S$. The edge is usable if $O=H_S x$ meets its size limit and the specified test on $S,x,O$ succeeds. A test must be a deterministic polynomial-time exclusion rule on any proposed list, with success proving that the list contains the whole orbit. We need no converse. A fixed menu of such tests can be combined by taking their disjunction. The tests depend only on the indicated data and the input. They do not depend on which path led to $S$.

For example use [paired line exclusion](../NegativeIsomorphismCertificates/Lines.md), with the following explicit changes. For each orientation use the tensor and inverse identities for the two comparisons. For fixed pins impose vanishing of the images of the representative tuples modulo the designated lines, by linear equations. For each proposed pair $W$ on the list take the two current image tuples modulo the indicated output lines, concatenated as $z_W$. Add $\lambda_W(z_W)=1$ for an independent covector. A genuine omitted pair supplies simultaneous solutions. For each orientation require one in the linear span of monomial multiples of these equations, written with right side zero, up to a fixed total degree. This test has polynomial size. It applies at any set of pins, including when the group has no exchanges. Another rule uses structural covers on explicit tensors as in §7.

A path succeeds if it reaches a terminal vertex using only usable edges. Thus a polynomial menu of unrelated pin orders, with different final modes, is a special case.

## 2. Solving the terminal constraints

Fix a path to a terminal, an orientation and a proposed image pair for every pin on the path. Work on each side separately, renaming the terminal mode as the first. The frame forces the first map to be $a F$ for one known invertible matrix $F$ and a scalar $a\ne0$, or is inconsistent. Indeed the normalized images of basis vectors must form a basis and the sum line in that basis fixes all column ratios. A tuple frame directly supplies all ratios. Check the other first-mode pins.

Write the source slices as $A(x)$ from slot two to the dual of slot three, with target slices $A'(x)$. The other maps are $g$ and $(a h)^{-t}$ where
$$
 A'(Fx)g=h A(x).
$$
A second-mode tuple pin prescribes $g u_j=t v_j$ for all entries of that tuple, with its own nonzero scalar $t$. For a third-mode tuple it prescribes $h^t v_j=t u_j$ with a new nonzero scalar. The latter equality is the line condition after inverting the third map. These are simultaneous module isomorphism constraints.

In detail take the two usual vertex spaces of the pencil and one extra one-dimensional vertex per pin outside the first mode. Use the slice arrows for basis inputs, arrows from the extra vertex to slot two given by columns $u_j$ and $v_j$ for the second-mode pins, and arrows from the dual third space into the extra vertex given by rows $u_j^t$ and $v_j^t$ for the third-mode pins. Include all vertex projections and realize the arrows by zero extension on the full direct sums. The [constructive module isomorphism theorem of Brooksbank and Luks](https://www.sciencedirect.com/science/article/pii/S0021869308003748) gives a representative or detects failure. Every extra scalar is determined by the two main maps since each tuple is nonzero.

In particular a successful sequence admits a deterministic choice of an actual lift, taking $a=1$. For the identity orientation with all pins fixed, the subgroup $U$ of $H$ at the end is the independent product, one factor per side, of
$$
 (aI,\ g,\ (a h)^{-t}),\qquad
 a\in k^\times,\quad (g,h)\in C^\times. \tag{1}
$$
Here $C$ is the unital algebra of the two simultaneous endomorphisms with the indicated self-pin conditions. It is found by linear equations, eliminating the extra scalars. The extra entries are uniquely determined even for endomorphisms. Invertibility on the two main spaces implies invertibility on every scalar vertex, and the inverse pair still satisfies the equations. The order is $(q-1)|C^\times|$ per side. If exchange with all pins fixed exists, its family is one more coset of $U$.

We use finite-algebra coordinates and orders with the unique arithmetic conventions of [Dimension, §5](../TensorAmbiguityAndWidths/Dimension.md) and [Lines, §4](../NegativeIsomorphismCertificates/Lines.md). In particular complete polynomial factorizations, when needed, are sorted and verified by multiplication and irreducibility. These conventions give a unique transcript even for binary primes. All subgroup calculations below are deterministic with those conventions. There is no guess of an arbitrary field generator.

## 3. A table on one path

For a proposed successful path guess each sorted list of distinct pin images, check the limits and exclusion tests, and give for every entry the orientation and entire sequence of pin images of a representative fixing the previous pins and attaining that entry. Verify realizability by §2. This proves that every list is exact.

As in [Lines, §5](../NegativeIsomorphismCertificates/Lines.md), enforce the least suffix of image pairs and then the least orientation for each representative. To check this, take its actual lift $v$. At any later row with true orbit $O$ the possible next images in the remaining coset are exactly $vO$. Take the least and right multiply $v$ by a representative for its unique preimage. The remaining coset now fixes one more pin on the right. At the end test availability of exchange among maps fixing every pin by §2. This computes the minimum independently of the lift choices. It uses no assumption that the other representatives have been minimized already. Hence the table for a successful path is unique, including on negative comparisons. An unusable path has no table.

Append a final orientation point whose stabilizer requires identity orientation. Its orbit is determined by the last terminal test, with size at most two. Use $B\ge2$ as a common size bound. Successive coset removal gives
$$
 H=\langle R,U\rangle ,
$$
where $R$ is the polynomial list of chosen lifts, including a final exchange if available, and $U$ is precisely the subgroup fixing the entire augmented list. The order of $H$ is $|U|$ times the product of row lengths including the orientation row. We will retain this augmented list as a reference through all later calculations.

## 4. Short orbits of a group of units

We explain three operations on groups of the form (1), with the same fixed terminal mode throughout. They remain available after conjugation by any element of $H$ and intersection with any additional pin stabilizers.

Conjugation just exchanges the sides if necessary and changes bases on $g,h$, using the dual change on $h$. Fixing a new pin is automatic on the scalar mode. In either other mode it restricts $C$ to the linear subspace where the repeated action of $g$ or $h^t$ sends the given tuple into its own line. This is a unital subalgebra by composition. On units the condition for $h^t$ is equivalent to the one for $h^{-t}$. Thus intersection is an effective first operation. All these groups fix the orientation point.

The other two operations are to list a pin orbit if of size at most $B$, reporting overflow otherwise, and to give a transporter to each listed point. It suffices to do this on one side, as the two orbit sizes multiply. For $g$ use the corresponding representation of $C$. For $h^{-t}$ use the representation of $C^{\mathrm{op}}$ by $h^t$, converting the resulting unit back by inversion. The scalar $a$ is invisible. Thus the problem is the action of a finite algebra $A$ through its units on one line $[v]$ of a module, possibly a direct sum of copies.

Let $M=Av$ and $J=\operatorname{rad}A$. The orbit consists precisely of lines generated by cyclic generators of $M$. Here are the count and constructive proof. In the semisimple quotient write
$$
 A/J=\prod_i M_{d_i}(K_i),\qquad
 M/JM=\bigoplus_i M_{d_i\times m_i}(K_i)
$$
with the usual left actions. A generator has full column rank in every matrix. Conversely such an element generates modulo $JM$ by linear algebra, hence generates $M$ by nilpotence of $J$. Each $m_i\le d_i$ since $v$ generates. For two generators choose invertible changes in the factors taking one residue to the other by completing columns to bases. Lift the resulting residue unit to $u\in A^\times$. If the desired image is $w$, then $w-uv\in JM=Jv$. Solve $jv=w-uv$ linearly in $J$. The unit $u+j$ takes $v$ to $w$. This also proves the orbit assertion.

Consequently the orbit size is
$$
 \frac{q^{\dim_k JM}}{q-1}
 \prod_i\prod_{j=0}^{m_i-1} (|K_i|^{d_i}-|K_i|^j). \tag{2}
$$
Module coordinates here follow from matrix units on the top, by taking a basis of the first diagonal piece and transporting it to the other pieces. If (2) exceeds $B$ stop. Otherwise generators can be listed projectively without traversing $k^\times$. Choose the first nonempty factor and the first column there. Normalize its first nonzero **ground-field** coordinate to one, in the chosen factor basis. Enumerate these normalized column choices, then the later independent columns, then arbitrary radical coordinates in a fixed splitting. To list columns outside a known span, extend a basis of the span and use arbitrary coordinates along it and nonzero complementary tuple. Every prefix extends. The normalized first column has an equally direct enumeration by its first nonzero position. All mixed-radix loops thus have at most $B$ outcomes at completion, even when $q$ is very large. Compute a unit for each listed image by the preceding construction.

## 5. Changing the path

The main issue is that a successful path might use the first mode as its terminal frame while a competing path pins the third mode first and finishes the second. The subgroup $U$ need not be normal, and a list of generators of the abstract quotient by $U$ cannot be assumed.

Keep the reference list from §3, say $b_1,\ldots,b_t$, including the orientation point. The stabilizer of each initial segment in $H$ has orbit of size at most $B$ on the next point. This property is inherited by every subgroup. For any additional set of pinned points $S$ that we reach, we maintain
$$
 K=H_S=\langle L,U_S\rangle,\qquad U_S=U\cap H_S,
$$
where $L$ has at most $tB$ explicit group elements. The empty state is supplied by §3 with the compression below. The group $U_S$ is available by §4.

**Compression.** Given any polynomial list of elements generating $K$ together with $U_S$, sift its elements through the reference list. At level $j$ the remainder fixes $b_1,\ldots,b_{j-1}$. If it also fixes $b_j$, continue. If its image there already has a stored representative at this level, remove the representative on the left and continue. Otherwise store the remainder and stop this insertion. Every stored element belongs to $K$. A final remainder is in $K\cap U=U_S$. Reversing the removals shows that the stored elements together with $U_S$ generate $K$. The number stored is at most $tB$. This uses only the reference bound and inclusion of the whole final intersection.

**Exploring an edge.** To find $Kx$, start with $x$ and follow the generators of $L$, their inverses and the entire $U_S$-orbit at each reached point. Section 4 either permits this or proves overflow. Stop also as soon as more than $B$ distinct points are reached. For a completed orbit retain $r_y\in K$ mapping $x$ to $y$, with $r_x=1$. The computation is polynomial and is exact by closure under the generating set.

**Stabilizing.** Suppose the orbit is short. For each $s\in L\cup L^{-1}$ and each reached $y$, use the usual generator
$$
 r_{sy}^{-1}s r_y .
$$
For each $z\in U_S y$ retain one $u_{y,z}\in U_S$ taking $y$ to $z$. Use
$$
 r_z^{-1}u_{y,z}r_y,\qquad
 W_y=r_y^{-1}(U_S)_y r_y .
$$
These elements and subgroups generate $K_x$. In fact any unit step taking $y$ to $z$ factors as the retained step times a member fixing $y$. Inserting the $r_y$ and their inverses along a word telescopes to the assertion. Each $W_y$ is of the form handled by §4.

Replace each $W_y$ by a polynomial list modulo the **included** group $U_{S\cup\{x\}}$. To do so take successively its orbits on the reference list, at each step fixing all earlier reference points. They are short since $W_y\le H$. Take transporters to all the images by §4 and intersect with the next stabilizer by that section. At the end the remaining subgroup lies in $W_y\cap U\le U_{S\cup\{x\}}$. Thus the transporters and the included group suffice. There are at most $B$ choices of $y$, each supplying at most $tB$ transporters. Compress the new list as above. This proves the induction for $S\cup\{x\}$, with no growth of the maintained size bound.

**Selecting a path.** Starting from the certified $H$, process the graph in topological order. At every reachable vertex compute the exact lists or overflow for its outgoing steps, run their exclusions on the exact short lists, and keep only usable edges. For each newly reached vertex retain one description of $H_S$ from any fixed first predecessor. The actual group depends only on $S$, so this cannot affect the usable edges. The size bound and the number of vertices give polynomial total work. Compute the first successful path in a fixed ordering, for instance by backwards reachability followed by taking the first edge still leading to a terminal. Require this path to be the one initially certified.

Every accepted initial table describes the true group. Therefore the selected path is the same for every possible initial success. Its own table exists and is unique. The auxiliary arithmetic needed while checking other paths also has one transcript for that fixed table. All choices of bases, ordering and lifts use fixed rules with exact padding. This proves unique acceptance on the **union**. In particular an earlier overlapping domain need not have a separate unambiguous verifier for failure.

## 6. Counts and the common verifier

The order from §3 gives the ordinary count. If no generator exchanges, there is no comparison. Otherwise the count is $\sqrt{|H|/2}$ since the two self-groups have that same comparison size and the two orientations each allow independent choices.

For clarity we verify the interface to [Determinants, §§1–4](../ReciprocalComparison/Determinants.md), which converts ordinary generating families to an exact determinant profile with a unique transcript. Use the explicit elements of $R$ and both independent factors of $U$ as generating families. Each side of an element of $R$ is a singleton with known determinants. For a factor of $U$, write $C/J=\prod_i M_{d_i}(K_i)$. The three determinants in the order of (1) are
$$
 a^{n_1},\qquad \prod_i z_i^{m_{2i}},\qquad
 \left(a^{n_3}\prod_i z_i^{m_{3i}}\right)^{-1}
$$
where $n_j$ are the corresponding slot dimensions, $m_{ji}$ are the simple multiplicities on the two vertex spaces, and $z_i$ are norms to $k$ of residue determinants. This follows by multiplication on a composition series. The $z_i$ range independently over $k^\times$ by surjectivity of field norms, with common lift count $|C^\times|/(q-1)^{\#\{i\}}$ for each tuple. Scalar $a$ is independent. Undo any reordering of the slots.

Thus monomial determinant constraints on one or two independent family members can be counted by integer Smith reduction with the field unit orders included. Inverses simply invert the determinant entries. Every comparison is a side of an exchange and hence a path of such members, by the generation statement of §3. Conversely all composable paths give ordinary maps. This verifies the hypotheses of the cited determinant calculation. It gives the complete attainable profile and its cardinality. Every attained triple has the same lift count by translation by the self-group. Testing the identity triple therefore gives the special-linear count. The same proof permits simultaneous determinant equations across polynomially many eligible comparisons over the same field.

Filtering the single transcript by either count or its vanishing gives one accepting word on the corresponding total positive language and none elsewhere. In particular that word count is simultaneously $2^0$ and $2^1-1$. The theorem neither requires the actual numbers of maps to have these shapes nor asserts unrestricted coverage.

## 7. Example with a nonnormal terminal group

Over a fixed field take two identical copies of
$$
 T(x,y,z)=\sum_{i=1}^s x_i\, y_i^t z_i,
 \qquad y_i,z_i\in k^2,\quad s\ge2.
$$
The rank of the slice at $x$ is twice the size of its support. Thus every comparison is monomial on $x$, by preservation of the minimum nonzero slice rank locus. The kernels of the coordinate slices on the other two slots force the same permutations of the two-dimensional blocks there, since intersecting the kernels except at one index recovers that block. Conversely every permutation is available, and within each block every invertible change on $y_i$ can be compensated on $z_i$ by its contragredient, also absorbing any scalar on $x_i$.

First pin all the $x$ coordinate lines. Their image lists consist of all pairs of unused indices. Next for each $2\le i\le s$ pin the line of $e_1+e_i$ in $x$ and the first coordinate line of $y_i$, in either order, joining the two paths after each pair of steps. Finally pin the sum line of the $x$ frame. The ratio pin has at most $(q-1)^2$ images, the block pin at most $(q+1)^2$, and the final sum line is forced by the ratios. These covers are exact by the independent transformations just described, so testing inclusion of each cover suffices on this displayed family. There are $2^{s-1}$ successful paths in a graph of linear size. A direct sum-line step immediately after the coordinate pins would have $(q-1)^{2(s-1)}$ images.

The final orientation-preserving group restricts each $y_i$ for $i\ge2$ to a line stabilizer. This is nonnormal even under the self-maps supported on that block. All these factors are retained during the change of path. The example illustrates why representing the remaining subgroup by a normal kernel of an action on just one mode would impose an additional restriction.
