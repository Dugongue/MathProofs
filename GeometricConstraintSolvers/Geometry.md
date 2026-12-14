# Small quivers, derived equations and polynomial size over the integers

## 1. The results

Use finite free modules over a commutative ring $R$. At every vertex of a quiver choose one line subbundle of the given module. Here and below a subbundle has locally free quotient. For every arrow require that its linear map send the source line into the target line. The resulting **line scheme** is the ordinary quiver Grassmannian for subrank one everywhere. On the product of the ambient projective spaces each arrow gives a section of the dual source line tensored with the target quotient. We also track the **Koszul complex of all these sections**, in nonpositive degrees with functions in degree zero. It records redundant equations as well as the ordinary scheme.

We prove four statements.

1. A system of polynomial equations given by an arithmetic circuit is realized on a specified open chart of a bipartite line scheme of maximum graph degree three, with vertex dimensions at most three. The construction has linear size in the circuit including wire occurrences. On this chart the Koszul complex agrees up to quasi-isomorphism with that of the input equations, with arbitrary coefficient base change. Thus it preserves the explicit derived zero locus in characteristic zero. Over general rings the statement is about Koszul complexes and their products.
2. Boolean circuits can be treated on the **entire** projective scheme. Moreover the perfect matchings of any cubic bipartite graph themselves form an entire transverse line scheme over $\mathbf Z$. This gives exact counting hardness even with smooth zero-dimensional fibres, expected dimension zero and rank-one arrows.
3. Over every base ring, any quiver Grassmannian for any prescribed subrank vector on a finite quiver becomes an entire common invariant subspace scheme for **two matrices of polynomial size**. The centralizer is scalar universally. For the discrete examples the matrices have entries in $\{0,1,-1\}$ over $\mathbf Z$. This last transformation preserves the ordinary scheme, without any claim about its ambient obstruction theory.
4. An entire zero scheme on a finite product of projective spaces given by multihomogeneous arithmetic circuits has such a pair of polynomial size, independently of formal degree. This includes sparse polynomials with binary exponents.

