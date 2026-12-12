# An affine input and generators of orders two and three

**Theorem.** Fix any computably enumerable set $K\subseteq\mathbb N$, order $k\ge2$ and $d\ge2$. There are two fixed integer automorphisms of a fixed tensor space and fixed integral tensors $T_0,T_1$ with the following properties.

* One automorphism is a coordinate permutation of order three. The other is an involution with entries in $\{-1,0,1\}$ and at most two nonzeros per row.
* Starting at $T_0+nT_1$, a positive word reaches a coordinate tensor if $n\in K$.
* Otherwise **every** state, including intermediate states, has stable rank at least $d$ across **every** nontrivial flattening, and exact CP and CP border rank $d+1$.

Here stable rank is squared Frobenius norm divided by squared operator norm. Thus the relative Frobenius error of any CP border rank $s<d$ approximation on a miss is at least $\sqrt{1-s/d}$. These are automorphisms of the full vector space, allowed to mix modes. Neither the norm nor the rank discards any coordinates.

## Four links turn a commutator into affine data

Use a finite presentation map $\pi:F\to Q$ such that $[a^nba^{-n},c]$ vanishes in $Q$ exactly for $n\in K$. For completeness, take the group on $a,b,c$ with precisely those commutator relators for $n\in K$. To see that no extra index is forced, use the group on $b_i,c_i$ for $i\in\mathbb Z$ with only relations $[b_i,c_j]=1$ when $i-j\in K$. Adjoin the simultaneous index shift as a semidirect factor. Map $a$ to the shift and $b,c$ to $b_0,c_0$. If $n\notin K$, the base group maps onto the free group on $b_n,c_0$ by killing all other generators. Now apply [Higman's theorem](https://www.jstor.org/pss/2414348) to embed the recursively presented group in a finitely presented one, naming the images of $a,b,c$ in its presentation.

Embed $F$ faithfully in $SL_2(\mathbb Z)$ by sending its free letters, starting with $a$, to $B^i A B^{-i}$ for successive $i\ge0$, where

$$A=\begin{pmatrix}1&2\\0&1\end{pmatrix},\qquad B=\begin{pmatrix}1&0\\2&1\end{pmatrix}.$$

These generate a free family by [Sanov's theorem](https://shpilrain.ccny.cuny.edu/2x2matrices.pdf#page=1) and reduction of words in $A,B$. Denote the representation by $\rho$. Its image is congruent to $I$ modulo two and excludes $-I$.

Take four words

$$w_1=a^n b,\quad w_2=a^{-n}c,\quad w_3=a^n b^{-1},\quad w_4=a^{-n}c^{-1}.$$

Each initial matrix $X_i=\rho(w_i)$ is affine in $n$. Use tuples $(u_0,\ldots,u_4)\in F^5$ with $\pi(u_0)=\pi(u_4)$ and act by

$$X_i\longmapsto \rho(u_{i-1})X_i\rho(u_i)^{-1}.$$

This group has a fixed finite generating list. Use free generators independently in the three interior positions. For the endpoints use diagonal generator pairs and pairs $(r,1)$ for defining relators $r$ of $Q$. Conjugating by the diagonal generates the entire normal closure in the first endpoint, as in [Mihailova's construction](https://enric-ventura.staff.upc.edu/ventura/files/20t.pdf#page=27).

Reaching four identity matrices forces $u_i=u_{i-1}w_i$ by faithfulness, hence $\pi(w_1w_2w_3w_4)=1$. Conversely when the product is trivial in $Q$, take $u_0=1$ and use these recurrences. This converts the quartic single-matrix commutator into four affine links.

## Two encodings of the same data

Write $X_i=\begin{pmatrix}a_i&b_i\\c_i&e_i\end{pmatrix}$ and $r_i=(a_i-e_i,b_i,c_i)$. Use the integral coordinates $u=a_1$ and a vector $w$ consisting of $a_i-u$ for $i=2,3,4$ and four copies of each $r_i$. The first copies and differences recover all matrix entries integrally. Every listed action extends to a unimodular map of $z=(u,w)$ by retaining the differences between redundant and original copies as fixed auxiliary coordinates.

For an orbit tuple, $u$ is odd. The vector $w$ vanishes exactly at the identity tuple. Otherwise $|u|\le\|w\|_2$. Indeed, if $r_1=0$ then $X_1=I$ and $u=1$. If $s=\|r_1\|_2\ge1$, the determinant gives $u^2\le1+|u|s+s^2/2$, whence $|u|<2s\le\|w\|_2$.

Use $d+1$ disjoint first-mode blocks and write a list $(v_0,\ldots,v_d)$ for the tensor $\sum_j\iota_j(v_j)\otimes e_j^{\otimes(k-1)}$, where $\iota_j$ injects into block $j$. Across every cut its nonzero singular values are exactly the nonzero $\|v_j\|_2$, by orthogonality on both sides.

* At a control vertex use $v_0=(u,0)$ and $v_1=\cdots=v_d=(0,w)$.
* Inside a computation path use $v_0=\cdots=v_d=z$.

An integral shear $P$ converts the first encoding to the second. Add the vector part from block one to block zero, and add the scalar from block zero to each other block. The source coordinates of these additions are unchanged. Its inverse subtracts instead. Both have at most two nonzeros per row, all signed units.

For each generating action $G$ on $z$, factor it into signed coordinate permutations and single additions or subtractions of one coordinate into another. Integer row reduction gives such a factorization by the Euclidean algorithm since $G$ is unimodular. Use a path with edge actions $P$, the elementary steps of $G$ applied simultaneously to all $d+1$ copies, then $P^{-1}$. Each edge extends by the identity on unused tensor entries. Every interior state has all $d+1$ norms equal and positive, even if an intermediate matrix has no group interpretation. Reversing the path implements $G^{-1}$ with the same protection.

## Encoding the paths with two permutations of the control positions

For $\ell$ listed actions, take a chain of $2\ell$ control vertices with identity edges. Connect vertices $2i-1$ and $2i$ by the additional computation path for action $i$, with private internal vertices. The maximum degree is three. At each vertex assign its incident edges distinct ports among three. Give every port a separate copy of the first-mode space. Start in one port of the first control vertex.

The order-three map cycles local ports at every vertex. The involution exchanges the two ports of each edge, applying its linear action in the forward direction and the inverse action on return. Unused ports are fixed. Thus the involution has entries in $\{-1,0,1\}$ and row support at most two. The tensor always occupies one port. Every walk is programmable with positive words. At an internal vertex any backtrack cancels, so a walk finishing at a control vertex implements a product of complete actions and inverses. A walk stopping internally has the protected equal-copy form. Conversely the identity chain allows access to every action in either direction.

At a miss the control encoding has $d$ equal largest singular values and one more nonzero singular value. At a hit it has just the unit coordinate. The singular-value statements are unchanged by padding at any port. Projection onto an $s$-dimensional column space can capture at most $s$ times the squared largest singular value, giving the asserted relative-error bound. The decompositions and flattening ranks establish exact CP and border ranks on a miss.

**Scope.** The reduction concerns positive words in two finite-order generators. Products can have infinite order. It relies on classical group theory and elementary linear algebra, independently of the transcendence and tensor-geometry preprints. Prior work includes [matrix reachability](https://arxiv.org/abs/math/0310028) and [tensor network undecidability](https://arxiv.org/abs/1205.3315). The search did not settle priority for the simultaneous affine, two-generator and relative-gap conditions.
