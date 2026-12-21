# Exact border ranks for quadratic systems on a binary base and their symmetric lifts

Work over $\mathbb C$. Let $z=(z_0,z_1)$ and $x=(x_1,\ldots,x_n)$ be independent variables. For symmetric matrices $Q_i$ of size $n$ and $D\ge 1$ put
$$
       G(z,x)=\sum_{i=0}^{D}\binom Di z_0^{D-i}z_1^i x^{\mathsf T}Q_i x,
       \qquad b=\lfloor D/2\rfloor,\qquad
       H=(Q_{i+j})_{0\le i\le b,\ 0\le j\le D-b}.
$$

**Theorem 1.** The border rank of $G$ with respect to $\mathbb P^1\times\mathbb P^{n-1}$ embedded by $\mathcal O(D,2)$ is exactly $\operatorname{rank}H$. This is the smallest number of terms $\ell(z)^D p(x)^2$ needed in a coefficientwise limit. The same formula holds for border cactus rank. Thus all secants are defined set-theoretically by the corresponding minors of this one block Hankel matrix.

**Theorem 2.** Put $d=D+2$ and take $d$ further independent variables $y_0,\ldots,y_{d-1}$. For arbitrary forms $U(z),V_1(z),\ldots,V_n(z)$ of degrees $d,d-1,\ldots,d-1$ form
$$
          F=\sum_{i=0}^{d-1}y_i z_0^{d-1-i}z_1^i+
                       G(z,x)+U(z)+\sum_j x_j V_j(z).
$$
The symmetric border rank and symmetric border cactus rank of $F$ both equal
$$
                         d+2+\operatorname{rank}H.
$$
The ordinary tensor border rank and border cactus rank of its polarized tensor also equal this number. The claim is for arbitrary $Q_i$, including highly singular systems with no invertible linear combination.

The mechanism is a simultaneous deformation of the finite chains encoding multiplication by the binary coordinate ratio. It gives an upper bound matching the middle flattening, including cases where taking an inverse in the original system would fail. These are exact classifications for special families. They do not produce large defining-equation degrees for unrestricted Veronese secants.

## 1. Lower bound and notation

The matrix $H$ is the flattening using bidegrees $(b,1)$ and $(D-b,1)$, up to invertible scaling conventions. Indeed take the monomial differential operators in the two groups of variables. The binomial normalization makes their order-$(D,2)$ pairing equal to the corresponding entry of $2D!H$.

A flattening by paired degrees has rank at most the length on a linear span of a finite scheme on the embedded product. The functional defining the tensor on forms of total bidegree $(D,2)$ factors through their restriction to that scheme. The pairing of the two lower bidegrees therefore factors through the restricted sections of one line bundle, a vector space of dimension the scheme length. This bound survives limits by the minors. The same argument works on a single projective space and products with more factors. It proves the lower bound for Theorem 1.

Let $r=\operatorname{rank}H$ and suppose $r>0$, the zero case being immediate. Use $V=\mathbb C^r$. In both parities we will have vectors $v_{i,a}$ in $V$ for $0\le i\le b$ and $1\le a\le n$, spanning $V$ together. For fixed $a$ these vectors form a chain. The purpose of deforming the chain relations is to obtain matrices of the form
$$
                   Q'_i=\sum_{\alpha=1}^r t_\alpha^i u_\alpha u_\alpha^{\mathsf T}
$$
arbitrarily close to the original matrices, with $u_\alpha\in\mathbb C^n$.
 This yields the required decomposition using $(z_0+t_\alpha z_1)^D(u_\alpha^{\mathsf T}x)^2$.

## 2. Even binary degree

Suppose $D=2b$. Realize the symmetric matrix $H$ as a Gram matrix for a nondegenerate symmetric bilinear form $B$ on $V$. Equivalently take the quotient by the kernel of the form represented by $H$. The images $v_{i,a}$ of the coordinate vectors satisfy
$$
                    B(v_{i,a},v_{j,c})=(Q_{i+j})_{ac}.
$$

Give $V\oplus V$ the symplectic form
$$
          \omega((v,w),(v',w'))=B(v,w')-B(w,v').
$$
The pairs $(v_{i,a},v_{i+1,a})$ for $i<b$ span an isotropic subspace by the displayed Gram identities. Extend this subspace to a Lagrangian $L$ by symplectic linear algebra.

We claim that
$$
     V^{b+1}\longrightarrow ((V\oplus V)/L)^b,\qquad
     (v_0,\ldots,v_b)\longmapsto
                  ((v_i,v_{i+1})\bmod L)_{0\le i<b}
