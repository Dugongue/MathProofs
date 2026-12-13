# Two families of arbitrary error slices

Fix $k=\mathbf F_q$. Suppose $T\in X\otimes Y\otimes Z$ has a presentation

$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i + A+C,\qquad
 A\in X\otimes Y_E\otimes Z,\qquad C\in X\otimes Y\otimes Z_E,
$$

where each indexed family is independent, $\dim Y_E,\dim Z_E\le a$ and $\max(\dim X,\dim Y,\dim Z)-h\le a$. Write $n$ for this maximum. The coordinate systems, error spaces and decomposition can all be unknown.

**Theorem.** Given $T$ and $a$, a deterministic Turing reduction to ordinary three-tensor isomorphism over the same field recovers the full stabilizer by generators and a transporter to an arbitrary second tensor of the same format when one exists. It has cost $q^{O_q(a^2)}(n+1)^{O_q(1)}$. Thus prescribed determinant triples can be tested and realized in polynomial time for $a=O(\sqrt{\log(n+1)})$.

We use the [one-mode search](OneModeSearch.md) and the biased samples and walks of [Finding tensor transporters by intersecting contraction images](../TensorSliceImages/Intersections.md). In the notation below $X$ is always the position contracted, $Y$ the output position and $Z^*$ the domain of the contraction matrix. We assume $n\ge1$.

## A small space found directly from the tensor

Let $M_\lambda:Z^*\to Y$ be contraction by $\lambda\in X^*$. Set $p=1/q$ and $b=(1-p)p$. Use a biased sample of $\lambda$ with bias at most

$$
 \eta=\min\{1/(8q^2 n),\ q^{-2a-2d}/(16q)\},
$$

where $d$ is any positive integer of order $O_q(a+1)$ large enough that $q^{2a}(1-b)^d\le 1/(16q)$. Use the same prescription with fresh visible coordinates on any target.

Let $U$ be the span of all $v\in Y$ contained in $\operatorname{im} M_\lambda$ on at least a $1-p/2$ fraction of this sample. Then $U$ can be computed in $q^{O_q(a)}(n+1)^{O_q(1)}$ time and has dimension $O_q(a)$.

For computation use the listing by intersections from the cited paper. Extend the $y_i$ to a basis, put $\xi_i=\lambda(x_i)$ and call the first $h$ coordinates with $\xi_i=0$ erased. The projection of the image on the erased coordinates has dimension at most $2a$, by the two bounds on the error ranks. For any qualifying $v$, the set of samples witnessing membership has intersection of density at least $p-\eta-p/2\ge p/4$ with **each** erasure event. Thus the walk lemma with density parameter $p/4$ and $m=n$ (padding with empty bad sets) gives a walk entirely witnessing membership and erasing each of the first $h$ coordinates on at least a $\rho=(p/4)^2/32$ fraction of its steps. In the intersection of its images take a maximal independent family among the first $h$ coordinate functionals. At each step at most $2a$ members can be erased, so there are at most $2a/\rho$ members. The dimension is at most $a+2a/\rho$. Enumerate every vector in each walk intersection satisfying this cutoff and check its empirical frequency. The sample and walk sizes give the asserted cost.

For the bound on $r=\dim U$, take a basis of qualifying vectors and choose at least $r-a$ independent coordinate functionals on $U$ from the first $h$. Their expected number erased is at least $(r-a)(p-\eta)$. For each sample the erased ones number at most $2a$ plus the number of basis vectors missing from the image, by projecting the basis onto those erased coordinates. Hence

$$
 (r-a)(p-\eta)\le 2a+rp/2,
$$

as required. The space $U$ need not be invariant.

## A hidden subspace inside every such computation

Fix a presentation from the theorem. For $f\in Y_E^*$ contract $A$ by $f$ to obtain $A_f\in X\otimes Z$. Let $\mathcal D$ be the span of the $x_i\otimes z_i$. Call $f$ low if the matrix $A_f$ has rank distance at most $4d+a$ from $\mathcal D$. Put

$$
 H=(\operatorname{span}\{f:f\text{ low}\})^\perp\ \subseteq Y_E .
$$

We claim that $H\subseteq U$, for **every** presentation. Extend the $z_i$ to a basis and write the first $h$ columns of $A_f$ as $b_i\in X$. If $f$ is not low, there exist $d$ indices such that the $2d$ vectors $x_i,b_i$ at those indices are independent. Otherwise take a maximal sequence of independent pairs and let $L$ denote its span. For each remaining index with $x_i\notin L$, one can subtract a multiple of $x_i$ from $b_i$ to put it in $L$. There are at most $\dim L$ indices with $x_i\in L$. The resulting rank is at most $2\dim L+a<4d+a$, including the at most $a$ extra columns. This contradicts the choice of $f$.

If $H$ is not contained in $\operatorname{im}M_\lambda$, some functional on $Y$ annihilates that image and is nonzero on $H$. Its restriction $f$ to $Y_E$ cannot be low. The contribution of $C$ after applying this functional to the contracted tensor is some $z\in Z_E$. At every erased index this forces $\lambda(b_i)+z_i'=0$, writing $z_i'$ for the corresponding coordinate of $z$.

For fixed $f,z$, at each of the selected $d$ indices a uniform $\lambda$ violates this implication with probability $b$, independently. The probability of meeting all $d$ conditions on the biased sample is at most $(1-b)^d+q^{2d}\eta$ by summing affine atom errors for the $2d$ evaluations. Union over at most $q^{2a}$ pairs gives probability at most $1/(8q)$ that the image misses any part of $H$. Thus $H\subseteq U$. Applying this to the transported presentation proves that **every** transporter carries $H$ inside the computed target space.

## Reduction after taking a quotient

Project $Y$ modulo $H$. The dual of $Y_E/H$ has a basis of at most $a$ low functionals. In the corresponding primal basis, write the projected $A$ as a sum of their contractions tensored with the basis vectors. Split each contraction into a member of $\mathcal D$ and a matrix of rank at most $4d+a$. Absorb the diagonal terms into the projected $y_i$, changing them only by vectors in $Y_E/H$. The remainders enlarge the error support in $Z$ by at most $a(4d+a)$.

The modified $y_i$ have rank at least $h-a$ by further projection modulo $Y_E$ in the original coordinates. Keep a maximal independent subfamily and absorb the at most $a$ other terms into the error by including their $z_i$ in its support. This is the one-mode promise with parameter at most $2a+a(4d+a)$, including dimension deficits.

Compute $U$ on each input after testing ordinary isomorphism. Enumerate every possible subspace of dimension at most $a$ in each computed space and every isomorphism between the two chosen subspaces. Use the one-mode search with this map prescribed, on the original pair with the indicated quotients. Give each run its promised time bound and discard any purported witnesses that fail direct verification. This costs $q^{O_q(a^2)}(n+1)^{O_q(1)}$ in total. For a transporter request, the true $H$ and the restriction of any transporter to it occur among the trials.

For stabilizer generation do the same with the source against itself. Retain one verified witness per successful trial and the verified generators of the pointwise stabilizer for each subspace compared to itself with the identity map prescribed. For the true $H$, every automorphism agrees on $H$ with one retained witness. Canceling that witness leaves an element of the pointwise stabilizer, whose generators are included. Extra verified automorphisms are harmless. Finally take the determinant image of the generators and translate by an attained transporter. This proves the theorem. $\square$