For prior quiver universality see [Reineke](https://arxiv.org/abs/1204.5730), [Hille](https://arxiv.org/abs/1505.06008) and [Lorscheid and Weist](https://arxiv.org/abs/1706.00860). The quantitative point here is to avoid exponential rank labels when passing to one pair. For background on derived zero loci and virtual classes see [Khan](https://arxiv.org/abs/1909.01332).

## 2. Arithmetic circuits with the original obstruction complex

Write a scalar wire as a line $[1:x]$ in $R^2$ on the standard chart. Wires are sinks. Each gate is a source with one arrow per incident wire. For a two-input gate take a source line $[a:b:c]$ in $R^3$. The table lists the images of its generating vector, each required to belong to the indicated line.

| Gate | Wire $x$ | Wire $y$ | Wire $z$ |
|---|---|---|---|
| $z=x+y$ | $(a,b)$ | $(a,c)$ | $(a,b+c)$ |
| $z=x-y$ | $(a,b)$ | $(a,c)$ | $(a,b-c)$ |
| $z=xy$ | $(a,b)$ | $(b,c)$ | $(a,c)$ |

A constant $u$ is imposed by a one-dimensional source sending $1$ to $(1,u)$. Use this also for a required output zero. If a value has many uses, give each incident gate a separate wire and join the copies by a tree of equality conditions. For example join consecutive wires in a chain, using one source line in $R^2$ with two identity arrows per consecutive pair. This ensures degree at most three and avoids parallel edges even for $x^2$. Include a wire also for each unused input.

On the chart of finite wires all gate source lines lie in $a\ne0$. Indeed an initial zero coordinate forces each subsequent coordinate zero at every geometric point. Equality sources also have finite coordinate. Normalize $a=1$. The first two equations eliminate $b,c$ in order, even for multiplication where they are $b=x$, $c=by$. The third equation gives the indicated output. The equality sources eliminate their own coordinates and all duplicate wires, retaining one variable per original value. Constants and gate outputs can now be eliminated in circuit order, leaving exactly the requested output equations in the original inputs. A circuit with $n$ inputs and $m$ required equations therefore has expected dimension $n-m$ in this presentation.

Here is the full complex calculation. For an eliminable equation $v-h$ with $h$ independent of $v$, subtract multiples of this equation from every other equation to replace $v$ there by $h$. The changes are invertible elementary operations on the Koszul generators. The complex for $v-h$ resolves the coefficient ring with $v=h$ because the polynomial is monic. Tensoring with the remaining bounded free Koszul complex preserves this quasi-isomorphism. The same proof works after every change of coefficient ring. Iteration proves statement 1. It retains the Jacobian complex as well, since each elimination splits off an identity pair after restricting to the ordinary zero scheme. Thus the relative tangent and obstruction spaces for these equations are the kernel and cokernel of the original Jacobian. For instance the equations $x^2,x^3$ leave the Koszul complex of $x^2,0$, with a genuine degree $-1$ homology copy of $R[x]/(x^2)$.

This yields a geometric solvability criterion in either direction. Over an algebraically closed field a point at which the arrow differential is surjective gives a solution smooth of the predicted relative dimension, and conversely for a solution with full row rank Jacobian. Over a complete discrete valuation ring such a residue point in the chart lifts by successively solving the linear correction equations modulo powers of the uniformizer. The finite coordinates converge and polynomial identities pass to the limit. No global implication from local solutions is used.

## 3. Eliminating the boundary for Boolean circuits

Use arbitrary Boolean circuits with independent inputs, constants, AND and NOT. Translate the gates to multiplication and subtraction from one. Force the final output to equal one. For each input line $x$ impose $x(x-1)=0$ as follows. Make an auxiliary wire $y$ identified with $x$ under the projective automorphism $(a,b)\mapsto(a,b-a)$ by a two-arrow equality source with the second map modified accordingly. Use the multiplication gate on $x,y$ with output wire fixed at zero. All copy relations still give actual projective equalities, including at infinity.

If $x$ is infinite at a geometric point, so is $y$. The first two multiplication arrows then give $a=b=0$, while the fixed output gives $c=0$, impossible. Thus every input is finite. Gate by gate, finite inputs force the source finite by the first two arrows, and then the output is finite since the output pair starts with $a$. Hence the open chart is the whole scheme, because its complement has no geometric point. The elimination proof now applies over $\mathbf Z$. The input coordinate ring before testing the output is a product of copies of $\mathbf Z$, indexed by assignments, by the comaximal factors $x$ and $x-1$ in each Boolean equation. Testing the output retains exactly the satisfying factors. Thus the whole scheme is the disjoint union of one base copy per satisfying assignment, universally. The output equation can give excess obstruction even though the ordinary scheme is smooth.

In particular one obtains a parsimonious encoding of counting accepting witnesses for any polynomial-time Boolean verifier at any fixed instance. Use the standard polynomial-size circuit obtained by unrolling the verifier for its polynomial time bound, with witness bits as the only free inputs. This proves NP-hardness of nonemptiness and #P-hardness of exact counting by the definitions with fixed polynomial witness lengths. All matrices here have entries $0,\pm1$.

## 4. A transverse counting theorem

Let $\Gamma=(A,B,E)$ be a simple cubic bipartite graph with $n$ vertices on each side. Orient the edges from $A$ to $B$. Give each $i\in A$ a free module of rank three with coordinates indexed by its incident edges. Give each $j\in B$ rank two and label its incident edges bijectively by $(1,0),(0,1),(1,1)$. Write $v_{je}$ for that label. Use the rank-one arrow $u\mapsto u_e v_{je}$ along edge $e=ij$.

At a geometric point the arrow condition says that the coordinate $u_e$ vanishes at $i$ or the line at $j$ equals the label for $e$. At most two coordinates can vanish at each source. At most one label can equal each target line, in every characteristic. There are $3n$ edges and total capacity $2n+n$. Therefore every condition is met in exactly one way, with all capacities attained. The edges with nonvanishing source coordinate give a perfect matching. Conversely each matching prescribes coordinate axes at the sources and the matched labels at the targets.

On the neighborhood of any such assignment where the matched coordinates and unmatched target determinants are units in local frames, the equations impose exactly the matched target lines and vanishing of all unmatched source coordinates. These are independent parameters on the projective factors. Each neighborhood is thus one copy of $\operatorname{Spec}\mathbf Z$ on the zero scheme, and the copies cover it disjointly by the argument on geometric points. The Koszul complex has no negative homology. For arbitrary base change the same coordinates work. In particular the ordinary degree, the number of rational points over any finite field, and the virtual degree of the displayed presentation all equal the permanent of the bipartite adjacency matrix. Exact counting on this family is #P-complete under polynomial-time counting reductions by [Dagum and Luby](https://www.sciencedirect.com/science/article/pii/0304397592902347).

The virtual count has a further use. Over any field replace the arrows by **arbitrary** linear maps with the same dimensions. On the ambient product of projective spaces let $h_i,k_j$ be the hyperplane classes. Each arrow imposes a section of a line bundle of class $h_i+k_j$. The top Chern number of the sum is

$$
 [\textstyle\prod_i h_i^2\prod_j k_j]\ \prod_{ij\in E}(h_i+k_j)
 =\#\{\text{perfect matchings of }\Gamma\}.
$$

Indeed the factors contributing $k_j$ must form a matching. Hall's theorem makes the number positive, as counting edges out of any subset of $A$ gives the required neighborhood inequality. Consequently **every** assignment of arrow matrices admits compatible lines over the algebraic closure. Otherwise a nowhere vanishing section would give a trivial line subbundle with locally free quotient and force the top Chern class to vanish. If the solution scheme is zero-dimensional its length equals that same number, since a system of parameters in a regular local ring is a regular sequence and the zero section formula applies. This gives a generic exact count as well. In the affine parameter space the image of the closed locus of solutions where the arrow Jacobian in the projective variables fails full rank is closed by properness. The explicit example lies outside that image. This argument works in all characteristics.

## 5. Two matrices of polynomial size

Take any finite quiver on $s\ge1$ vertices with modules $V_i$ of positive ranks $n_i$. Use explicit matrices, counting the dimensions themselves in the input size. We give the construction over $R$.

**Equalizing the requested ranks.** Suppose the requested subranks are $0\le b_i\le n_i$. Set $m=\max(1,b_1,\ldots,b_s)$ and replace $V_i$ by $\widehat V_i=V_i\oplus R^{m-b_i}$. Extend each arrow by zero on the new summand with image in the original target. Require containment of the new summands by adding a single vertex $F=R$ of prescribed subrank one, with arrows to all the new basis vectors. A rank-$m$ subbundle containing this summand is exactly the direct sum of the summand and a rank-$b_i$ subbundle of $V_i$. This follows by projecting off the summand, with locally free quotient unchanged. Thus the new uniform rank problem is equivalent to the original.

**The rank constraints.** For each $i<j$ add a vertex $\widehat V_i\otimes\widehat V_j$ with all coordinate contractions onto $\widehat V_i$ and $\widehat V_j$ as arrows. Let $r_i,t_{ij}$ be the respective subranks on a geometric fibre. The contractions force the corresponding subspace into the tensor product of the two selected subspaces by splitting each one in its ambient space. This argument works for subbundles as well. Consequently $t_{ij}\le r_i r_j$. Impose just the two totals

$$
 \sum_i r_i=sm,\qquad \sum_{i<j}t_{ij}=m^2\binom{s}{2}.
$$

Indeed $\sum_{i<j} r_i r_j=(s^2m^2-\sum_i r_i^2)/2\le m^2\binom{s}{2}$, with equality only for $r_i=m$ for all $i$. Then every tensor subbundle is forced to be the full tensor product, since an inclusion of subbundles of equal ranks is equality. Conversely these tensor products work. The pointwise rank conclusion suffices on arbitrary tests because ranks are locally constant.

**Common weights.** Each vertex in one of the two groups will contribute the same weight times its subrank. To do this replace each vertex by two copies with arrows in both directions given by identity maps, and use the first copy for all original arrows, except that a loop goes from the first to the second copy. Leave $F$ outside these groups. These copies select equal subbundles. For a group of $k$ vertices choose $k$ disjoint pairs of distinct primes $p,p'$ with common sum, all primes exceeding a prescribed lower bound $L$. Thus the sums of the two weights $(p-1)+(p'-1)$ are equal within the group. Use a different prime for every copy. The primes can be chosen of size polynomial in $k+L+2$. In fact among primes in $(X,2X]$ with $X>L$ there are $\gg X/\log X$ choices for large $X$ by the prime number theorem. The unordered pairs fall into at most $4X$ sums, so some sum has $\gg X/(\log X)^2$ pairs, automatically disjoint since one summand determines the other. Doubling $X$ and enumerating primes and pairs deterministically suffices in polynomial time. Only a fixed number of groups is needed.

