# A symplectic form on the internal points of a minimal linkage

Use a [minimal linkage](../SeeseLinks/Critical.md) of order $k$ with terminal sets $X,Y$ and internal set $I$. All matrices are binary. Write the mixed adjacency and its inverse as
$$
 P=\begin{pmatrix}U&B\\ Q&A\end{pmatrix},\qquad
 P^{-1}=\begin{pmatrix}V&D\\ F&N\end{pmatrix},
$$
where $A$ is the symmetric internal adjacency with any diagonal. The critical linkage theorem gives invertibility, zero diagonal of $N$ and strict lower triangularity of $N$ in every linear extension of the tight-cut order. The full symplectic dimension below depends on the terminal order alone.

**Theorem.** Give the internal point $i$ the pair of $k$-component vectors
$$
 v_i=(De_i,Q^\top Ne_i).
$$
Use the alternating form $\langle(p,q),(p',q')\rangle=p^\top q'+q^\top p'$. In any such linear extension,
$$
 N_{ij}=[i\text{ later than }j]\langle v_i,v_j\rangle .
$$
Incomparable points are orthogonal. Toggling the diagonal at $z$ leaves the displayed vectors at and after $z$ unchanged and applies the same symplectic transvection
$$
 w\longmapsto w+\langle w,v_z\rangle v_z
$$
to every earlier vector.

**Proof.** The block equation $AN+QD=1$ and its transpose give
$$
 N+N^\top=N^\top QD+D^\top Q^\top N .
$$
The right side is the Gram matrix of the stated vectors. Strict triangularity gives the entry identity. A nonzero entry is a strict order relation by the inverse description of the tight cuts.

The one-entry inverse update has denominator $1+N_{zz}=1$. It changes $N$ to $N+Ne_z e_z^\top N$ and $D$ to $D+De_z e_z^\top N$. Thus the new vector at $i$ is $v_i+N_{zi}v_z$. This uses the **earlier** side of $z$, since $N_{zi}$ is zero at and after $z$. A common transvection on the entire resulting frame preserves every pairing and gives the equivalent later-side convention. The tight cuts do not depend on the diagonal since no diagonal occurs across a cut. $\square$

## What an approximation to the geometry must preserve

For every square binary matrix $C$ on $I$,
$$
 \left|\operatorname{rk}(C+N)-\operatorname{rk}(1+AC)\right|\le k .
$$
Indeed $1+AC=QD+A(C+N)$, while $C+N=N(1+AC)+(1+NA)C$ and $1+NA=FB$. This works for every internal diagonal.

More generally suppose a supplied recursive description as in [the derivation theorem](Derivations.md) generates a space $W$ of pairs $(u,v)$ with
$$
 r=|I|-\dim\pi_1 W,\qquad
 t=\dim\{v+Nu:(u,v)\in W\}.
$$
The vectors $v_i$ of the frame need no names. If $r+t=O(k)$, the [linear selection argument](Errors.md) with target $N$ yields a supplied matrix $C$ within rank $r+t$ of $N$. That argument needs only the generator matrix and the marked basis when supplying $C$, so neither $N$ nor any order appears in the formulas. Thus $\operatorname{rk}(1+AC)\le k+r+t$. The [matching theorem](../SeeseLinks/Sparse.md) gives growing terminal matchings. The diagonal on $A$ can be marked separately.

Here is a version allowing fragments instead of whole inverse columns. For each point $i$ let a complete derivation emit an input unit $e_i$ together with a sum of fragments on the output side. Suppose that, outside at most $ck$ missing indices, at least one complete derivation exists for each index. Require that every resulting sum differs from the later-point pairing column of $i$ by a vector in one common subspace of dimension at most $ck$. Then $r+t\le2ck$, even if the number of possible derivations is unbounded. The common error space can itself be entirely external. Every derivation counted in the span must obey the stated error requirement.

In particular the simultaneous obstruction in [the error theorem](Errors.md) can include any fixed menu of these descriptions for any choice of diagonal. The order comparison in the entry identity matters. The unrestricted Gram matrix already has rank at most $2k$, so approximating that matrix to this scale would always be possible with the zero matrix. The required approximation concerns its strictly triangular part.
