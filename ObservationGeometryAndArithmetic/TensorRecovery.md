# Detecting hidden monomial slices and the fields their rank certificates require

Consider independent rational slices spanning $S\subseteq\operatorname{Sym}^d V$, with $V=\mathbb Q^n$, $d\ge2$, $r=\dim S>0$. Regard the slices as a tensor $T$ with one indexing factor and $d$ vector factors. Rank means ordinary tensor rank. Copy powers group corresponding factors.

The following results concern a class recognizable from the input. The hidden basis may have algebraic entries, and the input slices may have undergone any invertible mixing. For every **fixed** $d$ the recognition and the decisions for rational, real and complex exact rank below take deterministic polynomial bit time on dense rational input.

1. Decide whether, after extending to the algebraic closure, some vector basis makes $S$ the span of a subset of the degree-$d$ monomials. Recover a description by blocks without computing a splitting field.
2. On this class, either even complex rank exceeds $r$, or there is one squarefree rational polynomial $f$ of degree at most $n$ such that, over **every** characteristic-zero extension $F$ of the rationals and for every $a\ge1$,
$$
\mathrm R_F(T^{\otimes a})=r^a
\quad\Longleftrightarrow\quad f\text{ splits over }F.
$$
In the second case one can construct a rank-one slice basis over the splitting field. Its necessity holds even for decompositions with no symmetry imposed.
3. If each rank-one slice generator may use its own number field, the least possible maximum degree has a separate formula. This degree eventually reaches the degree of the full splitting field. It can grow from $n$ to $n!$ under grouping even for order three.
4. Real border rank requires a distinction. We give explicit nonsplit families on opposite sides of the border threshold, with proofs valid for all grouped powers.

These are written results. Failure of monomial recognition leaves the rank problem open for this procedure.

## 1. A linear test followed by one spectral decomposition

Use the polynomial notation for symmetric tensors, so that $v^d$ represents $v^{\otimes d}$. For a linear operator $X$ let $\partial_X$ act by applying $X$ in turn in each of the $d$ slots and summing. Compute by linear equations
$$
A=\{X\in\operatorname{End}(V)\mid \partial_X S\subseteq S\}.
$$
Test closure under ordinary matrix multiplication. Reject if it fails. To prove necessity, temporarily work in a hidden monomial basis over the algebraic closure and call the exponent set $M$. For distinct $i,j$ put $i\preceq j$ if replacing **one** occurrence of variable $i$ by $j$ in any allowed monomial containing $i$ always stays in $M$. Include equality. The relation is transitive by successive replacements. In differentiating a fixed monomial the distinct off-diagonal replacements have distinct exponents and nonzero integer multipliers. Thus
$$ A=\langle E_{ji}\mid i\preceq j\rangle. $$
This description proves closure. Moreover every invertible matrix in $A$ preserves $S$ under the actual symmetric power action. Each term after substitution is obtained by allowed successive replacements of the original occurrences. Inclusion is equality by dimension.

Collapse equivalent indices, where both directions hold, to classes $C$. In an order extending the partial order, $A$ is block lower triangular with full diagonal blocks and full blocks along strict comparabilities. Define
$$ J=\{X\in A\mid \operatorname{tr}(XY)=0\text{ for all }Y\in A\},\qquad Z=Z(A/J). $$
Cyclicity makes $J$ a two-sided ideal. In hidden coordinates it consists precisely of strict blocks by pairing the diagonal blocks against matrix units. Thus over the algebraic closure the quotient is a product of full matrix algebras and $Z$ has one scalar coordinate per class. All linear algebra here commutes with extension of scalars.

Let $m=\dim Z$. Reject unless $1\le m\le n$. Choose a basis $z_1,\ldots,z_m$ of $Z$ and try
$$ z(t)=\sum_{j=1}^m t^{j-1}z_j,\qquad 0\le t\le(m-1)\binom m2 $$
at integer values. Take the first whose multiplication on $Z$ has squarefree characteristic polynomial $f$ and reject if none succeeds. In the promised coordinates each pair of classes excludes at most $m-1$ values by the basis property. Lift the resulting element arbitrarily to $X\in A$. Test that the distinct eigenvalues of $X$ are exactly the roots of $f$. Define
$$ V_\alpha=\ker(X-\alpha I)^n\qquad (f(\alpha)=0). $$

