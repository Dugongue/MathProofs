# Constant blocks, independent substitutions and rank gain on cubes

Over the fixed field $k=\mathbb F_q$ of characteristic $p$, put $A=(k^n)^{\otimes3}$ with $G=\mathrm{GL}_n(k)^3$ acting independently. Take **arbitrary** representations $D,F$ over $k$ of dimension at most $n^h$, with $h\ge1$ fixed. For all sufficiently large $n$ let
$$
       L:A\to\operatorname{Hom}(D,F),\qquad
       L(gT)=F(g)L(T)D(g)^{-1}
$$
have reduced polynomial degree at most $n/3$ in the tensor entries. Reduced always means degree below $q$ in each individual variable. Write
$$
        L_0=L(0),\quad K=\ker L_0,\quad C=\operatorname{coker}L_0,
        \quad W(T)=L(T)-L_0,\quad \mathcal W=\langle W(T):T\in A\rangle .
$$

**Theorem.** The following hold even for $q=2$.

1. If $\mathcal W$ can increase the rank above $\operatorname{rank}L_0$, even by matrix substitutions as specified below, then there is a nonzero equivariant map
   $$
              A^j\longrightarrow\operatorname{Hom}(K,C)
   $$
   of bounded degree, vanishing whenever any input is zero, for some $1\le j\le\lfloor 2h/3\rfloor$. In particular
   $$
              \dim K\cdot\dim C\ \ge\ (n-O_{h,q}(1))^3 .
   $$
   For $q>2$ at least one of $K,C$ must have dimension at least $n^2$.
2. If $L_0$ is an isomorphism then **all** $L(T)$ are isomorphisms. More strongly, every product of more than $2h/3$ matrices $L_0^{-1}W(T_i)$ vanishes, with independent inputs in any order. Thus inversion here preserves bounded degree and the ratio of determinants is one.
3. If both defects at zero are less than $(2\lfloor n/2\rfloor)^2$, no rank increase is possible. This includes the binary case. In the absence of the map in part 1, there is an explicit pair of invariant subspaces $S\subseteq D,\ U\subseteq F$ with
   $$
      L_0 S=U,\qquad \mathcal W S\subseteq U,\qquad
      \dim S-\dim U=\dim K.
   $$
   At every $T$ with the rank at zero, the determinant action on the kernel and on the cokernel of $L(T)$ under **any input comparison** is the constant one in canonical determinant-line identifications.

These conclusions apply to an arbitrary large constant part with no equivariant splitting. Compare [Crossing](Crossing.md) for stronger cancellation on certain modules if the defects are small **at a test tensor**, and [CubeEscape](CubeEscape.md) for a rank bound when the constant part is absent. Here the defects are measured at zero, and the theorem allows rank drops and does not treat all large defects at zero. Its purpose is to test extensions of the inversion and small-corank approaches to [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Over the binary field determinants themselves give no restriction.

The proof uses independent inputs to count distinct index positions before any contraction, a distinction also relevant to the shared-index discussion in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). We give the finite-point argument, including the Frobenius exponents.

## 1. Fresh coordinates

Let $P$ be a scalar polynomial function of any list of cubes with positive reduced total degree $d\le n/3$. Let $M$ be any monomial of degree $d$ with nonzero coefficient. Write $t$ for the sum of all base-$p$ digits of the exponents in $M$, counting occurrences with multiplicity. Then
$$
        \dim\langle P(g\,\cdot):g\in G\rangle\ \ge\
                        \binom{n-d}{t}^{\!3}.
                       \tag{1}
$$

 Regard $M$ as a product of $t$ factors, each one a tensor coordinate raised to a power $p^a<q$. In each mode reserve the at most $d$ indices occurring in $M$. Choose a set of $t$ fresh indices in that mode outside the reservation and match them bijectively to the factors. Make these choices independently in the three modes.

In each mode substitute for an old coordinate row itself plus the sum of its matched fresh rows with a separate scalar parameter for each fresh row. Here the old row of a factor means the index in that mode of its original tensor coordinate. Apply these row operations simultaneously on **all** cubes. These are invertible operations at every choice of parameters since the old and fresh sets are disjoint.

Take in the substituted function the reduced coefficient in the parameters which uses each parameter to the power $p^a$ of its matched factor. This coefficient function of the cubes lies in the translate span by interpolation on the finite field. In each mode the requested parameter degree totals $d$. Before reduction, parameter degree in that mode is at most $d$, as is total tensor degree. Reducing a power at least $q$ strictly decreases degree. Thus no higher parameter exponents can contaminate this coefficient. Further, every occurrence must have selected a fresh row in all three modes, and every chosen fresh row occurs. Reduction of the tensor variables does not remove a variable entirely from a monomial in which it occurs.

