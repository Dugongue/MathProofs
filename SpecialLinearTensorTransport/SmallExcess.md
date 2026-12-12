# Linear excess and the socle threshold over three elements

Let $k=\mathbb F_3$. For a commutative associative unital local algebra of dimension $N$ with residue $k$ let $t$ be its socle dimension. Write $r$ for the ordinary rank of multiplication over $k$ minus $2N-1$, and $s$ for $N$ minus the maximum rank of a product pairing $(x,y)\mapsto\lambda(xy)$ over the algebraic closure.

**Positive result.** An absolute constant $C$ suffices in
$$
                  N>C\,3^t(1+r+s)
                  \quad\Longrightarrow\quad
                  \text{a unital automorphism of determinant }-1 .
                  \tag{1}
$$
Thus on this class all comparison determinant triples to any target reduce to one ordinary TI decision over $k$. This improves the quadratic dependence on $r$ in [CubicPads](CubicPads.md).

**Transfers in the other direction.** Fix any rational $0<\alpha<1$. The unrestricted special-linear TI to ordinary TI reduction question over $k$ is equivalent to the same question on each of the following classes, both for polynomial-time Turing and polynomial-time many-one reductions. The pairs are multiplication cubes as above, with $N$ even, $r,s\le N^\alpha$ on both sides and the maximum pairing rank attained over $k$. The first two modes admit invertible contractions.

1. Geometric border rank at most $N+N^\alpha$, radical sixth power zero, and
$$
                       t\le(1-\alpha)\log_3 N+O_\alpha(1).
$$
2. Geometric border rank exactly $N$, smoothable algebras, and
$$
                  t\le(1-\alpha)\log_3 N+\log_3\log_3 N+O_\alpha(1).
$$

For example if $r,s\le N^\alpha$, (1) already settles the comparison test whenever $t\le(1-\alpha)\log_3 N-C_0$ for a sufficiently large constant $C_0$. In the first transfer we attain the threshold up to an additive constant. In the second a logarithm of a logarithm remains. Both transfers preserve the original determinant characters individually. They do not settle the unrestricted direction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

