# An affine quotient for flags of arbitrary length

Let $k=\mathbb F_3$. Consider two finite diagrams of named vector spaces with matched flags, bounded-arity tensor pins, and linear or bilinear maps. All comparisons preserve the specified flags. A marked subspace can be given by its inclusion from a named domain, with the uniquely induced map on that domain. Only rational comparisons are used.

The [bounded flag construction](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-flags.md) encodes the orbit of the data under all changes of splitting by a span of tensor powers. Here we keep the **cosets themselves** as auxiliary points in a quotient module. This leaves a smaller orbit to encode. Its size and equation degree can stay bounded even when no bounded degree suffices for the full orbit.

**Theorem.** In the split presentation below let $U=1+J$ be the full group of changes of splitting and $P_x$ its stabilizer of the data $x$. Form the right ideal
$$
 I_x=\sum_{p\in P_x}(p-1)(k1+J).
$$
Suppose that on each side the orbit
$$
 (1+I_xJ)x
$$
is cut out on rational points by polynomial equations of degree at most a fixed $D\ge 1$. Then a deterministic polynomial construction gives a diagram whose comparison set is exactly the image of the given comparison set on the successive quotients. All auxiliary maps are unique given the graded maps. There is no bound on flag length. No equations, generators of the full stabilizers or bounds on their orders are required.

In particular the hypothesis holds for $D=1$ whenever $P_x=1+I_x$. This condition can be checked deterministically in polynomial time. It permits nontrivial kernels at arbitrary height. We give examples where every equation system for $Ux$ needs growing degree even though $P_x=1+I_x$.

## Split presentation

Encode every input slot by a named dual vertex. A coevaluation pin $\sum_i e_i\otimes e^i$ forces its map to be the inverse transpose of that on the primal vertex. Give the dual the reverse annihilator flag. Use one shared dual per vertex as needed. These pins are part of the data. Thus for the construction itself all words are covariant of length at most $a=3$. Any fixed bound $a$ works. The temporary group on the ambient spaces acts independently on the primal and dual vertices. The pins enforce the intended coupling on actual comparisons.

Choose adapted frames and identify the two tuples with the same split spaces. Mismatches of dimensions or signature give immediate rejection. The data lie in a direct sum $W$ of the indicated tensor words with action $\rho$. Write
$$
 G=U\rtimes L,\qquad U=1+J,\qquad A=k1+J .
$$
Here $L$ is the product of general linear groups of the named graded pieces and $J$ is the product of the strict block triangular algebras on the named spaces. A strict block moves strictly up the given filtration. The symbol $1$ denotes a single common identity, and $\epsilon:A\to k$ is the projection to the scalar coefficient. We use the abstract unitization even for zero spaces. In particular the slice $\epsilon=1$ is $U$. The group $L$ acts on $A$ by conjugation. The action of an element of $U$ on $W$ is polynomial of degree at most $a$ in its entries. Allowing inverse entries here would lose this degree bound.

## The stabilizer and its right ideal

We use the strict triangular procedure in [the section lemma, Section 3](../FiniteFieldTensorEPAudit/circuits.md) to obtain generators of $P_x$. Briefly, filter the data by total level and let $U_i$ be the subgroup fixing $x$ below level $i$. The level $i$ component of $\rho(u)x-x$ is additive on $U_i$ because $U$ acts trivially on each associated quotient. Its kernel is $U_{i+1}$. Start with elementary block shears for $U$ and successively take these kernels. There are polynomially many levels even for flags of unrestricted length.

For clarity, from generators of a subgroup mapping additively to a vector space over $k$, the kernel is the normal closure of their cubes, their pairwise commutators and ordered words for a basis of the linear relations among their images. Indeed modulo the first two types the quotient is elementary abelian and the last type imposes all remaining relations. For polynomial size control, order the strict matrix positions by increasing distance from the diagonal in triangular coordinates, breaking ties arbitrarily. A matrix with earlier positions zero has additive leading coordinate, unchanged by conjugation within $U$. Retain at most one normalized generator per leading position. Sift a proposed element by clearing its leading positions with those generators and insert the remainder at the first missing position if nonidentity. Close under sifting cubes and commutators of retained generators. Once closed, their ordered products with exponents $0,1,2$ form a subgroup. Indeed, inducting backwards, the suffix subgroup is normalized by the preceding generator by the commutator tests, and contains its cube. The ordered products are distinct by their leading coordinates. Thus sifting now tests membership and the number of retained generators gives the base-three logarithm of the order. For normal closure also sift conjugates by the given ambient subgroup generators until stable. Every insertion uses a new position. This proves polynomial cost without enumeration.

