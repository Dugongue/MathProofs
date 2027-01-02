# Common roots and the shear group of a singular quadratic pencil

A single Kronecker chain and several interacting chains obey different counting laws. For arbitrary lengths and multiplicities, the change is governed by a rank over a rational function field. The formula below allows repeated roots and identically zero individual half-discriminants.

## The theorem

Let $k=\mathbb F_q$ have characteristic two. Use $r\ge1$ chains of lengths $d_i\ge1$, with basis vectors $e_{i,0},\ldots,e_{i,d_i}$ spanning $E_i$ and $f_{i,0},\ldots,f_{i,d_i-1}$ spanning $F_i$. Write $E=\bigoplus E_i$, $F=\bigoplus F_i$, $N=\sum d_i$. Let $Q_0,Q_1$ be quadratic forms on $E\oplus F$. Their polars vanish on $E$ and on $F$, and their only nonzero cross pairings are

$$
B_s(e_{i,j+s},f_{i,j})=1 \qquad(s=0,1).
$$

Set

$$
h_i=\binom{a_i}{b_i}
=\sum_{j=0}^{d_i}
\binom{\sqrt{Q_0(e_{i,j})}}{\sqrt{Q_1(e_{i,j})}}t^j,\qquad
\Delta_i=t a_i^2+b_i^2 .
$$

Indeed $\sum_j t^j e_{i,j}$ is radical for $tB_0+B_1$, and $\Delta_i$ is the value of $tQ_0+Q_1$ there. Homogenize $\Delta_i$ to degree $2d_i+1$ when counting projective roots. Let $\rho$ be the rank of the columns $h_i$ over $k(t)$. For $\rho>0$ let $R$ be the set of **distinct common projective roots** over $\bar k$, and $m$ the number of Frobenius orbits on $R$.

Let $K$ consist of all shears $(e,f)\mapsto(e+Xf,f)$ preserving both quadratics. Then $K$ is smooth of dimension $M=(r-1)N$, and

$$
|K(k)|=q^M
\begin{cases}
1 & \rho=0,\\
2^{m-1} & \rho=1,\\
2^m & \rho=2.
\end{cases}
$$

The second factor is also the number of rational shear orbits on pairs of refinements with the given polars and given restrictions to $E$, using all shears preserving both polars. Over $\bar k$, the character space $\operatorname{Hom}(\pi_0 K,\mathbb F_2)$ with Frobenius action is respectively

$$
0,\qquad \mathbb F_2^R/\langle v\rangle,\qquad \mathbb F_2^R ,
$$

where $v$ indicates the roots of odd multiplicity of any one nonzero homogeneous $\Delta_i$. In rank one these roots are common, independent of the choice, and odd in number.

