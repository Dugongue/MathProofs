# Hilbert functions under grouped products

Let $W\subseteq K^{m\times n}$ be a matrix space over a field. Write $Q(W)$ for the symmetric algebra on $W^*$ modulo the two-row, two-column minors of the generic matrix of $W$, and $h_W(d)=\dim_K Q(W)_d$. We retain the homogeneous ideal as generated, before saturation. A grouped product of matrix spaces is their tensor product embedded by Kronecker products, with all row indices grouped together and all column indices grouped together.

## 1. Multiplication in every degree

**Product theorem.** If all but at most one $W_i$ consist of symmetric matrices, then

$$
Q\left(\bigotimes_i W_i\right)\ \cong\
\bigoplus_{d\ge0}\bigotimes_i Q(W_i)_d,
\qquad h_{\otimes W_i}(d)=\prod_i h_{W_i}(d).
$$

The right side has componentwise multiplication. Send each grouped matrix coordinate to the tensor of its individual coordinates. The linear relations hold by tensor duality, and each grouped minor goes to zero by switching the two column labels in every slot. The map is onto since each degree is spanned by products of entries.

For the inverse, align lists of $d$ entries from each slot and form the product of the $d$ resulting grouped entries. In the grouped quotient one may permute whole row tuples independently of whole column tuples, by minors and commutativity. In a symmetric slot one may exchange the two labels of one entry in that slot alone, by partial symmetry. Conjugating this exchange by whole-tuple permutations interchanges any one row position with any one column position in that slot alone. These transpositions generate all permutations of its $2d$ positions. Cancel the effects on the symmetric slots of any whole-row or whole-column permutation to realize those permutations separately in the remaining slot.