For nonvanishing, look at the monomial replacing each factor of $M$ by the same power of its matched triple of fresh indices, in the same cube. It has degree $d$, so no reduction affects its coefficient. Collapsing each fresh row to its assigned old row shows that only $M$ can contribute. Frobenius distributes each digit factor without splitting it. Each fresh parameter exponent is a single base-$p$ digit unit and the total digit count of all exponents in one mode is $t$. Thus no carry is possible.
The matching of factors to the desired fresh triples is unique up to permutations among identical digit factors of the same old variable. Their factorials are nonzero since each digit is below $p$. The coefficient is nonzero.

For different choices of fresh sets the resulting functions have disjoint reduced monomial supports since in each mode exactly the chosen fresh set occurs. They are independent, proving (1). In particular this argument does not rely on having a nonidentity field scalar.

**Degree consequence.** For an equivariant map with at most $n^{2h}$ scalar entries transforming linearly under $G$, each entry has translate span of dimension at most $n^{2h}$. If its degree is at most $n/3$, then
$$
                t\le b=\lfloor 2h/3\rfloor,\qquad
                d\le bq/p.
                \tag{2}
$$
Indeed $t\le d\le(n-d)/2$ and $\binom{n-d}{b+1}^3>n^{2h}$ for sufficiently large $n$. Each digit unit contributes at most $q/p$. This applies in particular to $W$. It also applies to any product of a fixed number of its entries and constant matrices **if the resulting map is equivariant** and has this size bound, because the new degree is bounded independently of $n$ by the first application. If such a map vanishes whenever any one of $j$ inputs is zero, every surviving reduced monomial involves all $j$ inputs by uniqueness. Hence a nonzero such map requires $j\le b$.

## 2. The first obstruction

Split $L_0$ by a generalized inverse $R:F\to D$ chosen by elementary linear algebra, so $L_0 R$ and $R L_0$ are projections onto the image and a complement of the kernel respectively. Write $\pi:F\to C$ for the quotient. For $i\ge1$ consider the word
$$
       P_i(T_i,\ldots,T_1)=
          \pi W(T_i)R\,W(T_{i-1})R\cdots R\,W(T_1)|_K
$$
with $i$ letters and $i-1$ intervening $R$'s.

We describe the increasing spaces, also called a second Wong sequence, which remove the apparent dependence on $R$. Put $U_0=0$ and iterate
$$
            S_i=L_0^{-1}U_i,\qquad U_{i+1}=\mathcal W S_i,
$$
taking spans of all products. Thus $S_0=K$. These spaces are invariant by equivariance. While $U_i\subseteq\operatorname{im}L_0$ we have $S_i=K+R U_i$ and the sum is direct. Consequently up to and including the first failure of this inclusion, $U_i$ is spanned by the unprojected word images of lengths one through $i$. At the first failure $P_i$ is nonzero.

For each step through the first failure, the unprojected word of length $i$ reduced modulo $U_{i-1}$ gives an equivariant map
$$
         A^i\longrightarrow\operatorname{Hom}(K,U_i/U_{i-1}).
                     \tag{3}
$$
Indeed this holds for $i=1$. At the next step lift the preceding output through $L_0$, well-defined modulo $S_{i-1}$ when lifting a class modulo $U_{i-1}$. Applying the new letter sends the ambiguity into $U_i$. Thus every step is intrinsic on the indicated quotients. This proves the claim by induction, and at a first failure projection to $C$ gives exactly the equivariant $P_i$.

If no failure has occurred by step $b$, consider (3) at step $b+1$. Its entries are linear combinations of products of $b+1$ bounded-degree entries and it vanishes when any input is zero. By (2) the map is zero. Its images span the new quotient by the word description, so $U_{b+1}=U_b$ and the sequence has stabilized. Hence a failure at any step forces a nonzero equivariant $P_i$ with $i\le b$. Applying (1) and (2) to a nonconstant entry, the translate span has dimension at least $(n-bq/p)^3$, but also at most $\dim K\cdot\dim C$.

If there is no failure, take $S=S_b,\ U=U_b$. These have the properties in part 3. They bound the rank of *any* matrix of form
$$
             L_0\otimes B_0+\sum_i W(T_i)\otimes B_i
$$
for arbitrary square matrices of common size $a$ over any extension, by $a\operatorname{rank}L_0$. Indeed $S$ tensored with the auxiliary space goes into $U$ tensored with that space. This specifies the matrix substitutions of part 1. Conversely a first failure gives a rank increase for some substitution. Take an $(i+1)$-block lower bidiagonal matrix with diagonal $L_0$ and successive subdiagonal blocks $W(T_1),\ldots,W(T_i)$ witnessing a nonzero $P_i$. A kernel vector starts in $K$. The successive coordinates are forced up to addition of elements of $K$ by solving with $-R$. The final compatibility condition requires the initial vector to be killed by $P_i$, since all shorter projected words vanish. Hence the kernel dimension is strictly less than $(i+1)\dim K$. This converse uses independent placements of the blocks.

