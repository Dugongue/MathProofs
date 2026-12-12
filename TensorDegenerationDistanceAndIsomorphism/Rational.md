# Conics in the smallest tensor cube and long rational witnesses

Use ordered modes with independent general linear actions. A bilinear comparison satisfies $hT(x,y)=T'(fx,gy)$. We build on the size-four quaternion construction and pencil upper bound in *Rational Tensor Isomorphism, Pencils and Quaternions*, §§4–5.

## 1. Conics in symmetric nets of size three

**Theorem 1.** Over any field $F$ of characteristic different from two, fix $ab\ne0$, set $B=\operatorname{diag}(1,-a)$ and form the three slices of

$$
 M_b(t,v)=\begin{pmatrix}bt&v^TB\\Bv&tB\end{pmatrix},\qquad v=(u,w)^T.
$$

Then $M_b,M_1$ are isomorphic exactly when $u^2-aw^2=bt^2$ has a nonzero solution. Requiring simultaneous congruence in the two matrix modes together with a change of slice parameters gives the same answer.

**Proof.** Any comparison induces an invertible substitution on the determinant up to scalar. Here

$$
 \det M_b=(\det B)t(bt^2-v^TBv).
$$

The quadratic factor has rank three and is absolutely irreducible. Thus the substitution identifies the conics and also their marked lines $t=0$. Pull back the point $(1,1,0)$ on the target conic. Its first coordinate remains nonzero.

Conversely take $t=1$. Indeed a point at infinity requires $a=c^2$, in which case $u=(b+1)/2,\ w=(1-b)/(2c)$ work. Given $u^2-aw^2=b$, set

$$
 G=\begin{pmatrix}u&aw\\w&u\end{pmatrix},\qquad P=\operatorname{diag}(1,G).
$$

Then $G^TBG=bB$ and $P^TM_b(t,Gv)P=bM_1(t,v)$. Absorb $b$ into the slice substitution. All three flattenings have full rank by independence of the slices and invertibility at $(1,0,0)$. $\square$

Over $\mathbb Q$, diagonalization and rescaling give this input in polynomial bit time. A singular ternary form has a rational kernel and can go to an identical pair. The constructions transfer search in both directions in time polynomial in input and returned witness length. For these pairs we thus get equivalence with conic solvability. By [Voight, Theorem 8.2](https://jvoight.github.io/articles/quatalgs-051919.pdf#page=35), the corresponding quaternion splitting problem is probabilistically polynomial-time equivalent to quadratic residuosity in his formulation. Together with the pencil upper bound this locates the smallest cube admitting this hardness transfer, subject to the usual caveat that the source problem could itself be in P.

### Two more concise formats

For $H=(a,b)_F$, let $V=Fi+Fj+Fij$ be its trace-zero space. Compare multiplication on $V\times V\to H$, or on $V\times H\to H$, with the corresponding map for $M_2(F)$. These tensors of formats $3\times3\times4$ and $3\times4\times4$ are concise. Each input space contains a unit, and the products of pure elements span $H$, by $i^2,ij,j(ij),(ij)i$.

An algebra isomorphism preserves reduced trace and gives both comparisons. Conversely $E_{12}$ in the split algebra is nonzero, trace zero and has square zero. Either comparison supplies two nonzero factors with product zero. With $K=F[i]$ a field, the norm on $K+Kj$ is $N(x)-bN(y)$. A nonzero zero divisor has zero norm, hence $y\ne0$ and $b=N(x/y)$. Conversely if $b=N(z)$, let $K$ act on itself by multiplication and $j$ by $s\mapsto z\bar s$. The resulting operators span $\operatorname{End}_F K$, by independence of identity and conjugation over $K$. This works also for the split quadratic algebra $F\times F$, where every nonzero $b$ is a norm. This proves the splitting criterion used above.

## 2. Polynomial bounds on plain rational witnesses fail

**Theorem 2.** For each $m\ge1$ there are isomorphic concise bilinear maps over $\mathbb Q$ of dimensions $O(m^2)$, with coefficients in $\{0,1,2\}$, for which every comparison uses an entry of bit length at least $2^{m-1}$. In particular no polynomial in the dense input length bounds all least plain witness lengths.

**Proof.** Use core row coordinates $*,0,\ldots,m$ and core column coordinates $*,0,\ldots,m,p$, with $p$ a separate label. Specify the following products on basis vectors, all unlisted products zero.

| Row, column | Output |
|---|---|
| $i,*$ and $*,i$, $0\le i\le m$ | $z_i$ |
| $i,i$, $0\le i<m$ | $z_{i+1}$ |
| $*,p$ | $z_p$ |
| $0,p$ | $c z_p$ |

Take $c=2$ in the source and $c=1$ in the target.

On each side number its labels from 1 to their count. Give label number $j$ weight $w_j=10(m+5)+j-r_j$, where $r_j$ is its contraction rank in the core table. These ranks are independent of $c\ne0$ since each row or column lists multiples of specified basis vectors. For each core row add $w_j$ private auxiliary columns, with its products on these columns independent new output vectors. For each core column add $w_j$ private auxiliary rows in the same way. All these outputs are distinct, and no other products are added.

For a general row vector its contraction rank is between the sum of the weights of its nonzero core coordinates and that sum plus $m+3$. Auxiliary columns supply exactly the indicated independent outputs and there are just $m+3$ core columns. The corresponding column bound holds with $m+2$. Thus the two auxiliary spaces are intrinsic as the loci of rank at most $m+3$. On either quotient the **minimum** rank among lifts of a core vector equals its weight sum plus its core contraction rank. Auxiliary outputs from core columns cannot cancel any core output, and the lift without auxiliary coordinates attains the bound. The union of single-coordinate lines is intrinsic, since even the largest one-coordinate rank is smaller than twice the least weight. On these lines the minimum ranks are distinct, namely $10(m+5)+j$ away from zero.

Consequently the induced maps are diagonal. The subspace generated by products involving an auxiliary input is intrinsic, and quotienting it out gives exactly the core table. The entire tensor is concise by the tags on all core labels, independence of private outputs for auxiliary inputs, and surjectivity of the product span.

Write $a_i,b_i$ for the diagonal entries on the row and column quotients. Comparing the first two rows of the table and then the last two gives

$$
 a_i b_* = a_* b_i,\qquad
 a_i b_i=a_{i+1} b_*,\qquad 2a_*b_p=a_0 b_p.
$$

Hence $a_i/a_*=b_i/b_*=2^{2^i}$. The entries $a_m,a_*$ occur literally in the row matrix. For rational height $H(r/s)=\max(|r|,|s|)$ in lowest terms, $H(a_m/a_*)\le H(a_m)H(a_*)$, giving the bound. Conversely set $a_*=b_*=b_p=1$ and take these powers on both sides. Scale each core output by the common required product and each tag output by the scaling on its core input, fixing auxiliary inputs. This is an isomorphism. $\square$

The proof exhibits a short repeated-squaring description of a witness. It rules out the universal plain-height strategy for NP membership. Polynomial verification of general compressed witnesses and height bounds for each individual fixed format remain separate questions.
