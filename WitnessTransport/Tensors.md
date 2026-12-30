# Polynomial automorphisms and three-slice tensor sections

We give two geometric realizations of [witness matching](Matching.md). The first lifts the coherent action of exponentially many tags to affine space over the integers. The second realizes a matched pair by a **fixed permutation of matrix coordinates** on one affine family. Its solutions all have the same normal form under simultaneous left and right operations. The difficult part can be locating a parameter giving that form.

## 1. From codes to split schemes

Fix the instance. A Boolean predicate on $d$ bits defines a closed subscheme of $\mathbb A^d_{\mathbb Z}$ cut out by $z_i^2-z_i$ and the equation that its Boolean circuit has value one. Interpret AND as multiplication and NOT as subtraction from one. By the Chinese remainder theorem the Boolean coordinate ring is the product of one copy of $\mathbb Z$ for every word. Imposing the output equation retains precisely the accepting factors. Introducing variables for gate values and their defining equations gives an isomorphic scheme by successive substitution.

In particular a polynomial-time map on valid codes induces a morphism of these schemes in families, given by polynomial-size, polynomial-time uniform arithmetic circuits over the integers. Indeed one may unroll a fixed polynomial-time machine into a Boolean circuit, using its successive configurations, and perform the indicated gate replacements. The defining identities need only be checked on the accepting words since the source ring is a product. Inverse maps give inverse morphisms. Conversely, for these split Boolean presentations, a uniform pair of inverse polynomial maps described by polynomial-size division-free integer circuits gives polynomial-time bijections of accepting words. Evaluate modulo two, where the two representatives of a bit remain distinct and large intermediate integers cost nothing beyond their residues. Uniform here means that the circuits, including their written constants, can be constructed in polynomial time from the instance. This does not turn abstract equality of the numbers of points into a uniform algorithm.

## 2. A global action over the integers

Use the [tagged family](Actions.md), with $a$ an $m$-bit tag, $u$ a $d$-bit witness field, and $p_a,q_a$ mutually inverse between fiber $a$ and fiber zero. Take common padding and total Boolean extensions on invalid inputs. Let $P(a,u)$ and $Q(a,v)$ be their arithmetic circuit lifts. With an extra $d$-block $v$ define an automorphism $D$ of affine space by the successive shears
$$
 v\leftarrow v+P(a,u),\qquad u\leftarrow u-Q(a,v).
$$
They are invertible over $\mathbb Z$ by undoing them in reverse. On the closed subscheme of accepting pairs with $v=0$ the effect is
$$
 (a,u,0)\longmapsto(a,0,p_a(u)).
$$
Its image is exactly the Boolean tag cube times zero times the accepting scheme at tag zero.

For $h\in(\mathbb Z/2)^m$ let $J_h$ replace $a_i$ by $1-a_i$ whenever $h_i=1$. Then
$$
 D^{-1}J_hD
$$
defines a genuine action on the **whole ambient affine space**, satisfying the group law as polynomial identities over $\mathbb Z$. On the indicated accepting subscheme it sends $(a,u,0)$ to $(a\oplus h,q_{a\oplus h}(p_a(u)),0)$. The same identities hold after arbitrary base change. The action on the ambient space need not be free.

One can further realize the action by a polynomial-length word in affine maps and shears of degree at most two, using extra registers. For a circuit shear, add each gate's defining polynomial to a fresh register in evaluation order. Add the output registers to the destination and undo all gate additions in reverse. The gate updates are automorphisms for arbitrary register contents. On initially zero extra registers they implement the given shear and return the registers to zero. Use the resulting single enlarged automorphism in place of $D$ in the conjugation. This bounds word length and generator degrees, without claiming a degree bound on their composite.

## 3. A quadratic system in three slices