$$
is surjective. Any dependence among the output coordinates is specified by vectors $(s_i,t_i)\in L=L^{\perp_\omega}$, through the sum of the pairings with the consecutive pairs. Vanishing on all inputs gives $t_0=0$, $s_{b-1}=0$ and $s_{i-1}=t_i$ for $1\le i<b$. Thus $(s_i,t_i)=(w_{i+1},w_i)$ with $w_0=w_b=0$.

For every existing chain, isotropy gives
$$
             B(w_{i+1},v_{j+1,a})=B(w_i,v_{j,a})
                  \qquad (0\le i,j<b).
$$
On each diagonal of the square array of pairings there is an entry with row $0$ or $b$. Hence all pairings are zero. Since the existing chains span $V$, every $w_i$ is zero. This proves surjectivity.

Now vary $L$ to a nearby Lagrangian that is the graph of a $B$-self-adjoint operator $A$ with distinct eigenvalues. For clarity, Lagrangians transverse to the vertical subspace are dense. Choose coordinates identifying the second space with the dual of the first via $B$. For any Lagrangian projecting onto a subspace $U$ of the first space, its vertical intersection is $U^\perp$ in the dual. Use a basis starting with $U$ and its dual basis in the second space. A symplectic shear adding to the first coordinate a small scalar times the second in the positions complementary to $U$ makes the projection invertible. Within the graph chart, the simple-spectrum condition is open dense because self-adjoint operators form a vector space containing diagonal matrices with distinct entries in a $B$-orthonormal basis.

The chains deform along this variation. Indeed use a local trivialization of the quotient by $L$. Surjectivity means an invertible maximal minor persists locally. Keep the other input coordinates fixed and solve for the pivot coordinates to maintain zero output, for each chain separately. The resulting vectors $v'_{i,a}$ converge to $v_{i,a}$ and satisfy $v'_{i,a}=A^i v'_{0,a}$.

Eigenvectors for distinct eigenvalues are orthogonal and can be normalized by $B$ since they form a basis and $B$ is nondegenerate. Write $t_\alpha$ for the eigenvalues and $(u_\alpha)_a$ for coordinate $\alpha$ of $v'_{0,a}$ in that eigenbasis. The resulting Gram entries are the desired moments of order $i+j$. Every order through $2b$ occurs, proving Theorem 1 in this case.

## 3. Odd binary degree

Suppose $D=2b+1$. Here $H$ consists of two overlapping symmetric block matrices
$$
      H_0=(Q_{i+j})_{0\le i,j\le b},\qquad
      H_1=(Q_{i+j+1})_{0\le i,j\le b}
$$
in the sense that they use the first and last $b+1$ block columns, respectively. Their common kernel is the left kernel of $H$ after transposing vectors. Quotienting by it produces symmetric forms $B_0,B_1$ on $V$ with zero common kernel. Again denote the images of the coordinate vectors by $v_{i,a}$. Interpreting forms as maps $V\to V^*$ gives
$$
                       B_0 v_{i+1,a}=B_1 v_{i,a}
                       \qquad (0\le i<b)
$$
by pairing with the spanning list.

The map
$$
    V^{b+1}\longrightarrow (V^*)^b,\qquad
    (v_i)\longmapsto (B_0v_{i+1}-B_1v_i)_{0\le i<b}
$$
is again surjective. This is immediate for $b=0$. Otherwise a dependence gives $w_1,\ldots,w_b$ with
$$
       B_1 w_1=0,\qquad B_0 w_i=B_1 w_{i+1}\ (1\le i<b),
       \qquad B_0 w_b=0.
$$

For fixed $a$ write $c_{ij}=B_1(w_i,v_{j,a})$. Then
$$
        c_{ij}=B_0(w_{i-1},v_{j,a})=c_{i-1,j-1}
                \quad (i\ge2,\ j\ge1).
$$
The first row vanishes and the last row vanishes for $j<b$ since $B_0w_b=0$. These boundaries meet every diagonal of the $b$ by $(b+1)$ array. Thus every $c_{ij}=0$, so all $B_1w_i=0$ by spanning. The relations now give $B_0w_i=0$ too, proving the claim by the common-kernel property.

