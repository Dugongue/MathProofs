# Cheap replacement from equality of row spans or small products of row-difference ideals

Fix $n\ge4$ and an algebraically closed field $K$ of characteristic zero or two. Let $A$ be a finite commutative evaluation algebra of length $r$ for $P_n^{\otimes k}$ with its $nk$ row factors separate. The row charts trivialize the tensor line bundle, and the linear functional $\phi$ on $A$ gives every visible tensor coefficient. The algebra and functional may couple the copies. Put $C=2^{n-1}$.

## Criterion

In each copy choose $n-2$ rows and a representative from those rows. Subtract the representative's evaluation vector from each of those rows' evaluation vectors, coordinate by coordinate. Let $J_b$ be any ideal containing all resulting differences in copy $b$. There is a constant $L_n$ depending only on $n$ and the field characteristic such that

$$
C^k\ \le\ r+\sum_{\varnothing\ne S\subseteq[k]} L_n^{|S|}\dim_K\left(\prod_{b\in S}J_b\right).
$$

Whenever the right side is at most $r\exp(o(k))$, the Boolean evaluation algebra of length $C^k$ is a cheap replacement, and its row-matrix image dimension is exactly its length. In that algebra the non-anchor coordinate $x_i$ of each selected label satisfies $x_i^2=0$. Use the row matrix $\left(\begin{smallmatrix}x_i&1\\0&x_i\end{smallmatrix}\right)$, which is equivalent over the algebra to $\operatorname{diag}(1,0)$. Its Kronecker product has image a single free copy of the algebra.

For example, the right side has the stated bound if all products on more than $s=o(k)$ distinct copies vanish. Indeed each summand has ideal dimension at most $r$, so the bound is at most $r\sum_{j=0}^s L_n^j\binom{k}{j}$, which is $r\exp(o(k))$ at fixed $n$. Thus the criterion applies if the chosen rows in every copy have evaluation vectors agreeing modulo $\mathfrak m^{j(k)}$ on a local algebra with $\mathfrak m^{O(k)}=0$ and $j(k)\to\infty$. The annihilation condition can hold even when every copy has a nonzero difference ideal.

## Proof