The right ideal $I_x\subset J$ is obtained by using only a generating set for $P_x$ in its definition, by
$$
 pp'-1=(p-1)p'+(p'-1).
$$
Inverses are covered by the same identity or finiteness. Put $B_x=1+I_x$, an algebra subgroup containing $P_x$. Generators of $B_x$ follow by taking $1+e$ for lifts of bases of the successive powers $I_x^j/I_x^{j+1}$, $j\ge 1$, since these layers have additive group law. Checking whether those generators fix $x$ tests $B_x=P_x$.

There is a useful exact identity
$$
  B_x=(1+I_xJ)P_x,\qquad B_x x=(1+I_xJ)x.
$$
Indeed $b\mapsto b-1$ modulo $I_xJ$ is an additive surjection from $B_x$ since $I_x^2\subseteq I_xJ$. The image of $P_x$ spans the quotient by construction and is a vector subspace over this prime field. This proves the identity.

## A family of subspaces over the quotient

For a space $V$ write $T_d(V)=\bigoplus_{j=0}^d V^{\otimes j}$ and $\nu_d(v)=(1,v,\ldots,v^{\otimes d})$. Write $Z=T_D(W)$ with induced action $\rho_D$. Compute
$$
 M_x=\langle\nu_D(\rho(b)x): b\in B_x\rangle\subseteq Z
$$
by closing the span of $\nu_D(x)$ under the generator actions. The equation hypothesis gives
$$
 \nu_D(w)\in M_x\quad\Longleftrightarrow\quad w\in B_x x. \tag{1}
$$
Every polynomial of degree at most $D$ is a linear functional on the indicated powers. This proves the forward implication and avoids division by factorials.

Let $Q_x=A/I_x$ as a **right module**, with induced augmentation also denoted by $\epsilon$. For $q=[r]$ of augmentation one, define
$$
 F_x(q)=\rho_D(r^{-1})M_x.
$$
Two lifts differ precisely by left multiplication by an element of $B_x$, since $(r'-r)r^{-1}\in I_x$ if and only if $r'-r\in I_x$. Consequently the subspace is well defined. Encode the entire family by
$$
 R_x=\left\langle \nu_{aD}(q)\otimes v:
      \epsilon(q)=1,\ v\in F_x(q)\right\rangle
      \subseteq T_{aD}(Q_x)\otimes Z .
$$
This span is computable by closure from $\nu_{aD}([1])\otimes M_x$ under the linear transformations induced by
$$
 q\longmapsto q u,\qquad v\longmapsto \rho_D(u^{-1})v
$$
for generators $u$ of $U$. Products give all the indicated fibers. Both span computations use polynomially many dimension increases and polynomial ambient dimensions for fixed $a,D$.

**Fiber recovery.** For $\epsilon(q)=1$,
$$
 \nu_{aD}(q)\otimes v\in R_x\quad\Longleftrightarrow\quad v\in F_x(q). \tag{2}
$$
Choose any linear section $s:Q_x\to A$ of the underlying vector spaces. It preserves augmentation, so $s(q)\in U$ on the slice. The test for $v\in F_x(q)$ is precisely
$$
 \rho_D(s(q))v\in M_x .
$$
Apply linear annihilators of $M_x$. Each equation is linear in $v$ of degree at most $aD$ in $q$, hence linear on the indicated lifted vector. It vanishes on all generators of $R_x$ and thus on $R_x$. This gives the forward implication. The other direction is immediate. In particular the degree of the inverse in triangular coordinates never enters the bound.

## Comparison set

In the output diagram take the grades as free vertices. Force $A$ with its conjugation action from the grades by its split description as the pinned scalar line and the allowed rectangular blocks. Force $W$ and $Z$ from the grades. Include $Q_x$, its right action by $A$ as a bilinear map, and its augmentation to a pinned line. Mark $R_x$ by an inclusion into the forced tensor space over $Q_x$ and $Z$. Direct sums use summand injections and tensor products use their spanning bilinear maps. Duals use evaluation. All such constructions have uniquely determined maps given the constituent maps. The element $[1]$ of $Q_x$ is **not marked**. Neither $x$, $I_x$ nor $M_x$ is separately marked.

A comparison of these diagrams gives $l\in L$ and a map $f:Q_x\to Q_y$ satisfying
$$
 f([r])=[u l r l^{-1}]
$$
for some $u\in U$. In fact lift $f([1])$ to $u$ and apply the module constraint. Such a formula gives an augmentation-preserving isomorphism of the required kind exactly when $u l I_x l^{-1}=I_y$.

Suppose first that $g=u l$ carries $x$ to $y$. Since $g$ normalizes $U$ and $A$, it conjugates $P_x,I_x,B_x$ to their counterparts for $y$. Also $I_y u=I_y$ by the right ideal property and invertibility in $A$. Thus $f$ exists, and $\rho_D(g)M_x=M_y$. For $q=[r]$ of augmentation one,
$$
 F_y(f(q))
 =\rho_D((u l r l^{-1})^{-1})M_y
 =\rho_D(l)F_x(q).
$$
Consequently the marked spans correspond.

Conversely, an output comparison gives equality of the fiber families under $f,\rho_D(l)$ by (2) in both directions. At $[1]$ this says
$$
 \rho_D(l) M_x=\rho_D(u^{-1})M_y .
$$
Thus $\nu_D(\rho(u l)x)\in M_y$. By (1) we have $\rho(u l)x=\rho(b)y$ for some $b\in B_y$. Now $b^{-1}u l$ carries $x$ to $y$ and induces the given $f$ because $b^{-1}-1\in I_y$. Finally two genuine comparisons with the same graded map differ on the left by an element of $P_y\subseteq B_y$ and induce the same $f$. This proves the theorem. Composition of the induced maps follows from their displayed formula. Every nonempty fiber of the original projection has size $|P_y|$.

For each original vertex with source and target adapted basis matrices $S_x,S_y$, the determinant of any lift equals
$$
 \frac{\det S_y}{\det S_x}\prod_i \det(l_i)
$$
using the grades at that vertex. Hence arbitrary joint determinant tests transfer with the corresponding known corrections.

## Criteria and scope

* An affine orbit $B_x x$ satisfies (1) with $D=1$. This is testable by comparing $|B_x|/|P_x|$ with $3^{\dim M_x-1}$ for the degree-one span. The latter counts the points in the affine hull, which contains the orbit.
* If $K=I_xJ$ has $K^c=0$ for bounded $c$, filter every space $V$ by $K^jV$ starting with $V$ itself. The action of $1+K$ raises this filtration after subtracting the identity. Tensor words inherit a filtration of levels $0$ through $r=a(c-1)$. The [degree argument for triangular orbits](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-flags.md) applies directly to $1+K$. Its proof uses only an action trivial on the graded pieces and the prime field. This gives $D=2^{\max(0,r-1)}$. The nilpotence length of $J$ itself is unrestricted.
* For fixed-sign comparison the promise is that the desired determinant product is constant across the nonempty comparison set. If all automorphisms of the flagged diagrams act trivially on their grades, the output diagrams are rigid. In this case an ordinary comparison test followed on positive inputs by one rigid determinant query suffices. Keep the diagram format in the rigid query to preserve uniqueness. The ordinary test can use the bounded-signature packing discussed in [the central quotient note](../FlagQuotientsAndOrthogonalTensorComparison/eighteen-arithmetic.md). The preliminary test also suffices when the equation and rigidity promises are guaranteed only on positive inputs.
* For an unflagged problem, functorial matched flags preserve the entire comparison set. For a promised fixed sign on a known positive pair, any flag marking admitting some comparison preserves that sign. The theorem does not find such markings for arbitrary inputs. It neither proves a degree bound for every residual orbit nor extracts determinants of arbitrary rigid pairs with ordinary decisions.

## A separation between the two orbit degree requirements

Take two spaces of dimension $n+1$ with standard complete flags, $n\ge 3$, and one covariant matrix pin
$$
 x=\operatorname{diag}(I_n,0)
$$
with action $x\mapsto g x h^t$. The two factors of $U$ are upper unitriangular. The full orbit consists of matrices with last row and column zero and top block $C_+ C_-$ for an upper unitriangular $C_+$ and a lower unitriangular $C_-$. The stabilizer $P_x$ has top blocks equal to the identity and arbitrary final columns above the diagonal, since opposite unitriangular groups intersect trivially. Its order is $3^{2n}$ and $P_x-1$ is a right ideal with $(P_x-1)J=0$. Our criterion applies with $D=1$.

Nevertheless every system of polynomial equations over $k$ cutting out $Ux$ on rational points needs degree greater than $\lfloor (n-2)/2\rfloor$. To see this, restrict the top block to the affine family
$$
 \begin{pmatrix}1+z & e_1^t\\ e_{n-1}& C(t)\end{pmatrix},
 \qquad C(t)=I_{n-1}+\sum_{i=1}^{n-2} t_i E_{i,i+1}.
$$
The determinant condition gives the necessary equality
$$
 z=e_1^t C(t)^{-1}e_{n-1}=(-1)^{n-2}\prod_i t_i .
$$
It suffices by the factorization
$$
 \begin{pmatrix}1&e_1^t\\0&C(t)\end{pmatrix}
 \begin{pmatrix}1&0\\C(t)^{-1}e_{n-1}&I_{n-1}\end{pmatrix}.
$$
Write $m=n-2$ and restrict further to $t_i,z\in\{1,-1\}$. A degree $d$ equation vanishing on the orbit restricts to $f_0(t)+z f_1(t)$ with multilinear degrees at most $d$ and $d-1$, respectively. On substituting the required value of $z$, multiplication by $\prod_i t_i$ complements every monomial support. If $2d\le m$, the resulting supports from $f_1$ have sizes at least $m-d+1>d$. They cannot cancel those from $f_0$. Squarefree monomials are linearly independent on this cube, by the invertible two-point evaluation matrix in each variable. Both polynomials vanish identically there. Hence the equation also vanishes at every wrong sign of $z$ on this cube, proving the lower bound.

The same example allows arbitrary common block size $b$ by replacing the $n+1$ lines by blocks of size $b$ and the pin by $\operatorname{diag}(I_{nb},0_b)$. For the degree argument vary only the first coordinate in each of the first $n$ blocks, leaving the other coordinates fixed with identity matrix. Determinant necessity and the embedded factorization remain valid. The lower bound concerns the full-orbit equation method alone.

## A second criterion using both module structures

There is a different sufficient condition which needs no orbit degree hypothesis. In this section take a presentation where each individual word is either entirely covariant or entirely contravariant. Different words may have different variances. One can always use the all-covariant presentation above, but the choice of presentation affects the hypothesis.

Write
$$
 I_x^R=(P_x-1)A,\qquad I_x^L=A(P_x-1)
$$
where products of sets denote linear spans. Suppose on each side that
$$
 P_x=1+(I_x^R\cap I_x^L). \tag{3}
$$
This is polynomially testable by the same algebra subgroup generator test as before. The stabilizer procedure works with duals by reversing levels on dual slots. Under (3) we again obtain the exact graded comparison set with unique auxiliary maps, at arbitrary height.

Use two augmented modules $Q_x^R=A/I_x^R$ on the right and $Q_x^L=A/I_x^L$ on the left. The points to encode are
$$
 (q_R,q_L,w)=([t]_R,[t^{-1}]_L,\rho(t^{-1})x),\qquad t\in U .
$$
The two labels together determine $w$. Indeed two possible $t$ differ by left multiplication by an element of both $1+I_x^R$ and $1+I_x^L$, hence of $P_x$.

We show that this set on the two augmentation-one slices admits equations of degree at most $2a$ in the labels and affine linear in $w$. Use linear lifts $r,s\in A$ of $q_R,q_L$ respectively. First impose
$$
 rs-1\in I_x^R+I_x^L .
$$
This is necessary since at any point in the set we have $r=b_R t$ and $s=t^{-1}b_L$ with $b_R\in 1+I_x^R$ and $b_L\in 1+I_x^L$. It also suffices for compatibility of the two labels. Use a fixed linear splitting of the sum, extended linearly to all of $A$, to write $rs-1=i+j$ on this locus with $i\in I_x^R$, $j\in I_x^L$. Both decompositions
$$
 rs=(1+i)\big(1+(1+i)^{-1}j\big)
   =\big(1+i(1+j)^{-1}\big)(1+j)
$$
factor into the indicated right and left subgroups. For any such factorization $rs=b_R b_L$, the element $t=b_R^{-1}r=b_Ls^{-1}$ realizes the labels.

For each covariant word use the first factorization. Writing $r^{\otimes}$ for the indicated word action on that summand, the equation is
$$
 r^{\otimes} w_{\rm cov}=(1+i)^{\otimes} x_{\rm cov}.
$$
For each contravariant word use the second factorization. Since the action of $t^{-1}$ on duals is by $t^\top$, impose
$$
 (s^\top)^{\otimes} w_{\rm dual}=((1+j)^\top)^{\otimes}x_{\rm dual}.
$$
Both computations give the same required data vector because any two choices of $t$ give the same vector by (3). These equations have the claimed degrees and determine every component of $w$.

Mark the span of $\nu_{2a}(q_R,q_L)\otimes (1,w)$ over these points, using the direct sum of the two labels. It is computed by span closure from the identity point under the linear actions induced by
$$
 (q_R,q_L,w)\longmapsto(q_R u,u^{-1}q_L,\rho(u^{-1})w).
$$
The displayed equations linearize on the lifted vectors, so membership of a lifted point in the span is equivalent to membership in the set on the two slices. This includes the compatibility test, using the constant coordinate of $(1,w)$.

Use the same forced diagram as before with both modules and the new span. A true comparison $u l$ induces the two maps
$$
 [r]_R\longmapsto [u l r l^{-1}]_R,\qquad
 [s]_L\longmapsto [l s l^{-1}u^{-1}]_L
$$
by conjugating the two ideals. The point for $t$ goes to the point for $u l t l^{-1}$ with data transformed by $l$. Conversely an output comparison takes the identity point to a lifted point of the target, hence to the point for some $u\in U$. Its data equation says $\rho(l)x=\rho(u^{-1})y$. The two maps are determined by the images of the identity classes by the module laws, so this comparison comes from $u l$. Changing $u$ by a left factor in $P_y$ preserves both maps. This proves the assertion.

For an example where both modules help, take two spaces of dimension $2n$ with upper unitriangular changes of splitting and one covariant matrix pin supported on the even coordinates, where it is $I_n$. Preservation forces each factor to preserve the even subspace, by the image spaces of the matrix and its transpose. The restrictions there must be the identity by opposite triangularity. Thus $P_x-1$ consists of the two strict triangular matrices with even columns zero, a left ideal. In particular (3) holds. The generated right ideal contains all strict triangular matrix units between even coordinates, since an odd index lies strictly between each pair. The orbit under $1+I_x^R$ restricted to matrices supported on the even coordinates therefore contains all the upper times lower unitriangular products there. Conversely the even submatrix of every orbit element is such a product by matrix multiplication. The preceding degree lower bound applies to this orbit. Taking a disjoint second copy in the dual spaces with reversed order gives the same obstruction for $1+I_x^L$. Indeed inverse transpose followed by order reversal identifies the triangular groups, and the underlying transpose with reversal exchanges left and right ideals. The stabilizers on the two copies are independent, so their two-sided intersections still satisfy (3). In this presentation neither one-sided orbit has a bounded equation degree, while the combined criterion applies.

## Mixed words without separate dual vertices

Under (3) there is no need to separate the dual vertices for tensor words of arity at most three. This matters since changing the vertices can change the hypothesis. Use the original $U$ and compute $P_x$ on mixed words by the same total-level method with reversed dual flags. The linear action for span closure uses the actual inverse transpose on dual slots. The only degree issue is cutting out the lifted points.

Identify a mixed word with a map $x_0$ from the tensor product of its input slots to the tensor product of its output slots. For a matrix tuple $a$ let $a_{\rm in}$ and $a_{\rm out}$ be its tensor actions on these two products. The tested component $w_0$ satisfies
$$
        r_{\rm out} w_0 s_{\rm in}
             =(b_R)_{\rm out} x_0 (b_L)_{\rm in}
$$
where $r=b_Rt,\ s=t^{-1}b_L$, since $w_0=(t^{-1})_{\rm out}x_0 t_{\rm in}$. Keep the linear splitting $rs-1=i+j$ used above. For one output slot choose $b_L=1+j$ and
$$
       b_R=1+i(1+j)^{-1}=p+i,\qquad p=1-ij(1+j)^{-1}.
$$
The term $ij(1+j)^{-1}$ belongs to the right ideal by $i$, and to the left ideal since $j(1+j)^{-1}=(1+j)^{-1}j$ belongs to it. Hence $p\in P_x$ by (3). Move $p$ through $x_0$ and use $p(1+j)=1+j-ij$. The right side becomes
$$
             x_0(1+j-ij)_{\rm in}
                     +i_{\rm out}x_0(1+j)_{\rm in}.
$$
For one input slot choose $b_R=1+i$ and write $b_L=1+(1+i)^{-1}j=p+j$ with $p=1-(1+i)^{-1}ij$. Again $p\in P_x$, since $(1+i)^{-1}i=i(1+i)^{-1}$. The right side is now
$$
             (1+i-ij)_{\rm out}x_0
                        +(1+i)_{\rm out}x_0 j_{\rm in}.
$$
The use of exactly one slot on the expanded side justifies linear expansion of that action. These two cases cover every mixed word of arity at most three, and in fact every mixed word with a singleton side. Each equation is affine linear in $w$ and has label degree at most $4a$ because $i,j$ have label degree at most two. Since $r,s$ are invertible on the slices, the equations force the indicated $w$ for every compatible pair of labels. Different factorizations give the same $w$ by (3). Use $\nu_{4a}$ in place of $\nu_{2a}$ in the preceding span construction. This proves exact elimination under the original two-sided ideal test for linear maps, bilinear maps and three-tensors of any variance.

## A relaxation of (3) for covariant words

Let $B=1+(I_x^R\cap I_x^L)$ without assuming (3). The same pair of modules works whenever **all words are covariant and $[B:P_x]$ is bounded by a fixed constant $c$** on each side. This test is polynomial since $|B|$ follows from the intersection dimension and $|P_x|$ from sifting. Here is the change to the proof.

A compatible label pair has the choices $Bt$ for its underlying element. Thus the allowed data vectors are exactly $\rho(t^{-1}) Bx$. With the first factorization, $r=(1+i)t$, this is equivalent to
$$
                   \rho(r)w\in \{ \rho(1+i)v : v\in Bx \}.
$$
For every selection of one coordinate from each vector $\rho(r)w-\rho(1+i)v$ with $v\in Bx$, impose that the product of the selected entries be zero. These equations are equivalent to membership since a nonzero vector has a nonzero coordinate. Their label degree is at most $2ac$ and data degree at most $c$. The orbit for the proof has at most $c$ elements. The lifted span can be computed directly by the same generator closure from the identity point using $\nu_{2ac}(q_R,q_L)\otimes\nu_c(w)$. The equations, including compatibility, are linear on these lifted vectors, proving exact point recovery.

For the converse on comparisons, apply the marked span to the identity point of the source. Its target labels and data come from some common $u$ by point recovery. Thus $u l$ is a comparison inducing both module maps. Conversely any two genuine comparisons of the same grades differ on the left by $P_y$, so the module maps are still unique. The grade image and all determinant corrections follow as before. This bound uses only the index of $P_x$ in the intersection subgroup. The two one-sided indices can both grow without bound.
