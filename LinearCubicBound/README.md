# A linear bound in the degree gap for maps to every smooth cubic

Work over an algebraically closed field of characteristic zero. Let $C$ be any smooth connected projective curve of genus $g\ge1$, $L$ a line bundle of degree $e=2g+k$ with $k\ge1$, and $f$ a cubic in $n$ variables defining a smooth projective hypersurface. Put
$$
 V=H^0(L),\qquad W=H^0(L^2),\qquad U=H^0(L^3),\qquad
 M=\max(3,1+g/k).
$$
Let $F: V^n\to U$ be the cubic coefficient map given by $f$. Allow any polynomial map $P: V^n\to U$ of degree at most two.

**Theorem.** If
$$
 n\ge60(4M+1)
 \tag{1}
$$
then the affine scheme $Z=\{F+P=0\}$ is a nonempty integral complete intersection of dimension
$$
 D=n(e+1-g)-(3e+1-g)
$$
with terminal singularities. Every ordinary jet scheme is normal and integral of the expected dimension. In particular this works simultaneously for **all fibres** of $F$, and for the full homogeneous coefficient scheme with base points allowed.

Thus the sufficient variable bound for arbitrary smooth cubics is of order $1+g/k$, matching the order forced by the [hyperelliptic obstruction](../UniformCubicDomains/DegreeGap.md). For example $n\ge780$ suffices when $k\ge g/2$. We do not claim sharp constants. The fixed- and varying-domain consequences of [Arbitrary domains, §6](../HigherGenusMaps/ArbitraryDomain.md) apply to the homogeneous case. A version for every finite local algebra of bounded embedding dimension is given in §7.

The key point is that a multiplication tensor on the curve and the trilinear form of the hypersurface enter by a tensor product. A stable-rank inequality allows us to retain a factor linear in the full number of variables. We use finite fields only through estimates over all finite extensions and algebraic specialization. There is no enumeration of curves or equations.

## 1. Multiplication and the coefficient algebra

We use the following two product bounds from [Degree gap, §2](../UniformCubicDomains/DegreeGap.md) and [Uniform cubic domains, §1](../UniformCubicDomains/README.md). Products of subspaces denote spans of products.
For $H,J\subseteq V$ of codimensions $a,b$,
$$
 \operatorname{codim}_W(HJ)\le M(a+b).
 \tag{2}
$$
For $H\subseteq V$, $J\subseteq W$ of codimensions $a,b$,
$$
 \operatorname{codim}_U(HJ)\le5(a+b),
 \qquad
 \operatorname{codim}_U(HJ)\le2(a+b)\quad\text{if }H\ne0 .
 \tag{3}
$$
For the sharper second bound a pencil in $H$ after removing its base divisor of degree at most $2a$ suffices. Indeed the bundle in the kernel of the multiplication with $W$ is $L$ twisted by the base divisor, with vanishing first cohomology. If $\dim H=1$ the loss equals $e+b\le2a+b$. These arguments work for $e\ge2g+1$.

First take $A$ to be the truncated polynomial ring of length $N$ in one variable, and denote tensoring vector spaces with $A$ by a subscript $A$. Dimensions are over the ground field. Let
$$
 \lambda\in U_A^*,\qquad
 B_\lambda: V_A\times W_A\to \mathbf k,\quad
 B_\lambda(x,z)=\lambda(xz),\qquad r=\operatorname{rank}B_\lambda ,
$$
where $\mathbf k$ denotes the ground field. Let $\Lambda_r$ be the stratum of rank $r$. We claim
$$
 \dim\Lambda_r\le10r-5/2\quad(r>0),
 \qquad
 \operatorname{codim}_{W_A}(HJ)\le2M(a+b)
 \tag{4}
$$
for $H,J\subset V_A$ of codimensions $a,b$. The only functional of rank zero is zero.

For a subspace $H$ write $H_i$ for its possible coefficients of order $i$ with all preceding coefficients zero. Its layer codimensions sum to its codimension. The layer of $HJ$ at $2i$ contains $H_iJ_i$, and at $2i+1$ it contains $H_{i+1}J_i$. Each input index is used at most twice on its own side, proving the second estimate by (2).

For the first estimate take the left and right kernels $H\subset V_A$ and $J\subset W_A$ of $B_\lambda$. These are submodules and have the same layer codimensions $a_i$ at each index, nonincreasing with sum $r$. Indeed using the top coefficient as trace gives a perfect pairing on $A$. The scalar pairing is an $A$-valued matrix followed by this trace, and the scalar kernels equal the module kernels since all multiples in the other argument are allowed. In Smith form the two kernel conditions associated to a diagonal entry are identical. Invertible module changes preserve the layer dimensions.