For context, the regular single-chain case is related to the idempotent description of the full automorphism group in [Dolgachev and Duncan, Theorem 7.1](https://arxiv.org/pdf/1510.06803#page=27). Here the group under consideration is specifically the shear subgroup.

## The shear equations

Preserving the polars means that the matrices $B_s(Xf,f')$ on $F$ are symmetric. Equating entries for $s=0,1$ shows that the coefficient of $e_{i,l}$ in $Xf_{j,u}$ is

$$
x_{ij,l+u},\qquad x_{ij,n}=x_{ji,n},\qquad 0\le n<d_i+d_j .
$$

In detail, rows $0$ through $d_i-1$ of the $(i,j)$ block are the transpose of the corresponding truncated $(j,i)$ block. The same holds after deleting the first row instead of the last in both blocks. Thus entry $(l+1,u)$ equals $(l,u+1)$ whenever both exist, and the two transpose rules identify all sums of indices in the two blocks. The converse follows immediately.

Write $y$ for the $2N$ diagonal-block variables $x_{ii,n}$ and $x$ for the $M$ other variables. The change in $Q_s(f_{j,u})$ is

$$
x_{jj,2u+s}+
\left(\sum_{i,l}[t^l](h_i)_s\,x_{ij,l+u}\right)^2 ,
$$

where the two coordinate indices are $0,1$. These values determine the change everywhere since the polar is unchanged. Thus $K$ is the kernel of a map of additive groups

$$
P(y,x)=y+A y^{[2]}+B x^{[2]},
$$

ordering outputs by $(j,2u+s)$ and writing $[2]$ for coordinatewise squaring. Its derivative in $y$ is the identity. This proves smoothness and the dimension assertion.

## A duality for the additive equations

Over $\bar k$ put

$$
D=\{w:A^T w=w^{[2]},\ B^T w=0\}.
$$

On finite-field points the annihilator of the image under the nondegenerate pairing $\operatorname{Tr}_{k/\mathbb F_2}(w^T z)$ is exactly $D(k)$, by moving squares across the trace. Consequently the cokernel has size $|D(k)|$, giving the orbit count, and the kernel has size $q^M |D(k)|$.

We also give the geometric argument. For $w\in D$, $w^Ty$ takes values in $\mathbb F_2$ on $K$, defining a component character. To prove completeness first omit $B$ and write $D_0$ for the solutions of just the first equation, $K_0$ for the kernel on $y$ alone. The map $L(y)=y+A y^{[2]}$ is finite and surjective over $\bar k$. Indeed the semilinear map $T(y)=A y^{[2]}$ splits the space into its stable image and eventual kernel by rank stabilization. On the latter $1+T$ has a finite geometric-series inverse. On the stable image $A$ in adapted coordinates is invertible, and the equations for $L(y)$ express each square as a linear combination of the coordinates and outputs, proving finiteness by degree reduction. The invertible differential gives dominance, hence surjectivity by finiteness.

There is a perfect pairing $D_0\times K_0\to\mathbb F_2$ by $w^Ty$. Indeed, both sets are finite since the equations for $D_0$ also reduce every square. Over a finite extension containing both sets, the preceding trace count with $B$ omitted gives equal cardinalities. If a nonzero $w\in D_0$ vanished on $K_0$, the map

$$
y\longmapsto (L(y),w^Ty)
$$

would hit only one point over each $z=L(y)$ in the double cover $u^2+u=w^Tz$. Its image is closed by finiteness and has full dimension. The cover is affine space by elimination of one $z$ coordinate, giving a contradiction.

Now $K\to\mathbb A^M_x$ is a finite surjection by base change. Its identity component maps onto that space by dimension and closedness, so every component meets $K_0$. A character of the components therefore restricts to a unique $w\in D_0$. If $B^Tw\ne0$, the image of the identity component under $(y,x)\mapsto(x,w^Ty)$ lies in

$$
u^2+u=w^TB x^{[2]} .
$$

This is again affine space, by translating $u$ by the linear square root of the right side and eliminating one $x$ coordinate. The image is closed of full dimension and hence the whole cover. But two points above a common $x$ in the identity component differ by an element of $K_0$ on which the character must vanish. This contradicts the two different $u$ values. Thus $w\in D$, proving the claimed character identification equivariantly.

## From all chain pairs to one rational matrix

Write $w_{i,2u+s}=([t^u](z_i)_s)^2$ for columns $z_i=(U_i,V_i)^T$ of polynomials of degree strictly below $d_i$. Reading the coefficient of each variable in the dual equations and taking square roots gives precisely

$$
U_i^2+tV_i^2=h_i^T z_i,\qquad
h_i^T z_j=h_j^T z_i\quad(i\ne j).
\tag{1}
$$

Indeed the diagonal terms on the left have even and odd exponents respectively, while each block on the right gives the convolution of its two coefficient lists. The quadratic expression $U^2+tV^2$ is anisotropic over $\bar k(t)$ since $t$ is not a square. Thus $\rho=0$ gives only zero.

In rank two there is a unique symmetric rational matrix $S$ taking every $h_i$ to $z_i$. Define it on a basis pair, use the cross equation to see symmetry and then pair against the same basis to check every other column. Write

$$
S=\begin{pmatrix}A_0&C\\C&H\end{pmatrix}.
$$

The diagonal equation on a basis pair gives $A_0^2+tC^2=A_0$ and $C^2+tH^2=H$ since the squared basis is independent. Equivalently

$$
A_0=\epsilon+tH,\qquad \epsilon\in\mathbb F_2,\qquad C^2=H+tH^2 .
\tag{2}
$$

In rank one choose a nonzero column $h=(a,b)^T$ with corresponding $z$. Every column $ch$ has corresponding vector $cz$ by anisotropy and the cross equation, applied to the difference from $cz$. For either choice of $\epsilon$, the equation $Sh=z$ with $A_0=\epsilon+tH$ is linear in $H,C$ with determinant $ta^2+b^2\ne0$. Substitution in the diagonal equation gives $(ta^2+b^2)(C^2+tH^2+H)=0$, proving (2). Thus rank one produces exactly two matrices for every solution, and rank two exactly one. Conversely (2) gives (1) whenever the output columns respect the polynomial degree bounds.

## Poles and the projective root at infinity

Differentiating (2) gives $H'=H^2$. At any finite pole, comparison of orders forces a simple pole, and comparison of leading coefficients forces residue $1$. No nonzero polynomial part is possible by degree at infinity. Hence for a finite set $J\subset\bar k$,

$$
H=\sum_{\lambda\in J}\frac1{t+\lambda},\qquad
C=\sum_{\lambda\in J}\frac{\sqrt\lambda}{t+\lambda}.
$$

These expressions always satisfy (2). At $\lambda\in J$ the residue of $S$ is the outer product of $(\sqrt\lambda,1)^T$ with itself. Thus all $Sh_i$ are polynomial exactly when every such $\lambda$ is a common root. At infinity $C,H$ vanish and $A_0$ tends to $\epsilon+|J|\pmod 2$. The strict degree bounds require this last bit to vanish unless every $a_i$ has zero coefficient in degree $d_i$, precisely the condition $\infty\in R$. Consequently admissible matrices form the permutation module $\mathbb F_2^R$, with finite bits recording $J$ and infinity bit $\epsilon+|J|$ when allowed.

In rank one the nonzero matrix in the kernel of $S\mapsto(Sh_i)_i$ has $\epsilon=1$ and

$$
H=\frac{a^2}{ta^2+b^2}=\frac{\Delta_i'}{\Delta_i}
$$

for any nonzero column, by solving $Sh_i=0$. Its finite bits detect odd multiplicities, and its infinity bit does too since the homogeneous degree is odd. This proves the description of $v$. Its coordinate sum is one, so the quotient by $\langle v\rangle$ identifies equivariantly with the subspace of coordinate sum zero. The Frobenius-fixed permutation space has dimension $m$ and the sum functional on it is onto by $v$. The three cardinality formulas follow.

## A mixed-length example

Take $d_1=1,d_2=2$, with $h_1=(1,0)^T$, $h_2=(0,t)^T$. The half-discriminants $t,t^2$ have the common projective roots $0,\infty$. The rank is two and the order is $4q^3$. Replace $h_2$ by $(t,0)^T$. The common root set is unchanged, but the rank is one and the order becomes $2q^3$. Thus even with fixed chain lengths and common root set the two laws give different answers.
