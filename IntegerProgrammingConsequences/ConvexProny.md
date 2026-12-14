# Prony reconstruction in arbitrary convex sampling windows

A signal on a lattice may consist of a few exponential terms with unknown frequencies. Which convex regions of samples suffice for reconstruction, independently of the frequencies? A covering radius gives a sharp sufficient condition. It works in positive characteristic, allows multiplicities, and requires no generic direction separating the frequencies.

The key to reconstruction is to slide two half-sized sampling windows in opposite directions. Their sums never leave the sample set. Overlaps identify the linear spaces extracted from successive Hankel matrices, and translating one window by a lattice vector recovers its shift operator.

## The theorem

Fix a lattice $\Lambda\simeq\mathbb Z^n$, a full-dimensional compact convex body $K$, and an algebraically closed field $F$. Put

$$
S=\Lambda\cap\operatorname{int}K,\qquad
\mu=\inf\{t>0: \Lambda+tK=\mathbb R^n\}.
$$

A point $z$ of the algebraic torus is a homomorphism $\Lambda\to F^\times$. A simple signal has the form

$$
f(u)=\sum_{j=1}^r c_j z_j(u),\qquad r\le k,
$$

with distinct $z_j$ and nonzero $c_j$. More generally, let $R=F[\Lambda]$ be the Laurent polynomial ring. Allow $f(u)=\ell(X^u)$ for a linear functional on $R$ factoring through a finite-dimensional quotient supported at points $z$. In its factor at $z$, let $h_z$ be the least positive integer such that the maximal ideal to that power is zero. Require $\sum_z h_z\le k$. Simple signals use $h_z=1$. This includes combinations of derivatives through total order $h_z-1$ at each point, using Taylor coefficients in arbitrary characteristic.

**Theorem.** Assume $k\ge1$ and $2k\mu<1$. The samples on $S$ determine $f$ everywhere. One can recover a vector $v$, a linear form $b$ and commuting invertible matrices $M_i$ for a basis of the lattice such that

$$
f(u)=b M_1^{u_1}\cdots M_n^{u_n}v.
$$

