# Exact tensor rank in the multiplication of a commutative local algebra

We work in characteristic zero. A bilinear algorithm of length $N$ writes a map as a sum of $N$ products of linear functionals on the inputs times fixed output vectors. Its minimum length is rank. In a symmetric algorithm the two functionals in every product agree. Scalars can be absorbed in the output vectors.

**Theorem 1.** Let $T$ have matrix slices spanning a space $U$ of dimension $m$ in $a$ by $b$ matrices. Set
$$
 n=a+b,\quad h=\binom{a+1}{2}+\binom{b+1}{2},\quad s=h+m .
$$
There is a standard graded commutative local algebra $A$ with Hilbert function $(1,n,s)$ and socle equal to the square of its radical, such that over **every** extension field $F$,
$$
 R_{\rm sym}(\mathrm{mult}_{A_F})=R(\mathrm{mult}_{A_F})
       =1+n+3s-m+R_F(T).
$$
Moreover every shortest bilinear algorithm, even nonsymmetric, yields a shortest decomposition of $T$ by linear algebra. With a supplied slice basis the multiplication table requires only linear entries from that basis and fixed constants.

Thus arbitrary field dependence of tensor rank occurs with exactly the same additive differences in unital multiplication. This is a statement about exact ranks, separate from the classification of equality in the Alder–Strassen bound by [Bläser](https://doi.org/10.1137/S0097539703438277).

## 1. From rectangular slices to squares

Let $X=F^a\oplus F^b$ and let $W\subseteq\operatorname{Sym}^2 X^*$ be the symmetric matrices
$$
        \begin{pmatrix} B&M\\ M^t&C\end{pmatrix}
        \qquad (B=B^t,\ C=C^t,\ M\in U_F).
$$
Write $R(W)$ for the minimum number of rank-one matrices spanning a space containing $W$. This agrees with tensor rank of any list of slices spanning $W$, by using the expansion coefficients as the third factors. The same description applies to $U$.

**Lemma.** $R(W)=h+R_F(T)$, also if only squares $\ell\ell^t$ are allowed.

Project any spanning space to the upper right block. Its kernel contains the $h$-dimensional pure diagonal-block space, and the projected generators have rank at most one and span a space containing $U_F$. A basis among them has at least $R_F(T)$ elements. Conversely take a basis of squares of the pure blocks, using coordinate forms and pairwise sums within each block. Lift every generator $uv^t$ of a shortest list for $U_F$ to the square of $(u,v)$, correcting both diagonal blocks by the pure basis. This proves the lemma.

## 2. The multiplication formula

Set $Z=W^*$ and take $A=F\oplus X\oplus Z$ with multiplication
$$
 (\alpha,x,z)(\beta,y,w)=(\alpha\beta,\alpha y+\beta x,
            \alpha w+\beta z+\mu(x,y)),\quad
     \mu(x,y)(Q)=Q(x,y).
$$
This definition descends to the initial field. Associativity follows since every triple of elements of positive degree multiplies to zero. The positive part is the radical, its square is $Z$ since the dual inclusion of $W$ is injective, and the coordinate squares show that no nonzero element of $X$ annihilates $X$.

For the lower bound recall the slice substitution argument. For $k$ independent slices in one mode choose $k$ terms of a decomposition whose coefficient vectors on those slices are independent. Subtract linear combinations of those slices from the other slices to kill the chosen terms there, then discard the $k$ slices. This costs at least $k$ terms, and the new tensor is obtained by a linear map in just that mode.

Eliminate first the $s$ slices indexed by $z$ on the left. They are independent and supported on $\beta$ on the right, with values in $Z$. Thus the right $w$ slices stay unchanged. Eliminate them also. The scalar and $X$ outputs are still $\alpha\beta$ and $\alpha y+\beta x$, and the restriction to $X\times X$ still gives $\mu$.
 Now eliminate the $1+n$ independent scalar and $X$ output slices. These vanish on $X\times X$, so the remaining restriction there costs at least $R(W)$. The lower bound is $2s+1+n+R(W)$.

For the matching symmetric algorithm use the $R(W)$ products from the lemma for $\mu$, including $x_i y_i$ for every coordinate. Compute $\alpha\beta$ and the $n$ products $(\alpha+x_i)(\beta+y_i)$ to obtain the $X$ outputs. For the other linear terms use $(\alpha+z_j)(\beta+w_j)$ and $z_jw_j$ for each of the $s$ coordinates. This proves Theorem 1. In case of equality the substitutions and restriction give a shortest list for $W$, and projecting and choosing a basis as in the lemma gives a shortest list for $U_F$. All choices require only nonzero minors.

## 3. Cubic forms

Choose any basis $Q_i$ of $W$ and form the cubic in $n+s$ variables
$$
                  f(x,z)=\sum_{i=1}^s z_i Q_i(x,x).
$$
Write $R(f)$ for ordinary rank of its symmetric polarization and $R_{\rm W}(f)$ for weighted Waring rank, the minimum number of terms $c\ell^3$ over $F$. We do not require the weights to have cube roots. Put $\delta=R_F(T)-m$. Then
$$
              3s+\delta\le R(f)\le R_{\rm W}(f)\le 3s+3\delta.
$$
Indeed eliminate the $z$ slices in the first and then the second mode. Each group consists of independent forms supported on the other two $x$ blocks. The second group is unchanged by the first elimination because the original cubic has no term with two $z$ factors. For the same reason the final $z$ slices remain the original $Q_i/3$ on the two remaining $x$ blocks. This costs at least $2s+R(W)$ in total. Conversely the lemma expresses $f$ as a sum of $s+\delta$ products $L(z)\ell(x)^2$, each of Waring rank at most three by
$$
          6L\ell^2=(L+\ell)^3+(L-\ell)^3-2L^3.
$$

**Theorem 2.** Suppose $U$ has a basis of $m-1$ products and one matrix of rank at most two. Then
$$
                  R(f)=R_{\rm W}(f)=3s+\delta .
$$
More generally this equality holds for $U$ a rectangular block direct sum of any number of such spaces.

For one block $\delta$ is zero or one. In the latter case use the pure basis and the $m-1$ lifted squares. The last mixed matrix is $uv^t-u'v'^t$, and lifting by $(u,v)^2-(u',v')^2$ while correcting the pure blocks gives one difference of squares. Hence the last product costs at most four cubes by subtraction in the displayed identity, since the $L^3$ terms cancel. This meets the lower bound. For several blocks the defects add by [Buczyński, Postinghel and Rupniewski, Theorem 4.17](https://arxiv.org/pdf/1902.06582#page=14), since each summand after restriction to its minimal supports has rank at most its slice dimension plus one. Use a single pure basis on the full two blocks and apply the same lifts separately inside each mixed summand.

The cubic is absolutely irreducible for $a,b\ge1$. It has degree one jointly in $z$ and the coefficients include in their span two relatively prime coordinate squares. Its partial derivatives are independent by independence of the $Q_i$ and absence of a common radical. Thus neither reducibility nor unused variables are needed.

Whenever $\delta=0$, any shortest ordinary decomposition again gives a shortest list for $T$ by the substitutions and projection, regardless of symmetry. In all these decoding statements with fixed dimensions and input coefficients of bounded degree over $L(t)$, factors of rational-function degree at most $H$ give decoded coordinates of degree at most $c(H+1)$ for a fixed integer $c$. Use the larger of reduced numerator and denominator degrees. Each arithmetic operation costs at most the sum of input degrees and the number of operations is bounded in fixed dimensions.

## 4. Existential universality with a one-unit gap

Given any finite polynomial system over the rationals there is an absolutely irreducible concise cubic and a commutative local algebra as above such that over every characteristic-zero field the respective ranks are
$$
     3s+\epsilon,\qquad 1+n+3s+\epsilon ,
$$
where $\epsilon=0$ for a soluble system and $\epsilon=1$ otherwise. In each case the unrestricted and symmetric costs agree. One may keep scalar input parameters, with each occurring in just one coefficient of the cubic. In the algebra only the corresponding symmetric pair of table entries varies per parameter.

Indeed use the product equations of [A one-entry tensor pencil, §1](../ArithmeticRankAndLocalDimension/Pencil38.md), motivated by [Alter's incidence construction](https://hexagonmath.org/2612.12331v3) and [affine optimizer realization](https://hexagonmath.org/2612.12537v1). Recall the needed features. The slice space has a rank-one basis of its entry-$00$ hyperplane and one extra slice $P$. A product outside that hyperplane is equivalent to a solution. Although $P$ may have large matrix rank, the simple-pole identity there at parameter $z=1$ replaces $P$ modulo the hyperplane by a product minus one rank-one matrix. Thus Theorem 2 applies. To retain affine dependence choose $P$ itself in the basis used for the input table and cubic. Every pinned parameter appears only once in $P$, and the off-diagonal block and its transpose contribute a single monomial with coefficient twice that entry.

These are polynomial-size reductions even for systems given by arithmetic circuits. Introduce one variable per gate and use quadratic gate equations. The two pairs of auxiliary coordinates per equation in the cited construction produce only polynomially many matrix entries. Its boundary list uses coordinate products, fixed differences realized modulo coordinate units, and one product extension per original position other than $00$. Extract a basis by rational linear algebra. Bit lengths remain polynomial by the determinant bound. Conversely a rank bound in any of the four models is existential by matching coefficients, capping the requested list at a polynomial bound from coordinate products or polarization. Thus the threshold problems have the complexity of existential polynomial feasibility over the chosen field with rational input coefficients. Inequations can use inverse variables.

## 5. Arithmetic applications

Using [Li's section theorem](https://hexagonmath.org/2612.12118v1) through [the pencil theorem](../ArithmeticRankAndLocalDimension/Pencil38.md), for any $D\ge2$ and any computably enumerable embedding-upward class of number fields of degree at most $D$, a single cubic with one coefficient varying affinely in $t$ and a single algebra with one varying product attain the lower costs exactly on this class over $L(t)$. Indeed use the pencil in Theorem 1 of that note. At every algebraic specialization $a$ both lower costs hold over $\mathbb Q(a)$, and they hold over every completion of $L(t)$ and every $L_v(t)$ for every number field $L$. In particular a fixed cubic and a fixed algebra over $\mathbb Q(t)$ have a complete computably enumerable lower-cost problem on quadratic constants. For the example in Theorem 2 of that note, even unrestricted optimal lists on the successful quadratic instances have no computable degree bound in the absolute squarefree radicand, by the decoding above. The upper costs, allowing one extra term, have bounded-degree lists by the explicit product-minus-product formula and the constructions here.

More generally any function to $\{0,\ldots,k\}$ with computably enumerable embedding-upward sublevel sets occurs as the excess over the two displayed lower costs, by using the block pencils of §4 of that note and Theorem 2 above. The two-parameter version in its §5 gives $\Pi^0_2$-complete comparison by inclusion or equality of the lower-cost loci on **all** number fields or just on quadratic fields.

There is also a constant-coefficient version over $L(C)$ by applying §4 above to the representation equations of [the sparse matroids](../ArithmeticRankAndLocalDimension/Fields38.md), using [Li's matroid transfer](https://hexagonmath.org/2612.12145v1). This version gives the same bounded-degree classification, while over the number fields themselves the costs are always the higher ones in the tested degree range. These arithmetic applications use the cited preprint inputs. The rank identities and the polynomial-system construction do not depend on them.
