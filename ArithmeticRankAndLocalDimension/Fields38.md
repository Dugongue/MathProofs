# Arbitrary quadratic spectra of a single locally representable sparse matroid

Let $D\ge2$. There exists a smooth projective geometrically integral curve $C/\mathbb Q$ with a rational point and genus at least two with the following properties. For a number field $L$, put $K_L=L(C)$. All matroids constructed below are simple of rank three, with at most three elements on a line and at most six three-point lines through an element.

**Theorem 1.** The spectra
$$
  \{L:[L: \mathbb Q]\le D,\ M\text{ is representable over }K_L\}
$$
are exactly the computably enumerable classes of number fields in this range closed upward under embeddings within the range. Every such class occurs even with both of the following requirements.

* $M$ is representable over every completion of $K_L$ at a nontrivial real-valued absolute value, and over $L_v(C)$ for every place $v$ of $L$, for **every** number field $L$ of arbitrary degree.
* $M$ is unrepresentable over every number field of degree at most $D$.

Here the description of all spectra uses the two requirements only on the construction side. For the fixed curve the construction is computable in an enumeration index, with fixed finite data allowed as constants.

**Corollary.** For $D=2$, over the quadratic constants alone, inclusion and equality of spectra are $\Pi^0_2$-complete even with the promises above. The left matroid may be fixed. One fixed matroid has a c.e.-complete representation problem with only the quadratic field as input.

This concerns inclusion on a restricted countable family of fields. Over **all** fields inclusion is c.e. by first-order completeness. The main inputs here are Yangcheng Li's preprints [Sections over Constant Field Extensions and Local Solubility](https://hexagonmath.org/2612.12118v1) (Sections) and [Comparing Rank-Three Matroid Representability over All Fields](https://hexagonmath.org/2612.12145v1) (Matroids). We use their stated constructions. The essential issue is that a matroid cannot take a distinguished transcendental parameter as input.

## 1. Forcing an automorphism