In estimating the codimension of $HJ$ by the same layer products, we may use the coefficient $5/2$ in place of $5$ in (3). If the left layer is nonzero this follows already with coefficient two. If it is zero, both layer codimensions equal $\dim V$ since we used the higher index on the left and the sequence is nonincreasing. Now $\dim U=3e+1-g\le5\dim V$. The zeroth index is used just once on the left. The total loss is therefore at most $10r-(5/2)a_0$, with $a_0\ge1$ for positive rank. A tangent variation in the constant-rank stratum annihilates $HJ$, since the derivative of a matrix of fixed rank vanishes on pairs in the two kernels. This proves the dimension estimate. For rank zero the same product bound forces the full spaces to multiply onto $U_A$, as claimed.

## 2. Three ranks of trilinear forms

For a trilinear form $T$ on $E_1\times E_2\times E_3$ define its geometric rank $\gamma(T)$ as the codimension in $E_1\times E_2$ of
$$
 \{(x,y)\mid T(x,y,-)=0\}.
$$
Its slice rank $s(T)$ is the least sum of codimensions of subspaces $H_i\subseteq E_i$ with $T(H_1,H_2,H_3)=0$. This agrees with the usual decomposition into slices. A slice is a linear form in one argument times a bilinear form in the other two. Intersecting the kernels of the linear forms proves one inequality, and taking bases adapted to the three subspaces proves the other.

We need the elementary comparisons
$$
 \gamma(T)\le s(T)\le2\gamma(T).
 \tag{5}
