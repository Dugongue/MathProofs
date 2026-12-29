# Extracting exact wires from a positive fraction of contraction directions

Write $S=X_{2^k}$ for $k\ge1$, $D=2^{kn}$. The supply $T$ is arbitrary, including helper legs. Suppose for arbitrarily small $\epsilon>0$ along unbounded lengths there is a rational image $M$ of at most $2^{\epsilon n}$ copies of $T^{\otimes n}$. Drop trivial output legs. Write $M_x$ for its contraction by a covector on one leg $a$, and use complex slice rank. For $h=2^{o(n)}$ let
$$
                d=\dim\{x\colon\operatorname{slice\,rank}(M_x)\le h\}
$$
be the affine dimension. We allow the sequences and constants to depend on $\epsilon$.

**Theorem.** Each of the following suffices for $S\lesssim T$.

1. $M$ is integral and congruent to $X_D$ modulo two, with $d=D\,2^{-o(n)}$.
2. $\|M-X_D\|_F=o(1)$, with $d=D\,2^{-o(n)}$.
3. $X_D=M+G+L$ with $G$ even integral, $\|M\|_\infty\le 2^{Kn}$ and $\|L\|_\infty\le 2^{-cn}$. Suppose $d\ge\alpha D$ for fixed $0<\alpha\le1$, $K\ge1$, and
$$
 c\ \ge\ \left\lceil 8(K+40k+40)/\alpha\right\rceil+30k+30.
$$

The third condition concerns the same image at the stated precision and magnitude. It is meaningful because the [finite slice approximation lemma](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md) permits a bound $K$ independent of accuracy if the modulus is fixed at two. It gives no guarantee of a favorable locus for those images. The earlier [geometric extraction theorem](../TwoDiagonalRestrictionsAndNetworkSupplies/Geometry.md) allows different height bounds but required a locus of codimension at most $D^{1-\eta}$.

## 1. Selecting the legs

The differentiation argument in Section 1 of the geometric extraction theorem gives a $d$-dimensional linear subspace of first-leg covectors on which $M$ is a sum of at most $h$ products on balanced splits and $h$ slices. Indeed differentiate a slice decomposition at a generic point of a component of dimension $d$, using a transcendence basis among its coordinates. The derivative of each vector factor gives a balanced term, and the derivative of the matrix factor gives a slice. Independent derivatives and the decomposition descend to algebraic numbers by polynomial solvability, imposing a nonzero minor via an inverse variable.

Stay in the subspace annihilating the $a$ slices, of dimension at least $d-h$, and select
$$
                      m=\left\lfloor\frac{d}{n(h+1)^2}\right\rfloor
$$
covectors there. On $a'$ restrict the output rows to the annihilator of its slices, losing at most $h$ dimensions. On $b,b'$ kill their slices and also every evaluation of the side products on the $m$ selected first-leg covectors. The codimensions on these two legs are each at most $h(m+1)=o(D)$. After such a selection the result has crossed rank at most $h$ on $aa'\mid bb'$. We need its flattening on $ab\mid a'b'$ to have rank $\Omega(mD)$.

In case 1 make the choices over a number field and a discrete valuation ring above two. On each leg take bases of the saturated lattices of allowed rows, keeping $m$ basis rows on the first leg and all allowed rows elsewhere. Saturated submodules of free modules over the discrete valuation ring are direct summands, so these choices have full row rank after reduction. On the residue field the target pairs have ranks at least $m-h$ and $D-2h(m+1)$ by the matrix product rank inequality. The reduction of $M$ is identical, giving the desired characteristic-zero rank. In case 2 use orthonormal rows. The two projected wires have at least the same numbers of unit singular values by intersecting the corresponding row spaces (conjugating one space for the bilinear pairing). The perturbation has operator norm $o(1)$ after projection. This proves the required rank.

## 2. Short integral rows near complex subspaces

For case 3 use the following elementary lemma. Let $V\subset\mathbb C^D$ have codimension $q$, and $1\le s\le D-q$. For fixed positive $A,B$ suppose
$$
                (D-s)A>q(A+B+2k+3)
$$
for all large $n$. Then there are $s$ Gaussian integral rows, independent modulo $1+i$, each of Euclidean norm at most $2^{(A+2k+2)n}$ and at distance at most $2^{-(B-2k-2)n}$ from $V$.