Use Liu's $q=2$ flag-orbit linear flattening for the permanent, placing the two rows outside the designated set at its two endpoint slots. Its rank on $P_n$ is at least $cC$, where $c$ is its maximum rank on a pure tensor whose designated $n-2$ factors coincide and whose two endpoint factors are arbitrary. This follows from the rank ratio in Theorem 2 and Lemma 3 of Liu's paper. Permuting the slots only changes where the designated rows lie, since $P_n$ is invariant under row permutations. [Liu, *The border Waring rank of powers of a square-free monomial*](https://hexagonmath.org/pdf/2611.01115v1)

The scalar rank cap gives a free factorization over a generic field extension of any finite evaluation algebra. Parameterize a pure tensor in this class by its common vector and its two endpoint vectors. All $(c+1)$-minors of the resulting flattening vanish as universal polynomials, since they vanish on every scalar parameter point over the infinite field. Some $c$-minor is a nonzero parameter polynomial. At the parameters over $A$, add $t$ times a scalar direction at which the highest homogeneous part of this minor is nonzero. The leading coefficient of the resulting minor is a nonzero scalar, so it is a unit over $A\otimes_K K((t))$. Inverting that block and using the vanishing larger minors makes the Schur complement zero. This gives a factorization through free rank $c$ over $A\otimes_K K((t))$. The matrix before factorization is polynomial in $t$ and specializes to the original matrix at $t=0$.

For copy $b$ let $F_b$ denote the flattening of the unaltered pure row evaluation tensor over $A$, and $B_b$ the flattening with the designated row vectors replaced by their representative. The difference $D_b=F_b-B_b$ has every entry in $J_b$, by multilinearity. Expand the Kronecker product of the $F_b$ as the sum of terms $T_S$ using $D_b$ on copies in $S$ and $B_b$ elsewhere. For a fixed $S$, perturb only the $B_b$ factors as above. If the flag matrix has $N$ rows, the product of the $D_b$ factors has image in $J_S^{N^{|S|}}$, where $J_S=\prod_{b\in S}J_b$. Factoring the other copies through free rank $c$ therefore gives an intervening vector space of dimension at most $c^{k-|S|}N^{|S|}\dim_K J_S$ over $K((t))$. Applying $\phi$ entrywise to $T_S(t)$ preserves the bound because it restricts inputs to scalars and applies $\phi$ on outputs. Specialization of the scalar polynomial matrix cannot increase this rank. The empty set has the bound $c^k r$.

After applying $\phi$, the full Kronecker matrix is the external flag flattening of $P_n^{\otimes k}$, with rank at least $(cC)^k$. Rank subadditivity and division by $c^k$ prove the formula with $L_n=N/c$. $\square$

## How apolarity turns common spans into common coordinates

Suppose all rows of a copy admit the chart anchored at the same label, say label $0$. In any row, the $n-1$ non-anchor coordinates are linearly independent in $A$. To isolate the coefficient of any one of them, anchor one other row and use each other non-anchor label exactly once in the remaining $n-2$ rows. Fix a genuine permutation word in every other copy. The chosen functional evaluates this test to one on the missing label and to zero on each other label.

If two rows $r,s$ in the copy have equal non-anchor spans, let $x_{r,j}-x_{s,j}$ be their difference in label $j$. Anchor either $r$ or $s$ in turn, keep the other rows and other copies fixed, and use label $j$ in the remaining row. Row symmetry shows that the difference pairs to zero with every test product from the $n-2$ other rows and a fixed genuine word in each other copy. The coefficient-isolation tests just described separate their common non-anchor span, so the difference is zero in $A$. This applies without any hypothesis on the spans of other rows.

In particular, if $n-2$ rows have a common non-anchor span in all but $h$ copies, set $J_b=0$ in those copies. Alternatively, first evaluate a fixed genuine word in each exceptional copy, multiplying these values into the functional. The remaining copies have the same evaluation algebra and zero difference ideals, so $r\ge C^{k-h}$. The Boolean replacement then has length and row-matrix image at most $rC^h$, which is subexponential overhead if $h=o(k)$.

There is also a filtered version. Suppose $A$ is local, the non-anchor coordinates in the common label charts belong to $\mathfrak m$, and $\mathfrak m^{k(n-1)+1}=0$. If two rows have equal non-anchor spans modulo $\mathfrak m^j$ for $j\ge2$, then their corresponding coordinates agree modulo $\mathfrak m^j$. Indeed write their difference as a linear combination of the first row's non-anchor coordinates plus an element of $\mathfrak m^j$. Each coefficient-isolation test above belongs to $\mathfrak m^{k(n-1)-1}$, so the error is annihilated. The same tests eliminate all coefficients of the linear combination. This gives the growing-order jet criterion from equality of row spans modulo $\mathfrak m^{j(k)}$.

## Orthogonal ideals with small sets of affected copies

Suppose each $J_b$ is contained in $\sum_{\alpha:b\in S_\alpha} I_\alpha$, where $I_\alpha I_\beta=0$ for $\alpha\ne\beta$. Then $J_S$ is contained in the sum of those $I_\alpha$ for which $S\subseteq S_\alpha$. The estimate above gives

$$
C^k\le r+\sum_\alpha\bigl((1+L_n)^{|S_\alpha|}-1\bigr)\dim_K I_\alpha.
$$

If $\max_\alpha|S_\alpha|=o(k)$ and $\sum_\alpha\dim I_\alpha\le r\exp(o(k))$, this again yields subexponential repair. The union of the affected copies may be all of $[k]$.

For an example with no two rows having the same non-anchor span, take $k\ge2$, put $D=k(n-1)$, and start with the Boolean algebra on the $D$ non-anchor labels. Attach one chain $K[w_b]/(w_b^{D+1})$ for each copy $b$ by taking the fiber product over the common residue field and identifying its top generator $w_b^D$ with the Boolean top generator. In each row $r$ of copy $b$ use $z_{b,j}+c_r w_b$ for label $j$, with the $c_r$ distinct, and use $1$ for the anchor. These coordinates generate the entire algebra, since differences for equal labels recover every $w_b$ and then the $z_{b,j}$. The top-coefficient functional gives the permanent. A chain term with nonzero top coefficient would require $D$ non-anchor factors from a single copy, which has only $n<D$ rows. The length is $C^k+k(D-1)$. The coordinate differences generate $J_b=(w_b)$, which has dimension $D$, and $J_bJ_{b'}=0$ for $b\ne b'$. The product-ideal criterion gives an overhead bound of $1+O_n(kD/C^k)$. Distinct values of the $c_r$ give distinct row spans because projection onto the Boolean degree-one coordinates determines the coefficients of a row-linear combination uniquely.
