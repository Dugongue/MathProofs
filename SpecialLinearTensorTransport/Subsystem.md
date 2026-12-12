# Recovering a tensor subsystem when all automorphism derivatives are scalar

**Result.** Over each fixed finite field a deterministic raw-input test gives a polynomial-time Turing reduction of simultaneous determinant recovery to ordinary tensor isomorphism. It succeeds on families with all the following properties together.

* The geometric stabilizer, including its scheme structure, consists only of the two scalar parameters. No order of the automorphism derivatives of the full tensor splits any of the three modes.
* Every nonzero geometric contraction on the chosen label mode has the same rank, and all pair adjoint algebras are scalar.
* On a tensor computed from the entries a prescribed power of the characteristic reveals a block decomposition. All three dimensions can be divisible by the multiplicative group order, with every determinant triple realized uniquely on a suitable change of bases.

The argument reconstructs a symmetric-power presentation by linear equations and then removes some of its relations in a way preserved by every comparison. This is an informal sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). It does not settle arbitrary inputs.

## 1. Reading a symmetric-power presentation

Let $k=\mathbb F_q$ have characteristic $p$. Write $U$ for a label space of dimension $n\ge3$. The symmetric algebra is the ordinary polynomial algebra with formal generators $x_1,\ldots,x_n$ a basis of $U$. Let $d\ge2$ and $H\subseteq S^d U$. Consider the bilinear map
$$
A_H:U\times S^{d-1} U\to S^d U/H,\qquad (x,y)\longmapsto xy\bmod H .
$$
Assume the multiplication $U\otimes H\to S^{d+1}U$ is injective. This is the condition of having no linear syzygies among the defining relations.

**Reconstruction lemma.** The presentation is recoverable from a raw bilinear map $A:U\times Y\to Z$ isomorphic to $A_H$, up to the change of label coordinates and a scalar on the second space. Every comparison of two such tensors is induced by a label change $f$ sending $H$ onto $H'$ under $S^d f$, a scalar times $S^{d-1}f$ on the second input and the same scalar times the induced output map. For the displayed presentations this description holds over arbitrary commutative $k$-algebras.

**Proof.** Define
$$
\partial:\bigwedge^2 U\otimes Y\to U\otimes Z,\qquad
(a\wedge b)\otimes y\longmapsto a\otimes A(b,y)-b\otimes A(a,y).
$$
Inside $U\otimes Y$ take $K$ spanned by the contractions of $\ker\partial$ by $U^*$. Equivalently embed the exterior square by $a\wedge b\mapsto a\otimes b-b\otimes a$ and contract the first slot. This works in characteristic two too.

In the displayed presentation $K$ is exactly the kernel of **ordinary** multiplication $M:U\otimes S^{d-1}U\to S^d U$, before quotienting by $H$. Indeed the image of a kernel tensor under $1\otimes M$ belongs to $U\otimes H$. Its product in $S^{d+1} U$ vanishes by antisymmetry, so the image itself is zero by the hypothesis. This gives $K\subseteq\ker M$.

For the converse, $\ker M$ is spanned by $a\otimes bm-b\otimes am$ for distinct basis vectors $a,b$ and monomials $m$ of degree $d-2$. Grouping the basis elements by their product monomial proves this directly. With $c$ a third basis vector the tensor
$$
 (c\wedge a)\otimes bm+(a\wedge b)\otimes cm+(b\wedge c)\otimes am
$$
lies in $\ker\partial$ and contracts to the required element at the dual of $c$.

Now solve for $\psi:Y\to S^{d-1}U$ such that $M(1\otimes\psi)$ kills $K$. The space of solutions in the presentation is exactly the scalars. In fact $a\psi(bm)=b\psi(am)$ implies that $\psi(am)$ is divisible by $a$ and that the quotient is independent of $a$. This defines a linear operator on degree $d-2$. Writing $abm'$ in two ways gives the same identities for that operator. Descent to degree zero proves the assertion.