When $L_0$ is invertible, products of $b+1$ letters $L_0^{-1}W(T_i)$ already give an equivariant map into $\operatorname{End}(D)$, so (2) makes them zero. This proves part 2 using the finite geometric series and the determinant of a unipotent matrix.

## 3. Two modes on one side

Here is the other dimension condition. Work over the algebraic closure for representation arguments, still using finite input points. Write $s=n$ for $q>2$ and $s=2\lfloor n/2\rfloor$ for $q=2$. Any simple representation of $G$ of dimension below $s^2$ has at most one of the three special linear factors acting nontrivially.

For $q>2$ use the split diagonal subgroup in each mode. In an active mode some weight must be nonconstant on the $n$ positions. Otherwise all diagonal ratios of determinant one act trivially, so their commutators with elementary additions imply all elementary additions act trivially, using a third coordinate for the compensating scaling. A nonconstant weight has at least $n$ translates by coordinate permutations.

For $q=2$ use the product of cyclic groups of order three on $\lfloor n/2\rfloor$ disjoint coordinate pairs. Some weight in an active mode is nontrivial, since the normal closure of one such three-element is the entire special linear group. Indeed commute it with additions of vectors in its pair to a third basis vector. Its difference from identity is invertible on the pair, giving all such additions, then use coordinate permutations. A weight with $a>0$ nontrivial positions has at least
$$
                  2^a\binom{\lfloor n/2\rfloor}{a}\ge s
$$
translates by permuting pairs and inverting the order-three generators independently.

If two modes are active, a weight of the indicated kind for the first mode has a weight space stable under the second group. This second special linear group has zero fixed space in the whole simple module by normality and activity. Hence on that weight space there must be a weight of the indicated kind for the second mode as well. The orbit of the joint weight has size at least $s^2$, proving the assertion.

Now suppose both $K,C$ have dimension below $s^2$. Every simple subquotient of $\operatorname{Hom}(K,C)^*$ is trivial on at least one special linear factor. Indeed take composition series in the two tensor factors of this dual. On each tensor product of successive quotients at most two factors are active in total. This passes to every simple subquotient by refining the filtration.

If $P_i$ at first failure were nonzero, its scalar coordinate functions would span a nonzero quotient of $\operatorname{Hom}(K,C)^*$ under the action on functions. Choose a simple submodule and a nonzero function there. It is invariant under at least one special linear factor.
View the list of cubes as a single matrix with $n$ rows along that mode and all columns concatenated. The function has degree below $n$ for sufficiently large $n$ by (2), so the deletion argument of [CubeEscape, Section 4](CubeEscape.md) makes it constant. Briefly, if nonconstant it differs from its value at zero at some rank $0<l<n$ by restricting to the support of a nonconstant monomial. Choose the least such rank. Partition the rows into $l$ nonempty groups, filling each group with arbitrary scalar multiples of one corresponding basis row of the selected row space. All rank-$l$ choices have the selected value by special linear transitivity, correcting determinant on an unused dimension. All smaller ranks give the value at zero. Thus after subtracting that value, the function on the scalar parameters is a nonzero multiple of the product over groups of the indicator that the group is nonzero. The reduced polynomial of this product has degree $n(q-1)$ by expanding each indicator as $1-\prod(1-x^{q-1})$. This is impossible. Since every coordinate function vanishes on the zero list, constancy contradicts the choice of a nonzero function. This proves the remaining rank claims.

## 4. Determinant lines

In the no-failure case, equality of rank with $L_0$ forces $L(T):S\to U$ onto and the induced map $D/S\to F/U$ injective. These are both necessary to attain the upper bound $\dim U+\dim(D/S)$. The kernel is the kernel of the first map and the cokernel is the cokernel of the second. Thus there are natural identifications
$$
 \det\ker L(T)\simeq\det S\otimes(\det U)^*,\qquad
 \det\operatorname{coker}L(T)\simeq
            \det(F/U)\otimes(\det(D/S))^* .
$$
Use the usual determinant of exact sequences, taking the subspace before the quotient in every adapted basis. The right sides are fixed and the same identifications apply at zero. They commute with comparisons $T\mapsto gT$ by invariance of $S,U$.
In particular no new determinant information is obtained from these lines after this computable identification. No analogous claim about identifying the entire moving kernel as a representation is needed.

The result isolates a remaining possibility for a small-defect test on cubes. With bounded-degree tests, a square construction becoming nonsingular from a singular constant term needs a large kernel and cokernel at zero. A constant term already invertible permits only the uniformly terminating products in part 2. Large moving images used before inversion, such as the spaces in [Equivariants](Equivariants.md), need separate analysis.