We include the construction to specify the rank, scheme and symmetry assertions. It uses the three-slice path construction of [*Three matrix slices realizing systems of path polynomials*](../CanonizationExtensions/ThreeSlices.md). For comparison with circuit sections in the original variables see David Ganz, [*Five slices, sharp defining degree, and universal affine schemes in tensor border rank*](https://hexagonmath.org/pdf/2612.05634v1).

Take any finite list $f=(f_1,\dots,f_b)$ of quadratic or lower degree integer polynomials, with $b\ge1$. Make a directed graph with a source $o$, one terminal $t_j$ per polynomial and a fresh intermediate vertex for each quadratic term. For a term $c x_i x_l$ in $f_j$ use the two-edge path with labels $c x_i,x_l$ to $t_j$. Use the direct edge for the affine part. Include private disjoint edges with labels $x_i$ for all variables and an isolated vertex. Let $N$ be the weighted adjacency matrix, with origins indexing rows. Order vertices by layers so $N$ is strictly upper triangular and $N^3=0$. For $r$ vertices set
$$
 A=I-N,\qquad B=e_o e_o^{\mathsf t},\qquad
 C=\sum_j e_{t_j}e_{t_j}^{\mathsf t},\qquad L=I+N+N^2.
$$
The affine parameter map into the three $r$ by $r$ slices is an embedding by the private edges. The matrix $A$ has determinant one and inverse $L$. The source column and terminal rows of $L$ are unchanged from the identity. Thus
$$
 BLC-CLB=\sum_j f_j e_o e_{t_j}^{\mathsf t}.
$$

Over every field the tensor rank and the geometric border rank both equal
$$
 r+\mathbf 1_{f\ne0}.
$$
For the lower bound, $A$ has full rank. A sum of $r$ simple tensors with first slice invertible has simultaneous diagonal form by left and right operations, since both sets of $r$ vector factors in the matrix slots must be bases. Hence $B\operatorname{adj}(A)C-C\operatorname{adj}(A)B$ vanishes. This polynomial identity extends to the border rank locus by density over an algebraic closure, since the rank-at-most-$r$ parametrization has irreducible parameter space and invertibility is a nonempty open condition there.

For the upper bound multiply on the left by $L$. Change basis by replacing each terminal vector by $Le_{t_j}$ and keeping the other vectors. This change and its inverse have polynomial entries over $\mathbb Z$. In the new basis the three slices are
$$
 I,\qquad B+\sum_j f_j e_o e_{t_j}^{\mathsf t},\qquad C.
$$
Indeed $LC$ projects onto the new terminal vectors along the other basis vectors, and $LB=B$. The diagonal part costs $r$ simple tensors, and the extra row costs at most one more. Nonzero rows $f$ are transitive under changes of the terminal basis, giving at most two orbits. On the zero scheme the operations give the same constant diagonal triple.

Over any field, the pullback ideal of the reduced geometric border-rank-at-most-$r$ locus is exactly $(f_1,\ldots,f_b)$. The commutator gives one inclusion. For the other, apply the inverse polynomial operations to the constant diagonal triple over the entire parameter space. The resulting tensor lies everywhere in the rank locus and agrees modulo $(f)$ with the original one. Every geometric equation therefore pulls back to zero modulo $(f)$. This argument works even when the original ideal has nilpotents.

## 4. A matrix permutation that exchanges two presentations

Take the tagged involution from the matching theorem, extended by the identity on invalid records. Denote its Boolean circuit by $H$. Include a tag bit in each of two equal-size registers $z,z'$. Impose that both are valid, that their tags are complementary, and that
$$
 z'=H(z),\qquad z=H(z').
$$
Use identical copies of the gate equations for the two directions, with separate gate variables. Include Boolean equations for the variables. For the tags one can use their sum minus one. The variable permutation exchanging registers and the corresponding gate variables acts on the list of equations by permutation. All equations have degree at most two. Acceptance predicates and $H$ are evaluated by deterministic circuits, so their gate variables are unique. There is exactly one point per valid first record. In the two sectors the points are in bijection with the two original witness sets.

Build the slices of Section 3 using paired paths for paired terms. For a fixed equation involving both tags, the direct affine label is invariant. All other equation copies can be ordered in pairs. The swap on private edges, terminal vertices and intermediate vertices, fixing the source and spare vertex, defines a single permutation matrix $U$ with $U^2=I$. Writing $\tau$ for the variable swap and $\Phi$ for the affine family, we have on **every** parameter
$$
 \Phi(\tau z_{\rm all})_j=U\Phi(z_{\rm all})_jU^{\mathsf t}
 \qquad (j=1,2,3).
$$
The change of basis does not depend on knowing a solution. Given any solution tensor, its parameters are readable at the private entries and its mate is obtained by the permutation. Over every field the scheme at the rank threshold consists of exactly two reduced points per matched pair, all in a single left-right orbit. Counting the points with the first tag fixed counts the witnesses without a factor of two.

## 5. How far from minimum are the other points?

Take a grouped tensor power of order $k\ge1$, grouping corresponding matrix and slice factors. Write $d=r^k$. On the zero scheme the tensor is equivalent to a constant diagonal tensor of rank $d$. Over every field the reduced geometric border-rank-at-most-$d$ locus still pulls back to precisely the original ideal $(f)$.

To see this use the three power slices
$$
 A^{\otimes k},\qquad B\otimes A^{\otimes(k-1)},\qquad
 C\otimes A^{\otimes(k-1)} .
$$
The commutation equations give $(BLC-CLB)\otimes A^{\otimes(k-1)}$, so one can read each $f_j$ by using diagonal entries in the other factors. Conversely take tensor powers of the polynomial family congruent to the original modulo $(f)$ from Section 3. This proves the ideal assertion, including over finite fields when using the geometric ideal.

We quantify the gap away from the solution scheme. For a tensor with a $d$ by $d$ invertible slice, normalize this slice to $I$. For any two matrices $X,Y$ in the span of the normalized slices, border rank $b$ satisfies
$$
 2(b-d)\ \ge\ \operatorname{rank}[X,Y].
