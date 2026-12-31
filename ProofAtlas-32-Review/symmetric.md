# 350 · The symmetric relaxation has the tricolored growth rate

Over $\mathbb F_3$ let $T_n$ have entries $[x+y+z=0]$ on triples of vectors in $\mathbb F_3^n$. Then $T_n=T_1^{\otimes n}$. The ordinary subrank $Q$ of a trilinear form is the largest size of a diagonal form $\Delta_r$ obtained by substituting three linear maps. For $Q_s$ all three maps must agree. Write $\Delta_r=\sum_{i=1}^r e_i^{\otimes3}$ in coordinate covectors. Restriction to the coordinates of a cap gives $r(n)\le Q_s(T_n)$.

**Result.** For every $n\ge1$,

$$
Q_s(T_{n+3})\ge Q(T_n)+1,\qquad
 \lim_{n\to\infty} Q_s(T_n)^{1/n}
 =\min_{t>0}(1+t+t^2)t^{-2/3}=\Gamma.
$$

Thus arbitrary common linear maps cannot improve the exponential upper bound for caps. A cap uses coordinate vectors. The construction below uses signed combinations and gives no cap of the same size.

The symmetrization in [Christandl, Fawzi, Ta and Zuiddam, Theorem 3.4 and Lemma 3.8](https://arxiv.org/pdf/2104.01130) motivates the argument. That theorem imposes field hypotheses which exclude this case. In characteristic three, summing the six permutations of a pure cube gives zero. We keep one separate cube instead.

## A four-dimensional restriction

Write $h$ for the symmetric trilinear form on four basis vectors $D,A,B,C$ with entries 1 at $DDD$ and the six permutations of $ABC$, zero elsewhere. In $T_3$, writing $[p]$ for a coordinate vector at a three-digit point, use

$$
D=[101],\quad A=[000]-[010],\quad B=[100]-[001],\quad C=[200]-[011].
$$

The only zero sum of three distinct points in these supports is $000,100,200$. Indeed the second and third digits are binary, so each must be constant in such a triple. A zero sum with a repetition must be constant. The two signed cubes in each difference cancel, and the supports are disjoint. This proves the restriction to $h$.

## Turning three maps into one

Suppose $F$ is symmetric, $F(d,d,d)=1$ and $F(x_i,y_j,z_k)=[i=j=k]$ for $1\le i,j,k\le r$. For covectors $a,b,c$ let $S(a,b,c)$ denote the sum of their six ordered tensor products, counting multiplicities. Write $P_i=e_1+\cdots+e_i$ on $\mathbb F_3^{r+1}$. The single map

$$
t\longmapsto P_{r+1}(t)d\otimes D+
 \sum_{i=1}^{r}\big(P_i(t)x_i\otimes A+e_{i+1}(t)y_i\otimes B+
 P_{i+1}(t)z_i\otimes C\big)
$$

pulls $F\otimes h$ back to $P_{r+1}^{\otimes3}+\sum_i S(P_i,e_{i+1},P_{i+1})$. Expansion as **tensors** gives

$$
S(a,b,a+b)=a^{\otimes3}+b^{\otimes3}-(a+b)^{\otimes3}
$$

because each mixed term occurs twice and $2=-1$. The sum telescopes to $\Delta_{r+1}$. Taking $F=T_n$ with $d=[0]$ proves the finite inequality.

## Matching growth rates

A tricolored sum-free system gives an ordinary diagonal restriction by its three coordinate lists. [Kleinberg, Sawin and Speyer](https://arxiv.org/abs/1607.00047) together with [Pebody](https://arxiv.org/abs/1608.05740) give systems of size at least $(\Gamma-\epsilon)^n$ for all sufficiently large $n$. The fixed shift of three dimensions disappears upon taking roots.

For completeness the matching upper bound uses the polynomial $\prod_j(1-(x_j+y_j+z_j)^2)$. In every monomial some block has degree at most $2n/3$. Grouping terms by that block and its monomial expresses the tensor as a sum of at most $3\Gamma^n$ slices, each a linear form in one input times a bilinear form in the other two, extending the entries multilinearly from basis vectors. Indeed the number of choices per block is at most $(1+t+t^2)^n t^{-2n/3}$ for $0<t\le1$, and the minimizer lies there.

Substitution preserves a slice decomposition. If a diagonal of size $r$ uses $a,b,c$ slices in the three directions, annihilate the first $a$ linear forms by a vector with at least $r-a$ nonzero coordinates (set the free coordinates to 1). The resulting diagonal matrix has rank at least $r-a$ and at most $b+c$. Thus $Q\le3\Gamma^n$, proving the equality of rates.

## Generalization to symmetric trilinear forms over the same field

For a symmetric $F$ over $\mathbb F_3$, $\ell(x)=F(x,x,x)$ is linear. If it vanishes, every tensor power has zero diagonal and $Q_s=0$. If $F=\ell^{\otimes3}\ne0$, both subranks are 1. In all remaining cases with $\ell\ne0$ we prove

$$
Q_s(F^{\otimes(n+9)})\ge Q(F^{\otimes n})+1 .
$$

First find $d,e$ with $\ell(d)=1$, $F(d,d,e)=0$ and $F(d,e,e)=c\ne0$. Otherwise every bilinear form $F(d,-,-)$ on the affine slice $\ell(d)=1$ has rank one, by splitting off $d$ and polarizing on its orthogonal complement. For $v\in\ker\ell$ put $b=F(d,d,v)$ and $a=F(d,v,v)$. Rank one at $d+tv$ gives $a=(b+2ta)^2$ for every $t$ in the field, forcing $a=b=0$. Thus $F(d,-,-)=\ell\otimes\ell$ throughout the affine slice, which spans the space, contradicting $F\ne\ell^{\otimes3}$.

In a block $G=F^{\otimes3}$ take $p=d^{\otimes3}$, $v=e\otimes d\otimes d$, and $u$ the sum of the three placements of $e$ in $v$. Then

$$
G(p,p,p)=1,\quad G(p,p,u)=G(p,p,v)=G(p,u,u)=G(u,u,u)=0,\quad G(p,u,v)=c.
$$

Cross terms in $G(p,u,u)$ vanish and the three diagonal terms sum to $3c$. The cubic of $u$ is zero by additivity. In three such blocks take

| Vector | First | Second | Third |
|---|---|---|---|
| $D$ | $p$ | $p$ | $p$ |
| $A$ | $u$ | $p$ | $v$ |
| $B$ | $v$ | $u$ | $p$ |
| $C$ | $p$ | $v$ | $u$ |

Rows denote tensor products. The $ABC$ entry is $c^3$. Two distinct letters from $A,B,C$ with one repeated have a block where the singleton is alone against two $p$'s. A repeated letter with $D$ is killed by its $u$ block, as is a pure letter cube. All other unwanted entries contain a block with a single $u$ or $v$ against two $p$'s. Rescale $A$ by $c^{-3}$ to obtain $h$. The same telescoping argument proves the assertion. Supermultiplicativity now gives equality of the asymptotic subranks whenever $\ell\ne0$.

## Finite checks and scope

For a symmetric form on an $N$-space write $Z=\{x:F(x,x,-)=0\}$ over the algebraic closure. A symmetric diagonal subspace meets $Z$ only at zero, giving $Q_s\le N-\dim Z$ by the dimension theorem. The ordinary zero-pair variety contains the image of $Z\times Z$ under $(x,y)\mapsto(x+y,x-y)$, an invertible change of variables. Its codimension is therefore at most twice this symmetric bound.

For $T_2$ the group algebra is $\mathbb F_3[X,Y]/(X^3,Y^3)$ using generators minus 1. The trilinear form extracts the identity coefficient of a product. This pairing is nondegenerate, so $Z$ is the square-zero locus. The constant and linear parts must vanish. The quadratic part $aX^2+bXY+cY^2$ needs only $b^2=ac$, leaving dimension two plus three free higher coefficients. Hence $Q_s(T_2)=4$ using the binary square as a cap. The separate exhaustive claim $Q(T_2)=4$ lacks a reproducible orbit enumeration here.

The same dimension argument gives $9\le Q_s(T_3)\le10$. In three variables the homogeneous dimensions are $1,3,6,7,6,3,1$. Again a square-zero element starts in degree two. With zero quadratic part, the cubic must have square zero, one genuine equation since $XYZ$ has nonzero square. This gives dimension at most $6+10=16$. Otherwise diagonalize the quadratic by a linear change (which preserves the ideal of cubes). Its square vanishes precisely for rank one, a three-dimensional family. In coordinates with quadratic part $X^2$, the degree-five equation kills the two cubic coefficients of $Y^2Z,YZ^2$. The degree-six equation determines the quartic coefficient of $Y^2Z^2$. Thus the dimension is $3+5+9=17$, giving the upper bound. For the lower bound use the graph of $x^2+y^2$ on the ternary plane. A line would have a nonzero projected direction $(a,b)$ satisfying $a^2+b^2=0$, impossible. The exact exponential rate for the coordinate problem remains undetermined by these arguments.