Perturb $B_0,B_1$ to symmetric forms $B'_0,B'_1$ with $B'_0$ invertible and $A=(B'_0)^{-1}B'_1$ of simple spectrum. These are dense conditions, witnessed by the identity and a diagonal matrix. As before surjectivity deforms all chains to $v'_{i,a}=A^i v'_{0,a}$. Use a $B'_0$-orthonormal eigenbasis. Its coordinates produce the moment matrices simultaneously for both pairings, of orders $i+j$ for $B'_0$ and $i+j+1$ for $B'_1$. This covers orders zero through $2b+1$, completing Theorem 1.

## 4. Exact symmetric lift

For Theorem 2 we first bound the border Waring rank of every degree-$d$ form of the shape
$$
               \sum_{i=0}^{d-1} z_0^{d-1-i}z_1^i L_i
$$
with arbitrary linear forms $L_i$ in all variables. Choose $d+2$ binary linear forms $l_j=z_0+a_jz_1$ at distinct nodes. By Vandermonde any $d+1$ of their $d$th powers are independent, so there is a relation $\sum_j c_j l_j^d=0$ with every $c_j\ne0$. The $(d-1)$st powers span all binary forms of that degree. Hence our form can be written $d\sum_j c_j l_j^{d-1}M_j$ for suitable linear forms $M_j$, and is the limit
$$
            \lim_{\epsilon\to0}\epsilon^{-1}
                          \sum_j c_j(l_j+\epsilon M_j)^d .
$$
This is the binary full Perazzo degeneration with arbitrary linear substitutions.

For an exact decomposition of $G$ into $r$ terms $\ell_\alpha^{d-2}p_\alpha^2$, consider
$$
           \frac{1}{\binom d2\epsilon^2}
                    \sum_{\alpha=1}^r(\ell_\alpha+\epsilon p_\alpha)^d.
$$
Its constant term in $\epsilon$ is $G$. Subtract its two negative Laurent terms and add the remaining terms of $F$. This entire correction, for fixed $\epsilon\ne0$, is a single form of the preceding shape. Thus the result has border Waring rank at most $r+d+2$. Passing to the limit, and then using Theorem 1 for $G$ originally given only as a limit, proves the upper bound.

For the lower bound flatten the polarized form into groups of sizes $j=b+1$ and $d-j$. Equivalently use the pairing of homogeneous differential operators of these orders. On each side retain three sets of operators, in this order.

1. One $y$ derivative and the remaining derivatives in $z$.
2. One $x$ derivative and the remaining derivatives in $z$.
3. Only $z$ derivatives.

The first set pairs only with the third set of the other side. Both such blocks have full rank on the pure binary side. Indeed a nonzero binary differential operator of order $a$ cannot annihilate every binary form of degree $d-1$ for $1\le a\le d-1$, as seen on powers of linear forms. The $y$ derivatives give all these forms, and further binary derivatives detect a nonzero result. The middle block is $2D!H$ by Section 1. The resulting pairing has rank at least
$$
                 (j+1)+(d-j+1)+\operatorname{rank}H
$$
by reversing the order of the column groups and selecting full-rank minors in the three diagonal blocks. This proves the lower bound also for ordinary tensor border cactus rank, by the flattening argument of Section 1. Every symmetric sum of powers yields an ordinary tensor decomposition, completing the proof.

## 5. Consequences and context

Without the $y$ variables, the same argument gives
$$
          \operatorname{rank}H\le \underline R_{\rm W}(G)
                      \le \operatorname{rank}H+d+2
$$
where the middle quantity is symmetric border rank. More generally one may add the terms $U+\sum x_jV_j$ without changing either estimate. Adding the independent $y$ variables enforces the exact upper endpoint, even when $H$ is singular.

For $d=3$ the Hankel matrix is $[Q_0\ Q_1]$, so one recovers minimal border rank for every concise cubic of this displayed type. For $d=4$ the formula uses
$$
                         \begin{pmatrix}Q_0&Q_1\\Q_1&Q_2\end{pmatrix}
$$
and all ranks of this block matrix are allowed. In particular for $Q_0$ invertible, minimal border rank in the full variable count is equivalent to $Q_2=Q_1Q_0^{-1}Q_1$.

For earlier work on vanishing Hessian and minimal border rank see [Huang, Michałek and Ventura](https://arxiv.org/abs/1912.13174). Full Perazzo forms and their interpolation degenerations are also discussed in [EPOCH, Supplement, equations S33–S38](https://arxiv.org/abs/2610.06986). The binary interpolation used here was proved directly above. The added quadratic system requires the chain deformations in Sections 2–3 to obtain the matching upper bound for all middle ranks.
