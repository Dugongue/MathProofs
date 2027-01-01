# An exponential gap between projector and identity catalysts

For a three-tensor over a commutative domain, restriction means applying one linear map at each site. Write $\boxtimes$ for the tensor product grouping corresponding sites. A catalyst for $X\to Y$ is a nonzero tensor $C$ with $X\boxtimes C\to Y\boxtimes C$. Let $J(E)$ have a single matrix slice $E$, and put $J_d=J(I_d)$. A projector catalyst has $E^2=E$. Its width is the order of $E$, and its rank is the rank of $E$ over the fraction field.

**Theorem.** For every $n\ge 1$ and $r\ge 2$ there are a finitely generated integral domain $R$ over $\mathbb Z$ and two three-tensors $A,B$ of the same format over $R$ such that for **every** $k\ge 1$ the conversion

$$
A^{\boxtimes k}\longrightarrow B^{\boxtimes k}
$$

has the following properties.

* Over every local ring $R_{\mathfrak p}$ the successful identity catalysts have sizes exactly the positive multiples of $r$.
* Over $R$ the successful identity catalysts have sizes exactly the positive multiples of $r^{n+1}$.
* Over $R$ the possible projector ranks are exactly the positive multiples of $r$. The least width among all successful projector catalysts, allowing any rank, is $n+r$.

The tensor dimensions are polynomially bounded in $n+r$. All entries are zero or one except for $(n+1)^2$ designated entries of $A$ carrying the coordinates of a rank-one idempotent, each used once.

In particular a single rank-two projector of width $n+2$ suffices in examples where every identity catalyst costs at least $2^{n+1}$. This gives an upper bound of $n+2$ for unrestricted width in these examples. The width equality above concerns all projector catalysts.