Make the first common weight $w$ large enough for the arrow slots described below. In the second group take the primes above all previous primes, again large enough for the slots, and ensure the common weight $W>w\sum_i\operatorname{rk}\widehat V_i$. Omit this group if empty. Assign $F$ a fresh prime weight (prime minus one) $J$ greater than the entire weighted ambient dimension of the two groups and large enough for its arrow slots. Seek total rank

$$
 d=J+wsm+Wm^2\binom{s}{2}
$$

with the last term omitted when appropriate. The rank forces the full subbundle at $F$. After subtracting $J$, reduction modulo $W$ forces the first total and division gives the second. When the second group is empty just divide by $w$. Finally add a single rank-one anchor vertex with arrows sending its basis to the basis vectors of every copy and of $F$. Give it a new prime with weight greater than $d$ and enough slots. It must have subrank zero and forces every endomorphism of the representation to be scalar. All dimensions, arrow counts, thresholds and chosen primes stay polynomial since there are only two common weights, $F$ and the anchor. The two singleton primes can also be found by doubling and trial division.

**Encoding the arrows.** Index the new vertices by $a$ and write their modules as $U_a$ with assigned primes $p_a$. Use

$$
 C_a=\mathbf Z[t]/(1+t+\cdots+t^{p_a-1}),\qquad H=\bigoplus_a U_a\otimes_{\mathbf Z} C_a .