Choose a nonzero solution. Its identification sends the kernel of the given map $U\otimes Y\to Z$ to a space whose image under $M$ is $H$. The choice of scalar is immaterial. All constructions are equivariant under change of bases. For a comparison with first map $f$ the induced map on the second inputs, after removing $S^{d-1}f$, satisfies the scalar identities just proved. Multiplication then determines the output since the products span. These kernel, span and multiplication calculations persist over any commutative $k$-algebra by base change from field-linear maps. The divisibility and cancellation arguments use monomials with unit coefficients. This proves the lemma. $\square$

For an algorithm on arbitrary inputs try the degree given by $\dim Y=\binom{n+d-2}{d-1}$, which is unique if it exists. Require surjectivity onto $Z$, a one-dimensional solution space with an invertible generator, and after identifying $Y$ check $\ker M\subseteq\ker A$ as maps on the tensor product. Construct $H$ as above and check absence of linear syzygies. These tests certify the presentation. They are polynomial in explicit size since $\dim S^{d-1}U=\dim Y$, the next two dimensions are at most $n^2\dim Y$, and $d$ is bounded by a polynomial in that dimension.

## 2. Keeping the relations that are powers

For a power $Q=p^a\ge2$ dividing $d$, compute
$$
H_Q=H\cap\operatorname{span}_k\{u^Q:u\in S^{d/Q}U\}.
$$
The second space is spanned by the monomials whose exponents are all divisible by $Q$. Thus this intersection is linear and is carried by $S^d f$ under every comparison. Form the auxiliary tensor $A_{H_Q}$ with **fewer** relations. The label map of every original comparison extends to a comparison of these auxiliary tensors. We need no converse.

Use [the extension-through-order algorithm](Jets.md) on this auxiliary tensor. Specifically take the algebra on $U$ generated by the projected first coefficients of automorphisms congruent to identity over $k[t]/(t^{Q+1})$. Equivalently, write $H_Q=W^{[Q]}$ with $W$ obtained by taking $Q$-th roots in the perfect field and on monomials. Then the space of first coefficients on $U$ is
$$
\{b\in\operatorname{End}_k U : D_b W\subseteq W\}, \tag{1}
$$
where $D_b$ is the polynomial derivation given on degree one by $b$. Indeed $H_Q$ inherits absence of linear syzygies. By Section 1 the label extension condition is preservation of $H_Q$ through the same order. Substitution of $1+tb+\cdots$ in a relation $u^Q$ gives precisely the new term $t^Q(D_bu)^Q$ at that order, with no changes at lower positive orders. Conversely $1+tb$ itself works for $b$ satisfying (1). In particular, when $H_Q$ is the only relation space, every smaller order projects onto all endomorphisms.

**One-mode test.** Compute the unital algebra generated by (1). In the radical-power layers of $U$, require every isotypic part for its semisimple quotient to have $k$-dimension at most $C\log_2(N+2)$ for fixed $C$ and input length $N$. If this succeeds for any $Q$ or mode, all determinant triples of the original pair can be recovered in deterministic polynomial time with ordinary TI queries. All relevant powers may be tried.

To see this, every true comparison transports this algebra by conjugation. Apply [Jets, Section 2](Jets.md) to the transported algebra on the **original** label mode. Only the conjugation property of the algebra was needed there. In brief, expose the central factors by the endomorphism action and quotient maps. Match them and then the bases of their occurrences on each layer, one vector at a time, always retaining the original tensor equations. Each next choice has polynomially many possibilities. In the resulting flags the remaining label entries can be fixed one superdiagonal at a time, from shorter intervals to longer ones. One feasible continuation per orbit point along a single source stabilizer chain suffices. Once the label map is fixed use the ordered matrix comparison procedure of [Classical, Section 6](Classical.md). The source images generate the full determinant subgroup and a base comparison translates it. These are same-field queries by the diagram encoding of [Classical, Section 2](Classical.md). None of these steps counts an extra symmetry of the auxiliary tensor as a symmetry of the original.

## 3. Constant-rank families

Fix $q>2$ and take $n=4s$ with $s\ge3$. Partition the variables into blocks of four. Put $b=2$ in odd characteristic and $b=3$ in characteristic two. In each block choose four pairwise nonproportional nonzero columns $c_i\in k^2$, possible since $q+1\ge4$. Use the direct sum $W\subseteq S^bU$ of the following two-dimensional spaces, one per block $B$,
$$
 \left\{\sum_{i\in B}(\lambda c_i)x_i^b\mid \lambda\in k^{1\times2}\right\}.