In hidden coordinates the block $C$ has scalar diagonal $\alpha$ and all other diagonal blocks have different eigenvalues. Its generalized eigenspace lies in the sum of the blocks $D\succeq C$, since on the quotient $X-\alpha I$ is invertible. It intersects the strict upper set trivially for the same reason. Its dimension is $|C|$ by triangularity. Its projection to the original block is therefore an isomorphism. Choosing arbitrary bases of these spaces gives a change of basis in $A^\times$ after ordering by class. In particular the recovered blocks still give a monomial presentation. Replacement within a class is free.

**Final test.** For each multiset $I$ of $d$ roots of $f$, of multiplicities $k_\alpha$, form the subspace
$$
B_I=\prod_\alpha \operatorname{Sym}^{k_\alpha} V_\alpha
\subseteq\operatorname{Sym}^d V_{\overline{\mathbb Q}}.
$$
Mark $I$ exactly when $B_I\subseteq S_{\overline{\mathbb Q}}$. Accept if the sum of the marked dimensions equals $r$. These are direct summands in the symmetric power of a direct sum. The test proves sufficiency on arbitrary input. Necessity follows from free replacement within each class. The labels and spaces are equivariant under Galois since $X$ is rational. Different choices of separating element give the same permutation set of labels, the characters of $Z$.

**Bit complexity and replay.** The quotient, center and separating element use a fixed number of stages of rational linear algebra and polynomially many candidate tests. Products, matrix powers up to $n$ and determinants have polynomial bit sizes by denominator clearing and the determinant bound. One can check the final test over small algebras even if $f$ has enormous splitting field. For each ordered list of positive multiplicities summing to $d$, of length $k$, use
$$
R=\mathbb Q[y_1,\ldots,y_k]/(f(y_1),\ldots,f(y_k)).
$$
Restrict to the image of multiplication by $\prod_{i<j}(y_i-y_j)$, which selects tuples of distinct roots. Indeed after scalar extension $R$ is a product over ordered tuples. Projectors onto the generalized eigenspaces at $y_i$ are obtained by Chinese remaindering in the variable $u$ modulo $(u-y_i)^n$ and $(f(u)/(u-y_i))^n$, then evaluating at $X$. Take the projector equal to one on the first factor and zero on the second. These are coprime componentwise. The required coefficients can be computed by rational linear systems on $R$. Products of projected coordinate vectors span the indicated $B_I$. Apply the rational annihilator of $S$ to these products. The common kernel in the selected algebra of multiplication by all resulting coefficients selects precisely the marked tuples. Multiplying the generator columns by a rational basis of this kernel and computing their rational span in the ambient symmetric space tensored with $R$ counts the **sum** of marked dimensions across those ordered tuples. Summing over all multiplicity lists of length $k$ divides out a factor $k!$ since the roots are distinct and all orderings were used. The algebra dimensions are at most $n^d$. This supplies a rational implementation with polynomial bit bounds by the same linear-system estimates. It also gives a compressed description of the marking.

## 2. Descent of exact rank

Call a set of labels complete if every multiset of size $d$ from it, allowing repetitions, is marked. Test whether the support of **each marked multiset** is complete. This finite test can use the same tuple algebras, checking containment of the selected components in those satisfying each extra membership test. There are boundedly many replacements per tuple for fixed $d$.

A pure power belongs to $S$ precisely when its vector has support on a complete set of blocks. Indeed each occupied multidegree has a nonzero component by the multinomial formula. Conversely the powers of vectors in a complete block sum span its symmetric power over every infinite field over which that sum is defined. This follows by evaluating a polynomial annihilating all powers. For a concrete spanning list use sums of sublists of $d$ basis vectors and the polarization identity
$$
d!\,v_1\cdots v_d=\sum_{J\subseteq\{1,\ldots,d\}}(-1)^{d-|J|}
\left(\sum_{j\in J}v_j\right)^d.
$$
The nonzero pure tensors in a symmetric space are scalar multiples of powers, since exchanging two slots makes their factors proportional. The slice flattening gives rank at least $r$, with equality exactly when there is a basis of pure tensors. This proves the complex criterion.

For a field $F$ let $H$ be the image of its absolute Galois group on the labels, working in an algebraic closure of $F$. Every $F$-rational pure line has $H$-invariant support. Conversely a complete invariant set gives a block sum defined over $F$, for instance by the sum of the corresponding projectors. Thus the dimension of the span of rational pure tensors is
$$
q_H=\sum_{I\text{ marked},\ H\operatorname{supp}(I)\text{ complete}}\dim B_I. \tag{1}
$$
Here $H\operatorname{supp}(I)$ denotes the union of translates. This dimension formula follows by extending back to the algebraic closure and taking the sum of the indicated symmetric powers.