$$
Here is the commutator argument. In a decomposition with $b$ terms, first suppose all coefficients of the chosen slice are nonzero and absorb them into the matrix factors. Then $I=UV$, $X=UDV$, $Y=UEV$ with $U$ of size $d$ by $b$ and $D,E$ diagonal. In the commutator substitute $VU=I_b-(I_b-VU)$. The terms without the parenthesized projection cancel, and that projection has rank $b-d$. The minor inequalities extend by density on the invertible chart to border rank at most $b$. This is the commutator method of V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra and its Applications 52–53 (1983), 645–685.

In the normal form of Section 3 let $P,Q$ be the second and third matrices, and suppose $f\ne0$. Then $D=[P,Q]$ has rank one and square zero. Taking $P,Q$ on one slot and identities elsewhere gives in every characteristic
$$
 \underline{\operatorname R}(\Phi^{\otimes k})
 \ge r^k+\left\lceil r^{k-1}/2\right\rceil .
$$

In characteristic zero one can use all slots. Put
$$
 c_j=[z^j]\,(r-2+z+z^{-1})^k.
$$
Then
$$
 \boxed{\displaystyle
 \underline{\operatorname R}(\Phi^{\otimes k})\ \ge\
 r^k+\left\lceil\frac{r^k-c_0-c_1}{2}\right\rceil .}
$$
Indeed choose $X=\sum_i P_i$ and $Y=\sum_i Q_i$, where the subscript indicates one slot and the other slots are identities. These matrices belong to the slice span and $[X,Y]=\sum_i D_i$. On a single slot $D$ is conjugate to the raising operator on one standard two-dimensional $\mathfrak{sl}_2$ module and $r-2$ trivial summands. On the power, the sum is the raising operator of the tensor-product representation. Its kernel has dimension one per simple summand. A simple summand has weights $j,j-2,\ldots,-j$ for some $j\ge0$, so it contains exactly one of weights zero and one, with multiplicity one. The character gives the claimed kernel dimension $c_0+c_1$.

For fixed $r$ this yields a lower bound of $(3/2-O_r(k^{-1/2}))r^k$ outside the zero locus. For example, $(c_0+c_1)/r^k$ is the probability of sum zero or one for $k$ independent steps with probabilities $1/r$ each of moving by $+1,-1$, and otherwise staying still. The number of nonzero steps has mean $2k/r$ and variance at most $2k/r$. By Chebyshev the probability of fewer than $k/r$ such steps is at most $2r/k$. Conditional on at least $k/r$ steps the central binomial probability is $O(\sqrt{r/k})$ by Stirling's formula. This proves the estimate.

The permutation of Section 4 acts by its tensor powers at every level. One can therefore amplify the relative border-rank gap while retaining the same reduced parameter points, their exchange and the full defining ideal. The statement concerns grouped powers described by the base tensor and $k$. Writing their entries out explicitly can take exponential space.

## 6. An explicit gap without taking powers

There is also a large **additive** gap at polynomial cost in the usual explicit representation, with the number of slices still three. For every fixed $0<\epsilon<1$, consider the following promise on an explicitly given affine family of triples of $D$ by $D$ matrices over the rationals.

* Some parameter gives a tensor of rank $D$.
* At every complex parameter the geometric border rank is at least $D+D^{1-\epsilon}$.

Distinguishing these alternatives is $\mathsf{NP}$-hard even when the first slice is upper unitriangular everywhere, the other two are constant diagonal projections, the family has at most two simultaneous left-right orbits over $\mathbb C$, and the minimum-threshold scheme is finite, reduced and split. Moreover counting the threshold points is $\#\mathsf P$-complete in the circuit-generated description with the circuit supplied. The hardness construction works over any field with the same integer formulas reduced to that field.

Indeed start with a Boolean circuit and the gate, bit and output equations of Section 1. Apply Section 3 to these equations directly, with no duplicate tag. Replace the slices by
$$
 A\otimes I_t,\qquad B\otimes I_t,\qquad C\otimes I_t
$$
and put $D=rt$. The normalized commutator is the original commutator tensored with $I_t$. At a nonsolution its rank is $t$, so the border rank is at least $D+t/2$. At a solution the diagonal form has rank $D$. The same ideal proof as in Section 3 applies, since the entries of the commutator still include all the outputs. The two orbit normalizations lift by tensoring their matrices with $I_t$.

Choose a fixed integer $a\ge1/\epsilon$ and $t=(2r)^a$. Then $t^\epsilon\ge 2r\ge2r^{1-\epsilon}$, which gives the stated gap. The explicit matrices have polynomial size for fixed $\epsilon$. The threshold parameters are exactly the satisfying assignments with their forced gate values. This proves both claims by the verifier-to-circuit construction. If one starts instead with the doubled system of Section 4, tensoring the exchange matrix with $I_t$ retains the involution as well.