$$
Choose $Q=p^a\ge3$, so in characteristic two take $Q\ge4$. Put $d=bQ$. Index the variables cyclically and use
$$
 R=\sum_{i=1}^n x_i^{d-1}x_{i+1}+x_1^{d-1}x_3,\qquad
 H=W^{[Q]}+kR .
$$
We prove the assertions over an algebraic closure as well. The $Q$-power subspace of $H$ is exactly $W^{[Q]}$ by the monomial supports.

**Linear syzygies.** In any relation between elements of $U W^{[Q]}$ and $LR$ for $L$ linear, the coefficient of $x_i^{d-1}x_{i+1}x_j$ for $i\ne1$ and $j\ne i$ forces the coefficient of $x_j$ in $L$ to vanish. Indeed the indicated monomial has a unique variable of exponent $d-1$, the cycle term at $i$ has no extra outgoing term there, and elements of $UW^{[Q]}$ have a variable of exponent at least $d$. Choose such an $i$ for every $j$. Finally multiplication on $U$ times the span of the pure $x_i^d$ is injective by distinctness of the monomials $x_j x_i^d$. This proves the required injectivity on $U\otimes H$.

**No linear factors.** Every nonzero member of $W$ has at least three nonzero coefficients on the powers because a nonzero row kills at most one column of a block. In odd characteristic such a quadratic has polar rank at least three and cannot be a product of two linear forms. In characteristic two a sum of at least three nonzero cubes cannot have a linear factor either. Restrict to three nonzero coordinates. The resulting plane cubic is smooth since its partials are nonzero multiples of the three coordinate squares. A linear times quadratic factorization would have a singular intersection point over the algebraic closure, since the restricted quadratic has a zero on the line. The factorization cannot disappear in the restriction because the restricted polynomial is nonzero. This also rules out linear factors of nonzero members of $W^{[Q]}$ by taking roots.

If $R+F$ for $F\in W^{[Q]}$ had a linear factor, its gradient on that entire hyperplane would span at most a line, by the product rule. The gradient is just that of $R$. On vectors supported on coordinates $4,6$ the only possible nonzero partials are at $5,7$, equal to $x_4^{d-1},x_6^{d-1}$. On vectors supported on $8,10$ they are similarly at $9,11$. The hyperplane contains a nonzero vector on each of the two coordinate planes. Their gradients are nonzero with disjoint supports, impossible.

It follows that for every nonzero geometric $x\in U$ the map $y\mapsto xy\bmod H$ on $S^{d-1}U$ is injective. Thus the rank is constant on the whole projective label space. The tensor is concise as well, since the products span the output and injectivity at each nonzero label excludes either input kernel.

**What the auxiliary derivative gives.** For $D_M W\subseteq W$ all off-diagonal entries of $M$ must be zero. In odd characteristic the coefficient of $x_i x_j$ in a derivative is
$$
2(a_i M_{ji}+a_j M_{ij})
$$
for a coefficient vector $(a_i)$ of $W$. The two evaluations on $W$ are independent by the choice of columns, including across distinct blocks. In characteristic two the monomials $x_i^2 x_j$ immediately force the same conclusion. On the diagonal, preservation of a block means the four coordinate multipliers arise as eigenvalues on the four columns of a single two-by-two matrix. Three distinct eigenlines already force a scalar. Since $b\ne0$ in $k$, the diagonal entries of $M$ are constant on each block, independently. Conversely all such matrices work. The algebra in the one-mode test is therefore the product of $s$ copies of $k$ acting with multiplicity four. The test succeeds from raw entries, without being given these blocks.

For the divisibility refinement of Section 5 we allow one change. Combine two blocks of four into a single block of eight and use the three-dimensional row space with eight columns
$$
 (1,u,v)^{\mathsf T},\qquad u,v\in\{-1,0,1\},\quad (u,v)\ne(0,0)
$$
in odd characteristic. In characteristic two use three distinct elements including zero in place of $-1,0,1$. A line meets this grid in at most three points, so every nonzero row combination on this block has at least five nonzero entries. The columns remain pairwise nonproportional. Thus the no-syzygy, rank and off-diagonal calculations apply unchanged. The algebra is diagonal and contains the independent projections onto all blocks by taking $M$ constant on each block. Each isotypic part over $k$ therefore has dimension at most eight, since a unital subalgebra of a product of copies of $k$ is a product of copies of $k$.