Take Gaussian grid vectors with real and imaginary coordinates from $0$ through $\lfloor2^{An}\rfloor$. Project to $q$ orthonormal coordinates on $V^\perp$ and partition the real and imaginary coordinates there into intervals of mesh $2^{-Bn}$. There are at most $2^{2qn(A+B+k+2)}$ boxes for large $n$. A complex affine space of dimension less than $s$ contains at most $(\lfloor2^{An}\rfloor+1)^{2(s-1)}$ grid points by a coordinate injection. The inequality gives a box with differences spanning at least $s$ dimensions. Choose $s$ independent differences. Their norms and distances are bounded by $\sqrt{2D}\,2^{An}$ and $\sqrt{2D}\,2^{-Bn}$.

Saturate their span in the Gaussian lattice. In the coordinates of the chosen differences this lattice contains $\mathbb Z[i]^s$ and is contained in a fixed fractional dilation of it by a nonzero minor. It has a triangular basis with all coefficient moduli at most one. In fact the last coordinate ideal contains one and is principal with generator of modulus at most one. Lift that generator and reduce earlier coordinates modulo Gaussian integers. Recurse on the zero last coordinate. Multiplication back to the original space loses at most a factor $s$ in both bounds. Saturation gives independence modulo $1+i$ since the quotient is torsion free. This proves the lemma.

## 3. Simultaneous errors

Set $A=\lceil8(K+40k+40)/\alpha\rceil$ and $B=K+30k+30$. Apply the lemma with $s=m$ on the first allowed subspace of codimension at most $D-d+h$. Its inequality follows since $m+h=o(D)$ and $\alpha A>B+2k+3$. Orthogonally project the Gaussian rows to the exact allowed subspace. Use these projected rows to define the side constraints for $b,b'$.

On each other leg, let $q'$ be the codimension of its allowed subspace. Apply the lemma with $A'=1$, $B'=A+B+5k+5$ and
$$
                    s'=D-\left\lceil\sqrt{D(q'+1)}\right\rceil .
$$
The inequality holds since $D-s'$ dominates $q'$ by a factor tending to infinity and $D-s'\to\infty$. On $a'$ this loses $o(m)$ dimensions since $q'\le h$. On $b,b'$ it loses $o(D)$. Again project to the exact spaces.

Apply all four Gaussian matrices before projection to $X_D-G$. This gives an integral matrix over $\mathbb Z[i]$ whose reduction modulo $1+i$ has rank at least $(m-o(m))(D-o(D))$, by the two wire rank inequalities. Take a square minor of that size nonzero after reduction. Its determinant has modulus at least one. Its entries are bounded by $2^{O(n)}$ since $X_D-G=M+L$.

The matrix obtained by applying the projected rows to $M$ differs entrywise by at most $2^{-3kn}$ for all large $n$. Here are explicit bounds. Use $D^4$ times the product of four row norms as the entrywise operator bound. The exponent per $n$ for the transformed $L$ is at most
$$
       4k+(A+2k+2)+3(1+2k+2)-c .
$$
In telescoping the changes in $M$, changing the first leg gives at most $4k+K-B+2k+2+3(1+2k+2)$. Changing another gives at most $4k+K+A+2k+2+2(1+2k+2)-B'+2k+2$. Each bound is strictly below $-3k$. Projection never increases the row norm. The minor has size at most $D^2$, so its singular values beyond the rank of the projected image are at most $2^{-kn}$. All others are at most $2^{O(n)}$. The determinant bound forces the required constant fraction of rank.

## 4. Exact recovery

The selected tensor is a sum of at most $h$ products $A_j\otimes B_j$ across the diagonal pairing. Its matrix rank on $ab\mid a'b'$ is at least $\delta mD$ for a constant $\delta>0$. Orient $A_j$ with input dimension $m$ and output at most $D$. Repeatedly quotient its output by the image of a nonzero span combination of rank less than $s_0=\lfloor\delta m/(2h)\rfloor$ and reexpress with independent first matrices. Each step drops the span dimension and loses at most $s_0D$ rank. Some remaining $B_j$ therefore has rank at least $\delta D/(2h)$ since each first matrix has rank at most $m$.

The independent-evaluation argument of [the earlier geometric theorem, Section 3](../TwoDiagonalRestrictionsAndNetworkSupplies/Geometry.md) isolates this term on $\lfloor s_0/(2h)\rfloor$ first-wire coordinates. This yields two equal wires of size $D\,2^{-o(n)}$. Solvability of the resulting restriction equations over $\mathbb C$ gives solvability over a number field. Tile the target using $2^{o(n)}$ copies and descend at fixed block by expanding each powered local map in a rational field basis and taking a rational functional sending one to one. The field cost is constant in the subsequent powering. Sending $\epsilon$ to zero proves the theorem. $\square$