If $q_H=r$, then every marked multiset remains marked after changing **one** occurrence of any label to any of its translates. Thus the corresponding variables are mutually replaceable, and lie in the same original class. Consequently $H$ fixes all labels. Conversely trivial action suffices when the complex criterion passes. This proves the asserted splitting test. In the accepted case over a split field, choose the block bases by linear equations, use polarization, keep independent powers, and solve for the original slices. Over the rationals splitting is tested by factoring $f$, and over the reals by counting its real roots. These use the classical polynomial-time rational factorization and real-root isolation algorithms.

**Grouped copies.** More generally, for any collection of symmetric slice spaces of the same degree, every nonzero grouped pure tensor in their tensor product is a product of pure tensors in the individual slice spaces. Indeed write it as $u_1\otimes\cdots\otimes u_d$, where each $u_i$ has one factor per copy. Exchanging the slots of $u_i,u_j$ at a single copy leaves the whole tensor fixed. Contract all their remaining positions independently. Any resulting two nonzero vectors must be proportional. Thus each one-copy flattening of each $u_i$ has rank one, with the same line for every slot. Successively separating the positions proves the product assertion. Contracting the other copies shows that each power belongs to its own slice space. The proof works over the field of definition by using coordinate contractions. In particular the pure span in $a$ copies has dimension **exactly $q_H^a$**, proving the all-powers assertion. This multiplicativity needs no monomial hypothesis.

**Square slices of a graph.** For $d=2$ the complex criterion says exactly that every occupied off-diagonal position has both diagonal endpoints. In a graph with all loops present the replacement order is closed-neighborhood inclusion. Consequently every rational congruence and every invertible rational slice mixing of the diagonal-and-edge construction admits rational certificate recovery by the procedure above. To see directly why the center splits, perform the hidden calculation in the given rational presentation. All the diagonal blocks and their scalar coordinates are rational. This argument proves coverage without knowing either change of basis.

As a finite check, for each of the 8 labelled graphs on three vertices and 64 on four vertices, take columns of the Vandermonde matrix $(i^{j-1})_{1\le i,j\le n}$ for the vertex vectors. List their squares followed by the squares of endpoint sums in lexicographic edge order. Right-multiply the list of slice columns by the analogous $r$ by $r$ Vandermonde matrix. An exact rational calculation on all 72 lists recovered the closed-neighborhood class count, the expected support dimension and the square witnesses in the original space. The test exercises the split graph case only.

## 3. The price of separate fields

Assume the complex criterion passes. Let $L$ be the splitting field of $f$ with group $G$. For each marked $I$ form the subgroup list
$$
\mathcal H_I=\{H\le G\mid H\operatorname{supp}(I)\text{ is complete}\}.
$$
Measure a rank-one slice basis by the maximum of the degrees of fields defining its individual projective lines. No common field is required. The optimum for grouped power $a$ is
$$
\boxed{\max_{I_1,\ldots,I_a\text{ marked}}
\min_{H\in\bigcap_j\mathcal H_{I_j}}[G:H].} \tag{2}
$$
This is a finite characterization, without a polynomial-time claim for subgroup enumeration. For a number field $E$, the image $H$ on $L$ fixes $E\cap L$, so $[G:H]\le[E : \mathbb Q]$. A line defined over $E$ has a representative over $E$ by normalizing a nonzero entry. By the grouped argument and (1), all such generators are confined to the indicated multidegree words. Conversely every allowed subgroup supplies, over $L^H$, generators spanning a space containing that word after extension. Taking the sum of these spans and selecting a basis proves (2). This prices slice lines. Dual coefficients in a general decomposition may require a larger field.

The optimum is nondecreasing by repeating a letter. Once a word includes every marked multiset, its only admissible subgroup is trivial by the mutual replacement argument. Thus the optimum reaches $[L : \mathbb Q]$ in at most the number of marked multisets. A shorter sufficient list uses, for each ordered pair of distinct classes for which replacement fails, one multiset witnessing that failure. A subgroup preserving completeness of these tests cannot move a class to another, since one of the two directions fails and both belong to the orbit. This gives a second bound of $m(m-1)$ copies when $m>1$.