Thus the alignment is immaterial and every individual minor relation holds, including after multiplication by the other entries. A linear relation among coordinates in one slot holds with the other coordinates fixed, by multilinearity on the tensor product space. These are all the defining relations. The inverse follows degree by degree, including constants. This proof extends the label-pairing argument in [D. Ganz, Complex Tensor Border Rank Is NP-Hard, §5.1](https://hexagonmath.org/pdf/2612.02001v1#page=20).

Two arbitrary slots can fail. For the unrestricted square matrix space of side $s$, independent multisets of two row and two column labels index a degree-two basis, by minors and evaluation on formal outer products. At $s=2$ the value is 9, while the product space has side 4 and value 100.

## 2. Exact counts without an additive term

Take an acyclic AND/NOT Boolean circuit, with constants and copies allowed. Let $N$ count all its wires, including input and output wires, using one label per value. On indices $0,1,\ldots,N$ take the symmetric space cut out by

* $M_{ii}=M_{0i}$ for each wire,
* $M_{ij}=M_{0k}$ for $k=i\land j$,
* $M_{0i}+M_{0k}=M_{00}$ for $k=\neg i$,
* the corresponding linear equalities for constants and copies, and $M_{0,\mathrm{out}}=M_{00}$.

Treat a repeated-input AND as a copy. Include three further sets of linear equations valid on every satisfying outer square. For NOT impose $M_{ik}=0$, for a copy impose $M_{ik}=M_{0i}$, and for each wire $i$ forced to $\epsilon$ (including the output) impose $M_{ij}=\epsilon M_{0j}$ for every $j$, including $j=0$.

**Claim.** In every characteristic, $h_W(d)$ equals the number of accepting inputs as soon as $2d\ge N$.

In degree $d$ regard the $2d$ labels of a product as a word, ignoring zero labels. The pairing argument allows arbitrary permutations, and a duplicate $i,i$ becomes $0,i$. Thus a multilinear polynomial on the wires of degree at most $2d$ denotes a class by completing words with zeros. Every local equation can be used with a multiplier whenever the two labels of that equation and the labels of the multiplier fit. In particular $x_i^2=x_i$ holds in this representation.

For a distinct-input AND gate write $xy=z$. On its three labels the quotient gives $xz=yz=xyz=z$ by multiplying $xy=z$ separately by $x,y,z$ and reducing repeats. Consequently the indicator of each invalid local assignment vanishes. Indeed $xy(1-z)=0$, and any assignment with $z=1$ missing an operand has zero indicator by the same four identities. For NOT and copy the extra pair equations make both invalid indicators zero using only two labels. For a forced wire the full row equation allows one-label substitution even in a full word.

Multiply the local identities by the complementary assignment indicators, on the remaining labels. All terms fit within $N$ labels, with zeros available for the original two-label equations as just specified. Every multilinear polynomial is a linear combination of the full assignment indicators by inserting $x_i+(1-x_i)$ on missing labels. Only satisfying indicators survive. Evaluating at the outer squares of $(1,x_1,\ldots,x_N)$ for satisfying assignments gives their independence. Each accepting input determines its other wires uniquely. This proves the claim for the space with all the stated equations.

It follows that every grouped power $a\ge1$ has value $(\#\mathrm{acc})^a$ already in this same degree. For the simpler space omitting the redundant equations, the identical proof works at $2d\ge N+2$, allowing the spare zero labels.

## 3. Exact surplus above a supplied optimal basis

Here work in characteristic zero. We give a second realization in which every instance has known optimal rank. Make an $m$-partite graph of circuit constraints, one part per gate or input, using all allowed local assignments as vertices. Include the output constraint, and join assignments in different parts when they agree on shared wires. Add singleton unconstrained parts if needed so $m\ge2$. Full transversals are in bijection with accepting inputs. Write $P$ for their count.

Add to the original parts one disjoint dummy transversal with no mixed edges. Let $L$ count the resulting vertices. Add one blank per part, connected to everything in the other original parts. In a new selector part put a vertex $A$ accepting every nonblank and no blank, and vertices $b_i$ accepting all blanks and only the nonblanks of part $i$. A full clique is either active at $A$, giving $1+P$ choices, or inactive, giving $m+L$ choices (all blanks or a single replacement). Write $k=m+1$, $e$ for the edge count, and

$$
u=|V|-k+1=L+m+1,\qquad r=1+e+u.
$$

For clarity, the symmetric space of [Ganz, Chapters 3–5](https://hexagonmath.org/pdf/2612.02001v1#page=17) uses index zero and the vertices. Impose $M_{ii}=M_{0i}$, zero on distinct nonedges, and equal sums in each part for the vector

$$
q_i=M_{0i}-\sum_{j\sim i}M_{ij}.
$$

The common-part-sum space has dimension $u$. The entry $M_{00}$, the $e$ edge entries and $q$ are independent parameters. Write $B(S)$ for the outer square of $(1,\mathbf1_S)$. The empty square and edge squares form a basis of the kernel of $q$. For a full clique $S$, $q(B(S))=(2-k)\mathbf1_S$. The inactive indicators and the active dummy indicator form a basis of the common-part-sum space. Indeed subtracting each all-blank choice gives every nonblank-minus-blank difference, the all-blank choices give selector differences, and the active dummy supplies the missing selector difference after subtracting the ordinary differences. One all-blank choice supplies the common sum. The number equals $u$.

These $r$ known outer squares give a binary slice basis. Use them as the third slices of a tensor. Its rank and border rank equal $r$ by the slice flattening and the given decomposition. [Ganz, Theorem 5.1](https://hexagonmath.org/pdf/2612.02001v1#page=19) gives $1+e$ plus the full clique count in degrees $d\ge1+\lceil m/2\rceil$. Thus for **every** grouped power $a$ in that same range,

$$
\mathrm{rank}=\mathrm{border\ rank}=r^a,\qquad h(d)=(r+P)^a.
$$

The surplus in one copy is exactly the path count. All normalized rank-one points outside the supplied basis in one copy correspond to the genuine accepting assignments by Ganz's Proposition 4.2. This counts points, not choices of bases.

## 4. Persistent strict inequalities

More generally suppose a symmetric slice space has dimension $r$ and $h_W(d)<r$ at some positive degree. In every grouped power $a$ this gives $h(d)<r^a$, excluding border rank $r^a$ over the complex numbers. Indeed at flattening rank $r^a$, an exact decomposition of this length gives a basis of rank-one slices, hence at least $r^a$ independent evaluations in every positive degree by powers of dual coordinates. The inequality $h(d)\ge r^a$ is closed on the full-flattening locus by the rank conditions on the degree-$d$ relation matrix. It therefore persists to the border. This applies in particular to the negative instances in Ganz's Chapter 5. It yields strict inequalities for every finite power without asserting a gap in the exponential rate.
