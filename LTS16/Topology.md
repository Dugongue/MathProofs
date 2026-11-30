# Four catalogue problems in topology and analysis

These are informal proofs of the four source questions. The original discussions credit earlier answers on immersions and powers, and a unipotent strategy for the surface-group question. The affine-orbit question had no answer in its retrieved thread.

## mo-311111. Density of immersions

**Answer.** For a closed surface mapping into three-dimensional Euclidean space, even a smooth map can have a whole neighborhood in the $C^1$ topology containing no immersion.

Choose a coordinate disc on $S^2$. Make a smooth map $f:S^2\to\mathbb R^3$ equal to $(s,t^2,st)$ on a small closed disc centered at the origin. A smooth cutoff supported inside the coordinate chart extends it by zero. For a map $g$ define $J_{ij}$ to be the Jacobian determinant of $(g_i,g_j)$ with respect to $(s,t)$. On the disc, $(J_{12}(f),J_{13}(f))=(2t,s)$. Its restriction to the boundary winds once around zero with negative orientation.

For every sufficiently $C^1$-close map $g$, the pair of minors on the boundary remains uniformly close enough to $(2t,s)$ that their straight-line homotopy avoids zero. Its winding number is still $-1$. Thus the pair has a common zero in the disc, since every map from a disc into the punctured plane has boundary winding number zero. Also $\partial_s g_1>1/2$ there after shrinking the neighborhood of $f$. Where the two minors vanish, the first row of the derivative is nonzero and the other two rows are scalar multiples of it. Consequently $g$ fails to immerse. Here $3>2$, answering the question in its stated generality.

The original discussion already gives the negative answer and points to Chapter 2 of Morris Hirsch's *Differential Topology* for the dimension threshold. The local winding argument gives a specific witness even for a surface admitting an embedding. [Catalogue](https://lefttosolve.com/p/mo-311111) · [TYp's question and mme's comments](https://mathoverflow.net/questions/311111/are-c1-immersions-dense-in-c1)

## mo-507195. Simple curves with nondiagonalizable images

**Answer.** Every closed oriented surface $S$ of genus $g\ge2$ has a representation into the real upper unitriangular three-by-three matrices that sends every essential simple closed curve to a nondiagonalizable matrix. This gives $n=3$ over $\mathbb C$. If the question includes contractible simple curves, the answer is immediately negative in every dimension, since their element of the fundamental group is the identity.

Let $H=H_1(S;\mathbb R)$, and choose a real linear functional $x$ taking rationally independent values on an integral homology basis. Then $x(h)\ne0$ for every nonzero integral class $h$. For a symplectic integral basis $a_i,b_i$ put
$$
u=\sum_{i=1}^{g}\big(x(a_i)b_i-x(b_i)a_i\big).
$$
This vector is intrinsic, since it is the contraction by $x$ of the inverse intersection form, up to the fixed sign convention. Choose a second real linear functional $y$ subject to $y(u)=0$.

For an essential separating curve, the two sides give an orthogonal symplectic splitting $H=U\oplus V$ into integral homology summands, both of positive genus. Define $u_U$ and $u_V$ by the same sum on a symplectic basis of each side. Both are nonzero by the choice of $x$, and $u=u_U+u_V$. Thus $u_U$ is not proportional to $u$. The additional equation $y(u_U)=0$ cuts out a proper hyperplane in the space of allowed $y$. There are only countably many curve classes, since the surface group is countable. The Baire category theorem gives one $y$ in the allowed space that avoids all these proper hyperplanes at once. This argument includes genus two, where each side of an essential separating curve has genus one.

