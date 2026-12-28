# Tensor transporters as outer isomorphisms of centerless solvable groups

## 1. Statement

Let $X$ be a system of dense tensors on named based spaces over an explicitly presented finite field $\mathbb F_q$ of characteristic $p$. Allow repeated spaces, dual slots, marked vectors and named maps. Charge the dimensions, the slot lists, the full arrays and the binary field presentation. Write $\mathcal I(X,Y)$ for the tuples of linear changes of basis carrying $X$ to $Y$, with the named spaces fixed. We compare objects of a common format.

**Theorem.** There is a deterministic polynomial-size construction $X\mapsto G_X$ of finite centerless solvable groups with
$$
 \mathcal I(X,Y)\ \simeq\
 \operatorname{Inn}(G_Y)\backslash\operatorname{Iso}(G_X,G_Y)
 \tag{1}
$$
by mutually inverse polynomial-time maps on representatives. Composition is respected. There is a specified lift of each tensor comparison respecting identities and composition. In particular
$$
 \operatorname{Out}(G_X)\simeq\operatorname{Aut}(X),\qquad
 \operatorname{Aut}(G_X)\simeq G_X\rtimes\operatorname{Aut}(X),\qquad
 |\operatorname{Iso}(G_X,G_Y)|=|G_Y|\,|\mathcal I(X,Y)|.
$$
The output has explicit unique coordinates, polynomial-time operations and a polynomial generating list. Its derived group is a $p$-group of class at most three, of class at most two for $p=2,3$. Its abelianization is elementary abelian of exponent two for odd $p$ and exponent three for $p=2$. The whole group has derived length at most three. No multiplicative generator of an unbounded finite field is required.

Thus ordinary tensor isomorphism reduces to **unmarked abstract group isomorphism** with a specified uniform fibre of comparisons. Rigidity corresponds to completeness of the output group. We give determinant and canonization consequences in Section 6. The construction does not remove arbitrary determinant constraints by unmarked group isomorphism.

