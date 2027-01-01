# Recovering the edges and comparing CAT ensembles

Use the [network conventions](README.md). For a nonzero tensor $T$ on spaces $V_i$ set

$$
U_i(T)=\{A_i T:A\in\operatorname{End}(V_i)\},
\qquad
h_S(T)=\dim\bigcap_{i\in S}U_i(T)
\quad (|S|\ge2).
$$

The subscript on an operator specifies the slot. Each intersection contains $T$. Local isomorphisms carry the spaces to their counterparts by conjugation. Replacing an ambient space by the local support does not change $h_S$. Indeed for each site there is an index in $S$ different from that site, so every member of the intersection lies in the product of the local supports. Projecting the operators back to the supports then gives exactly the intrinsic intersection.

## Two ways to recover the network

**Theorem 1.** For any nonzero $C$,

$$
h_S(T\boxtimes C)=h_S(T)h_S(C).
$$

On hypergraph tensors,

$$
h_S(X(D))=
\begin{cases}
\prod_{e\supseteq S}D_e & |S|\ge3,\\
D_S^2\prod_{e\supsetneq S}D_e & |S|=2.
\end{cases}
$$

Consequently $X(D)\boxtimes C$ and $X(E)\boxtimes C$ are locally isomorphic if and only if $D=E$.

**Proof.** After regrouping, $U_i(T\boxtimes C)=U_i(T)\otimes U_i(C)$ since endomorphisms of the product are spanned by products. Intersections of such rectangles factor. Indeed $A\otimes B$ is the intersection of $A\otimes W$ and $V\otimes B$ in $V\otimes W$, and intersections in either factor alone commute with tensoring by a vector space.

For one edge, a site outside it contributes just the line spanned by the tensor. On a two-site edge each endpoint generates the entire matrix space. On a larger edge, acting at one site spans the basis words whose other labels all coincide. Membership for two different sites forces all labels equal, since a third label is common to the two tests. All diagonal words do occur. This proves the formulas. Divide out $h_S(C)$, recover the parameters in decreasing order of cardinality, and take the unique positive integer square root at pairs. Conversely the same parameters give the same tensor in the chosen bases. $\square$

There is also a formula using only minimum matrix ranks. For $v\in S$, $|S|\ge2$, let $L_S(T)$ be the image of the flattening onto $S$, allowing joint contraction outside $S$. Let $m_{S,v}(T)$ be the least rank across $v\mid S\setminus\{v\}$ of a nonzero member of $L_S(T)$. Then

$$
m_{S,v}(X(D)\boxtimes C)=m_{S,v}(C)
\prod_{v\in e\subseteq S}D_e.
$$

Indeed the image factors as the fixed tensor on internal edges, tensored with the span of coordinate words for crossing labels, tensored with $L_S(C)$. External edges contribute only scalars. The internal factor multiplies every rank by the displayed product. In the other factors, projecting onto one nonzero crossing coefficient cannot increase rank, since the projection is a product of coordinate functionals. Conversely a single crossing word times a minimizing vector attains the bound. This gives recovery in increasing order of edge size. For a simple triple system without an extra factor, the test on a triple alone already detects membership when all edge dimensions exceed one.

## One-way conversion and mixed catalysts

**Theorem 2.** Suppose $X=X(D)$ and $Y=X(E)$ satisfy

$$
\prod_i d_i(X)=\prod_i d_i(Y).
$$

If product linear maps send $X\boxtimes C$ to $Y\boxtimes C$ for some nonzero $C$, then $D=E$. Over the complex numbers the same holds for an exact stochastic separable conversion of the pure states with an arbitrary finite-dimensional mixed catalyst returned exactly.

**Proof.** One-site ranks cannot increase under product maps. Cancel the catalyst ranks. Equality of products forces equality at every site. The maps carry the local supports onto the output supports, hence restrict to isomorphisms there. Apply Theorem 1.

For the mixed assertion normalize the vectors and write $\chi$ for the catalyst density matrix, $W$ for its range. A successful separable operation has product Kraus maps $K_j$ and sends the input density matrix to $p|Y\rangle\langle Y|\otimes\chi$ for some $p>0$. Positivity puts each output range inside $\mathbb C Y\otimes W$. Thus for $c\in W$,

$$
K_j(X\boxtimes c)=Y\boxtimes B_j c,\qquad
\sum_j B_j\chi B_j^*=p\chi
$$

for linear maps $B_j$ on $W$. This uses invertibility of $\chi$ on its range. A pure output marginal also forces a product with the returned catalyst, since the joint support is in that pure line tensored with the catalyst space.

Iterating the last identity gives nonzero products of the $B_j$ of every length. Hence there are arbitrarily long paths of nonzero vectors $c_0,\ldots,c_N$ with $c_{k+1}=B_{j_k}c_k$. Writing $r_i$ for local rank gives

$$
d_i(X)^N r_i(c_0)\ge d_i(Y)^N r_i(c_N).
$$

The endpoint ranks lie between one and the fixed catalyst dimensions. Thus $d_i(X)\ge d_i(Y)$ for each $i$, with equality by the hypothesis. Along the paths every $r_i(c_k)$ is now nonincreasing. There are only boundedly many strict drops in total, so there are arbitrarily long stretches of length $L$ without drops.

On each such stretch all steps are isomorphisms on local supports. Theorem 1 gives

$$
h_S(X)^L h_S(c_{\rm start})=h_S(Y)^L h_S(c_{\rm end}).
$$

The two endpoint factors are positive integers bounded by the catalyst space dimension. Letting $L$ grow forces $h_S(X)=h_S(Y)$ for every $S$. Recovery finishes the proof. $\square$

**Corollary.** Distinct labelled $r$-uniform hypergraphs with the same number of edges, each edge carrying the same diagonal of dimension $q\ge2$, are incomparable under exact stochastic separable conversion with finite mixed catalysts. This includes local operations and classical communication (LOCC). The product of local ranks is $q^{r|E|}$. In particular this proves the odd-$r$ assertion posed by [Ghosh, Pal, Prakash and Shekhawat, p. 2 and Theorem 2](https://arxiv.org/pdf/0709.0063) for CAT states ($q=2$). No priority claim is intended.

For simple labelled systems on $n$ sites the exact width is $\binom{M}{\lfloor M/2\rfloor}$, where $M=\binom nr$. The middle layer gives the lower bound. Inclusion allows deletion of surplus factors by local discarding. Thus any incomparable family is a Boolean antichain. A uniformly random maximal chain hits a given $k$-set with probability $1/\binom Mk$ and hits the family at most once, proving the upper bound. This extends the even case of Theorem 4 there.

All cancellations here keep the catalyst labels aligned. If a site permutation is allowed, first identify the sites and then append the same catalyst. Permuting an asymmetric catalyst on just one side can change the comparison.
