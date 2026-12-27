# From adaptive ordinary decisions to exact counts and signed moments

This note gives a way to combine algebra restrictions, gate compression and the mixed comparison theorem. All diagrams are finite ternary diagrams with named vertices and multilinear data of order at most three. Fix a moment degree $D$. Let $\sigma$ record any polynomial list of products of the original determinant signs as bits, encoding $+1$ by zero. The list length need not be bounded.

## The output

Write $M$ for the sum of the original spaces. For a comparison $g$ write
$$
V(g)=1\oplus g\oplus (g^{-1})^t,\qquad
\rho(g)=\bigoplus_{i=0}^D V(g)^{\otimes i}.
$$
A moment span of a set $Y$ of comparisons means
$$
[Y]=\operatorname{span}_k\{\rho(g):g\in Y\}.
$$
It records all linear identities among monomials of degree through $D$ in forward and inverse entries, including the constant. This is an **exact** span. A polynomial calculus outer approximation can be used to choose intermediate queries, but is not the requested output. We may increase $D$ to at least one.

**Theorem.** Under the covering condition below, ordinary TI suffices in deterministic polynomial time for all of the following.

1. Count all comparisons and recover the affine binary space of joint signs.
2. For any prescribed linear constraints on those signs, return the exact count and exact moment span of the restricted comparisons. This includes a polynomial list of separately specified signs.
3. Recover the full transporter if the restricted set has size one. More generally evaluate any degree-$D$ polynomial in the entries which is constant throughout that set, and test constancy.

The procedure uses polynomially many paths even if the product of the branching numbers is exponential. It never asks TI for the sign of a comparison, nor for a comparison realizing an arbitrary partial matrix entry.

## Covering condition

Begin with ordinary comparison. At any feasible marked pair encountered, either finish by the [mixed algorithm](twenty-mixed.md) or give a polynomial list of ordinary refinements with the following properties.

* Their projected comparison sets are disjoint and cover the current set. Empty refinements are allowed.
* All nonempty children are right torsors for the **same** subgroup $K$ of the current source group. In particular, fixing any comparison $g_j$ in child $j$, that child is $g_jK$.
* All added data have polynomial size and unique lifts of the retained comparisons. The process has polynomial path length and the cover can be constructed in polynomial time with ordinary decisions. These bounds must hold on the paths actually used, including completion of a chosen alternative.

It suffices more generally to have an exact terminal solver which, after projecting to original vertices, counts, finds the affine sign space and returns moment spans under any prescribed joint sign. The [exact span calculation](twenty-exact.md) and the mixed algorithm give this for arbitrary radical length and arbitrary commutative field factors whenever each remaining noncommutative matrix unit group has polynomial cardinality. In particular a purely triangular restriction with field diagonal blocks needs no further decisions. Terminal tests may use a fresh moment algebra on the current marked pair if its reference coset covers every current comparison.

Here are ways to form covers.

* Choose a source vector, subspace or flag on a named vertex or on a forced auxiliary vertex. List all possible images, using any proved outer bound. Mark each choice separately. The common subgroup fixes the chosen source datum. A list of simultaneous images from the sparse quadratic recovery argument below works as well.
* Choose a unital subalgebra $A$ of the matrix algebra on the source sum. List distinct restrictions $s_j A^\times$ covering the current comparisons. It suffices to cover the true comparisons, so even an enormous ambient index need not be enumerated when smaller lists are known. The common subgroup is the current source group intersected with $A^\times$.