The constructions use the signed evaluation sets in [ManyLines](ManyLines.md). Repetition of the same socle directions requires controlling the orthogonal action on their multiplicities. We recover it by intersecting kernels and perpendicular spaces. To get exact minimum border rank we also deform a truncated polynomial algebra with its dual. For context on products and limits see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), [*Symmetric Powers: Structure, Smoothability, and Applications*](https://academic.oup.com/imrn/article/2025/18/rnaf277/8262203), and [LowProduct](LowProduct.md) on ordinary rank near the local Alder–Strassen bound.

## 1. A neighborhood estimate on the entire radical

Use [CubicPads, Section 1](CubicPads.md) with $J$ the radical, $m=N-1$, $d=3r+1$, and $D$ the space of dimension at most $d$ there. Recall its two bases $u_i,v_j$ of $J$ and formula
$$
            u_i v_j=p_{ij}\widehat u_i+q_{ij}\widehat v_j+e_{ij},
 \qquad
            \widehat u_i-u_i,\ \widehat v_j-v_j,\ e_{ij}\in D,
$$
with error tensor of rank at most $d$. Positions inactive on either side are those mapping to zero in $Q=J/(J^2+(J\cap D))$. On active pairs $p_{ij}=-q_{ij}$, and the graph used there has an edge exactly when this common support is present.

Put $h=d+s$. We replace the two quadratic estimates of Section 2 there. For **any** set $S$ of rows let $\Gamma_q(S)$ be the columns $j$ with $q_{ij}\ne0$ for some $i\in S$. Then
$$
                         |\Gamma_q(S)|\le2|S|+3d.             \tag{2}
$$
Indeed take $u=\sum_{i\in S}a_i u_i$ with uniform independent coefficients. For each $j$ with $\sum_i a_i q_{ij}=1$ the invertible multiplication by $u-1$ sends $v_j$ into $D$ plus the span of the $u_i$ with $a_i\ne0$. The expected number of such $j$ is $|\Gamma_q(S)|/3$ and the expected number of nonzero coefficients is $2|S|/3$. The transpose estimate applies to the $p$-neighbors of any column set.

For the inactive row bound let $V_a$ be the span of the active columns. As in [CubicPads, Section 2](CubicPads.md), all but $3d$ inactive rows have both coefficients zero against every active column. Indeed $q_{ij}=0$ for these pairs by projection to $Q$, and the average count of inactive rows with $p_i(v)=1$ for uniform $v\in V_a$ is at most $d$ by invertibility of $v-1$. Killing the first-slot forms of the error tensor on the remaining inactive span leaves a space $H$ annihilating the ideal $I=V_a+JV_a$, of dimension at least the inactive count minus $4d$.

At most $d$ further columns suffice with $V_a$ to generate the radical as an ideal, by spanning modulo $J^2$ and nilpotence. For this column set $S$ the entire span of the selected columns and their products by $J$ lies in the sum of $D$, the selected column span and the $p$-neighbor row span. By (2) this has dimension at most $7d$. Thus $\dim A/I\le1+7d$. A pairing attaining the geometric rank takes $H$ into the annihilator of $I$ in the dual with kernel of dimension at most $s$, after scalar extension. The inactive count is at most $11d+1+s\le12h$, and the transpose argument bounds the columns.

Now mark the active columns with two equal incident labels in the active graph and choose one such row pair per marked column. Take a maximal collection of marked columns in which neither row chosen by any member meets another member. If its size is $b$, the $2b$ selected rows are distinct. Choose coefficients on the $b$ columns to make the first displayed product coefficient one on all $2b$ rows. Multiplication by this linear combination minus one sends the corresponding row vectors into $D$ plus the selected column span. Thus $2b\le d+b$. By maximality every marked column is within distance two of a selected column. Applying (2) and its transpose in the active graph gives at most $2(2b+3d)+3d\le13d$ marked columns. The same holds for rows. Over three elements this covers every degree greater than two and every degree two with nonopposite labels.

These are the only changes needed to use [CubicPads, Sections 3–6](CubicPads.md). More explicitly, its estimates require at most $12h$ inactive positions per side, at most $32h$ repeated-label vertices per side, the neighborhood estimate and $d+s\le h$. All hold here with $h=d+s$. The simultaneous linear-part selection, four-cycle deletion and skew rank argument there therefore give at least $m-14278h$ nonzero socle products with the coordinate identities (8) there after the indicated restrictions. On a largest group from one projective socle line the final codimension is at most $124h$. Hence $C=10^6$ suffices in (1), since $h\le3(1+r+s)$. The resulting vector $x$ has $xJ=kx^2$ with $x^2$ nonzero in the socle. Negating $x$ and fixing the multiplication kernel in $J$ and the identity gives the asserted reflection. The one-decision determinant calculation is exactly Section 6 there.

## 2. Two repeated pairings

From here on $d$ denotes a sufficiently large odd construction parameter, $a=d+1$, $W=k^a$ and $M$ is between $0.84\cdot3^d$ and $0.96\cdot3^d$. Use the dense affine set $S$ of size $M$ of [ManyLines, Section 1](ManyLines.md), with the minor size adjustments below. Put $q_z=(1,z)^t$ for $z\in S$. For odd $l$ take $l$ copies of a space $H$ with a symmetric product $\mu:H\times H\to W$ and use the sum
$$
     \mu_l(x,y)=\sum_{i=1}^l\mu(x_i,y_i)
               \quad\text{on }H^{\oplus l}=H\otimes k^l .
$$
Thus on pure tensors the auxiliary pairing is the ordinary dot product. We will have the following properties.

* The first-coordinate scalar form is nonsingular. Every nonzero base-field scalar combination has rank at least $l\,3^d/2$.
* Every comparison of this repeated product with itself is $1_H\otimes G$ on the inputs for $G\in O_l(k)$ and identity on $W$. In particular its input determinant is one, since $\dim H$ is even.

We need two versions.

**Version A.** Adjust $M$ by at most five points to make it odd and prime to three. Put
$$
               H=\{x\in k^M: \ \sum_z x_z=0\},\qquad
               \mu(x,y)=\sum_z q_z x_z y_z .
$$
The first-coordinate dot product on $H$ is nonsingular by $3\nmid M$.

**Version B.** Keep the even $M$ and signs $\sigma_z$ of [ManyLines, Sections 1–2](ManyLines.md). Use $C$ with columns $\sigma_z q_z$, $H=\ker C$ and $\mu(x,y)=C(x\star y)$ with $\star$ the coordinatewise product. Thus $\dim H=M-a$. The nonsingularity follows from the second moment there.

In both versions a scalar form for $\lambda\in W^*$ has rank on a single copy between the weight of $(\lambda(q_z))_z$ minus $2a$ and that weight. This proves the scalar rank bound for large $d$. The hyperplane counts of [ManyLines, Section 1](ManyLines.md) have separations growing faster than $d$, so the bounded adjustments do not affect the proof there that the dual lines of the coordinate functionals $\lambda_j$ and $\lambda_j-\lambda_0$ for $1\le j\le d$, and $\lambda_0$ itself, are individually fixed. Indeed all ranks are simply multiplied by $l$. Thus every output map is $\rho I$.

### Recovering the multiplicity action

In Version A take two distinct points $z,z'$ and their affine line $F$. Over the algebraic closure choose a functional killing $q_z,q_{z'}$ and nonzero on all columns outside $F$, by avoiding finitely many proper subspaces. The kernel of its scalar form on $H$ is exactly the space of vectors supported on $F\cap S$ with coordinate sum zero. Indeed after diagonal multiplication a kernel vector is constant on all coordinates, and this constant must be zero at $z$. For the repeated product the kernel is the corresponding tensor product with the multiplicity space. It is invariant since the output is scalar, and it is defined over $k$.

