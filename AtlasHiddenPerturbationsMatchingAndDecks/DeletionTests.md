# Simultaneous tests on vertex deletions at walk corank two

This is a partial result for ProofAtlas rank 246. Let $A$ be the adjacency matrix of a simple graph on $n\ge3$ vertices, $W=[\mathbf1,A\mathbf1,\ldots,A^{n-1}\mathbf1]$ its walk matrix, and $M$ the column space of $W$ over the reals. Assume **exactly** $\dim M=n-2$. We distinguish recovery from the multiset of vertex-deleted cards from the problem of listing matrices with a given labeled walk matrix. For the latter see Alexander Farrugia, *Explicit Reconstruction of Graphs from Walk Matrices of Corank Two*, arXiv:2612.33579.

**Theorem.** If a nonisomorphic graph has the same vertex deck, matching the cards labels its adjacency matrix $B$ so that
$$
A-B=xy^{\mathsf T}+yx^{\mathsf T}
$$
for balanced sign vectors $x,y$ with disjoint supports $X,Y$, each of size at least four, spanning $M^\perp$. Write $X_+,X_-$ for the two sign classes on $X$ and similarly on $Y$. Put
$$
Q=(zI-A)^{-1},\quad R=PQP,\quad f=Q\mathbf1,
$$
where $P$ is orthogonal projection onto $M$. Then for every $v\in Y$ the multisets of rational functions
$$
\left\{f_i-R_{iv} f_v/Q_{vv}:i\in X_+\right\},
\qquad
\left\{f_i-R_{iv} f_v/Q_{vv}:i\in X_-\right\}
$$
are equal. All assertions hold also with $X,Y$ exchanged. In particular:

* Each card deleting $v\in Y$ has walk corank at least $|X|/2-1$. A graph in this regime with fewer than eight cards of positive walk corank is reconstructible.
* Positive and negative degree histograms agree on each support. When both eigenvalues of $A|_{M^\perp}$ lie outside the spectrum on $M$, even the multisets of triples consisting of degree and the two evaluations of $f_i$ agree with a common matching.
* If every vertex outside $X\cup Y$ is adjacent to all or none of $X$, this switch cannot give a nonisomorphic reconstruction. In particular a switch covering the vertex set cannot do so.

## What the deck synchronizes

Choose a bijection matching the deleted cards. Walk totals of lengths through $n-2$ and closed walk totals through $n-1$ agree. Indeed partition the walks by equality pattern of vertices in the word. Each pattern uses fewer than $n$ vertices, and summing its counts on all cards counts each realization once per unused vertex. Newton identities therefore synchronize the coefficients of $\det(I-tA)$ through degree $n-1$. With $U=(I-tA)^{-1}$, the matched cards give $U_{vv}$ through this order by the cofactor formula. Schur complementation yields
$$
\mathbf1^{\mathsf T}U\mathbf1-
\mathbf1^{\mathsf T}(I-tA_{-v})^{-1}\mathbf1
=(U\mathbf1)_v^2/U_{vv}.
$$
Take the unique formal square root with constant coefficient one over the rationals to synchronize the columns $A^j\mathbf1$ through $j=n-2$. The first $n-2$ columns form a basis of $M$ since the Krylov sequence stops growing at its first dependence. Thus the two matrices agree on $M$ and all later columns agree.

A nonzero symmetric difference with zero diagonal supported on $M^\perp$ must have rank two and be indefinite. In two-dimensional coordinates the coordinate projections onto $M^\perp$ are isotropic for this form and split onto its two null lines, ignoring zero projections. Equivalently write the difference as $ab^{\mathsf T}+ba^{\mathsf T}$ by diagonalizing its two nonzero eigenvalues. The diagonal forces disjoint supports, and all nonzero cross entries are $\pm1$, so reciprocal rescaling gives sign vectors $x,y$. Orthogonality to $\mathbf1$ gives balance. On the cross block
$$
A_{XY}=(\mathbf1_X\mathbf1_Y^{\mathsf T}+xy^{\mathsf T}|_{XY})/2 .
$$
In the normalized sign basis of $M^\perp$ the two diagonal entries of $A,B$ coincide and the off-diagonal entries are opposite, with magnitude $\sqrt{|X||Y|}/2$. Hence $B=J_x A J_x$ for $J_x=I-2xx^{\mathsf T}/|X|$. A support of size two would make the corresponding reflection a transposition. Moreover equal full walk rows would give $e_i-e_j\in M^\perp$, forcing a support of size two. Thus all full walk rows are distinct in a counterexample.