Take the fixed family in Sections, Theorem 1.2, with tuple length one. We can require that $C$ have geometric gonality greater than $2D$. Indeed, in [Sections, Lemma 3.1](https://hexagonmath.org/pdf/2612.12118v1#page=6), the final pencil on a fixed smooth surface $S$ is chosen in an arbitrarily high very ample power $H^m$ through fixed marks. Choose $m$ so large that $K_S\otimes H^m$ separates all subschemes of length at most $2D$ over the algebraic closure. This follows from relative Serre vanishing on the products of $S$ with the finitely many projective Hilbert schemes of points, applied to their universal ideals. Every smooth member then has canonical bundle separating such subschemes by adjunction, since the restricted surface sections already suffice. For any effective divisor $Z$ of degree at most $2D$ Riemann–Roch gives $h^0(\mathcal O_C(Z))=1$. This proves the gonality assertion without any further restriction on the specialization in that lemma.

There are only finitely many closed points of $C$ of degree at most $D$. Here is the argument of Frey using Faltings' Mordell–Lang theorem. If infinitely many have degree $j\le D$, their distinct classes in $\operatorname{Pic}^j$ are rational, and lie in the image of the symmetric power. This image must contain a translate $a+B$ of a positive-dimensional abelian subvariety, by Mordell–Lang and finite generation of the rational Jacobian, using the rational mark to identify the Picard torsor. Adding effective representatives of $a+b$ and $a-b$ gives infinitely many effective divisors of degree $2j$ in one class. A fixed divisor has only finitely many subdivisors, so this contradicts the preceding calculation.

Delete those finitely many closed points to obtain $U\subset C$. For the projective morphism $\pi_s:X_s\to C$ attached to a list set $Y_s=\pi_s^{-1}(U)$. For $[L: \mathbb Q]\le D$ we have
$$
 Y_s(K_L)\ne\varnothing
 \quad\Longleftrightarrow\quad
 \pi_{s,L}\text{ admits a section}.
$$
Indeed a point on the left extends by properness to a morphism $g:C_L\to X_{s,L}$. Its projection cannot be constant, since then it would give a point of $U(L)$ by evaluation at a rational mark. Riemann–Hurwitz forces the projection to be an automorphism. Precomposing with its inverse gives the section. The converse uses the generic point. Moreover $Y_s(L)$ is empty for these $L$. Over each local field in the first requirement the original generic fibre has a point by Sections, Theorem 1.2, with no degree restriction. That point maps to $Y_s$ since the generic point survives the deletion.

## 2. Passing to incidence and comparing spectra

Existence of a field point of $Y_s$ in characteristic zero is a finite disjunction of affine systems of polynomial equations and inequations over the integers. Clear denominators, use inverses for inequations and choose one system with mutually orthogonal idempotents summing to one, multiplying each equation by its selector. Apply [Matroids, Proposition 6.1](https://hexagonmath.org/pdf/2612.12145v1#page=9). This gives the required incidence bounds and equivalence over every infinite field of characteristic zero. By Sections the section criterion is precisely that some listed field embeds in $L$, which is membership for upward closed lists.

For fixed $D$ the curve, the deleted set, family equations and parameter open are finite data over $\mathbb Q$. No algorithm computing all the low-degree points of an input curve is asserted. Sections §3.1 uses a universal enumeration with an ignored padding integer. Choose a padded code in the parameter open by testing successive codes. Thus, with the fixed data hardwired, the reduction is effective.

Conversely one enumerates representations by enumerating matrices over the computably presented fields $K_L$ and testing their minors. Embeddings preserve representations. On quadratic fields every c.e. set occurs since embeddings between them are isomorphisms. Inclusion has the form “for every field and left witness there exists a right witness whenever the left witness is valid”, giving the upper bound also for equality. For hardness take the left spectrum to be all quadratic fields, and list on the right exactly the quadratic fields whose indices in a computable bijection with $\mathbb N$ belong to the domain of an input program. Either test decides totality. Taking a single c.e.-complete domain gives the last assertion.

## 3. The cost of a representation

For a representation by labelled points in $\mathbb P^2(K_L)$ take its height to be the sum over the labels of the degrees of the pullbacks of $\mathcal O(1)$ under the associated maps $C_L\to\mathbb P^2$. Write $H_M(L)$ for the minimum over **all** representations, allowing all choices of projective coordinates. For a very ample line bundle $A$ on $X_s$ let $h_s(L)$ be the least degree of $\sigma^*A$ among sections.

**Theorem 2.** In the construction of Theorem 1, for fixed $s$ and $[L: \mathbb Q]\le D$ with a representation,
$$
                   H_M(L)\asymp h_s(L)
$$
with constants independent of $L$. In particular there is one matroid satisfying both requirements for $D=2$ for which **no total computable function of $|d|$ bounds the least height** over the successful fields $\mathbb Q(\sqrt d)$, with $d$ signed squarefree.

For the comparison, use projective coordinates from $A$ and affine patches obtained by dehomogenizing and imposing the open conditions on $Y_s$. Coordinate ratios of a map of degree $h$ have pole degree at most $h$. Conversely a tuple of affine coordinates with pole degrees at most $t$ yields a map of degree at most the number of coordinates times $t$, by taking the sum of pole divisors. Pole degree is subadditive for sums and products and unchanged under inversion of a nonzero function.

The transfer in Matroids §§6.1–6.4 preserves these bounds up to fixed factors in both directions. For decoding, the common point of the rows is the intersection of two lines and the row coordinates are projective ratios with this point as infinity. Line intersections and coordinate changes use a bounded number of field operations, choosing nonzero minors among finitely many alternatives. The arithmetic wires are recovered by subtracting the common shift. Hence the selected affine coordinates cost at most a fixed multiple of the height of the representation. The resulting map $g$ has the same degree as the section obtained by the automorphism correction.

For lifting, start from a section, choose a chart containing its generic value, solve inverse equations by division and set unused chart variables to constants. Evaluate the fixed arithmetic wires. In the shifted construction choose the shift from $\mathbb Q$ outside finitely many excluded roots, and choose the auxiliary values from $\mathbb Q$ avoiding finitely many conflicts. The last linear projection in Matroids §6.4 can also use rational constants, since the required product of nonzero determinant polynomials over $K_L$ cannot vanish everywhere on a rational affine space over the infinite subfield $\mathbb Q$. All formulas then use boundedly many field operations with constants of pole degree zero. This bounds the height by a fixed multiple of the section degree.

Finally take the quadratic construction of [Sections, Corollary 6.2](https://hexagonmath.org/pdf/2612.12118v1#page=13), using the same high-power pencil choice. Its proof uses the lattice basis of Lemma 3.1, preserved above, and the degree argument adapted there from [Ganz, §12](https://hexagonmath.org/2612.03149v1). The resulting section minima have no such computable bound. A bound on representation heights multiplied by a fixed sufficiently large integer would contradict this.