$$

Let $D$ be multiplication by $t$. The diagonal block of $T$ sends the last power-basis coordinate to the first and kills the others. For all arrows from $a$ to a fixed different $b$, give each arrow its own input power-basis position of $C_a$. The block $T_{ba}$ applies each arrow to that input and adds its output into the first position of $C_b$. Thus $p_a-1$ need only bound the maximum number of arrows to any one target. The slots can be determined before the primes. No two arrows add into the same matrix entry, so entries remain in $0,\pm1$ if the input has this property.

For completeness the summands are cut out by integral polynomials in $D$. In a common quotient for two distinct cyclotomic factors one has $t^{p_a}=t^{p_b}=1$, hence $t=1$ and both primes vanish, giving the zero ring. Apply the Chinese remainder theorem. After projection to one summand, the operators $D^uT_{aa}D^v$, for $0\le u,v<p_a-1$, span all matrix units on the power-basis factor integrally. The output columns $D^u(1)$ are that basis, and the rows picking the last coefficient after $D^v$ form a unimodular system by their antitriangular pattern with ones on the antidiagonal.

It follows that a common invariant subbundle is uniquely a sum of subbundles tensored with the respective $C_a$. Indeed the idempotents split the bundle and its quotient, and the matrix units identify all positions within a block. The off-diagonal blocks then impose exactly the original arrows one input at a time. The same argument for commuting endomorphisms recovers the endomorphisms of the quiver representation, hence just the scalars. The weighted rank arguments above now prove the claimed functorial identification over every test scheme. This includes nilpotents.