Write $T(s,t,z)$ for the upper unitriangular matrix with first superdiagonal $(s,t)$ and top-right entry $z$. Its commutator with $T(s',t',z')$ is the central matrix $T(0,0,st'-s't)$, with commutator convention $ABA^{-1}B^{-1}$. Map each standard surface generator $c$ to $T(x([c]),y([c]),0)$. The product of the handle commutators has central coordinate $y(u)=0$, so the defining surface relation holds. The first two entries of the resulting homomorphism on every loop are $x$ and $y$ evaluated on its homology class.

A nonseparating simple loop has nonzero integral homology, so its first entry is nonzero. An essential separating loop is represented, up to conjugation and inversion, by the product of commutators of the handles on one side in a basis adapted to the loop. Its top-right entry is therefore $\pm y(u_U)$, which is nonzero. Both kinds of loops have nonidentity unipotent image. All eigenvalues are one, so such a matrix cannot be diagonalizable even over $\mathbb C$.

Will Sawin proposed the two-step nilpotent quotient and a unipotent representation in the source discussion. The construction above gives a single representation in dimension three, the smallest dimension allowed by the question. [Catalogue](https://lefttosolve.com/p/mo-507195) · [Jacques's question and Sawin's proposal](https://mathoverflow.net/questions/507195/representation-of-surface-group-where-simple-curves-are-mapped-to-non-diagonaliz)

## mo-472302. Algebraically independent exponents giving a rational power

**Answer.** For any positive rational $q\ne1$, there are uncountably many algebraically independent pairs of positive real numbers $(\alpha,\beta)$ with $\alpha^\beta=q$ when $q>1$. For $0<q<1$ the same conclusion follows by replacing the base for $1/q$ by its reciprocal.

Take $q>1$, $t>0$, $\alpha=e^t$ and $\beta=\log(q)/t$. For a nonzero polynomial $P(X,Y)=\sum_{j=0}^d X^j p_j(Y)$ with rational coefficients and $p_d\ne0$, consider $h(t)=P(e^t,\log(q)/t)$. If the lowest nonzero term of $p_d$ is $cY^r$, then
$$
\lim_{t\to\infty} t^r e^{-dt}h(t)=c(\log q)^r\ne0.
$$
Indeed, all terms with $j<d$ decay exponentially after the rescaling. The function $h$ is real analytic on $(0,\infty)$ and does not vanish identically. Its zeros are isolated, hence countable. There are countably many rational polynomials, so all but countably many $t>0$ avoid every algebraic relation. Such a pair has transcendental, hence irrational, entries. For the reciprocal-base claim, any polynomial relation involving $1/\alpha$ and $\beta$ would give one involving $\alpha$ and $\beta$ after clearing denominators.

Oleg Eroshkin gave the analytic-curve argument for $q=2$ in 2024. The limit above verifies explicitly that no algebraic curve contains the parameterized curve. [Catalogue](https://lefttosolve.com/p/mo-472302) · [Ali Taghavi's question and Eroshkin's argument](https://mathoverflow.net/questions/472302/two-algebraically-independent-irrational-numbers-alpha-beta-s-t-alpha-be)

## mo-491022. A proper subset of the reals with countably many affine images

**Answer.** There is a subring $A$ of the real numbers whose images $x+yA$, for real $x$ and nonzero real $y$, form a countably infinite family.

Fix a prime $p$. The field $\mathbb C_p$ is algebraically closed, has characteristic zero, and is a separable ultrametric space. Its cardinality is the continuum, since it contains $\mathbb Q_p$ and is separable metric. Both $\mathbb C$ and $\mathbb C_p$ therefore have transcendence degree continuum over $\mathbb Q$. Indeed, a field algebraic over the field generated by an infinite transcendence basis has cardinality equal to the larger of the basis cardinality and $\aleph_0$. Choosing a bijection of bases and extending to algebraic closures gives a field isomorphism between $\mathbb C$ and $\mathbb C_p$. Its restriction gives an abstract field embedding $\iota:\mathbb R\hookrightarrow\mathbb C_p$. This uses choice and asks for no compatibility with the usual ordering of the reals. [Brian Conrad on algebraic closedness](https://math.stanford.edu/~conrad/252Page/handouts/algclosurecomp.pdf) · [p-adic numbers and separability](https://kconrad.math.uconn.edu/math5020f11/breuningnotes.pdf)

Pull back the closed unit ball by setting $A=\{a\in\mathbb R:|\iota(a)|_p\le 1\}$. This is a subring containing $1$ and omitting $1/p$. For $y\ne0$, membership of $s$ in $x+yA$ is equivalent to
$$
|\iota(s)-\iota(x)|_p\le |\iota(y)|_p.
$$
There are only countably many balls of this sort. Indeed, each attained positive radius has a nonempty open sphere centered at zero in an ultrametric field, and the spheres are disjoint. Each contains a point of a fixed countable dense subset. For each fixed positive radius, the closed balls are likewise open and any two are disjoint or identical. Another application of separability bounds their number by $\aleph_0$. Their traces on $\iota(\mathbb R)$ give every requested affine image. Finally $p^n A$ contains $p^n$ but $p^{n+1}A$ does not, and the sequence of these dilates is nested. Thus exactly countably many images occur.

Pruss's source question specifies all nondegenerate real affine maps. The retrieved original thread displayed no answer or comment. The construction uses classical properties of valued fields, and no priority claim is made. [Catalogue](https://lefttosolve.com/p/mo-491022) · [Alexander Pruss's question](https://mathoverflow.net/questions/491022/nonempty-proper-subset-of-reals-with-countably-many-affine-transforms)
