# Optimal cohomology shares and the first exceptional erasures

A family of sets can specify a different linear question for every coalition. The question here is which cycles can be assembled from the sets in the coalition. We give a single sharing law for all these questions, then classify the first exceptional erasures for orthogonal arrays. The results through Section 4 are unconditional.

## 1. Sharing on a cover

Let $K$ be the union of simplices on nonempty sets $F_i$, one per owner. For owners $S$ write $K_S$ for their union of simplices. Fix $d\ge1$ and a finite field $L$. Use simplicial chains over $L$ with a fixed vertex order. A secret is a class $m\in H^d(K;L)$, equivalently a linear functional on $H_d(K;L)$. Indeed a functional on cycles vanishing on boundaries extends to a cocycle on chains, and two such extensions differ by a functional factoring through the boundary map.

**Theorem 1.** Each owner can receive $\binom{|F_i|-1}{d}$ field symbols so that every coalition recovers the restriction of $m$ to

$$
W_S=\operatorname{im}(H_d(K_S;L)\longrightarrow H_d(K;L)).
$$

The joint distribution of its shares depends only on that restriction. For uniform $m$ its mutual information with the secret, in base $|L|$, is exactly $\dim W_S$.

**Proof.** Choose a uniform cocycle in the class by adding the coboundary of a uniform $(d-1)$-cochain to any representative. Give each owner its evaluations on the $d$-faces containing one designated vertex of its simplex. Every omitted $d$-face can be coned to that vertex. The cocycle equation on the cone recovers the omitted value with coefficient $\pm1$. Thus the coalition knows precisely the restricted cocycle, including its redundant evaluations on overlaps.

Restriction of cochains is onto by extension by zero and commutes with coboundary. Consequently the random summand restricts uniformly onto the entire space of coboundaries of $K_S$. The coalition can simulate by sampling a uniform representative of the given restriction class. Evaluation on cycles recovers the restriction, and every functional on $W_S$ extends to the full homology space. This gives the information formula. $\square$

There is also a smaller bound when overlaps are sparse. Let $A_i$ be the intersection of the owner's simplex with the union of all other simplices. One may simultaneously reduce the share sizes to

$$
\dim \widetilde Z_{d-1}(A_i;L),
$$

where the tilde uses the augmented boundary in degree zero. To see this, take a local primitive of the sampled cocycle on each simplex, possible by contraction. Send its evaluations on a basis of these overlap cycles. A different primitive gives the same answers since every such cycle bounds in the simplex. Thus these data are functions of the original share and preserve simulation. Decompose any coalition cycle as a sum of chains on its owners by assigning each face to one owner. Each summand's boundary is supported on the overlap by cancellation, and is a reduced cycle. Summing the sent primitive evaluations on these boundaries gives the desired value.

## 2. A sharp family

Take $s>d$ groups of $q\ge3$ vertices each. Let the owners be rows of an orthogonal array of strength $d+1$ and index one. That is, each row selects one vertex per group, and every prescription on any $d+1$ groups has exactly one extending row. There are $N=q^{d+1}$ owners. For example, for a prime power $q\ge s$, evaluate all polynomials of degree at most $d$ at $s$ distinct field elements. Interpolation gives the property. The sharing field $L$ is independent of the array.

Put $r=\binom{s-1}{d}$. For deleted owners $T$ let $\ell(T)$ be the codimension of $W_{[N]\setminus T}$ in full homology. This is the residual uncertainty about a uniform secret.

**Theorem 2.** For $t=|T|\le q$,

$$
\ell(T)=tr-\mathbf 1\{T\text{ consists of all rows through a fixed choice on }d\text{ groups}\}.
$$

In particular every individual share in Theorem 1 is optimal simultaneously, even among nonlinear schemes with exact recovery and perfect simulation. The exceptional sets at size $q$ recover the incidence of rows with their $(d-1)$-faces from the information function alone.

**Proof.** Every transversal $d$-face belongs to exactly one row. All chains of degree at least $d$ therefore split into row blocks, as does the image of $\partial_{d+1}$. Modulo that image each block has dimension $r$, since on a simplex the boundaries of the $d$-faces through a designated vertex are independent by their opposite faces and span by coning. Write $D$ for the induced boundary into the common space of transversal $(d-1)$-chains, keeping zero coordinates even when faces disappear. Homology is its kernel. Keeping only surviving blocks gives a subspace of this kernel and hence injective inclusion on homology. Thus