**Complexity corollary.** For every fixed finite field, deciding whether two matrices have a common invariant subspace of a specified dimension over that field is NP-complete. Counting such subspaces is #P-complete under parsimonious reductions. Hardness already holds with entries from $0,\pm1$, universally scalar centralizer and a finite split scheme of solutions. Indeed apply Section 3 and this construction. For membership guess a reduced row echelon matrix for the subspace in a fixed unique encoding and check invariance by linear algebra. Every subspace has exactly one such form. This concerns exactly two supplied endomorphisms, with the dimension part of the input.

Over $\mathbf C$ the stable bundle comparison for a pair gives the corresponding consequence on any fixed smooth connected polarized projective surface. With $N=\operatorname{rk}H$ it uses a slope-stable source of rank $3N+2$ and stable targets of rank $3(N-d)+2$ with the same fixed determinant of least positive degree. Thus the ordinary projective examples occur as entire Quot and generalized Brill–Noether loci of polynomially bounded ranks. This last assertion invokes the separate surface comparison theorem. It bounds ranks, without claiming a polynomial-time construction of explicit equations for sheaf moduli. The transverse virtual counts concern the original arrow sections alone.

## 6. Entire projective zero schemes from homogeneous circuits

**Theorem.** Let homogeneous equations on $\mathbf P^n_R$ be represented by a syntactically homogeneous arithmetic circuit. Input coordinates have degree one, constants degree zero, products add degrees, and both operands of an addition or subtraction must have the same degree. There is a polynomial-size pair as in Section 5 for which the specified rank invariant scheme is the **entire projective zero scheme**. Size is polynomial in $n+1$ and the circuit length including occurrences and constant data, even if the degrees are exponential. There is no chosen affine chart. Sparse homogeneous equations with binary exponents are included by repeated squaring. For integral constants one may use only $0,\pm1$ in the final pair by binary arithmetic in degree zero.

**Proof.** Start from a single line in $R^{n+1}$. Write a local generator as $x=(x_0,\ldots,x_n)$. For a gate $g$ of degree $e$ we realize a line with vector

$$
 (P_e(x),g(x)),\qquad P_e(x)=(x_0^e,\ldots,x_n^e).
$$

Take $x_i^0=1$ identically. On each coordinate chart the power vector has a unit coordinate, so even when $g$ vanishes this tuple defines a line subbundle. Rescaling $x$ rescales the whole tuple by one unit. All gate vertices have ambient rank $n+2$. All subranks in this construction are one, apart from one common vertex of ambient rank one and subrank zero used to impose linear equations. Send a linear functional to that vertex when it is required to vanish on a line.

A coordinate gate is forced by the arrow $x\mapsto(x,x_i)$ from the input. A constant gate is forced by an arrow from a separate vertex of ambient rank and subrank one with the specified constant vector $(P_0,u)$. In each case a subbundle containing a subbundle of the same rank must equal it.

For multiplication use an auxiliary tensor vertex selecting the product line of the two operand lines by coordinate contractions as in Section 5. If the same operand is used twice, impose the projections using each tensor factor. The linear arrow from the tensor space which takes the products of corresponding coordinates on pure tensors now forces the output. The first $n+1$ entries give exactly $P_{e+f}$ for operand degrees $e,f$.