$$
For the first, restrict to $H_1\times H_2$, where at most $\operatorname{codim}H_3$ further bilinear equations are needed. They vanish at zero, so the dimension theorem applies. For the second, stratify $x$ by matrix rank of $T(x,-,-)$. There is a rank $j$ stratum with a component of codimension $a$ in $E_1$ such that $\gamma(T)=a+j$, by counting the kernel in $y$. Take the tangent space to that reduced component at a general smooth point. Its codimension is $a$ and it annihilates the two matrix kernels of codimension $j$ in the last arguments by the constant-rank derivative property. Thus $s(T)\le a+2j$. See also [Kopparty, Moshkovitz and Zuiddam](https://arxiv.org/abs/2002.09472) for geometric rank.

For the componentwise tensor product, denoted $\boxtimes$, we use
$$
 s(T\boxtimes B)\ge \frac49 s(T)s(B).
 \tag{6}
$$
Indeed [Derksen, *The G-stable rank for tensors*, Proposition 4.9 and Theorem 5.4](https://arxiv.org/pdf/2002.08435) gives $\tfrac23s\le\operatorname{rk}^G\le s$ for three factors and supermultiplicativity of $\operatorname{rk}^G$ over the complex numbers, with all weights one. This is the only tensor-product theorem needed. The inequality holds over algebraically closed fields of characteristic zero by defining the tensors over a finitely generated subfield and embedding it into $\mathbb C$. Slice rank is unchanged on extending algebraically closed fields, by the incidence on products of Grassmannians in its subspace definition.

## 3. The trilinear tensor of a scalar equation

Let $T$ be the symmetric trilinear form of $f$. We have $\gamma(T)=s(T)=n$. Indeed the equations $T(x,y,-)=0$ restrict on the diagonal to the vanishing of the gradient, whose only affine zero is zero. Homogeneity and linear restriction give $\gamma(T)\ge n$, and the reverse bound follows from (5) and the number of coordinates.

On $V_A$ form the symmetric trilinear tensor
$$
 D_\lambda(x,y,z)=\lambda(xyz).
$$
Take three subspaces annihilating it with codimensions $c_i$ summing to $s(D_\lambda)$, and by symmetry assume $c_3$ is largest. Under $B_\lambda$ the third subspace maps into the annihilator of the product of the first two. Therefore
$$
 r\le c_3+2M(c_1+c_2)
 \le\frac{4M+1}{3}s(D_\lambda).
$$
In coordinates the trilinear form of $\lambda(F_A)$ is exactly $T\boxtimes D_\lambda$. Equations (5) and (6) give
$$
 \gamma(T\boxtimes D_\lambda)
 \ \ge\ \frac{2nr}{3(4M+1)} .
 \tag{7}
$$
In particular a nonzero functional has geometric rank growing linearly in its pairing rank, with a coefficient proportional to $n$.

## 4. Specializing the estimates

We give the details because the stable-rank inequality in (6) was used in characteristic zero. For a fixed $N$, choose bases and spread the finitely many coefficients of the vector spaces, the multiplication maps, $F$, $P$ and the coefficient algebra over a finitely generated integral $\mathbb Z[1/6]$-algebra inside the ground field. We need only the resulting polynomial maps and tensors. We may work over the geometric generic point of this model, where the preceding inequalities hold.

After restricting to a dense open the following facts hold over algebraic closures of **all** residue fields of that open.

* Rank zero occurs only at zero, and the rank strata have the bounds of (4).
* For every functional of rank $r$, the codimension of the zero locus of the bilinear contraction of $T\boxtimes D_\lambda$ satisfies (7).

Indeed rank conditions are given by minors, and fibre dimension conditions for the bilinear zero loci are constructible. For the second assertion project the constructible locus of violations in the space of functionals to the model. Since its image misses the generic point, it misses a dense open. The rank-stratum dimension conditions follow by the same constructibility argument. There are only finitely many ranks for a fixed $N$. No stable-rank inequality in finite characteristic is being invoked.

Take any closed point of the resulting open, with finite residue field, and let $\mathbb F_q$ run through its finite extensions. We can include lengths one and two in the same specialization by intersecting finitely many opens. Write $d_0=n\dim V_A$ and $c=\dim U_A$.

## 5. Counting by two differences

Let $\psi$ be a nontrivial additive character of $\mathbb F_q$. For $\lambda\ne0$ write $G_\lambda=\lambda(F_A+P_A)$ and
$$
 S_\lambda=q^{-d_0}\sum_x\psi(G_\lambda(x)).
$$
Taking one difference, using Cauchy–Schwarz on its shift, and taking the second difference gives
$$
 |S_\lambda|^4
 \le \mathbb E_{h,k}
 \left|\mathbb E_x
 \psi(G_\lambda(x+h+k)-G_\lambda(x+h)-G_\lambda(x+k)+G_\lambda(x))\right|.
$$
Here the letter $k$ in the average is a vector shift. The coefficient of $x$ in the second difference is $6(T\boxtimes D_\lambda)(h,k,-)$, unaffected by the perturbation. The inner absolute value is zero unless this contraction vanishes, and then it is one. Consequently
$$
 |S_\lambda|\ll q^{-\gamma(T\boxtimes D_\lambda)/4}.
$$
The constant can be taken uniform in $\lambda$ and $q$ at this length. The bilinear loci have fixed ambient dimension and bounded degrees by Bézout, so the elementary affine point bound by degree times $q^{\dim}$ applies. The same upper bound for a locally closed rank stratum uses its closure.

Summing by ranks, (4), (7) and (1) yield
$$
 \sum_{\lambda\ne0}|S_\lambda|
 \ll \sum_{r\ge1} q^{10r-5/2-nr/(6(4M+1))}
 \ll q^{-2},
$$
where the sum has only finitely many ranks at the fixed length. Orthogonality of additive characters now gives
$$
 \# Z_A(\mathbb F_q)=q^{d_0-c}+O(q^{d_0-c-2}).
 \tag{8}
$$
Here $Z_A$ denotes the equation scheme over the coefficient algebra $A$, so in the present case it is the ordinary jet scheme of $Z$ of length $N$. This argument applies to the full inhomogeneous equations, including every choice of their constant terms.

## 6. From counts to terminal singularities

We use the Lang–Weil estimate for geometrically irreducible varieties over finite fields (Lang and Weil, *Number of points of varieties in finite fields*, Theorem 1). Applied along extensions over which all geometric components are defined, it implies that the main exponent in (8) is the geometric dimension and the leading coefficient is the number of geometric components of greatest dimension. Each component has dimension at least $d_0-c$ by the number of equations. Thus the scheme is nonempty, geometrically irreducible and a complete intersection of the expected dimension on this special fibre. This argument so far concerns underlying components and expected codimension.

At lengths one and two this forces a nonempty smooth locus on $Z$ in the special fibre. Otherwise every geometric centre would have tangent space of dimension at least $D+1$, giving dimension at least $2D+1$ in length two. The jets of length two over singular centres form a proper closed subset in the geometric irreducible scheme of dimension $2D$. Its fibres there have dimension at least $D+1$. Thus the singular locus in length one has dimension at most $D-2$.

For arbitrary $N$ subtract the smooth-centred jets from (8). Smooth points defined over $\mathbb F_q$ have precisely $q^{(N-1)D}$ lifts each by successive smooth lifting. By the length-one version of (8) and the dimension bound on the singular locus, the smooth-centred contribution is
$$
 q^{(N-1)D}\big(q^D+O(q^{D-2})\big).
$$
The remaining count is $O(q^{ND-2})$. Applying Lang–Weil again along splitting extensions gives geometric dimension at most $ND-2$ over the singular locus.

The dimension, geometric irreducibility and deficient-centre bounds transfer to the geometric generic point by constructibility. Indeed they hold at every closed point of the dense open of §4, and closed points are dense in every nonempty locally closed subset of a scheme of finite type over $\mathbb Z$. The deficient centres are defined by the same Jacobian minors in the spread model. This proves the bounds in characteristic zero for each $N$, allowing the open of specialization to depend on $N$.

The jets are complete intersections smooth over the nonempty smooth locus of $Z$. Since all are geometrically irreducible, they are reduced by generic smoothness on that open and the absence of embedded components. The codimension-two bound gives normality in every length by Serre's criterion. Now [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=2) gives terminal singularities. This proves the theorem.

## 7. More than one jet variable

The same method applies to an arbitrary finite local algebra $A$ with residue field the ground field and embedding dimension at most $h$, where $h\ge1$. Write $Z_A$ for the scheme representing maps from $\operatorname{Spec}A$ to $Z$ over varying test schemes. We show that
$$
 n\ge60\cdot 2^h(2^{h+1}M+1)
 \tag{9}
$$
suffices for $Z_A$ to be integral of dimension $D\dim A$, with the locus centred in the singular locus of $Z$ of codimension at least two. For embedding dimension at most $h-1$, condition (9) even gives terminal singularities on $Z_A$ and normal integral ordinary jets of $Z_A$.

Choose a presentation by $h$ variables and take the monomial basis given by standard monomials for a term order. Its exponent set $S\subset\mathbb Z_{\ge0}^h$ is finite and downward closed. For a subspace of a section space tensored with $A$, use layers given by leading monomial, so a layer at $\alpha$ consists of possible coefficients of that monomial when larger monomials have zero coefficients. Their codimensions sum to the total codimension. Whenever $\alpha+\beta\in S$, the product of the two layers lies in the layer at $\alpha+\beta$ of the product space. Indeed products of smaller terms are smaller, and reduction to standard monomials only decreases the order.

For each $\gamma\in S$ use the product at the pair
$$
 \alpha=\lfloor\gamma/2\rfloor,\qquad
 \beta=\lceil\gamma/2\rceil
$$
with rounding coordinate by coordinate. Both indices are in $S$ and any fixed index occurs at most $2^h$ times on each side. Thus products of two subspaces of $V_A$ of codimensions $a,b$ lose at most $2^h M(a+b)$ dimensions in $W_A$. The kernel product for the pairing $B_\lambda$ loses at most $10\cdot 2^h r$ dimensions by (3). There is a saving of at least five for $r>0$. Put the right kernel on the ceiling side. Its layer at zero has positive codimension, since otherwise it would contain all constant sections of $W$ and then all of $W_A$ by the module property. That index occurs only once on this side, saving at least $5(2^h-1)$ against the preceding estimate.

It follows as before that
$$
 \dim\Lambda_r\le10\cdot2^h r-5\quad(r>0),
 \qquad
 s(D_\lambda)\ge\frac{3r}{2^{h+1}M+1}.
$$
For rank zero the product estimate still forces $\lambda=0$. The proof of (8) now works with (9). The multiplication table of $A$ is included in the spread data. By including forms for the residue and a basis of the maximal ideal one can preserve that it is local with the indicated length after specialization. The ideal is nilpotent, of codimension one, and the unit splits the residue map. The smooth-centre lift count is $q^{D(\dim A-1)}$ by filtering the maximal ideal by its powers and using formal smoothness. The ordinary lengths one and two needed in the subtraction are covered as well. Sections 5–6 therefore give the asserted dimension, integrality and deficient-centre bound for $Z_A$.

Finally if the embedding dimension is at most $h-1$, every algebra $A\otimes\mathbf k[t]/(t^N)$ has embedding dimension at most $h$. Its test scheme is precisely the ordinary length-$N$ jet scheme of $Z_A$. Above the smooth locus of $Z$, the scheme $Z_A$ is smooth by étale local coordinates. Any singular centre on $Z_A$ thus lies over the singular locus of $Z$. The established bound in embedding dimension $h$ gives the codimension-two estimate on these ordinary jets. As in §6 this proves normality of all the jets and terminality of $Z_A$.
