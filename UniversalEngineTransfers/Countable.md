# Countable cost matrices with finite zero sets

For a countable zero-one matrix $C$, consider the sublevels $Y_t=\{(p,q):p^\top Cq\le t\}$ on all probability laws in the sum of the $\ell^1$ metrics. Let $Y_t^{\rm fin}$ use only laws of finite support with the final topology of the finite rectangles. Let $K_t$ be the complex of finite row sets $A$ having game value

$$
b(A)=\max_{p\in\Delta(A)}\min_j(p^\top C)_j\le t.
$$

For finite $A$ the column patterns on $A$ form a finite set, so ordinary finite minimax applies. Give $|K_t|$ its usual weak simplicial topology.

**Theorem.** Suppose each column has only finitely many zeros. For every $0\le t<1$ the inclusion $Y_t^{\rm fin}\to Y_t$ is a homotopy equivalence. There is a natural zigzag of levelwise homotopy equivalences between $Y_t$ and $|K_t|$, commuting with all level inclusions below one. The row zero sets may be infinite. If both rows and columns have finite zero sets, the first comparison admits a cost-nonincreasing homotopy inverse using just two explicit changes of law.

## Finite row support by reweighting

Fix $t<r<1$ and write $d_i=(Cq)_i$. Replace $p$ by

$$
p'_i=\frac{p_i[r-d_i]_+}{\sum_l p_l[r-d_l]_+}.
$$

The denominator is at least $r-t$. The cost does not increase, since $d_i$ and $[r-d_i]_+$ have nonpositive covariance under $p$. This follows by averaging the product of their differences on two independent draws. Straight interpolation in $p$ also does not increase cost. This map is continuous since the change in every $d_i$ is bounded by the $\ell^1$ change of $q$.

Near any given $q$, only finitely many rows can occur in $p'$. Indeed a positive entry requires more than $1-r$ mass on columns zero in that row. Choose finitely many columns holding more than $r$ mass, a condition persisting nearby. Every such row has a zero on one of these columns, proving the assertion. This stage never enlarges row support.

If rows also have finitely many zeros, repeat the same operation on $q$ against $p'$. The resulting pair has locally finite support in both coordinates and the homotopy preserves each rectangle. This proves the first comparison in this case.

## Compressing the second law when only columns are finite

For general row zero sets, cover $Y_t$ by open neighborhoods on each of which $p'$ is supported on a fixed finite set $A$. On such a neighborhood choose one representative column per zero-one pattern on $A$ and move all mass of each pattern to its representative. This is a continuous linear operation on $q$. It leaves the expected cost against $p'$ exactly unchanged.

Use a locally finite partition of unity on $Y_t$ subordinate to the neighborhoods and take the corresponding convex combination of the compressed laws. The combination $q'$ is continuous and takes values locally in one finite column simplex. Straight interpolation from $q$ to $q'$ preserves the cost against $p'$. The final map $(p,q)\mapsto(p',q')$ therefore takes values continuously in $Y_t^{\rm fin}$. Its homotopy from the identity uses only finitely many extra coordinates on any compact finite rectangle by local finiteness. It consequently restricts to a homotopy in the final topology as well, using preservation of final topologies under product with the compact interval. This proves the first assertion without the row assumption.

## Passing through finite games

Choose increasing finite row sets exhausting the rows. At each step take a finite column set containing the previous columns, representatives of every column pattern on the current rows, and a growing initial segment of the column enumeration. This is a cofinal rectangular exhaustion. For each stage the row complex of the finite game is exactly the restriction of $K_t$ to those rows.

The finite comparisons from [Games.md](Games.md) are projection to the row image and inclusion of the row complex in that image. These commute with stage inclusions and level inclusions. Passing to the final-topology unions preserves their homotopy equivalences. Here is the standard justification. Each stage inclusion of the sublevels is a cofibration by compatible semialgebraic triangulation. The row images are finite unions of polytopes and their inclusions are likewise cofibrations. The simplicial inclusions are subcomplex inclusions. For such sequences the mapping telescope maps by a homotopy equivalence onto the union in its final topology, and stagewise equivalences induce homotopy equivalences of telescopes. This proves the claimed zigzag with the actual inclusions of the levels, independently of choices of inverses.

## Uniform column bounds

If each column has at most $s$ zeros and $b(A)\le t$, uniform mass on $A$ gives

$$
1-s/|A|\le b(A)\le t,\qquad |A|\le s/(1-t).
$$

Thus below any fixed $T<1$ only finitely many different game values can occur. Indeed the number of rows for any such face is bounded, and each bounded-size row set admits only finitely many different games after repeated columns are deleted. The filtration of countable spaces can still contain infinitely many cells and complicated extension problems. Its possible levels of homotopy change have no accumulation below one.