For addition or subtraction use an auxiliary line in the direct sum of the two operand spaces. Require its two projections to lie in the given operand lines. Require equality between the corresponding first $n+1$ coordinates of both projections via linear equations. Locally each projection of a generator is a multiple of its specified input vector, and the two multiples agree because $P_e$ has a unit coordinate. This common multiple must be a unit locally because the auxiliary line is a subbundle. Thus the auxiliary line is forced, and the arrow keeping the first power vector and taking the sum or difference of the two last entries forces the required output. This also works for repeated operands or degree zero.

Finally impose zero on each designated last coordinate. All auxiliary choices were unique and the formulas work on nonreduced tests. The original line is inverse to this construction by projection. Only polynomially many linear maps and coordinates were used, with no enumeration of high-degree monomials or powers. Apply Section 5. This argument preserves ordinary scheme structure. It differs from Section 2, where the actual list of equations is also controlled.

For example the length-$2^k$ zero scheme of $X^{2^k}=0$ in the projective line has such a description using $k$ squarings before conversion to two matrices. Base-changing $X^{2^k}-tY^{2^k}=0$ in the same construction realizes the full collision family as well.


## 7. Arbitrarily many projective factors at polynomial cost

The construction of Section 6 works for any number of projective factors, still in polynomial size for syntactically multihomogeneous circuits. The potential difficulty is retaining a list of coordinates with no common zero for every intermediate multidegree, without forming the full Segre embedding. The following fixed algebra handles all multidegrees simultaneously.

Let the factors be $\mathbf P^{n_i}$ and let $B=\sum_i n_i$. Choose two distinct primes $p,q>B$ with $p,q=O(B+1)$ by Bertrand's postulate. Set $M=pq$ and let

$$
 A=R[t]/(t^M-1),\qquad P_i(t)=\sum_{j=0}^{n_i}x_{ij}t^j .
$$

For a local tuple of line generators $x_i$ and a multidegree $e=(e_i)$ use as the power vector the $M$ coefficients of

$$
 P_e=\prod_i P_i(t)^{e_i}\quad\text{in }A.
$$

In every geometric fibre there are at least $\min(p,q)>B$ distinct roots of $t^M-1$, even in characteristics dividing $M$. Each $P_i$ is nonzero and the total number of roots of all these polynomials is at most $B$. At a remaining root every $P_e$ is nonzero. Consequently the coefficient vector is unimodular locally on the base, even with nilpotents. Under a change of the generators it has the prescribed multihomogeneous scaling.

Use this vector in all gate lines. Coordinates still come from linear maps by padding the coefficient vector of $P_i$. Constants use the vector of the algebra unit. At a product gate apply cyclic convolution to the two power vectors, using the bilinear multiplication of $A$, and multiply the last coordinates separately. The arrow from the tensor vertex is linear with entries zero and one, as each ordered pair of basis elements contributes to just one basis element. At a sum gate use the equality of the two power vectors exactly as before. The proof of Section 6 carries through and the ambient gate dimensions are just $M+1$. This also works for sparse multihomogeneous equations with binary exponents. The input size counts the sum of the ambient dimensions and the explicit circuit data.

**Affine evaluation variant.** Suppose instead that each line is the image of an idempotent matrix $E_i$ with trace one and vanishing two-by-two minors. For any multihomogeneous equation $f$ it suffices to evaluate it once on the inputs $E_i(1,t,\ldots,t^{n_i})^{\mathsf t}$ over $A$ and set the $M$ coefficients equal to zero. Indeed locally each input is a chosen line generator times a polynomial of degree at most $n_i$ with unimodular coefficient vector, by the retraction onto that line. The result of evaluation is the value on local generators multiplied by a unimodular vector as above. Its coefficients therefore generate exactly the same ideal. For an open condition these coefficients may likewise be used to test nonvanishing. This gives polynomial circuit overhead without a bound on the number of projective factors.

Run the accompanying GeometryChecks.py with Python 3 and assertions enabled for finite checks of the gates, the Boolean boundary, the matching example and the rank argument.