## 4. Rigidity of the original tensor

**Geometric points.** Section 1 forces a geometric label automorphism $f$ to preserve $H$, hence to preserve $W$ in degree $b$ by intersecting with the $Q$-powers and taking roots. We first prove that $f$ is monomial. For a form in $W$, the span of its partial derivatives has dimension exactly the size of its support. Indeed the nonzero partials are nonzero multiples of the distinct $x_i^{b-1}$. This span is covariant under linear substitutions by the chain rule. The one-dimensional intersections of these spans recover exactly the coordinate lines $k x_i^{b-1}$ over the field of definition. Indeed each span is a coordinate subspace. For each $j\ne i$ the two coordinate evaluations on $W$ are independent. Thus there is a span containing the $i$-th coordinate and omitting the $j$-th one. Intersect these for all $j\ne i$. This argument proves rigidity and requires no enumeration of that family in the algorithm. Consequently $f$ permutes the lines of the variables themselves.

By the monomial support of $R$ modulo the span of the pure $d$-th powers, the permutation preserves a directed cycle with the single extra edge $1\to3$. Vertex $1$ is uniquely of outdegree two and $3$ uniquely of indegree two. Their fixation forces $2$ fixed and then the remaining vertices in order. If $f(x_i)=u_i x_i$, preservation gives
$$
 u_i^{d-1}u_{i+1}=c\quad\text{for all }i,\qquad
 u_1^{d-1}u_3=c
$$
for the same nonzero $c$. Thus $u_2=u_3$ and the recurrence $u_{i+1}=c u_i^{1-d}$ forces equality everywhere around the cycle. Section 1 now leaves precisely the two scalar parameters for the whole tensor, with the third map the product of the first two scalars.

**Infinitesimal points.** A first derivative on the labels must satisfy $D_M R\in H$. The terms with exponent exactly $d-2$ at variable $i$ coming from differentiating its high power have coefficient polynomial in the other variables
$$
 (d-1)\left(\sum_{j\ne i} M_{ji}x_j\right)
 \left(x_{i+1}+\mathbf 1_{i=1}x_3\right).
$$
No other term contributes there, since $d\ge6$ and no element of $H$ has these terms. Also $d-1\ne0$ in $k$. It follows that $M$ is diagonal. For its diagonal entries the cycle conditions are $M_{i+1,i+1}-M_{ii}=c'$ and the chord gives $M_{33}-M_{11}=c'$. Hence $c'=0$ and $M$ is scalar. Section 1 over the dual numbers forces only scalar derivatives on the data legs. This proves that the tangent dimension equals the dimension two of the scalar torus. The algebraic stabilizer is smooth at the identity and therefore everywhere by translation. Together with its geometric points this identifies the whole stabilizer scheme with that torus.

In particular the projected first coefficients on every leg at **every** finite order in the full tensor are just scalar matrices. The inclusion in scalars follows already from order one, and scalar jets realizing all scalar first derivatives exist. Each pair adjoint is scalar too, since moving an endomorphism between two slots gives an infinitesimal automorphism with opposite signs in those slots, in the trilinear convention. The auxiliary relations thus provide information absent from all the full-tensor derivative algebras.

## 5. Instances on which all three determinants matter

Use one eight-variable block as specified above and take arbitrarily large $n$ divisible by $4d!(q-1)$. Then $\dim W=2(s-2)+3=n/2-1$, so $\dim H=n/2$. The three dimensions are
$$
 n,\qquad \binom{n+d-2}{d-1},\qquad \binom{n+d-1}{d}-n/2 .
$$
All are divisible by $q-1$, since each binomial coefficient has a numerator containing $n$ and a denominator dividing $d!$. Thus the full scalar stabilizer is invisible on **all** determinant coordinates. Under independent basis changes every prescribed triple can occur, and for any such target its triple is unique. The algorithm recovers it from the raw entries. This conclusion concerns the stated multiplication presentations and the test for recognizing them. It gives no coverage guarantee for arbitrary rigid tensors.