Their dimension is the rank of the full two-sided Hankel matrix $(f(u+v'))_{u,v'\in\Lambda}$. For a rational polytope given by inequalities in lattice coordinates, with the sample table supplied, the construction takes polynomially many field operations and polynomial-time rational bookkeeping in the description and table lengths. For a simple signal the joint eigenvalues then give all its frequencies and linear equations give the amplitudes. Extracting eigenvalues may additionally require polynomial factorization.

The condition is sharp as a guarantee using $\mu$ alone. In one dimension $K=[0,2k]$ has $2k\mu=1$. The $2k-1$ interior samples give a rectangular Vandermonde system on any $2k$ distinct nonzero frequencies. Each maximal minor is nonzero, so a null vector has all coordinates nonzero. Splitting its terms in two gives different $k$-term signals with identical samples.

The Hankel and quotient algebra approach is classical, see [Mourrain, *Polynomial-exponential decomposition from moments*](https://arxiv.org/abs/1609.05720). We use the [simultaneous interpolation theorem for lattice widths](SuccessiveWidths.md). In particular, writing $w_i$ for the successive independent widths there, the same reconstruction holds under

$$
C k\sum_{i=1}^n w_i^{-1}<1
$$

with a universal constant. That geometric estimate uses the [Letwin–Reis–Rothvoss smoothing lemma](https://hexagonmath.org/2612.01564v1) and the dimension-free Poincaré inequality. The proof below of the covering-radius criterion itself is elementary.

## Full rank in every translate

Pass to the minimal algebra

$$
A=R/\{p: \ell(pq)=0\ \text{for all }q\in R\}.
$$

The denominator is an ideal containing the original defining ideal. Thus $A$ is finite dimensional with the same bound on the sum of the local indices. The pairing $\ell(pq)$ on $A$ is nondegenerate by construction. Since monomials span $A$, its dimension equals the full Hankel rank.

For every $s>k\mu$, interior lattice points of **every** translate of $sK$ give monomials spanning $A$. Here is the interpolation argument. Choose $\mu<t<s/k$. The set $G=\Lambda\cap t(K-K)$ generates $\Lambda$, since the translates of $tK$ by the lattice are a locally finite closed cover of connected space and thus have connected intersection graph. For any $m\le k-1$ and $g_i=t(u_i-v_i)\in G$ with $u_i,v_i\in K$, one can translate all subset sums of the $g_i$ by one lattice vector into $a+s\operatorname{int}K$. Indeed take the vector in

$$
a+t\sum_i v_i+(s-mt)\operatorname{int}K.
$$

It exists by covering since $s-mt>\mu$ and a slightly smaller homothet fits in the interior. Hence any product of at most $k-1$ factors $X^g-c$ for $g\in G$ is available up to a monomial unit.

At one support point $z$, kill every other factor algebra at $y$ with $h_y$ copies of a difference $X^g-y(g)$ nonzero at $z$. Such a $g$ exists by generation. Append $j<h_z$ factors $X^g-z(g)$. These differences generate the local maximal ideal, so the products span its $j$-th graded piece. Each monomial unit acts there by a nonzero scalar. Descending from $h_z-1$ to zero yields the entire local factor, proving the claim.

## Recovering the translations

Translate $K$ by the negative of one sampled lattice point so $0\in\operatorname{int}K$, shifting the signal accordingly. This multiplies the functional by a monomial unit and leaves the minimal algebra unchanged. Undo the shift at the end using the recovered matrices.

If $k=1$, the signal is zero or a single term. Its amplitude is $f(0)$, and when nonzero we recover its character on $S$ by division. Differences from $S$ generate the lattice. More generally, the interior lattice points of $sK$ have generating differences whenever $s>2\mu$, by the subset-sum argument with $m=1$ and $\mu<t<s/2$. This settles the case $k=1$.

Suppose now $k\ge2$. For each real vector $a$ set

$$
U_a=\Lambda\cap(a+\tfrac12\operatorname{int}K),\qquad
H_a=(f(u+v'))_{u\in U_a,\ v'\in U_{-a}}.
$$

Every entry is known. Each side spans $A$ since $1/2>k\mu$. Hence the space $E_a$ spanned by the rows of $H_a$ is canonically isomorphic to $A$ via the map sending the row labeled $u$ to $X^u$. Indeed a relation on those rows means that the paired element vanishes against a spanning set. This also handles a zero signal, detected by rank zero.

For sufficiently close $a,a'$ the common row labels span $A$. In fact their windows contain a common translate of $sK$ for some fixed $k\mu<s<1/2$, by compactness and $0\in\operatorname{int}K$. More generally, whenever common labels span the row spaces, matching rows with the same labels gives a computable isomorphism $E_a\to E_{a'}$ inducing the identity on $A$.

Since $1/2>2\mu$, take generators $g$ from $U_0-U_0$. Travel along the segment from $0$ to $g$, composing common-label identifications back to $E_0$. At the endpoint $U_g=U_0+g$ and $U_{-g}=U_0-g$. The direct map from $E_0$ to $E_g$ matching $u$ with $u+g$ is well defined because after the opposite column translation the matrices agree entry by entry. This map induces multiplication by $X^g$. Following it by the identifications back to $E_0$ computes the desired operator entirely from the samples.

Here are details making the computation finite. Write $g=p-q$ with $p,q\in U_0$. Along $a=\theta g$, $0\le\theta\le1$, we have $q\in U_{-a}$ and $p\in U_a$ by convexity. Therefore all possible rows occur in $S-q$ and all possible columns in $S-p$. For each candidate label its admissible parameters form a relatively open interval, possibly empty, obtained by substituting into the strict facet inequalities. Discard redundant zero normals first. Sort all endpoints, retaining $0,1$, and visit those parameters and one midpoint of each intervening interval in order. At each endpoint its row set is contained in the row sets immediately alongside it, by openness. These endpoint rows already have full rank. Thus each identification in this finite chain is valid, even when many changes occur simultaneously.

Finally the row labeled zero gives the unit vector $v$ representing $1$ and evaluation at column zero gives $b$. Convert the generators to lattice basis shifts by polynomial-time integer linear algebra and use matrix inversion and repeated squaring for integral powers. There are at most $|S|^2$ generators and $O(|S|)$ visited parameters per generator. The construction has the asserted arithmetic cost. In the simple case $A$ is the product of copies of $F$ indexed by the distinct frequencies, so the joint eigenvalue and amplitude assertion follows.

