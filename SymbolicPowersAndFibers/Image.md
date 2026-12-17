# Smooth missing values and a nonflat collision

Use [the quotient charts](Quotient.md) and [the fiber rule](Fibers.md). The base field is algebraically closed of characteristic two.

## A sharp image test on the charts

For $2\le a\le b\le c$ with $b\ge3$, the quotient on these charts is surjective on geometric points exactly when $c$ is odd or $c>ab$. If $c$ is even and $c\le ab$ the **global** map to the spectrum of polynomial invariants also fails to be surjective. This last conclusion only needs one chart. We make no claim about unexplored target strata in the other cases.

It remains to show that the omitted set actually meets a full-algebra chart for every indicated format. Put $n=ab$. A missing point needs an alternating $D$ of rank $c$ with $\lambda=0$. First construct a full-algebra alternating $D_*$ of rank $r_0=2\lceil b/2\rceil$.

Let $A$ be the adjacency matrix of a path on $b$ vertices, $C=E_{12}$. On the first two blocks of size $b$ use

```math
 D_2=\begin{pmatrix}A&C\\ C^t&0\end{pmatrix}.
```

For even $b$, $A$ is invertible by the two-step endpoint determinant recursion and $C^tA^{-1}C=0$ by alternation. For odd $b$ the radical of $A$ is spanned by the sum of the odd vertices by the path recurrence. The second block adds one vector pairing nontrivially with that radical and all its other vectors are radical. Thus the rank in either case is $r_0$. Realize the displayed Gram in a nonsingular alternating space of that dimension by dividing by its radical. Denote the first block vectors there by $v_j$. They are independent, including for odd $b$ by the extra pairing. In the second block only the vector at index 2 is nonzero.

The first two partial traces of the Gram and its square are $A$ and $A^2+P$ with $P=E_{11}+E_{22}$. Since $PA(I-P)AP=E_{22}$ they generate $E_{11}$ and then all matrix units by powers of $A$ on the first endpoint.

For slice indices $i=3,\ldots,a$ add only a vector $z_i$ at index 2 of each new block, pairing against the $v_j$ as distinct coordinate functionals at indices $2,4,5,\ldots,b$ in that order, taking $a-2$ of them. Such vectors exist by independence and nonsingularity. Multiply all these new vectors by a common scalar $t$. Full generation of the partial traces persists for general $t$, by the witness at zero. For $b\ge4$ the block $(3,4)$ in the opposite ordering is $E_{11}$. The first columns of the blocks $(2,j)$ span $k^a$ for $t\ne0$: their rows as $j$ varies are $e_1^t+e_3^t,e_1^t$ and the chosen coordinate functionals multiplied by $t$, which are independent. Multiplication by $E_{11}$ and transposition supply all units.

For $b=3$ use the same choice, so the only possible additional functional is at index 2. The block $(2,3)$ is $E_{11}$ because only the first vector occurs at index 3 and it pairs to zero with the added vector. The same spanning argument works. The original two blocks always span the ambient symplectic space, so the entire Gram still has rank $r_0$.

Finally $r_0\le c\le n$. In an adapted basis for $D_*$ add $(c-r_0)/2$ disjoint hyperbolic pairs on the radical multiplied by a parameter. At nonzero parameter the rank is $c$, and the open tests persist generically since they hold at zero. With zero marked row this gives the required omitted value. The image criterion now follows from the marked-vector obstruction. For $b=2$ on an alternating Gram the two-by-two partial traces of all powers have trace zero (the characteristic polynomial of an alternating matrix in characteristic two has only even-power terms in even size, by the vanishing of odd principal minors). These symmetric two-by-two matrices with equal diagonal commute, so the partial traces cannot generate the full algebra there.

## A local normal form in format two by three by six

Take $D$ alternating of rank four in the preceding construction for $a=2,b=3$, without the rank-raising perturbation. Set $c=6$. Now $p=7,r=4,s=1,t=3$ in the fiber notation. The marked column belongs to the radical, so the fiber has residual cone $Z_{0,2}$, a point. The source, quotient and fiber are all smooth here, but the fiber has one more dimension than expected.

More explicitly use an invertible four-column Gram block not involving the mark and the Schur complement calculation of [Fibers](Fibers.md). The projection of the mark onto the residual symplectic plane is nonzero at every point over this value, since it was radical against the original four columns. It stays nonzero on an open neighborhood. Complete it locally to a hyperbolic basis. In the remaining two columns of that plane write the coordinates as $(\alpha,x)$ and $(\beta,y)$. The three residual pairings are

```math
 (x,y,\alpha,\beta)\longmapsto (x,y,\alpha y+\beta x).
```

Precisely, this is a local presentation after allowing smooth source factors, identity factors and the smooth frame base change of the target. The total-column version allows the mark to vary over nonzero vectors; local symplectic completion splits off that extra source factor. Thus statements about dimensions and flatness descend to the fixed-mark map.

Over $x=y=0$ the residual third coordinate must vanish, leaving a plane over the origin instead of an affine line. Missing points on the punctured third axis occur already with the cross terms of the marked column held at zero; then a nonzero marked projection is forced. Openness of the chart retains a neighborhood of zero on that axis. The plane parameters in the central fiber record the two values of the graph functional on the Gram radical, as in [the closed orbit construction](../TensorSymmetryResults/Closed.md). All those orbits are closed and have the same polynomial invariants.

