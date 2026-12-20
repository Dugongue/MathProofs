# A fixed rational frame with a unique dependence

Put $c=40$, $\ell=4c$, and let $D$ be a diagonal matrix with $2c$ entries each of $+1$ and $-1$. There is a rational $c\times\ell$ matrix $Y$ with columns $y_j$ such that

1. $YDY^t=0$ and every $c$ columns are independent.
2. If $\operatorname{rank}(YD\operatorname{diag}(a)Y^t)\le2$ for complex $a$, then all but at most two entries of $a$ are equal.

Consequently the only dependence among the squares $y_j y_j^t$ is the displayed signed one. Their span has exactly these projective rank-one points, all reduced.

## Genericity argument

Work first over $\mathbb C$. Rescale columns by square roots of the signs so the equation reads $YY^t=0$. The variety of full row rank isotropic frames is smooth and irreducible. Indeed the special orthogonal group acts transitively by extension of a hyperbolic basis, correcting determinant on the nonzero orthogonal remainder. Here one uses the standard connectedness of the complex special orthogonal group. Equivalently the frame equations have surjective differential at full row rank, with transitivity giving irreducibility from that of the group. The open condition that every $c$ columns be independent is nonempty since each individual minor can be made nonzero by permuting $[I,\sqrt{-1}I,0]$ and there are finitely many.

Fix a diagonal matrix $R=\operatorname{diag}(a)$ and let $s$ be the minimum rank of $R-\lambda I$ over scalars. For $3\le s\le2c-3$, using just the $s$ remaining columns gives

$$
\operatorname{rank}(YRY^t)\ge 2\min(c,s)-s\ge3
$$

by the matrix product rank inequality.

Suppose $s\ge2c-2$. Write $U$ for the row space. Every $R-\lambda I$ is injective on $U$, since a row combination vanishing on at least $c$ positions vanishes everywhere. Put $k=c/2=20$. Choose $k$ vectors $u_i\in U$ so that the $2k$ vectors $u_i,Ru_i$ are independent. Indeed modulo the span of the previous pairs, the projection of $U$ has rank at least two. If every projected pair were dependent, the projected map of $R$ on $U$ would be a scalar multiple of the projection. This follows by taking two independent images, comparing their sum and then adding kernel vectors. Thus $(R-\lambda I)U$ would be contained in a space of dimension less than $c$, impossible.

By a fixed invertible row change at the point, take those vectors as the first $k$ rows $Z$. On the isotropic $k$-frame variety the map $Z\mapsto ZRZ^t$ is submersive here. Indeed the joint differential of $ZZ^t,ZRZ^t$ has no nonzero annihilator, since for symmetric $P,Q$ the equation $PZ+QZR=0$ forces both zero. Forgetting the remaining frame rows is smooth. Directly, given a first-row variation preserving the first Gram block to first order, choose variations of the remaining rows with prescribed pairings against the whole original independent row list to cancel all cross terms and the remaining symmetric block.

Rank at most two of the full matrix forces this $k$-row block to have rank at most two. The latter locus has codimension $(k-2)(k-1)/2=171$ in the symmetric matrices, by choosing an image plane and a symmetric form there. Thus for fixed $R$ the bad locus has local codimension at least 171 at every bad point in the open frame set. The row change is fixed on each such neighborhood and costs no parameters. The incidence with $R$ adds at most $\ell=160$ dimensions by the fibre dimension bound. Its projection is therefore contained in a proper closed subset after taking closure. This proves the two assertions generically.

## Rationality and the intersection

Return to the split form $D$. Rational frames are dense. In rational hyperbolic coordinates with Gram blocks pairing two $c$-spaces and a residual nondegenerate block $J$, the open chart of frames with first block invertible has rows

$$
P[I,\ K-ZJZ^t/2,\ Z]
$$

with $P$ invertible and $K$ skew, since the Gram equation is precisely cancellation of the symmetric part. Rational choices are Zariski dense by this chart and irreducibility. Fix one rational frame once and for all. This is a constant-size choice independent of every input. If desired it can be specified by the first rational frame in a height enumeration passing the two assertions, decidable by elimination over algebraically closed fields. No growing search enters the reduction.

Subtracting a constant from $a$ changes no represented matrix. With support at most two, the rank is exactly the support size by column independence. This proves the dependence and point claims. A tangent to the cone of squares at $y_j^2$ has form $y_j v^t+v y_j^t$ and rank at most two. If rank two it would be a combination of two distinct column squares whose column span contains $y_j$. Independence of triples makes one of them $y_j$, but projecting both factors modulo $y_j$ kills the tangent and leaves the other square nonzero. Rank one forces proportionality to $y_j^2$. Thus the projective tangent space is zero at every point, proving reducedness.