The arithmetic slices follow the marked-pencil method of [Sayed Barez, *Universality of exact tensor catalysis*](https://hexagonmath.org/2612.06915v1). We use the separate unit summand and label comparisons from the exact-rank approach to tensor products. For projectors a direct argument with polynomially many markers suffices. We give all the tensor arguments here. The obstruction to a free module of small rank comes from the integral ring structure of complex topological $K$-theory.

## 1. Realizing equations on the image of a projector

Let $\mathcal S$ be a finite system of noncommutative polynomial equations with integer coefficients and central scalar parameters. There are equal-format three-tensor pencils $A,B$ such that over any commutative integral domain $R$, at any specialization, for every nonzero idempotent matrix $E$ and every $k\ge 1$,

$$
 A^{\boxtimes k}\boxtimes J(E)\to B^{\boxtimes k}\boxtimes J(E)
 \quad\Longleftrightarrow\quad
 \mathcal S\text{ has a solution in }\operatorname{End}_R(M),
 \qquad M=\operatorname{im} E .
$$

Scalars act on $M$ by multiplication. To see why only the image matters, write $E=ip$ with $i:M\to R^w$ the inclusion and $p:R^w\to M$ the projection, so $pi=1_M$. With one slice on the auxiliary site, restrictions use left and right multiplication on each matrix slice, together with a common recombination of slices. One may replace $E$ by $1_M$ throughout. Compress the output by $p,i$ and absorb $i,p$ on the input into the two multiplying maps. Conversely extend maps on direct sums of $M$ by projection and inclusion. This works with the usual transpose convention on the third site since every right multiplication between free matrix spaces is allowed.

### The arithmetic slices

Use variables for intermediate operations and for the parameters. Number variables by positive indices, reserving $0$ as an extra coordinate. Let $s$ be the total number of indices. Use the following pairs of an $s$ by $s$ matrix and a scalar, writing $e_{ij}$ for a matrix unit.

$$
\begin{array}{c|c|c}
 & M_i & N_i \\ \hline
 \text{anchor} & e_{00} & 1\\
 \text{tie for each }X & e_{X0}+e_{0X} & 0\\
 X=1 & e_{X0} & 1\\
 X=Y & e_{X0}+e_{0Y} & 0\\
 Z=XY & e_{Z0}+e_{XY} & 0\\
 Z=X+Y & e_{X0}+e_{Y0}+e_{0Z} & 0\\
 Z=X-Y & e_{X0}+e_{0Y}+e_{0Z} & 0\\
 X=a\text{ for a parameter }a & e_{0X}+a e_{00} & 0
\end{array}
$$

Use equality copies to avoid repeated positions within a slice. Use just one last-row label per parameter. Call these labels special and all others ordinary. A solution gives simultaneous left and right multipliers taking $M_i\otimes 1_M$ to $N_i1_M$ by the block row $(1_M,X,\ldots)$ and the block column $(1_M,-X,\ldots)^{\mathsf T}$, where the notation lists blocks without transposing the endomorphisms. Conversely, if the initial blocks are identities, the ties and the table recover a solution.

Repeat each ordinary label three times, retaining each triple as a group. Add redundant anchor triples to make the ordinary count $N$ at least $20(t+1)$ where $t$ is the special count. Take the least such padding. Put all ordinary labels first, then the specials. For variables $x_i$ indexing the labels, set $M(x)=\sum_i x_i M_i$ and $N(x)=\sum_i x_i N_i$. Put $b=s+1$. Form a diagonal matrix $L(x)$ with these entries and multiplicities.

* For each ordinary $i$, use $(3N^2+i)b$ copies of $x_i$.
* For each pair of distinct ordinary indices $i<j$, use $b$ copies of $x_i+x_j$.
* For every ordinary $i$ and special $N+j$, use $(4N+j)b$ copies of $x_i+x_{N+j}$.

With one further label $0$ the pencils are

$$
 A(x_0,x)=[x_0]\oplus M(x)\oplus L(x),\qquad
 B(x_0,x)=[x_0]\oplus N(x)\oplus L(x).
$$

Zero-pad the smaller matrix format. Projections and inclusions allow this padding to be discarded. All dimensions are polynomial in the circuit size. The slice map into matrices is split injective. Read the separate unit, ordinary singleton entries and differences of mixed entries and ordinary singletons. This remains true on taking tensor powers.

The solution multipliers extend by identities on the diagonal markers and the separate unit. This proves sufficiency at one copy. Reusing the returned tensor successively proves sufficiency at every power.

### What rank detects

Work over the fraction field $F$. Let $h_i$ count the nonzero marker entries for coefficient vector $e_i$, now denoting a standard basis vector. For ordinary $i$ and special $N+j$ respectively the counts are

$$
 h_i=b\left(3N^2+i+N-1+\sum_{j=1}^t(4N+j)\right),
 \qquad h_{N+j}=bN(4N+j).
$$

They increase with gaps at least $b$, and lie between $3N^2 b$ and $5N^2 b-s$. Indeed $t\le N/20$ puts the ordinary counts below $3.5N^2 b$ and the special counts at most $4.05N^2 b$. A vector with at least two nonzero coordinates has marker weight at least $6N^2 b$. For two ordinary coordinates use their singletons, for special coordinates alone use the mixed entries, and for one ordinary and at least one special use the ordinary singleton copies and the mixed entries with the other $N-1$ ordinary indices. Thus the minimum nonzero weight is at least $H=3N^2 b$.

In the $k$-fold product the support of a basis label consists of the factors using a positive index. Different supports give disjoint blocks on both matrix sides by the separate unit. For any nonzero coefficient array on a fixed support of cardinality $j>0$, its block has rank at least $H^j$ even using only the tensor product of the markers. Indeed the marker map gives a linear code of minimum weight at least $H$. Its tensor powers have minimum weight at least $H^j$ by induction. A nonzero column in the flattening into the first coordinate against the rest gives at least $H$ nonzero rows, each of weight at least $H^{j-1}$. Tensoring with $1_M$ multiplies all these ranks by $u=\dim_F(M\otimes_R F)>0$.

### Recovering a single factor at every power

Write $A_k[z], B_k[z]$ for the product pencils evaluated at scalar coefficient arrays $z$, including the auxiliary factor $1_M$. A restriction provides fixed multipliers $P,Q$ and an invertible change $G$ over $R$ of the coefficient arrays with

$$
 P A_k[z] Q=B_k[Gz].
$$

Indeed the first-site matrix in coefficient convention gives $H_0$ with $P A_k[H_0 z] Q=B_k[z]$. There is an $R$-linear left inverse to $z\mapsto B_k[z]$. After reading the labels as before we need only extract a scalar from a multiple of $1_M$. In the ambient matrices this means extracting it from a multiple of $E$. The entries of $E$ generate the unit ideal, since at every maximal ideal $M$ is locally free of rank $u$ and $E$ has nonzero reduction. Here we use that a projective summand over a local ring is free, with rank recovered by passing to $F$. A linear combination of the entries thus suffices. It follows that the square $H_0$ has a left inverse, so is invertible by determinants. Take $G=H_0^{-1}$.

The empty label maps into its own line, by its rank $u$ and the support bound. Each singleton input with factor $f$ and label $i$ costs at most $(h_i+s)u$. Its image has, besides a possible empty component, exactly one singleton with exactly one label. Two nonempty supports cost at least $2Hu$, a larger support at least $H^2u$, and two labels in one singleton at least $6N^2 b u$. A purely empty image would contradict invertibility. The output index is at most $i$ by the gaps. These singleton positions are distinct by independence modulo the empty line. Hence they permute all singleton positions, preserving each index since the sum of the indices is unchanged. Moreover every singleton coefficient in that permutation is a unit in $R$. Ordering the empty and singleton labels first gives a block triangular matrix whose determinant is a unit, and the initial diagonal block has determinant equal up to sign to the product of these coefficients and the empty coefficient.

Fix $f$ and compare the first ordinary label with any other label $i$ in this factor. Let $c\ge b$ count the marker entries common to the two singletons. Their difference has source rank at most $(h_1+h_i-2c+s)u$, since every common marker cancels. If the two output factors differ, the target rank is at least $(h_1+h_i)u$. If the factors agree but the coefficients differ, every common marker survives and the target rank is at least $(h_1+h_i-c)u$. Both are impossible. Thus the whole list maps to one factor with a single unit coefficient, modulo the empty coordinate.

Restricting to that input block and projecting onto this output block removes the empty terms. Absorb the common unit into a multiplier. We now have one simultaneous sandwich from $(M(x)\oplus L(x))\otimes 1_M$ to $(N(x)\oplus L(x))\otimes 1_M$.

Set all special coefficients to zero and each ordinary triple to $v,w,-v-w$ with independent indeterminates for different triples. Both arithmetic parts vanish and every individual marker is a nonzero polynomial, including sums of two members of a triple. Over the rational function field the two marker-to-marker blocks of the multipliers must be invertible, since their sandwich of the invertible marker block is invertible. The zero off-diagonal equations therefore force both maps from the source marker into the output arithmetic part, on their respective sides, to vanish. These are identities over $R$ since $M$ is torsion free. Restoring arbitrary coefficients leaves the arithmetic sandwich alone.

Its initial blocks satisfy $P_0 Q_0=1_M$ by the anchor. Passing to $F$ gives the reverse identity as well, hence it holds over $R$. Multiply the row on the left by $P_0^{-1}$ and the column on the right by $Q_0^{-1}$. Scalar targets are preserved and the initial blocks are identities. The table now proves necessity.

## 2. A prescribed tensor factor in a module

Let $D$ be an idempotent matrix of order $n+1$ with rank one, $L=\operatorname{im}D$ and $Q=\ker D$. Write $a=r-1$ and

$$
 P=R^a\oplus L .
$$

We use equations with parameters the entries of $D$ whose solutions on a projective module $M$ are equivalent to the existence of a finite projective $W$ with

$$
 M\simeq P\otimes_R W.
$$

Here and below projectives under consideration are finitely generated. Require orthogonal idempotents $e_1,\ldots,e_a,f$ with sum one, and put $e=e_1$. Require each $e_j M$ for $j>1$ to be isomorphic to $eM$ via a pair of mutually inverse maps. These are polynomial equations on endomorphisms. For instance a map $U:eM\to e_jM$ is written $U=e_j U e$, its inverse $V=e V e_j$, with $VU=e$ and $UV=e_j$. Finally impose, for $1\le i,j\le n+1$,

$$
 A_j=fA_j e,\qquad B_i=eB_i f,\qquad
 B_i A_j=D_{ij}e,\qquad \sum_i A_i B_i=f .
$$

With $W=eM$, the row of $A_j$ and column of $B_i$ identify $fM$ with the image of $D\otimes 1_W$ on $W^{n+1}$. This gives precisely the required decomposition. Conversely the summands and the projection onto $L\otimes W$ give all the maps. These equations have polynomial circuit size in $n+r$. Apply Section 1.

In particular every successful projector has rank divisible by $r$. Taking $W=R$ and the projector $I_a\oplus D$ realizes rank $r$ and width $n+r$, and direct sums realize every positive multiple of the rank. At every localization at a prime, $P$ is free of rank $r$. This gives the stated local identity spectrum. These conclusions hold for every domain with such a $D$.

There is also a universal upper bound for the identity size. Take

$$
 W=\bigoplus_{j=0}^n
 \left(\bigwedge^j Q\right)^{\oplus a^{n-j}} .
$$

Using $Q\oplus L=R^{n+1}$ and the exterior-power decomposition for a line summand gives

$$
 P\otimes W\simeq
 \bigoplus_{j=0}^{n+1}
 \left(\bigwedge^j R^{n+1}\right)^{\oplus a^{n+1-j}} .
$$

Indeed the $R^a$ part supplies the $\bigwedge^j Q$ terms and the $L$ part supplies $L\otimes\bigwedge^{j-1}Q$ with matching multiplicities, omitting out-of-range terms. The right side is free of rank $(a+1)^{n+1}=r^{n+1}$. This is an actual module isomorphism, so all positive multiples work by direct sums.

## 3. Sharpness on the space of lines

Let $X$ be the set of rank-one idempotents in $\operatorname{Mat}_{n+1}(\mathbb C)$. Take $R$ to be the subring of complex-valued functions on $X$ generated over $\mathbb Z$ by the entries of the coordinate matrix $D$. This is a domain. Indeed $X$ is the conjugation orbit of $\operatorname{diag}(1,0,\ldots,0)$, hence irreducible as the image of the irreducible variety $\operatorname{GL}_{n+1}(\mathbb C)$. The union of two proper polynomial zero sets cannot cover it. The coordinate matrix is idempotent of generic rank one by its minors.

Evaluate functions on the orthogonal projections onto complex lines in $\mathbb C^{n+1}$, a continuous family parametrized by $\mathbb{CP}^n$. This carries finite projective modules to complex vector bundles, preserving isomorphisms, sums and tensor products. Explicitly, represent a summand by an idempotent and take its image at each point. The rank is locally constant by the trace, and a choice of independent columns gives local frames. Under evaluation $L$ becomes the tautological line $\lambda$.

Use [Allen Hatcher, *Vector Bundles and K-Theory*, Proposition 2.24](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=70), which gives the integral ring

$$
 K^0(\mathbb{CP}^n)=\mathbb Z[x]/(x^{n+1}),\qquad x=[\lambda]-1 .
$$

If $J_d$ works, Section 2 gives $R^d\simeq P\otimes W$. On the space of lines we get $(r+x)[W]=d$, denoting the evaluated class by the same symbol. In the rationalized ring this forces

$$
 [W]=\sum_{j=0}^{n} \frac{(-1)^j d}{r^{j+1}} x^j .
$$

Integrality in the displayed basis, already at $j=n$, forces $r^{n+1}\mid d$. The exterior-power construction now gives equality of the identity spectrum with the claimed set.

## 4. The minimum width even when the projector rank varies

Suppose a successful projector has rank $rs$ and width $w$, so $W$ has rank $s\ge 1$. Its image bundle is $(W^{\oplus a})\oplus(\lambda\otimes W)$, with a complementary bundle $U$ of rank $t=w-rs$. Put $h=c_1(\lambda)$, using $H^*(\mathbb{CP}^n,\mathbb Z)=\mathbb Z[h]/(h^{n+1})$.

By [Hatcher, Theorem 3.2](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=82), total Chern classes multiply for direct sums and $c_j$ vanishes above the rank. First Chern classes add for tensor products of lines, since on the product of two infinite complex projective spaces a degree-two class is determined by its restrictions to the two factors, where the tensor product of the two universal lines restricts to the universal line on each.

For a bundle $V$ of rank $v$, write its total Chern class as

$$
 c(V)=\prod_{i=1}^v (1+\alpha_i h)
$$

by factoring its polynomial representative of degree at most $n$ over $\mathbb C$ and padding with zeros. Here the $\alpha_i$ are numbers, with no splitting of the bundle assumed. The integral $K$-ring above gives $[V]=\sum_{j=0}^n b_j[\lambda]^j$ with integral $b_j$. Multiplicativity extends the total Chern class to virtual differences by division, so

$$
 \prod_i (1+\alpha_i h)=\prod_{j=0}^n (1+j h)^{b_j}\pmod{h^{n+1}} .
$$

Taking formal logarithms gives $\sum_i\alpha_i^k=\sum_j b_j j^k$ for $1\le k\le n$. For $k=0$ the same assertion means equality of ranks, counting each zeroth power as one. Thus the power sums through degree $n$ for $\lambda\otimes V$ are those of the shifted list $\alpha_i+1$, by the binomial formula applied to $\sum_j b_j(j+1)^k$. Also for $n\ge 3$ we have the integrality test

$$
 \sum_i\binom{\alpha_i}{3}=\sum_j b_j\binom{j}{3}\in\mathbb Z .
$$

If $s=1$, write $c_1(W)=m h$ for $m\in\mathbb Z$. Then

$$
 c(U)=(1+m h)^{-a}(1+(m+1)h)^{-1}.
$$

Its degree $2n$ component is nonzero. Up to $(-1)^n$, the coefficient of $h^n$ is

$$
 \sum_{j=0}^n \binom{a+j-1}{j} m^j(m+1)^{n-j}.
$$

The consecutive integers $m,m+1$ are either both nonnegative or both nonpositive. Every nonzero term has the same sign and at least one endpoint term is nonzero. Hence $t\ge n$ and $w\ge n+r$.

Now assume $s\ge 2$. Write $\alpha_1,\ldots,\alpha_s$ for the numbers for $W$ and $\beta_1,\ldots,\beta_t$ for those for $U$. The list consisting of $a$ copies of the $\alpha_i$, one copy of the $\alpha_i+1$ and one copy of the $\beta_j$ has power sums zero in degrees $1,\ldots,n$ because the total bundle is trivial. There is a nonzero entry since each pair $\alpha_i,\alpha_i+1$ differs. There must be at least $n+1$ distinct nonzero entries. Otherwise for the distinct nonzero values $z_1,\ldots,z_\ell$ the equations of degrees $1,\ldots,\ell$ have coefficient matrix $(z_j^i)_{1\le i,j\le\ell}$, invertible by Vandermonde, and would force their multiplicities to be zero.

Consequently $n+1\le 2s+t=w-(r-2)s$. For $r\ge 3$ this gives $w\ge n+r$. For $r=2$ we need to exclude only $w=n+1$. In this case the list has exactly $n+1$ entries, all distinct and nonzero. Its monic root polynomial is $z^{n+1}+c$ with $c\ne 0$ by Newton's identities. Thus all entries have the same modulus and their pairwise ratios are roots of unity.

Equality of the moduli of $\alpha_i$ and $\alpha_i+1$ gives $\operatorname{Re}\alpha_i=-1/2$ for every $i$. This vertical line meets the common circle in at most two points. Hence $s=2$ and the two distinct points are complex conjugates. Their sum is $-1$ and their product $q$ is the positive integer coefficient of $h^2$ in $c_2(W)$, since $n+1=w\ge 4$. With $\zeta=\alpha_1/\alpha_2$ we have

$$
 1/q=2+\zeta+\zeta^{-1}.
$$

This is a rational algebraic integer, hence $q=1$. The second and third power sums of this pair are $1-2q$ and $-1+3q$. Thus

$$
 \binom{\alpha_1}{3}+\binom{\alpha_2}{3}
 =-1+\frac{3q}{2}
$$

is nonintegral, contradicting the integrality test since $n\ge 3$. This proves $w\ge n+r$ in every case. The projector $I_a\oplus D$ attains equality.