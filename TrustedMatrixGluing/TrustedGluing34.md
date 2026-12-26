# Gluing all largest trusted submatrices

This note addresses whole-site corruption. A rank estimate and a simultaneous reconstruction have different sharp support thresholds. In the reconstruction problem we require the answer to agree everywhere that an individual explanation declares reliable. In particular the procedure may not spend a second deletion budget.

## 1. Sharp thresholds

Let $V$ index explicitly based spaces $X_i$ over an arbitrary field. A symmetric bilinear form $L$ on their direct sum has site support bound $\Delta$ if every nonzero row combination has nonzero restriction to at least $\Delta$ sites. The zero form qualifies. A symmetric observation $A$ admits a $p$-site explanation if it agrees with such an $L$ on $H\times H$ for some $H\subseteq V$ of size at least $|V|-p$. Call $H$ a trusted set. The corrupted sites can change every block they touch. Diagonal blocks are included.

**Theorem 1.** For $\Delta>2p$, all explanations have the same rank $k$. It is exactly the minimum rank of an observed principal square on at least $|V|-p$ sites.

**Theorem 2.** For $\Delta>3p$ let $\mathcal W$ consist of **all** principal site sets of size at least $|V|-p$ on which $A$ has the minimum rank $k$ of Theorem 1. Put $D=\bigcup_{W\in\mathcal W}W$. There is a unique rank-$k$ symmetric form on $D$ that agrees with $A$ on every square $W\times W$ for $W\in\mathcal W$. Extending it by zero outside $D$ gives an equivariant rank-$k$ matrix agreeing with **every** explanation on its entire trusted square.

Determining $k,D$ and the glued form takes $(2k+2)^p N^{O(1)}$ field and elementary operations, where $N$ is the explicit length. No enumeration of all trusted sets or upper bound on rank is needed. The construction commutes with arbitrary site permutations and local changes of basis.

**Theorem 3.** At $\Delta=2p$ the rank need not be determined. At $\Delta=3p$ simultaneous agreement of rank $k$ can be impossible even over the rationals with scalar sites and $k=1$.

The gluing step deals with all minimum-rank squares, whether or not they individually extend to ideals satisfying the support promise. This distinction avoids testing that promise during the search.

## 2. Linear facts and rank

Deleting strictly fewer than $\Delta$ sites from both dimensions of an ideal preserves its rank. Indeed the retained columns span the original column space because no nonzero row combination vanishes on all retained sites. Restricting that column space to the retained rows is injective by symmetry. This argument works for arbitrary local dimensions.

Fix one explanation with trusted set $H$ and rank $k$. The square on $H$ has rank $k$ when $\Delta>2p$. For any principal set $W$ of size at least $|V|-p$, the intersection $H\cap W$ misses at most $2p$ sites. Its square is a restriction of the ideal and has rank $k$. Thus $A[W,W]$ has rank at least $k$. This proves Theorem 1 for every explanation.

A symmetric rank-$k$ form $B$ can be written
$$
 B=CJC^{\mathsf T}
$$
where $C$ is a basis matrix of its column space and $J$ is nonsingular and symmetric. With $P$ a left inverse of $C$ take $J=PBP^{\mathsf T}$. The factorization follows because $CP$ fixes the columns and, by symmetry, the transposed rows of $B$. Invertibility follows by rank. Two full-column-rank presentations of the same form differ by a unique change of coordinates with the corresponding congruence on $J$. These statements also hold over fields of characteristic two.

Suppose two rank-$k$ principal pieces coincide on an overlap having rank $k$. Choose one factorization in each. The factors restricted to the overlap have full column rank and identical column space. There is therefore a unique change of coordinates aligning them on the overlap, and this change aligns the pairing matrices. In particular every further row of either piece has forced coordinates relative to the chosen common frame.

## 3. Why all transitions are compatible

In general, unique changes between pieces need not compose around a cycle. Here the fixed trusted set $H$ gives a common comparison. For $W,W'\in\mathcal W$ the intersection
$$
 H\cap W\cap W'
$$
misses at most $3p$ sites. Under the strict bound its principal rank is $k$. Choose a factorization on $H$ and align every piece with it by the preceding linear fact. The two pieces agree on all of $W\cap W'$ in these coordinates. Indeed their unique change of coordinates on that entire overlap is already forced to be the identity on the displayed full-rank subintersection.

Use the resulting common coordinate rows on $D$ and the same pairing matrix. Their product is a rank-$k$ form extending each piece. Every rank-$k$ completion must have exactly these coordinates after fixing the frame on $H$, by uniqueness on overlaps. Hence the answer is independent of the explanation used in the proof and is equivariant. All trusted sets belong to $\mathcal W$ by Theorem 1. The zero-rank case simply returns the zero form.

## 4. Finding the form without the explanation

For a test rank $j$ search for a site set of size at least $|V|-p$ with principal rank at most $j$. Optionally require the set to contain a prescribed site $i$. Start with all sites. Whenever the rank is above $j$, find a nonsingular scalar minor of order $j+1$ by elimination. At least one of the at most $2j+2$ sites meeting its row or column indices must be removed. Branch over these sites except a required site. Reject when the budget is exhausted and the rank is still too large. Every admissible deletion set follows some branch because it must hit the minor. This is a deterministic search tree of depth at most $p$.

Try successive $j$ from zero until the first success with no required site. Theorem 1 identifies this rank as $k$. Keep one witness $W_0$. Next test each site at rank $k$ with that site required. This determines $D$ and supplies one witness $W_i$ per admitted site. Factor the square on $W_0$ and align the factors of $W_i$ using $W_i\cap W_0$. Take the rows of site $i$ from its aligned factor. The compatibility proved above applies to these arbitrary witness choices, so the product gives the required form. The number of searches is polynomial and every one uses branching factor at most $2k+2$. The choices of scalar minors, bases and witnesses have no effect on the output.

## 5. Two sharp examples

Take $p\ge1$. On two parts of size $p$, let the observed matrix be one on the first part squared and zero elsewhere. The zero ideal can trust the second part and the all-ones ideal can trust the first part. The nonzero ideal has minimum support $2p$.

For the second threshold take three parts of size $p$. Put ones within each part including the diagonal. Between the first and second and between the second and third put ones. Between the third and first put minus ones. Every two parts together admit a rank-one ideal on all $3p$ sites, since signs on those two parts can be chosen to realize their observed square and the remaining signs can be extended arbitrarily by ones. Each such ideal has minimum support $3p$. A simultaneous answer would have to agree on every pair of parts. On a transversal of the three parts its principal determinant is $-4$, so rank one is impossible over the rationals. This is a concrete failure of compatibility of the three changes of frame. $\square$