**Factorial example.** Take a separable monic integer polynomial of degree $n$ with group $S_n$ and roots $\alpha_i$. Set $v_i=(1,\alpha_i,\ldots,\alpha_i^{n-1})$ and use the $n$ rational slices $\sum_i\alpha_i^j v_i^d$ for $0\le j<n$. They are integral by Newton sums and independent by Vandermonde. The only complete nonempty supports are singletons. A word using $k$ distinct letters has stabilizer $S_{n-k}$, hence (2) is
$$ n!/(n-\min(a,n))!. $$
Here each full summand is also defined over the field of its word, since the displayed expression already decomposes the tensor using the same root in every factor. Examples for $n\ge3$ are obtained by prescribing squarefree factor degrees $(n)$, $(1,n-1)$, $(2,1,\ldots,1)$ modulo three distinct primes larger than $n$, then using coefficientwise Chinese remaindering. The first gives irreducibility. [Dedekind's cycle theorem, Theorem 4.13](https://kconrad.math.uconn.edu/blurbs/galoistheory/galoisaspermgp.pdf) gives a transitive group containing an $(n-1)$-cycle and a transposition. It is doubly transitive by the point stabilizer and hence contains all transpositions.

## 4. Real border certificates

If $f$ splits over the reals and the complex test passes, exact rank already proves minimal real border rank. If $q_H=0$ for complex conjugation, every grouped power has real border rank strictly above its slice threshold. Otherwise nearby threshold decompositions would give converging slice spaces each containing a unit real pure tensor. Compactness and closedness of the pure tensor cone give such a tensor in the limit, contradicting the grouped span formula.

Intermediate cases can have minimal real border rank despite a large exact deficit. Here is a family for $d=2$. Use any real core with a basis of vertices, their squares and the mixed symmetric terms of any graph on that basis. Add disjoint real planes with bases $x,y$. In each plane include $x^2-y^2,xy$ and for each vertex $u$ of a nonempty chosen subset of the core include $ux,uy$. Include no other terms. Over the complex numbers the two variables $x\pm iy$ are nonadjacent vertices carrying loops and joined to that chosen subset. Over the reals no square can use the plane because its quadratic block would have trace zero there. Hence $q_H$ is exactly the core slice dimension.

For each plane choose one neighboring vertex $u$. Retain its square from the core and add four squares
$$
(u+t(ax+by))^2,\qquad (a,b)\in\{(2,0),(1,1),(1,-1),(2/5,4/5)\}.
$$
All four points satisfy $a^2+b^2=2a$. On these four rows the columns $a,b,a^2-b^2,ab$ are independent. Indeed a vanishing linear combination with coefficients $A,B,C,D$ gives $A=B+D=0$ from the middle two rows, then $C=0$ from the first and $B=D=0$ from the last. Subtract $u^2$ and invert that evaluation matrix. The four resulting vectors after rescaling have limits spanning $ux,uy,x^2-y^2,xy$, since the trace term is proportional to $t^2a$ and enters only the first linear column. For each additional neighbor $w$ use $(w+tx)^2,(w+ty)^2$ and subtract $w^2$ before dividing by $t$. Different planes can reuse the same core squares. Use a square basis for the core from polarization. The number of squares is exactly the slice dimension and the limiting combinations are independent. Expressing the original slices in this limiting basis gives a convergent tensor decomposition, and tensoring gives the matching border bound for all powers. This proves that the exact splitting obstruction can coexist with minimal real border rank.

## Precedents and scope

The graph instance with diagonal endpoints comes from *A multiplication test for border rank from symmetric slices*. Its square-basis proof applies in visible coordinates. *Recovering a coordinate matrix space in unknown bases* uses the trace radical and central lifts for independent left and right idealizers over finite fields. We have spelled out the changes for the infinitesimal action, arbitrary symmetric degree, nonsplit descent and grouped certificates. In degree two with visible graph coordinates the neighborhood order is the one studied by Draisma, Kuhnt and Zwiernik in [*Groups acting on Gaussian graphical models*](https://arxiv.org/abs/1207.5910). For related algorithms using derivations see Brooksbank, Maglione and Wilson, [*Tensor isomorphism by conjugacy of Lie algebras*](https://arxiv.org/abs/2005.04046). No general real border decision is inferred for intermediate $q_H$.
