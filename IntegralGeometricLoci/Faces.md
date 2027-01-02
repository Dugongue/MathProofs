# Unique factorization of integral multiplication tensors and invisible face restrictions

For a finite set $E$ of size $d$ put
$$
 A_E=\mathbb Z[x_i:i\in E]/(x_i^2-7x_i:i\in E).
$$
For an invertible $A_E$-module $L$ take the action
$$
 T_L:A_E\times L\longrightarrow L,\qquad(a,v)\longmapsto av .
$$
Equivalence allows three independent integral basis changes with positions ordered. Products group corresponding positions over $\mathbb Z$. Faces set specified coordinates to $0$ or $7$. Restriction means base change of the line and its action to such a quotient.

**Theorem.**

1. At each $d$ these tensors are equivalent over $\mathbb Q$, every $\mathbb Z_p$, every finite commutative ring and Zariski locally on the integer base.
2. Their integral classes for all $d$ form a free commutative monoid under grouped product. Factorization is within this family. All positive powers reflect equivalence and any common factor from this family cancels.
3. For $d\ge2$ exactly seven marked line classes are trivial on all proper faces. They yield exactly four integral tensor classes. The three coming from nontrivial lines are indecomposable within this family. Local equivalence supplemented by every proper face restriction misses differences surviving all positive powers.
4. For $2\le k\le d$ one can label such tensors by simple $k$-uniform hypergraphs on $d$ vertices so equivalence means hypergraph isomorphism, products give disjoint union and faces give induced subhypergraphs.

Marking fixes the given identification of the scalar ring with $A_E$. The monoid identity has $E=\varnothing$.

## 1. Recovering the cube

A line is a direct summand of a finite free module, hence free over $\mathbb Z$, of rank $2^d$ by rationalization. Over a local or finite base the scalar algebra is semilocal, so every line is free. Choose generators simultaneously at its finitely many maximal ideals by the Chinese remainder theorem and apply Nakayama locally. A trivialization at a localization extends to a neighborhood by finite presentation.

Suppose integral linear bijections satisfy $h(av)=f(a)g(v)$ with target the action on $L'$ over $A_{E'}$. Then $h=f(1)g$ and $f(1)$ is a unit as it acts invertibly on a line at every local ring. Hence $g(av)=\phi(a)g(v)$ with $\phi(a)=f(1)^{-1}f(a)$. Faithfulness gives multiplicativity of $\phi$. Conversely a ring isomorphism and compatible semilinear isomorphism give an equivalence.

Rationally the algebra is the function ring of the vertices $\{0,7\}^E$ by evaluation. Integrally it has basis the squarefree monomials. All isomorphisms permute vertices. The image of each coordinate takes just the values $0,7$. Its mixed second differences on two-faces are divisible by $49$ by the monomial description and have absolute value at most $14$. Thus each first difference is constant in the other coordinates. Two nonzero differences would give range of width at least $14$. Exactly one is nonzero, so the image is a coordinate or its complement $7-x_i$. Bijectivity forces distinct coordinates and all such changes work.

## 2. Intrinsic factorization

Write the Picard group additively, using tensor product **over the scalar ring**. External product over $\mathbb Z$ is pullback from disjoint coordinate sets followed by addition since $A_{E\sqcup F}=A_E\otimes_{\mathbb Z} A_F$. This gives the grouped product on action tensors.

Let $p_J$ restrict to the face indexed by $J\subseteq E$ setting the other coordinates to zero, then pull back by projection. These commuting idempotents satisfy $p_Ip_J=p_{I\cap J}$, $p_\varnothing=0$ and $p_E=1$. For a class $l$ put
$$
 l_J=\sum_{I\subseteq J}(-1)^{|J|-|I|}p_I l .