Earlier reductions between tensors, algebras and nilpotent groups include [Isomorphism problems for tensors, groups, and cubic forms](https://arxiv.org/abs/1907.00309) and [the linear-length reductions](https://arxiv.org/abs/2306.16317). The use of a coprime diagonal group to turn scalings into inner automorphisms has a precedent in [the finite outer automorphism realization construction](https://mathoverflow.net/questions/372480/is-every-finite-group-the-outer-automorphism-group-of-a-finite-group). Here the target is the complete comparison set modulo inner automorphisms, with size polynomial in the tensor description even when the stabilizer is unknown.

## 2. Three copies and subspaces of pair products

First express the data as a diagram over $\mathbb F_p$ with spaces, linear maps, marked vectors and bilinear maps. Every comparison of the original data extends uniquely to the diagram. To see this, impose multiplication by the specified field generator on each original space. A commuting prime-field map is $\mathbb F_q$-linear. Adjoin dual copies with their evaluation arrows into a copy of the field fixed on a prime-field basis. Adjoin prefix tensor products over $\mathbb F_q$ with their universal bilinear arrows. The arrows force the induced maps because pure products span, and the final tensor is a marked vector. A zero factor makes the array vacuous, and scalar slots can be handled directly. Every nonzero prefix dimension is bounded by the full dense dimension. Restriction of scalars on each arrow uses its table on prime-field basis vectors, so no tensor power of a field basis of variable order is formed.

Use $k=\mathbb F_p$ for odd $p$ and $k=\mathbb F_4=\mathbb F_2(\omega)$ with $\omega^2+\omega+1=0$ for $p=2$. Extend the diagram to $k$. In characteristic two a separate constraint below imposes descent. Form
$$
                     V=ke\oplus M.
$$
Here $M$ is the direct sum of every diagram space, a private copy for each input and output occurrence of each arrow, and a line $ku$ with a distinguished vector $u$. Include among a list of named proper subspaces of $V$ the lines $ke,ku,k(e+u)$, the space $M$, each summand and the graphs of the identifications with all private copies. In characteristic two include also $k(e+\omega u)$. Use ordinary graphs on private copies for linear arrows, and $k(e+x)$ for every marked vector $x$. Thus a linear transformation respecting the indicated supports, divided by its scalar at $e$, acts on the summands by the required maps. Zero-dimensional spaces cause no ambiguity.

Take three labelled copies $V_0,V_1,V_2$ of $V$ and one labelled one-dimensional space for each listed subspace. We call these the principal spaces. The constraints are subspaces $K_{ij}\subset V_i\otimes_k V_j$ on specified pairs. The pair of $V_0$ and the line for a subspace $S$ has kernel $S\otimes k$. On pairs $(0,1)$ and $(1,2)$ take
$$
             K_{ij}=\{x\otimes e-e\otimes x:x\in M\}.
$$
On pair $(0,2)$ take the direct sum, over bilinear arrows $b:A\times B\to C$, of the graphs
$$
        \{w-b_{\rm lin}(w)\otimes e:w\in A\otimes_k B\}
$$
in the indicated private summands, with $b_{\rm lin}:A\otimes_k B\to C$ the linearization. All specified kernels are proper, even for an empty graph sum. Unspecified pairs impose nothing.

Preserving these kernels means mapping each source kernel onto its counterpart by the two vertex maps. The first vertex preserves $ke$ and $M$. After dividing its action by the scalar on $e$, write it as $1\oplus g$. On the next vertex an operator $h$ must satisfy $gx\otimes h(e)-e\otimes h(x)\in K_{01}$ for every $x\in M$. Its $M\otimes M$ component forces $h(e)=c e$ since $M\ne0$. Comparing the remaining components forces $h(x)=cgx$. The next link works identically. The private graphs now give exactly the bilinear intertwining conditions. Thus modulo one scalar per principal space, the comparisons are precisely the diagram comparisons over $k$.

In characteristic two impose in addition on $(0,1)$ the same link with the second coordinate **squared** in its fixed basis. More precisely the extra bilinear map over $\mathbb F_2$ is $(x,y)\mapsto x\otimes y^{[2]}$ modulo the indicated link in the corresponding product of the based spaces. For $k$-linear vertex maps this requires the normalized $g$ to equal $g^{[2]}$. This recovers exactly the $\mathbb F_2$ diagram. Multiplication by $\omega$ in the special marked line is a fixed auxiliary choice, not part of the descending data.

## 3. An observation on split groups

In both constructions below $G=P\rtimes T$ where $T$ is abelian of order prime to $p$, $P$ is a $p$-group, and $V_{\rm ab}=P/[P,P]$ is elementary abelian. The action on it is faithful and has no trivial constituents. Hence $[G,G]=P$, since $[G,G]$ contains $[P,P]$ and the differences from the action span $V_{\rm ab}$. In the constructions every successive lower central layer of $P$ also has no fixed vectors. This gives $C_P(T)=1$ by descending through the layers. If an element is central its $T$-component acts trivially on $V_{\rm ab}$ and is therefore trivial. So $G$ is centerless.

An arbitrary isomorphism carries $P$ to $P'$ and can be adjusted by conjugation by $P'$ to carry $T$ to $T'$, by complement conjugacy for normal Hall subgroups. This adjustment is unique since $N_{P'}(T')=C_{P'}(T')=1$. The remaining inner ambiguity is conjugation by $T'$. We will show that the adjusted maps induce the identity on the displayed coordinates of $T$, and their residual $T'$-ambiguity is exactly the scalar freedom of the construction. To extract a comparison one only needs the action on $P/[P,P]$, on which the first inner adjustment is already trivial.

## 4. The two small characteristics

Suppose $p=2$ or $3$. Take $T=(k^\times)^r$, one coordinate for each principal space. These have independent scalar actions. Add zero subspaces to the list of constraints if needed to have at least five line vertices $s_1,\ldots,s_m$. Adjoin extra pairs with zero kernel along the path of these vertices, from $V_1$ to $s_1$ and from $V_2$ to $s_2$. Each pair is used once, except the one with the additional twisted link.

For each used pair $i,j$ introduce a central output equal to the quotient by its kernel, with bilinear map $b_{ij}$ the quotient of the pure product. Include the twisted output separately. Write $Z$ for their direct sum, $W$ for the sum of principal spaces and $b(x,y)$ for the tuple of $b_{ij}(x_i,y_j)$ in the specified orientations. Define $P$ on $W\oplus Z$ by
$$
               (x,z)(y,w)=(x+y,z+w+b(x,y)).
$$
Bilinearity over the prime field proves associativity, including when $p=2$. The commutators of separate vertex elements span each ordinary quotient. For the pair with two outputs, the joint span is both quotients. Indeed it is $T$-invariant with surjective projections to the two nonisomorphic isotypic summands of weights $t_0t_1$ and $t_0t_1^2$ over $\mathbb F_2$. Multiplication by the independent scalars acts on each output with the indicated product weight, so $T$ acts by automorphisms. Thus $[P,P]=Z$ and $V_{\rm ab}=W$. Every output weight involves exactly two distinct torus coordinates and every input weight exactly one. This proves the hypotheses of Section 3 and $\operatorname{Hom}_T(W,Z)=0$ over the prime field.

An isomorphism preserving the complements induces a permutation of the principal spaces. In fact the irreducible constituents of $W$ correspond over the prime field to the singleton coordinate characters, up to simultaneous Frobenius on each character. Distinct coordinates do not become equivalent. The induced automorphism of $T$ must permute its coordinates with possible inversions at $p=2$. This also follows by extending scalars and comparing the coordinate characters and their squares. Each vertex comparison is linear over $k$ or, at two, semilinear by the corresponding Frobenius. The commutator detects the graph of pairs by nonvanishing, since all specified quotients are nonzero.

Multiplicity of the simple constituent separates the three copies of $V$ from the lines. Among those three, $V_0$ is distinguished by adjacency to every line. The path on the lines cannot reverse since the two attachments from $V_1,V_2$ occur at its first two positions. Thus all vertices are fixed. At two, on every ordinary-only edge the two inversion choices must coincide because the output weight is present only up to common Frobenius. Removing the doubled edge leaves a connected graph. A common nontrivial Frobenius would preserve $ke,ku,k(e+u)$ but send $k(e+\omega u)$ to $k(e+\omega^2u)$, impossible. Here preservation of the subspaces follows from the ordinary edge kernels with their line vertices. Thus the torus map is the identity.

It follows that each induced vertex map is $k$-linear and respects the prescribed kernels. Conversely these conditions give the natural lifted group map on $W\oplus Z$ by the induced quotient maps and on $T$ by the identity. This works also on the full multiplication, not merely on alternating commutators. A second lift with the same induced maps differs on $P$ from this one by an additive shear $W\to Z$, since the commutators force the map on $Z$. Such a shear would be $T$-equivariant, hence zero. The independent vertex scalars are precisely $T$. Section 2 now gives (1), with the lift normalized by fixing $e$ in the three copies and acting identically on the line vertices.

## 5. A sign construction for all $p\ge5$

To keep the generator list uniform we use a class-three Lie ring and an elementary abelian two-group. Apply the [Lazard correspondence](https://www.sciencedirect.com/science/article/pii/S0021869311007009) in class three. All coefficients in the group law have denominators dividing $12$. The underlying Lie algebra is over $\mathbb F_p$, and all group isomorphisms between the resulting $p$-groups are Lie isomorphisms on these coordinates. In particular they preserve the lower central series. Everything below is in Lie coordinates.

### Local brackets

For each principal space create a separate block. Insert a new block with a one-dimensional principal space between each two successive blocks in the ordered list. Order the original list with $V_0$ first and a line last. The inserted blocks carry no original pair constraints.

Each block has its own six independent binary characters. In its character space $\mathbb F_2^4\oplus\mathbb F_2^2$, take $\epsilon_1,\ldots,\epsilon_4$ the standard basis of the first summand and $\epsilon_5$ their sum. Use the twenty input weights
$$
                         (\epsilon_i,v),\qquad
                    1\le i\le5,\quad v\in\mathbb F_2^2.
$$
Different blocks have independent character spaces. Take $T$ to be the elementary abelian two-group dual to the direct sum of all character spaces. A weight acts by the corresponding sign. At $(\epsilon_1,0)$ put the principal space, with distinguished vector $u_{10}=e$ in a copy of $V$, or the basis vector of a line. All other weight spaces are lines with basis $u_{iv}$. The remaining part $M$ in a copy of $V$ has zero bracket with everything **inside this block**.

For every nonzero $d\in\mathbb F_2^2$ introduce a central vector $z_d$ of weight $(0,d)$. In a fixed order on $\mathbb F_2^2$ set
$$
                      [u_{iv},u_{iw}]=z_{v+w}\quad(v<w).
$$
For brevity set $a_i=u_{i0}$. Introduce three further independent vectors $b_{34},b_{45},z$, with weights given by adding the weights on the left in the following brackets.
$$
 \begin{aligned}
 [a_3,a_4]&=b_{34}, & [a_4,a_5]&=b_{45},\\
 [b_{34},a_5]&=z,   & [b_{45},a_3]&=-z, &
 [a_1,a_2]&=z.
 \end{aligned}                                                   \tag{2}
$$
The two expressions for the weight of $z$ agree since $\sum_i\epsilon_i=0$. All unspecified internal brackets are zero apart from skew symmetry. The only potentially nonzero Jacobi identity on distinct input basis vectors is for $a_3,a_4,a_5$, where the two terms cancel. Every triple involving a derived vector also satisfies Jacobi, as brackets with a derived vector are central and the derived subalgebra is abelian.

### External brackets and intrinsic labels

For the original pairs of Section 2 introduce independent central quotient spaces and bracket the principal spaces by the indicated pure products modulo the kernels. The output weight is the sum of the two input weights. Original pairs are never between consecutive blocks.

To encode the block ordering, label the twenty input spaces of each block by $0,\ldots,19$ in a fixed order, with the principal space numbered zero. Between consecutive blocks join positions $i,j$ when $i+j\ge20$. These are all line positions. For each such pair bracket their basis vectors to a separate new central basis vector, again of weight the sum. There are no other brackets. External brackets are central and kill all derived inputs, so Jacobi is preserved.

The input spaces give the abelianization of the Lie algebra, since all added vectors are generated by brackets. The third term of the lower central series is the span of the local $z$'s. Every derived weight is nonzero and distinct from every input weight. For local brackets this follows because $\epsilon_i+\epsilon_j$ for $i\ne j$ is neither zero nor a single $\epsilon_k$, and $z_d$ has nonzero second coordinate and zero first coordinate. For external brackets the two input weights belong to distinct blocks. The input weights span the full character group. Consequently the split group obtained from this Lie algebra satisfies Section 3.

An isomorphism preserving the complements induces a linear bijection of binary character spaces carrying the input weight set to itself. The blocks are intrinsic to this set. Join two weights if they occur together in a relation of four distinct input weights summing to zero. No such relation crosses blocks, since independent blocks would need smaller zero sums and there are none of size one, two or three. Inside a fixed $i$ the four weights sum to zero. For two different $i,j$ use two pairs with the same nonzero difference in the second coordinate. Thus the connected components are precisely the blocks.

Use the bracket into the second lower central term modulo the third to detect incidence between the input spaces of two distinct blocks. This bracket is intrinsic on the abelianization. Consecutive blocks have $1+\cdots+19$ incidences and other pairs have at most one. This recovers the path. It cannot reverse because its initial block has a space of dimension greater than one and its final block has none. Within each block the degrees towards any adjacent block are exactly $0,1,\ldots,19$ in the assigned order. Thus all input labels are fixed. Since they span the character space the induced map of $T$ is the identity. The absence of input weights among the derived weights now forces the Lie comparison to carry each actual input space onto the corresponding one, with no higher terms.

### Recovering the inner signs

On each principal space the map preserves its distinguished line and acts by a scalar there. For the copies of $V$ this follows from the pair constraints of Section 2. Write $c_{iv}$ for the nonzero scalars on the indicated local basis lines, including $a_1$. Put $c_i=c_{i0}$. The brackets to each $z_d$ require
$$
                   c_{iv}c_{iw}=h_{v+w}\quad(v\ne w)
$$
for a common $h_d$ independent of $i$. In particular $\chi_i(v)=c_{iv}/c_i$ satisfies $\chi_i(v)\chi_i(w)=\chi_i(v+w)$ for distinct $v,w$. Taking two distinct nonzero vectors and then replacing one by their sum gives $\chi_i(v)^2=1$. These are characters. The equalities $h_d=c_i^2\chi_i(d)$ for all nonzero $d$ imply a common character $\chi$ and common square $c_i^2$, since a character constant on the three nonzero vectors must be trivial.

Equation (2) compares brackets of different lengths and gives
$$
                              c_1c_2=c_3c_4c_5.
$$
Substitution of $c_i=\pm c_1$ forces $c_1=\pm1$ and $\prod_i c_i=1$. Conversely this condition on five signs is their only relation as evaluations on the $\epsilon_i$. Thus the entire scalar array $c_{iv}=c_i\chi(v)$ is the action of exactly one element of the local binary torus. The external brackets have independent outputs, so each such torus action is allowed.

Remove these signs on all blocks. The remaining maps are identity on all auxiliary lines and fix the distinguished vectors on the principal spaces. By Section 2 they give exactly a tensor comparison. Conversely every such comparison lifts by taking those normalized actions, the identity on internal outputs and the induced actions on the external quotient spaces. These rules respect every bracket. Input spaces generate the algebra, so this lift is unique after normalization. This proves (1) also in unbounded characteristic.

## 6. Size, counts, determinants and canonical outputs

**Size and maps.** Every copy, line, link and pair is specified by polynomial-size data. Quotient coordinates can use fixed echelon complements. The sum of the dimensions of the external outputs is at most twice the square of the total input dimension. Local sign data cost a constant per block. Use basis vectors in the group coordinates of $P$, including derived positions, and the displayed elementary generators of $T$ as generators. For the two small characteristics take prime-field bases. Products and inverses use field arithmetic and either the bilinear law or truncated class-three multiplication. The list generates by the central layers. These are polynomial-time unique-encoding group inputs even when $p$ is binary. One can also give polynomial-length presentations by the power and conjugation relations of an ordered prime series, using input coordinates before derived coordinates within $P$ and refining each central layer into prime-field positions.

Given an abstract isomorphism by generator images, read its matrix on $P/[P,P]$ on the displayed input basis. The normalization at $e$ on $V_0$ gives the comparison in the original field coordinates. No complement search is needed. The normalized lift in either construction is functorial since the induced maps on all tensor products and their quotients compose. Two isomorphisms inducing the same normalized comparison differ by an inner automorphism, and every inner automorphism induces the identity. Centerlessness gives exactly $|G_Y|$ isomorphisms per comparison. In particular generators of the abstract automorphism group give generators of the tensor stabilizer by projection. Conversely stabilizer generators lift to generators of the automorphism group on adjoining conjugations by the displayed group generators.

**A finite group consequence.** Every finite group $D$ of order $n$ occurs as the outer group of a centerless solvable group of derived length at most three, with derived subgroup of class two and exponent three and with order at most $2^{O(n^2\log^2(2n))}$. Indeed take the algebra $\mathbb F_3^D$ with pointwise multiplication and the named right translations by a generating list of size at most $\log_2 n$. The primitive idempotents are the individual coordinate indicators. Algebra automorphisms permute them, and commuting with the named translations gives precisely the left regular copy of $D$. Apply Sections 2 and 4 directly to this diagram. There are $O(n\log(2n))$ input dimensions including the private copies and line vertices. In odd characteristic the bilinear multiplication law in Section 4 gives exponent three at $p=3$ by the binomial formula. The normalized lift splits the outer action. This example uses the whole table domain. For a stabilizer given instead by a tensor the construction depends on its description length, without enumerating the stabilizer.

**Determinant transport.** Let $\theta$ be any product of binary powers of the original determinants, or a list of such products, and write $\rho$ for the comparison projection in (1). For a target $\delta$ one has
$$
 \#\{\varphi:G_X\to G_Y\text{ isomorphism}:\theta(\rho\varphi)=\delta\}
 =|G_Y|\,\#\{g\in\mathcal I(X,Y):\theta(g)=\delta\}.
$$
The left test uses only the first derived quotient $[G_X,G_X]/[[G_X,G_X],[G_X,G_X]]$ and its target in the given coordinates. In particular the homogeneous equations cut out a subgroup containing every inner automorphism, with quotient precisely the constrained stabilizer. If a group comparison and generators of $\operatorname{Aut}(G_X)$ are given, one obtains the full attainable determinant coset by projecting the comparison and these generators. For $\mathbb F_3$ all attainable sign equations are then solved by binary linear algebra, and a solution produces an actual comparison by composition. This conclusion permits arbitrary stabilizers, including those not generated by inner maps.

**Canonization in both directions.** On the constructed family consider a procedure returning a generating tuple of each group such that for isomorphic inputs there is an abstract isomorphism carrying one output tuple to the other in order. This is the output obtained, for instance, by pulling a fixed ordered generating list of a canonical presentation back along a witnessing map. Require polynomial-size output and elements in the original coordinates. Such a procedure gives a canonical ordinary tensor representative and a witnessing basis change.

To prove this, take the ordered list of all pairwise commutators of the returned tuple and project to $V_0$ in the abelianization of $P$. This list spans $V_0$ over $k$. Indeed the derived subgroup is normally generated by the pairwise commutators, and conjugation on $V_0$ is by scalars. For matched tuples the two lists are therefore related by $c(1\oplus g)$ with a nonzero $c\in k$ and the normalized diagram map $g$. Divide every entry by the first nonzero $e$-coordinate in the list. This removes $c$. Project to each original space in $M$. In characteristic two separate every entry into its two coefficient vectors over $\mathbb F_2$ in the basis $1,\omega$. These lists are transported by the original prime-field maps and span over the prime field, since a proper prime-field span would give a proper span after extension to $k$. In odd characteristic no separation is needed. Regroup the coordinates into the original $\mathbb F_q$-spaces. In each list take the first successive independent vectors over $\mathbb F_q$ to form a basis. The normalized comparison transports these bases exactly. Express the original arrays in these bases, including the induced changes on dual slots. The result is equal for all isomorphic inputs and the basis change witnesses it.

Conversely a canonical ordinary tensor with a witnessing basis change yields such a tuple. Construct the group of the canonical tensor, take the prescribed group generators and pull them back by the normalized lift. This proves the equivalence for generator-tuple canonization on the encoded family. A complete invariant alone need not provide these tuples.

**Special-linear canonization over the ternary field.** Suppose in addition that generators of the abstract automorphism group are returned. Let $x_0=gX$ be the canonical ordinary tensor just obtained. Encode the determinant signs on the positive-dimensional vertices as a binary vector $d(g)$, and let $D$ be the sign image of the full source stabilizer from the projected generators. The coset $d(g)+D$ does not depend on the witness to $x_0$. It is identical for special-linearly equivalent inputs. Choose its fixed echelon representative $v$ and find $h$ in the source stabilizer with $d(gh)=v$ by linear algebra and multiplication of generators. For the diagonal tuple $a_v$ with sign $v$ using the first coordinate of each selected vertex, output
$$
                         a_v^{-1}x_0 .
$$
The witness $a_v^{-1}gh$ has determinant one at each vertex, and the displayed output is determined by the special-linear orbit. The same argument for simultaneous homogeneous sign equations enlarges $D$ by the allowed sign kernel and chooses $h$ so that $d(gh)-v$ belongs to that kernel.

These transfers pertain to the explicit structured family and specified search outputs. They do not require a method for reconstructing the auxiliary decomposition from an arbitrary presentation of an isomorphic group. They do not turn an ordinary group decision bit into automorphism generators.