$$
\ell(T)=tr-(\operatorname{rank}D-\operatorname{rank}D_{\rm surviving}).
$$

The rank drop is the dimension of the space of coboundaries $y=\delta u$ on transversal $d$-faces supported on deleted blocks. This follows by restricting the row space of the boundary matrix to surviving columns.

Fix $d+1$ groups and view $y$ there as a table indexed by their vertices. Its alternating sum on every product of two-element sets is zero since every summand in $\delta u$ omits one coordinate. The table has at most $t$ nonzero entries. Through a nonzero entry $x$ there are $(q-1)^{d+1}$ such boxes. Each needs another nonzero entry. An entry differing in $h$ coordinates covers $(q-1)^{d+1-h}$ of these boxes, at most $(q-1)^d$. Hence $t\ge q$. At equality every other entry differs in just one coordinate and the covered boxes are disjoint. Changes in different coordinates would share a box. Thus the support is a full coordinate line, and the box identities make its values constant.

Any nonzero table now forces the deleted rows to be exactly the $q$ extensions of one face $P$ on $d$ groups. These rows differ pairwise in every remaining group by uniqueness. A table missing any group of $P$ has projections varying in at least two coordinates, so must vanish. On each remaining table the possible support is the line through $P$. The coboundary of the indicator cochain of $P$ is nonzero precisely on these lines. Subtract a multiple to kill one entire line. For any other line, use the cocycle equation on a row face consisting of $P$ and the two extra vertices in those two groups. Only the two line terms can contribute, forcing the second to vanish too. If $s=d+1$ there is just one line. This proves the asserted rank drop of exactly one.

For a uniform secret, the other owners leave $r$ symbols of uncertainty when one owner is absent. Full recovery therefore forces that owner's conditional entropy given the others to be at least $r$. Theorem 1 meets the bound for every owner. Finally two distinct faces cannot have the same $q$ extensions since two of those rows agree on exactly the prescribed groups. $\square$

## 3. Exact randomness

In fact the $N$ shares in Theorem 1 for this family are mutually independent for a uniform secret. Choosing a local cocycle arbitrarily on each simplex gives a global cocycle because no $d$-face is shared. Uniform class and uniform representative give the uniform law on this product. The dealer uses exactly $Nr-\dim H_d(K;L)$ random field symbols by sampling in a coboundary basis.

This randomness cost is minimal **among schemes with all share alphabets of size at most** $|L|^r$. The conditional entropy bound forces every share to be uniform independent of all others, hence the whole tuple has entropy $Nr$. The secret is a function of the tuple, so the tuple conditional on the secret has entropy exactly the stated cost.

## 4. Matrix interpretation

For a binary matrix with column zero sets $F_i$, consider probability vectors $p,w$ on rows and columns with $p^\top Cw=0$. Projection to $p$ lands in $|K|$. It induces homology isomorphisms simultaneously for all restrictions to column coalitions. Indeed cover the source by $w_i>0$. For an intersection indexed by $I$, the support of $p$ lies in the common zero set. Contract first to uniform weights on $I$, then to a common vertex. The target simplex cover has the same nerve. More explicitly, in the barycentric subdivision of the target take the open stars of the subcomplexes on $F_i$ (points with positive total barycentric weight on faces in that subcomplex). An intersection retracts onto the common subcomplex by renormalizing its weights, since the smallest positively weighted face lies in every selected subcomplex. Projection respects these covers. The nerve lemma gives the claim, and projection commutes with inclusions. Thus the theorems apply to the actual zero-cost spaces.

## 5. Public distribution

Use independent public keys and independently encrypt each share in a fixed binary encoding. For a fixed coalition, a simulator given its restriction class and the public keys samples its shares as above, encrypts them and encrypts zeros of the same lengths elsewhere. Include the coalition's own secret keys in both views when generated by the experiment. To prove indistinguishability, replace outside ciphertexts one at a time. At each step a reduction samples the real shares given the experiment's secret, generates all other keys and uses the challenged key for that position. The resulting final distribution agrees with the simulation by Theorem 1. This uses ordinary chosen-plaintext security for polynomial-size instances with efficiently sampled experiments and static coalitions. The entropy bounds concern plaintext sharing. Encryption adds computational privacy and its own randomness and correctness error.

[Sources and conditional assumptions](README.md)