$$
By inclusion-exclusion $l=\sum_J l_J$ and $p_Hl_J$ equals $l_J$ if $J\subseteq H$, zero otherwise. A partition supports an external factorization precisely when every $J$ with $l_J\ne0$ lies in a block. Indeed one can then assign each term to its block. Conversely a class from a block has cancelling pairs in the sum whenever $J$ meets the complement.

The finest partition joins the coordinates of each nonzero term and keeps unused coordinates as singletons. Each factor is uniquely recovered by restriction since a line on the base is trivial. Although the formula chose zero, the property of factoring over a partition uses only projections. Thus the finest partition is intrinsic under §1. For an external product the nonzero terms are exactly those from the individual factors by the same sum. Consequently two products are equivalent precisely when their indecomposable factors match with multiplicities.

## 3. The kernel of restriction to all proper faces

Split off coordinate $j$. With $B=A_{E\setminus\{j\}}$ we have
$$
 A_E=B\times_C B,\qquad C=B/7B=\mathbb F_7[x_i:i\ne j]/(x_i^2),
$$
by evaluating at $x_j=0,7$. A line trivial on those opposite faces is obtained by identifying two free lines modulo $7$ via a unit $u\in C^\times$. Explicitly
$$
 L(u)=\{(b_0,b_1)\in B^2:\bar b_1=u\bar b_0\}.
$$
This is the units–Picard sequence for a Milnor square ([Weibel, The K-book, I.2 and I.3](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.I.pdf)). Directly, away from $7$ the product splits. Over $\mathbb Z_{(7)}$ a lift of $u$ is a unit because every maximal ideal of this finite algebra over the local base contains $7$. The pair consisting of $1$ and this lift generates the patched line there. Conversely tensor the difference sequence $0\to A_E\to B^2\to C\to0$ by the given line over $A_E$ to recover the formula. Two choices differ exactly by changes of trivializations on the opposite faces. Every unit of $B$ is a constant sign, since vertex values are signs congruent to each other modulo $7$. Thus the group is $C^\times/\{\pm1\}$, with multiplication of gluing units.

For $d\ge2$ triviality on each other codimension-one face requires that setting any remaining $x_i$ to zero in $u$ give a constant sign. Both endpoints give the same test modulo $7$. The sign is common by evaluation at the origin. After normalization the only possibilities are
$$
 u=1+a\prod_{i\ne j}x_i,\qquad a\in\mathbb F_7 .
$$
All work. Since the product of variables has square zero, the kernel is the additive group of $\mathbb F_7$.

Permutations fixing $j$ act trivially. For $d\ge3$ these include a transposition, so all transpositions act trivially by conjugacy. For $d=2$ interchange also acts trivially. Write a section as vertex integers $b_{00},b_{10},b_{01},b_{11}$, with last index the gluing coordinate and $1$ denoting endpoint $7$. All four agree modulo $7$ and the remaining condition is
$$
 b_{11}-b_{10}-b_{01}+b_{00}\equiv7a b_{00}\pmod {49}.
$$
These conditions follow in both directions by comparing constant and linear coefficients of the two rows in $B$. They are symmetric. Complementing $j$ inverts $u$ and hence negates $a$, and each other complement does the same. Thus the unmarked parameters are $0,\pm1,\pm2,\pm3$ with signs identified. No nonzero class in the kernel comes from a proper partition since restriction to each block would recover a trivial factor.

## 4. Simultaneous realization

On each edge of a simple $k$-uniform hypergraph place the class with $a=1$ from §3. Pull each line back along projection to its edge and add the classes. Restricting to a face kills every edge meeting a fixed coordinate and preserves all other edges. In particular the nontrivial $k$-faces recover exactly the edge supports. By §1 any equivalence acts through permutations and complements and hence preserves the hypergraph up to isomorphism. Conversely a hypergraph isomorphism works by permutation invariance in §3. The construction respects disjoint unions by definition.

A single full edge and the empty edge set give a pair whose proper restrictions all agree. More generally at least $2^{\binom{d}{k}}/d!$ distinct classes occur in a single local family by counting labelled edge sets.