For the second construction, regard $A$ and $s_j A$ as subspaces of the ordered tuple of columns in $\dim M$ copies of the source and target sums. Their matching imposes $g A=s_j A$, exactly membership in the indicated coset by applying to the identity and using inverse closure for invertible elements of $A$. Repetitions are detectable by the same test on representatives. Always form these copies from the original sum when imposing restrictions there, to keep construction sizes polynomial. New subspace domains and copies have uniquely forced maps. For ordinary queries, pack named operators on a direct sum by evaluation with an index space pinned by a shift and first vector. Give bilinear arrows separate ports tied to the original summands by named identities and put their tables in one direct sum. Then apply [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

## One path and its alternatives

At each level test the children by ordinary comparison, keep one successful child, and record all successes. Following only the chosen children gives the main path. For each other recorded success complete **one** feasible path to a terminal pair, without processing its alternatives. If paths have length at most $l$ and lists size at most $p$, there are at most $1+lp$ terminal calls and $O((1+lp)^2)$ ordinary child tests, apart from constructing lists. The total number of comparisons is the count at the main terminal multiplied by the number of successes at each main step, since siblings have equal sizes.

A terminal pair has maps in both directions only as a matter of notation. All stored comparisons are oriented from the original source to the original target. For products of sets use compatible order. Then
$$
[YZ]=[Y][Z],\qquad [Y^{-1}]=[Y]^\sharp,
$$
where the matrix space product takes the span of all pairwise products and $\sharp$ transposes and exchanges the primal and dual blocks on each tensor power. The identities follow by bilinearity and the form of $\rho$. Inverse is thus a fixed linear operation here. The number of rows and columns is polynomial for fixed $D$.

## Storing generators without individual matrices

Let $H$ be the unrestricted source automorphism group. Choose a nonempty sign fiber $Y$ of the main terminal and obtain $[Y]$. All terminal sign choices in this proof are made from the terminal solver's affine answer. For example a terminal count with prescribed sign bits permits greedy recovery of one sign vector. For a basis of sign differences, impose the earlier bits of this vector and try changing the next bit, completing each success. Cancellation of first differences proves generation. We construct polynomially many nonempty families $U_j\subset H$ together with their exact spans and their individual sign vectors $s_j$, constant on each family. Their union generates $H$.

First include $Y^{-1}Y$. It is the sign kernel of the main terminal group. Include also $Y^{-1}Y'$ for sign fibers $Y'$ of that terminal with sign differences from $Y$ forming a basis of the terminal sign directions. These generate the entire terminal source group together with its kernel.

Next, for every other recorded success at a main level take just one nonempty sign fiber $Z$ of its chosen terminal completion. Include $Y^{-1}Z$ with its known sign difference. For a fixed $y\in Y$, the maps $y^{-1}z$ with one choice per successful child give representatives for the cosets of the next main subgroup inside the current one. This follows from the common-subgroup condition, since $y$ belongs to every main child. Moving up the main path proves generation. Everything needed about these families was obtained by linear operations on the terminal spans. No $y$ or $z$ was extracted.

In particular $S=\langle s_j\rangle$ is the whole sign image of $H$ and the sign answer is $\sigma(Y)+S$, where $\sigma(Y)$ denotes the single vector on the fiber. All its vectors have the same count by translation. This already decides the original special-linear test for three independent tensor maps by checking if zero is in that affine space.

## Filtering the exact moments by arbitrarily many sign bits

Choose basis indices among the $s_j$. For each $a\in S$ let $W_a$ be the ordered product of the corresponding basis families using the binary expansion of $a$, with the identity singleton for zero. Its span is obtained by at most $\dim S$ space multiplications. Only polynomially many such words will be needed.

To find $[\ker(\sigma|_H)]$ start with the identity span and the spans of the following families, where $i,l$ range through basis indices:
$$
U_j W_{s_j}^{-1},\qquad U_i U_i,\qquad
U_i U_l U_i^{-1} U_l^{-1}.
$$
Take the least subspace $L$ containing these spans and closed under multiplication, $\sharp$, and
$$
L\longmapsto [U_j] L [U_j^{-1}],\qquad
L\longmapsto [U_j^{-1}] L [U_j].
$$
Here closure under an operation means adjoining its image. Iterate until the dimension stops growing. All subspaces lie in the matrix space for $\rho$.

Every operation stays in the kernel span. In particular the two outer factors in each conjugation may be chosen **independently** since they have opposite sign vectors in additive notation. Conversely the closure contains the span of the normal subgroup generated by all the displayed families, since it permits actual conjugation by each generator and its inverse. Modulo that normal subgroup all elements of each basis family coincide by the first relation. They square to identity and commute by the other two. Every remaining generator agrees with its basis word. Hence the quotient has size at most $2^{\dim S}$ and maps onto $S$, proving equality and giving the full kernel span. This avoids any exponential table of sign-indexed moment spaces.

Now solve the requested linear constraints on the affine answer. If consistent, write their solutions as $\sigma(Y)+a+S'$ for a subspace $S'\le S$. Enlarge the kernel span by the spans of $W_b$ for a basis of $S'$ and close under products and inverses to obtain the full preimage span of $S'$. Multiply it on the left by $[Y][W_a]$. The result is exactly the restricted comparison span. Its constant coordinate allows one to find the common value of any linear functional of the moments by testing proportionality to that coordinate. This also reads every entry of a unique comparison.

## A factor-size consequence

Suppose an available reference coset $rR^\times$ covers the original comparisons, with $r$ vertexwise and $R$ a unital subalgebra of the product of the vertex endomorphism algebras. Write
$$
R/J=\prod_i M_{d_i}(E_i)
$$
in supplied matrix coordinates. Suppose for every $d_i>1$ the natural vector space has polynomial size $|E_i|^{d_i}$. The field factors with $d_i=1$ are unrestricted. This permits a matrix **group** of superpolynomial order.

Choose a full flag in each noncommutative natural module. Refine one dimension at a time. Given a partial image flag, try every next line in the quotient on the target side. In the algebra coordinates this means choosing representatives $a$ of the possible flag matches modulo the stabilizer of the source flag. These representatives are found by completing adapted bases in the matrix factors and lifting the units through $J$. Impose the single restriction $raA^\times$, where $A$ is the preimage in $R$ of the subalgebra preserving the current partial source flags. This is exactly the flag constraint in the reference coordinates, since every true comparison already lies in $rR^\times$. Keep only the newest accumulated restriction when querying, since the preceding flags are included.

After all flags, the quotient of $A$ by its radical is a product of fields. Indeed the upper triangular quotient has nilpotent strictly triangular ideal and diagonal field quotient, and the preimage of that ideal is again nilpotent. Thus the purely commutative quotient algorithm handles each terminal. This proves the theorem under the indicated size condition without any bound on the number of factors or on the radical. One may also stop refining as soon as the remaining diagonal matrix blocks satisfy the mixed group-size bound. If a projected step has longer ambient dimension but comes with a short complete list of feasible next images the same reasoning applies.

## Sparse lists

To illustrate another source of covers, take coordinates $x_i$ of an entire tuple of vector images on the current diagram, including any forced gates of [the compression construction](twenty-algebra.md). Project any normalized moment relaxation to an affine outer space of the $x_i$ and their quadratic products. Let $s$ be the dimension of the fiber over the linear coordinates. The sparse quadratic theorem in *Sparse quadratic defects in rigid transporter search* lists candidates in $3^{O(\sqrt{s})}$ times polynomial cost. In brief, reduce affine equations with largest monomials first. The $s$ nonpivot quadratic monomials form a graph for off-diagonal pairs. Its degeneracy is at most $\sqrt{2s}$. A standard monomial avoiding leading quadratics and cubes is supported on a clique with individual exponents at most two. Ordering by minimum-degree deletion therefore leaves at most $1+2n3^{\sqrt{2s}}$ candidates for standard monomials on $n$ variables.

For precision, reductions need only compute products of these monomials by one variable. Process such border products in increasing degree-compatible order. A leading quadratic dividing a border product must involve its new variable. Remove it and the paired variable, then multiply the remaining divisor by the replacement terms, one variable at a time. Every intermediate border product is smaller by degree or monomial order. Cubes reduce by the field equations. On the resulting vector space quotient out the least common invariant subspace containing the images of all commutators of the multiplication matrices and of the defining equations applied to these matrices. The quotient now has commuting multiplication satisfying all equations. It is the actual quotient algebra since every reduction was valid there and the class of one is cyclic. Joint eigenspaces of the multiplication matrices give precisely the candidate tuples, by the split field equations.

For $s=O(\log^2 N)$, or logarithmic graph degeneracy, this supplies polynomial lists. Each child pins a whole tuple of vector images, never a single coordinate in isolation. This can be iterated even when the list depends on accumulated marks. The theorem's path condition is necessary for the complexity claim. Neither this argument nor the factor-size consequence forces such a list on an arbitrary rigid instance.