## The deleted resolvent

Fix $v\in Y$. The reflection $J_x$ fixes $e_v$ and $\mathbf1$. On the remaining coordinates the two deleted walk functions are therefore $w=(zI-A_{-v})^{-1}\mathbf1$ and $J_x w$. Their entry multisets agree since the deleted graphs are isomorphic. Outside $X$ the entries are identical. Put $a=x^{\mathsf T}w/|X|$, restricting $x$ to the card. This is nonzero since the coefficient of $z^{-2}$ in $x^{\mathsf T}w$ is $-x^{\mathsf T}Ae_v=-|X|y_v/2$.

Write $u=w-ax$. On $X$ the two multisets compare $u+ax$ and $u-ax$. Subtracting the two sign-class counting measures of $u$ gives a finite signed measure invariant under translation by $2a$. This must vanish, because any nonzero element of the additive group of rational functions has infinite order. Thus the two sign classes of $u$ match.

Schur complementation gives $w_i=f_i-Q_{iv}f_v/Q_{vv}$. On $X\times Y$, $Q-R$ is a multiple of $xy^{\mathsf T}$, while $f$ and the columns of $R$ are perpendicular to $x$. Centering removes exactly that extra term. This proves the theorem's identities. The denominator is the diagonal of the full resolvent, even after centering.

## Consequences

Pair the $|X|/2$ positive entries of $u$ with their negative matches. For every resulting pair $(i,j)$ the difference $w_i-w_j$ equals the same function $2a$. Subtract one reference pair from all others. The resulting $|X|/2-1$ independent differences of coordinate differences annihilate every column of the deleted walk matrix by expansion at infinity. This proves the corank bound. The two supports each force positive corank on all opposite deletions, giving the eight-card criterion.

On $X\times Y$ the $z^{-1}$ coefficient of $R$ is zero and the $z^{-2}$ coefficient is constantly $1/2$ by the checkerboard formula and projection. Thus the centered functions have second coefficient $\deg i-1/2$. The hidden eigenvalues are distinct and their eigenvectors have nonzero components on both signed supports. At each such eigenvalue outside the spectrum on $M$, $Q_{vv}$ has a pole while $R,f$ are regular. Evaluating the same matching gives the joint test.

Finally put $D=(A+B)/2$. The two sign directions are separate eigenvectors of $D$, and on $M$ its action equals that of $A$. Hence $(zI-D)^{-1}\mathbf1=f$ and its cross block on $X\times Y$ equals $R_{XY}$. Under the stated outside adjacency condition, $D_{X,V\setminus X}$ has the form $\mathbf1_X b^{\mathsf T}$. Block elimination then makes both $f|_X$ and every $R_{Xv}$, $v\in Y$, multiples of $(zI-D_{XX})^{-1}\mathbf1_X$. The centered vector restricted to $X$ is a nonzero multiple of $f|_X$ by the leading coefficient. Its sign pairing forces repeated full walk rows, the contradiction established above.

## Transfer to edge decks

For ProofAtlas rank 407, take a graph with at least four edges, remove its isolated vertices and apply the theorem to the remaining graph. If this graph has walk corank exactly two and fewer than eight of its vertex-deleted cards have positive walk corank, the original graph is edge-reconstructible. The other sufficient tests above transfer in the same way. Indeed the edge deck determines the number of isolated vertices and the vertex deck after their removal by the reconstruction results of Greenwell and Hemminger, *Reconstructing graphs*, Lecture Notes in Mathematics 110 (1969), 91–114, and Greenwell, *Reconstructing graphs*, Proceedings of the American Mathematical Society 30 (1971), 431–433. See also Lemma 2.3 of Cogentic, *Unconditional Edge Reconstruction of Simple Graphs of Linear Density*. Reattach the known isolated vertices after reconstruction. This consequence uses no linear density assumption.