If $F\cap S$ has two points this recovers $(e_z-e_{z'})\otimes k^l$, using the coordinate vectors $e_z$. If it has a third point $u$, take a second line through $u$ and any point of $S$ outside $F$. Intersect the first recovered kernel with the perpendicular of the second for the first-coordinate scalar pairing. The two lines meet only at $u$ and the second kernel has arbitrary multiplicity vector there, so this imposes vanishing at $u$. Thus all the displayed two-point spaces are individually fixed.

In Version B use [ManyLines, Section 3](ManyLines.md). For each full affine line $F$ in $S$ the signed indicator $e_F$ there spans the intersection of the scalar kernels vanishing on the line and nonzero on the missing moment point. Repetition tensors this intersection with $k^l$. Hence every $e_F\otimes k^l$ is fixed.

Write $v$ for the respective two-point vector or signed line indicator. On the fixed tensor-product spaces write the action as $v\otimes x\mapsto v\otimes G_v x$. Whenever two distinct supports meet in one point their product is nonzero, so
$$
                              G_v^t G_w=\rho I .
$$
In both cases this intersection graph is connected and has a triangle. For pairs this follows from taking all pairs, and for lines it follows from the density argument of [ManyLines, Section 3](ManyLines.md). Thus all the $G_v$ equal a single $G$ with $G^tG=\rho I$. The underlying vectors span $H$, directly in Version A and by the affine difference calculation there in Version B.

Since $l$ is odd and the determinant of $G^tG$ is a square, $\rho=1$ over $k$. This proves both properties.

## 3. The first transfer

Use the hard algebra $B$ of [ManyLines, Section 5](ManyLines.md) of dimension $3n$ from a chosen character of the original comparisons. We recall that $n$ is even, $B$ has socle dimension two, $J_B^6=0$, its maximum pairing rank is $2n$ over either field, and it is smoothable with marked residue. The unital comparison determinants on the pair of hard algebras are exactly the chosen character values.

Form
$$
                    P_A=k\oplus H^{\oplus l}\oplus W
$$
with just the product $\mu_l$ among radical blocks, in Version A. Use the same padding on both sides. Write $N=3n+l(M-1)+a$ for the dimension of $B\times_k P_A$. It is even, and the socle dimension is $t=a+2$. Require $3n<l\,3^d/2$. The argument of [ManyLines, Sections 6–7](ManyLines.md) applies to the separation of the two radicals. On the entire radical the low-rank scalar forms of rank at most $3n$ on the product into the radical square detect precisely the annihilator of $W$. Their common radical is $\operatorname{Soc}(B)\oplus H^{\oplus l}\oplus W$, whose annihilator inside the radical is $J_B\oplus W$. Taking the quotient by $W$ recovers the hard radical and the complementary action is a comparison of $\mu_l$. The added determinants multiply to one. Every hard comparison extends trivially. The maximum scalar pairing rank on the total algebra is $2n+l(M-1)$, using the first coordinate on $W$ and a maximizing functional on $B$. For the upper bound the pairing on $J_B$ has rank at most $2n-2$, as shown there, and the unit adds at most two. Thus
$$
                           s=n+a .
$$

The ordinary rank cost besides the shared scalar product is $M+(M-1)$ per copy for the diagonal terms and the residue-linear terms on $H$, using the two products per position of [ManyLines, Section 4](ManyLines.md) with just $M-1$ positions for the second products. Add $2a$ for the residue-linear terms on $W$. Schoolbook multiplication on $B$ therefore gives
$$
                           r\le (3n-1)^2+l.                  \tag{3}
$$

**Geometric cost.** The padding is a restriction by three linear maps of a smoothable multiplication with $l+a$ more coordinates. To see this, let $T:k^{lM}\to W$ have the unsigned columns $q_z$ on each copy. Define a new check map on $k^{lM}\oplus W\oplus W$ with values in $k^l\oplus W$ by
$$
         (x,b,c)\longmapsto
         \left(\left(\sum_z x_{iz}\right)_{i=1}^l,\ Tx+b-c\right).
$$
It is onto. On its kernel use coordinate products followed by this check map, into a square-zero annihilator $k^l\oplus W$, and adjoin the identity. This algebra of dimension $1+lM+2a$ has a split smoothing with the residue marked by using the kernel columns and a section of the check map as in [ManyLines, Section 4](ManyLines.md).

Embed each input $x\in H^{\oplus l}$ as $(x,Tx,-Tx)$ in the new kernel, valid since $3=0$. Put the old annihilator into the second summand of the new one. On output project kernel vectors to the original coordinates followed by a linear retraction onto $H^{\oplus l}$, and annihilator vectors to $W$. Use identity on the units. The two new coordinate products cancel in the last component of the check map, so these maps give the old multiplication exactly. They extend by identity on the hard part of the fiber product. By gluing the marked smoothings as in [ManyLines, Section 6](ManyLines.md), the enlarged algebra has geometric border rank equal to its dimension. Linear restriction therefore bounds the desired geometric border rank by $N+l+a$.

## 4. Gluing repeated products with exact smoothability

Use Version B and take $l\ge17$ with $l\equiv1\pmod4$. Put
$$
          C_0=k[z]/z^l,\qquad Y=C_0^*\otimes W,\qquad
          X=H^{\oplus l},\qquad P_B=C_0\oplus Y\oplus X .
$$
The algebra $C_0$ acts by its dual regular action on $Y$ and by its residue on $X$. Write $W_i\subset Y$ for the copy of $W$ at the dual of $z^i$, $0\le i<l$. Thus $zW_i=W_{i-1}$ for $i\ge1$ and $zW_0=0$. Use $Y^2=YX=0$ and $X^2$ given by $\mu_l$ into $W_0$. These rules are associative by the residue action on $W_0$. The algebra is local with socle $W_0$, using nonsingularity of the first-coordinate form and faithfulness of the dual module. Its radical $K$ satisfies
$$
      K^j=z^j C_0\oplus\bigoplus_{0\le i\le l-j}W_i
                \quad (2\le j\le l),\qquad K^{l+1}=0 .
$$

To smooth $P_B$ replace $z^l$ by $\prod_{i=1}^l(z-\xi_i)$ with $\xi_1=0$ fixed. Keep the same power and dual power bases. Let $C_0$ act on the $i$th copy of $H$ by evaluation at $\xi_i$ and make its product land in the copy of $W$ given by the evaluation functional at $\xi_i$ tensored with $W$. Different copies have zero cross products. These formulas specialize polynomially to the preceding ones and preserve the residue at zero. At distinct roots this is a product of $l$ copies of the single smoothable algebra of [ManyLines, Section 4](ManyLines.md). Thus $P_B$ is smoothable with the residue marked. This also proves smoothability of $B\times_k P_B$.

### Separating the hard algebra in the presence of long chains

Write $J=J_B\oplus K$ for the radical of the joined algebra and use $b=6$. Take the intrinsic spaces
$$
                    T=\operatorname{Ann}_J(J^b),\qquad U=T\cap J^b.
$$
The product rules give
$$
                 T=J_B\oplus X\oplus K^{l-b+1},
                 \qquad U=K^{l-b+1}.
$$
Indeed in $K$ annihilating $z^b$ limits the dual components to $W_0,\ldots,W_{b-1}$, and annihilating $W_{l-b}$ requires powers of $z$ at least $l-b+1$. Thus $U$ kills $T$. Products in $T$ are the hard radical product plus $\mu_l$ into $W_0$, and $W_0=T^2\cap J^b$. The common radical in $T$ of the product modulo $W_0$ is $\operatorname{Soc}(B)\oplus X\oplus U$. Its annihilator inside $T$ is
$$
                              V=J_B\oplus U.
$$
Hence $V/U$ recovers the hard radical, and the product on the common radical just found recovers the repeated pairing on $T/V$ into $W_0$. The determinant on $T/V$ is one by Section 2. The induced isomorphism of hard radicals extends by identity on the residue to a unital isomorphism.

The remaining determinant factors on $J/T$ and $U$ are exactly those on the chain levels generated by $z,W_{l-1}$. For precision take $(J^j+T)/(J^{j+1}+T)$ for $1\le j\le l-b$, and $J^j/J^{j+1}$ for $l-b+1\le j\le l$. The first layer has generators $z,W_{l-1}$. In its product to the second, $W_{l-1}$ is intrinsic by contraction rank at most one, since a nonzero $z$ coefficient gives rank $a+1$. Write $\gamma$ for the resulting nonzero quotient scalar on $z$ and $P$ for the map on $W_{l-1}$. In layer $j$ the action on $z^{j-1} W_{l-1}$ is $\gamma^{j-1}P$, and the quotient power $z^j$ if $j<l$ has multiplier $\gamma^j$. This follows by multiplication in the quotient by $T$ for the initial levels. For the final levels products of that many first generators lose all hard components since $J_B^b=0$, and terms from $X$ disappear in products of at least three generators. Terms from $K^2$ are of higher degree. Thus the same formulas hold there.

In particular the action on $W_0$ is $\gamma^{l-1}P$. It is identity by Section 2 since this is the output of the repeated pairing on $T/V$. Thus $P=I$ as $l-1$ is even. The combined chain determinant is
$$
                 (\det P)^l\ \gamma^{(a+1)l(l-1)/2}=1 .
$$
Filtration orders in matching bases have the same reordering signs at the two ends. All hard isomorphisms extend by the identity on the padding. We have proved preservation of the exact hard determinant set.

### Costs of the smooth construction

Here
$$
                N=3n+l(1+M)-1,\quad t=a+2,\quad
                s=n+(a-1)l+1 .                              \tag{4}
$$
Indeed on $K$ a product pairing has rank at most $2(l-1)+l(M-a)$ by separating the $l-1$ positive powers of $z$, the totally isotropic dual block, and $X$ orthogonal to that block. Equality holds when its functional uses the first coordinate on $W_0$ and zero on the other padding components. The cross block between the powers and $Y$ has full row rank then and the pairing on $X$ is nonsingular. The hard radical contributes at most $2n-2$, attained independently. Adjoining the unit adds at most two and adds exactly two for these choices since a vector in $W_0$ orthogonal to the radical pairs nontrivially with the unit. This proves (4) over either field.

There is an absolute constant $C_1$ for which
$$
                           r\le (3n)^2+C_1 a l.              \tag{5}
$$
To see this, ordinary multiplication in $C_0$ costs $O(l)$ bilinear products over $k$. Embed the two degree-below-$l$ polynomials in a field extension of degree $2l-1$ using a power basis. The product does not wrap and the required output is a projection. Use the linear upper bound for extension-field multiplication, for example [Ballet et al., Corollary 8.6, equation (29)](https://arxiv.org/pdf/1906.07456#page=30). This is an existential bound on ordinary rank. No rank decomposition is used to construct the algebra. The dual regular action has the same bilinear rank by exchanging slots in the trilinear tensor. Thus multiplication within $C_0\oplus Y$ costs $O(al)$, including both cross directions. For $X$ pay $M$ diagonal products per copy and $M-a$ more per copy for the two residue-linear terms, as in [ManyLines, Section 4](ManyLines.md). The shared residue product is available from the schoolbook hard computation. This proves (5).

## 5. Parameters and conclusion

For either construction the hard algebra has dimension $3n$, polynomial in the original input size. Take $l\equiv1\bmod4$ of order $(n+2)^3$, sufficiently large. Set $\beta=(1-\alpha)/\alpha$. For Version A take $3^d$ within a constant factor of $K_\alpha l^\beta$, rounding $d$ up to a sufficiently large odd integer. For Version B do the same with
$$
                  K_\alpha l^\beta(\log_3 l)^{1/\alpha}.
$$
These choices are polynomial size and can equivalently use the ceiling of the logarithm and integer powering for rational exponents. Increase the fixed constant $K_\alpha$ as needed. In Version A, $N$ is of order $l^{1/\alpha}$, and $N^\alpha$ dominates all of $(3n-1)^2+l,n+a,l+a$ with this choice of constant. In Version B, $N$ is of order $(l\log l)^{1/\alpha}$ and $N^\alpha$ dominates the bounds in (4) and (5). Here $a=O_\alpha(\log l)$ for fixed construction constants and large $l$. All finitely many small parameter issues can instead be avoided by increasing the fixed lower cutoff on $l$. Since $a=d+1$, the two stated socle estimates follow by taking logarithms. Equivalently the second construction has
$$
             t=\log_3\!\big(N/(1+r+s)\big)+\log_3 t+O(1)
$$
by (4) and (5), since $1+r+s$ is of order $al$.

Both dimensions $N$ are even by the indicated parities. Unit multiplications have determinant one by the radical filtration. The three-map comparisons therefore have exactly the triples $(e,e,e)$ with $e$ a hard unital comparison determinant, by evaluating on the two identities as in [Smooth, Section 4](Smooth.md). For each chosen character these are exactly its original comparison values. The identity membership test on the original determinant coset is the conjunction over all characters, including the trivial one for nonemptiness. Combining a constant number of ordinary TI tests on disjoint named spaces by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) gives the many-one implication. The Turing implication follows directly. The reverse implications are restrictions.

For example the trivial-character construction on a self pair has no odd automorphism. In Version A, (1) then forces $1+r+s=\Omega(l)$ since $3^t$ is of order $M$ and $N$ of order $lM$. Together with (3) and $s=n+a=o(l)$ this also gives $r=\Theta(l)$ on these examples.
