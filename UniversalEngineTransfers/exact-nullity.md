# The exact nullity threshold for reconstruction by bounded-degree observations

Fix an integer $d\ge4$. Write $\nu(G)$ for the real nullity of the adjacency matrix of a finite simple graph $G$. Consider either of the following data over finite simple test graphs $F$ of maximum degree at most $d$.

1. The number of homomorphisms $F\to G$.
2. The number of independent sets of $\overline G\boxtimes F$ including the empty set. In this model the channel has confusability graph $\overline G$ and the nullity is measured on its graph of distinguishable pairs $G$.

**Theorem.** Either kind of data determines $G$ among all finite simple graphs whenever
$$
\nu(G)<2^d-d-2.
$$
This is sharp in both models, even for connected bipartite graphs $G$. At equality every nonisomorphic pair with identical observations has a parity structure on $2^d$ vertices described below. There is no bound on the order of $G$.

For background see [Cai and Young](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) on bounded-degree homomorphism indistinguishability and nonsingular targets, [Maehara](https://arxiv.org/abs/2610.09042) on nullity at most one and subcubic tests, and [Roberson's star pair](https://arxiv.org/pdf/2206.10321) for the parity construction underlying our examples. We use a dimension inequality for low-degree functions on the support of a signed Boolean measure.

## 1. Alignment by moments

For the first model the targets are the graphs themselves. For the second, use the graph $Q(G)$ on cliques of $G$ including the empty clique, adjacent when disjoint with union a clique. Independent sets of the strong product correspond by their fibers to homomorphisms from $F$ to $Q(G)$. This target includes a loop at the empty clique.



We use finite undirected targets with adjacency entries zero or one, allowing loops. Suppose their homomorphism counts agree on simple graphs of maximum degree at most $d$. They then agree on multigraphs of the same degree bound, loops counting twice. Indeed subdivide every edge to a path of common length $l\ge3$, making a cycle for a loop. These are allowed simple graphs. Summing over interior vertices puts $M^l$ on every edge, where $M$ is the target adjacency matrix. For positive $l$ the difference of counts is a finite sum of powers $\rho^l$ with nonzero real bases by symmetry. Equality for all $l\ge3$ gives equality at $l=1$ by the Vandermonde determinant.

The matrices have the same order by the one-vertex test and the same eigenvalues by traces of powers on cycles, using a loop and a double edge in lengths one and two. For both matrices write
$$
M=U\Lambda U^\top
$$
with the same diagonal of nonzero eigenvalues, repeated with multiplicity, and with orthonormal columns of $U$. Regard the rows as vectors $u_x$ in one Euclidean space, writing $[p,q]=p^\top\Lambda q$.

**Alignment lemma.** Bases within the eigenvalue blocks can be chosen so that the two lists of vectors have equal sums of every polynomial of degree at most $d$.

For a proof take the moment tensors $T_j=\sum_x u_x^{\otimes j}$ for $0\le j\le d$. In any tensor product of these, pair the slots and contract each pair over a prescribed eigenvalue block. The result is a graph sum with the corresponding spectral projector on each edge of the pairing. Each such projector is a polynomial in $M$ with zero constant term, by interpolation including zero. Expanding gives counts from graphs with the edges replaced by paths of positive lengths. The degree bound is preserved, so these contractions all agree.

To see that this suffices, transform the tensor tuple by a random orthogonal matrix in each block, independently between blocks. Generate its rows successively, uniformly on the unit sphere perpendicular to the preceding rows. The distribution has full support, as also follows by orthogonalizing independent standard Gaussian rows. Every polynomial moment of the transformed tuple is a linear combination of the contractions just described. Indeed expand a monomial and integrate the last sampled row first. For a uniform unit vector in a subspace, odd coordinate moments vanish and even ones are a constant times the sum over pairings of products of entries of the orthogonal projection. This follows by polarizing the corresponding moment of a linear functional, a constant times a power of its squared projected norm by rotation invariance. The projection here is the identity minus the sum of the outer products of earlier rows. Substitution and backward integration leave only pairings within the same blocks.

The two random tuples consequently have identical polynomial moments. If the first tuple $T$ were outside the second compact orbit, the polynomial $L-\|Z-T\|^2$, made positive on both orbits by large $L$, would have strictly larger maximum on the first orbit. This contradicts equality of moments of all powers, since the $m$-th root of a nonnegative function's $m$-th moment tends to its maximum on a compact support for a continuous function. This proves the lemma.

A consequence used throughout is that $[u_x,z]$ is Boolean even when $z$ belongs to the other list. For fixed $u_x$ sum the nonnegative degree-four polynomial $[u_x,z]^2(1-[u_x,z])^2$. The sum on its own list is zero, hence so is the other sum.



## 2. The two lists of letter patterns

Color the two graphs red and blue. Call their vertices letters, with corresponding vectors $w_s$ from the alignment. In the code model take $w_s=u_{\{s\}}$. On the letter vectors of both colors use the Boolean coordinates
$$
\Phi(z)=([u_x,z])_{x\ {\rm in\ either\ target}}.
$$
Patterns identify the vectors since each list of target vectors spans the ambient space and the form is nondegenerate. Adjacency between letters of one color is given by the form on the corresponding vectors. The two letter lists have equal sums of all polynomials of degree through $d$ in the pattern coordinates, immediately in the first model. We justify this last assertion for the second model.

For each monochromatic clique union $C\cup D$ the identity $[u_{C\cup D},z]=[u_C,z][u_D,z]$ holds on the target list of that color. Summing the square of the difference transfers it to the opposite list. The empty clique has constant pairing one by the same argument. Join letters across colors as well whenever $[w_s,w_t]=1$. By symmetry and multiplication $[u_C,u_D]$ for any two monochromatic cliques is the product of all entries between their letters.

Let $T$ be a union of at most $d$ monochromatic cliques $C_i$, with both colors represented, allowing empty slots. The common neighborhood $N(T)$ has equal numbers of red and blue cliques by summing $\prod_i[u_{C_i},z]$ over the two target lists. In fact the numbers of individual letters of the two colors there also agree. Induct on the size of $N(T)$. For each nonempty clique $J$ there, possibly mixed, extend the presentation to $T\cup J$ by adding its letters into slots of their own colors. The common neighborhood becomes strictly smaller. Thus by induction $J$ has equally many possible red and blue extensions. Writing $a_{r,s}$ for the number of cliques in $N(T)$ with $r$ red and $s$ blue letters, summing gives
$$
(r+1)a_{r+1,s}=(s+1)a_{r,s+1}\qquad(r+s>0).
$$
Telescoping implies $a_{j,0}=a_{0,j}$ for $j\ge2$. Cancel these terms and the empty clique from the equality of totals to conclude the induction.

This gives equality of sums over letter lists of products of at most $d$ target coordinate functions with both colors represented. With spare slots use empty cliques. For $d$ factors all of one color express one vector as a linear combination of vectors of the opposite color, possible by spanning. This proves the asserted letter moment equality.

## 3. The dimension cost of a signed discrepancy

Subtract the blue pattern multiplicities from the red ones, obtaining an integer signed measure $\mu$. If it is zero, matching equal patterns gives an isomorphism. Suppose it is nonzero. Write $S$ for its support, $w$ for its positive mass, also its negative mass in absolute value, and $n$ for the common order. Then
$$
|S|\le 2w,\qquad w\le n.
$$
Let $L_j$ be the space of functions on $S$ given by polynomials of degree at most $j$ in the Boolean coordinates. Put $r=\dim L_1$.

After cancellation of common multiplicities there are $w$ excess red vertices. The adjacency rows of these vertices in the red graph have rank at most $r$ since their entries are evaluations of coordinate functions on the corresponding patterns. The same applies in blue. Hence for either graph
$$
\nu(G)\ge w-r.
\tag{1}
$$

Let $k$ be the smallest degree of a monomial with nonzero sum against $\mu$. This exists since Boolean point masses are polynomials, and $k\ge d+1$. Project onto the $k$ coordinates of such a squarefree monomial, writing $x$ for the projected point. All proper marginals vanish by minimality, so masses change sign along each cube edge. Every $x$ occurs and has total signed mass $\lambda(-1)^{\sum_i x_i}$ for some nonzero integer $\lambda$.

Define a linear map from functions on $S$ to functions on the $k$-cube by signed averaging within cells,
$$
(Pf)(x)=\frac{\sum_{z\ {\rm over}\ x}\mu(z) f(z)}
{\lambda(-1)^{\sum_i x_i}}.
$$
It fixes every function of $x$ alone. Moreover $P L_1$ consists precisely of affine functions of $x$. To see containment, pair $Pf$ with a parity character on at least two bits. Multiplication by the sign in the denominator leaves the character on at most $k-2$ complementary bits, so the sum vanishes for $f\in L_1$ by minimality of $k$. The parity characters form an orthogonal basis. The reverse containment follows from the projected coordinate functions.

In particular the squarefree monomials in $x$ of degrees $2,\ldots,k-2$ are independent modulo $L_1$, as seen by applying $P$. Thus
$$
\dim L_{k-2}\ \ge\ r+2^k-2k-2.
$$
The form $\langle f,g\rangle_\mu=\sum_{z\in S}\mu(z)f(z)g(z)$ is nondegenerate. By minimality $L_1$ and $L_{k-2}$ are orthogonal for this form. Consequently
$$
2r+2^k-2k-2\le |S|\le 2w.
$$
Together with (1) this gives
$$
\nu(G)\ge 2^{k-1}-k-1\ge 2^d-d-2.
$$


## 4. Equality forces one cube

Assume equality in the final bound for either graph. Then $k=d+1$, all the dimension bounds are equalities and every point in $S$ has mass $1$ or $-1$. We show each cell over $x$ contains just one point.

Write $R=\ker P\cap L_1$. Equality in the dimension bound shows
$$
L_{k-2}=L_1+\operatorname{span}\{x_I:2\le |I|\le k-2\},
$$
where $x_I$ denotes the squarefree monomial on $I$. Applying $P$ therefore gives $\ker P\cap L_{k-2}=R$. For $f\in R$ the function $x_i f$ is in $L_2\subseteq L_{k-2}$ and has signed cell average zero. Hence $x_i f\in R$. It follows by iteration and linearity that restricting $f$ to any one cell and setting it to zero elsewhere preserves $R$.

For arbitrary $g\in L_1$, the product $fg$ now has zero signed sum on each cell, by orthogonality of the cell restriction of $f$ to $g$. Again $fg\in L_2$ and so $fg\in R$. Thus $R$ is closed under multiplication by all the Boolean coordinates, hence by the indicator of any individual point of $S$. No nonzero function supported at one point has zero signed cell average. Therefore $R=0$.

All functions in $L_1$ now agree with the pullback of their affine signed averages, since their difference lies in $R$. The coordinates distinguish points of $S$, so every cell has precisely one point. This proves $w=2^d$ and $r=d+2$. Each pattern coordinate on the cube is a Boolean affine function and consequently a constant or a single literal. Indeed two nonzero slopes are impossible on a two-dimensional face since each slope must flip the value at the base corner and applying both would leave the Boolean range.

## 5. The graphs at equality

The cancelled letters form a common induced core, their vectors matched exactly. To this core one graph adds the even words on $d+1$ bits, the other the odd words, exchanging the graphs if needed. Each core vertex sees all words, no words, or the words having a prescribed value at one bit, with the same rule in both graphs.

The bilinear pairing $L(x,y)$ between word vectors of either parity is a Boolean function affine in each argument separately, because each word supplies one of the pattern coordinates. It is symmetric and zero on the diagonal. Uniqueness of multilinear expansions gives the form
$$
c+\sum_i b_i(x_i+y_i)+\sum_{i,j}D_{ij}x_i y_j
$$
with symmetric $D$. Putting $x=y$ gives $c=0$, $D_{ii}=-2b_i$ and $D_{ij}=0$ off the diagonal. Thus $L$ is a sum of indicators of bit differences with coefficients $b_i$. Considering words differing on one or two bits forces every coefficient to be zero or one with at most one nonzero. The words are independent or induce a complete bipartite graph according to a fixed bit. Every bit must occur in the core rules, since otherwise flipping an unused bit exchanges the parity halves isomorphically.

In the code model the words must be independent. Indeed for two adjacent letters in a color, the product of their two coordinate functions is the edge clique coordinate by Section 2. This rules out an edge between letters testing different bits on the word cube, since the product of two such literals equals one on exactly a quarter of the cube and cannot be affine Boolean. If word adjacency used bit $i$, a core vertex testing a different bit would have word neighbors in its own graph, contradicting this restriction. It also follows that core vertices testing different bits cannot be adjacent.

## 6. Sharp examples

Put $h=d+1$. Start with $h$ independent coordinate vertices and one more independent vertex $a$. Add all even words on $h$ bits in one graph and all odd words in the other. Make words independent. Each word sees $a$ and exactly the coordinate vertices where it has a one. These are connected bipartite graphs. The even graph has a leaf at the zero word and the odd graph has no leaf.

For a homomorphism test of maximum degree $d$, fix the sites assigned to the independent core of $h+1$ vertices and their images, with all other sites assigned to words. Core-core and word-word edges are impossible. Each word site receives restrictions on at most $d$ bits. One free bit at each such site can be flipped to biject the assignments of opposite parities. This proves homomorphism equality.

For code data the target clique states are the empty clique, the singletons inducing the given graph and the edge states, since the graphs are triangle-free. Edge states see only the empty clique. Fix the types of the source sites. Each edge site contributes the common number of edges if all its neighbors have empty type, and otherwise the contribution vanishes. The singleton sites give the homomorphism count from their induced graph, already equal. Thus the code counts agree.

The bipartite incidence matrix has rows the constant one and the $h$ bit functions evaluated on the chosen parity half. These rows are independent. Indeed the signs $(-1)^{x_i}$ are pairwise orthogonal and orthogonal to the constant on either parity half since every pattern on two coordinates occurs equally often. Thus the adjacency matrix has rank $2(h+1)$ and order $2^d+h+1$, giving nullity $2^d-d-2$ as asserted. $\square$
