# Simultaneous Hankel realization by a two-variable lattice

Fix a field $k$, put $S=k[x,y]$, $K=k(x,y)$ and $R=S/(x,y)^h$ with $h\ge1$. Consider scalar behaviors on finite ground trees over any fixed finite sorted signature, with linear observations on individual sorts. Answers are arbitrary elements of $R$, allowed to mix all degrees. A realization uses free states and multilinear operations over $R$.

For a sort let $H$ be its Hankel matrix pairing ground terms with observed one-hole contexts. Let $b$ be its inner rank, the supremum of least free factorization sizes on finite submatrices. Assume these numbers finite. Substitute $x\mapsto xt$, $y\mapsto yt$ in all entries, with $t^h=0$. Over $K[t]/(t^h)$ write $M$ for the resulting row module and put
$$
L=\dim_K M,\qquad \rho=\dim_K M/tM.
$$

**Theorem 1.** A single realization exists with state rank at each sort at most
$$
\min\{L,\ (h+1)\rho-L\}\le
\left\lfloor\frac{(h+1)\rho}{2}\right\rfloor
\le \left\lfloor\frac{(h+1)b}{2}\right\rfloor. \tag{1}
$$
The same bound applies simultaneously to prescribed internal transition bonds using their partial-operation Hankel matrices.

**Theorem 2.** On any sort with a rank-one factorization $H_{ij}=u_i v_j$, with minimum orders $r,s$ respectively, the simultaneous bound improves to $\min\{h-r-s,r+1\}$. With one sort and one constant it improves further to $\min\{h-r-s,r+1,s+1\}$. In particular, among rank-one behaviors with one sort and one constant the maximum free state cost is precisely $\lfloor(h+2)/3\rfloor$, even allowing arbitrarily many positive-arity operations and arbitrary branching.

The proof keeps the degree expansion of answers as a module with a nilpotent operator. Extending this module at every irreducible polynomial gives a free graded lattice on which all tree operations are still defined. A bordered determinant then controls how many state generators survive reduction at the origin.

## 1. Finite pairing data

Each original Hankel row module over $R$ is finitely generated. Indeed a finite row list is faithfully detected on finitely many columns by successively intersecting coordinate kernels on its finite-dimensional span. The $k$-dimension of that span is at most $b\dim_k R$ by factorization through a free module of rank $b$. The uniform bound yields finite generation by adjoining rows until the span stops enlarging. Columns are handled identically. A factorization on the two finite generating lists extends by taking the same linear combinations on its two sides. In particular this supplies an actual rank-one factorization when $b=1$.

Let $A=S[t]/(t^h)$ and $A_K=K[t]/(t^h)$. The indicated substitution is a homomorphism $R\to A$. Write $N$ for the $A$-span of the substituted rows on a finite generating list of columns. This list is faithful on rows even after extension since every column is a combination of those selected. Then $M=K\otimes_S N$. The factorization gives $\rho\le b$, since a submodule of $A_K^b$ has at most $b$ generators, by induction projecting to one coordinate and using that every ideal of $A_K$ is principal. This bound passes to images. For a finite module over $A_K$, the number of generators is the dimension modulo $t$ by nilpotence.

The term operations descend to $A$-multilinear maps on the modules $N$ of the corresponding sorts. A relation of substituted rows is invisible in all contexts. Inserting one operation with fixed term siblings creates another such context, so the relation remains invisible. Extend multilinearly. Observations are $A$-linear maps into $A$. Use the grading
$$
\deg x=\deg y=1,\qquad\deg t=-1.
$$
The substituted rows have degree zero and all the descended maps have degree zero. All modules are finite over $S$ since $A$ is finite free over $S$.

## 2. Extending to free lattices

For each irreducible $\pi$ of $S$, let $S_{(\pi)}$ be the localization inverting all elements not divisible by $\pi$. In the common rational space $M$ put
$$
E=\bigcap_\pi N_{(\pi)}.
$$
Thus $N\subset E\subset M$. Also $E$ is inside the original finite coordinate module over $A$, since a rational function integral at every such localization is polynomial by unique factorization. In particular it is finite over the Noetherian ring $S$.

We justify that $E$ is graded. Inside $M$ it is exactly the set of vectors taking values in $S$ under all maps of the $S$-dual $N^*=\operatorname{Hom}_S(N,S)$, extended to $K$. One inclusion follows by localization. Conversely, over $S_{(\pi)}$ the module $N_{(\pi)}$ is free since this is a discrete valuation ring and the module is torsion-free. Its dual detects membership in that lattice. This local dual is the localization of $N^*$, as seen from a finite presentation. This proves the characterization and identifies $E$ with the double dual of $N$ under the natural embedding in $M$. A finite graded presentation decomposes the dual maps into finite sums of homogeneous maps, so the double dual and its embedding in the original free coordinate module respect the grading.

Every operation and observation extends to the new modules. First extend over $K$, then use that at each $\pi$ the inputs lie in the corresponding localized modules, hence the output does too. The same argument gives stability under $t$. The extended maps remain homogeneous, as follows by clearing denominators on homogeneous inputs. For instance a homogeneous element of $E$ has a nonzero homogeneous multiple in $N$ by taking a nonzero homogeneous part of any clearing denominator.

Here is an elementary freeness argument. If $xv=yw$ with $v,w\in E$, then $v/y=w/x$ lies in every $N_{(\pi)}$ since at least one of $x,y$ is a unit there. Hence $v\in yE$. It follows that $x$ acts injectively on $E/yE$. Choose homogeneous lifts in $E$ of a basis modulo $(x,y)E$. Their reductions modulo $y$ generate freely over $k[x]$. Generation follows by decreasing degree since degrees are bounded below, and independence follows by dividing a relation by its least power of $x$ and reducing modulo $x$. The same argument with $y$ now proves that the lifts form an $S$-basis of $E$. In particular this free basis has size $L$.


## 3. From graded generators to ordinary free states

Let $T$ be multiplication by $t$ in the chosen $S$-basis of $E$, and put
$$
n=\dim_k E/(x,y,t)E=L-\operatorname{rank}_k T(0,0).
$$
Choose homogeneous lifts $e_1,\ldots,e_n$ of a basis of this quotient. They generate $E$ over $A$. In fact modulo $(x,y)$ this follows by nilpotence of $t$, and then graded generation over $S$ follows by decreasing degree, using all $t^j e_i$ for $0\le j<h$.

For every tuple of the selected generators choose coefficients giving the result of its operation in the output generators. Choose each coefficient homogeneous of the required degree, by taking the indicated component of any expression. For a scalar observation take its value on each generator. This yields local arrays over $A$ projecting to the extended operations, hence realizing the substituted behavior. A coefficient with input generator degrees $d_1,\ldots,d_a$ and output generator degree $d$ has degree $\sum_i d_i-d$, with the empty sum for constants and $d=0$ for observations.

Lift each coefficient to its homogeneous representative in $S[t]$ with $t$-degree below $h$. On an observed term the contracted scalar polynomial is homogeneous of degree zero by cancellation of the internal generator degrees. It agrees modulo $t^h$ with the substituted answer. Now set $t=1$ in these **polynomial lifts** and reduce modulo $(x,y)^h$. Indeed every term of $t$-degree at least $h$ in a degree-zero scalar polynomial has coefficient of ordinary degree at least $h$, so disappears. This proves correctness of the resulting free realization over $R$. Evaluation at one is used only on polynomial representatives, since it does not define a map out of $A$.

## 4. The bordered determinant

We bound $n$ at a nonzero sort. Choose $\rho$ actual substituted term rows as columns of a map $F:S^\rho\to E$ whose images form a basis of $M/tM$ over $K$. Choose $\rho$ coordinate functionals taking the coefficient of $t^{h-1}$ at selected contexts as rows of $\Lambda:E\to S^\rho$, so that $\Lambda$ is injective on $\ker(T:M\to M)$. Such choices exist because this kernel has dimension $\rho$ and consists of vectors supported in coefficient degree $h-1$ in the ambient truncated coordinates.

Consider
$$
D(z)=\det\begin{pmatrix}z I_L-T&F\\ \Lambda&0\end{pmatrix}.
$$
The value $D(0)$ is nonzero. In any kernel vector over $K$, reduction of the first equation modulo $tM$ forces the last $\rho$ coordinates to vanish. The first $L$ coordinates are then in $\ker T$ and killed by $\Lambda$, hence zero.

The reduction of this bordered matrix at $z=0$ modulo $(x,y)$ has rank at most $L-n+2\rho$, by adding the rows and columns of the border. Consequently $D(0)$ vanishes to order at least $n-\rho$ at the origin. Indeed constant row operations make at least that many rows vanish modulo $(x,y)$.

On the other hand $D(0)$ is homogeneous of degree $\rho h-L$. To see this use the Schur complement over $K(z)$, with nilpotent $T$, to write
$$
D(z)=(-1)^\rho z^L\det\left(\sum_{j=0}^{h-1} z^{-j-1}\Lambda T^j F\right).
$$
Each entry of $\Lambda T^j F$ is homogeneous of ordinary degree $h-1-j$, being the coefficient of $t^{h-1-j}$ in a substituted answer. To contribute a constant in $z$ the selected indices must satisfy $\sum(j+1)=L$. This gives the claimed degree. Therefore $n-\rho\le\rho h-L$. Together with $n\le L$ this proves (1). Zero sorts have zero states.

Prescribed transition trees are covered by inserting fresh sorts on internal edges and a separate operation label at each vertex, orienting toward the output. Complete observed terms expand and contract uniquely. Applying the argument on that signature gives the simultaneous bond bounds. This proves Theorem 1.

## 5. Better coefficient tests at rank one

Take a rank-one factorization and choose minimum term and context indices $i_0,j_0$. Write $a=r+s<h$. Over $A_K$ the row module identifies with the ideal $t^r A_K$ modulo $t^{h-s} A_K$, by sending row $i$ to the substituted $u_i$ modulo $t^{h-s}$. Indeed multiplication by the list of substituted $v_j$ has kernel exactly $t^{h-s} A_K$, and the term entries generate $t^r A_K$. Thus $L=h-r-s$ and $\rho=1$.

This map also sends $E$ into $S[t]/(t^{h-s})$. It does so on $N$, and the intersection argument in Section 2 gives the assertion on $E$. Choose $F$ to be row $i_0$ and $\Lambda$ to extract the coefficient at $t^{h-s-1}$ in this new coordinate. It detects $\ker T$ as before, and $\Lambda T^{L-1}F$ is the leading form of $u_{i_0}$ of degree $r$. This is $D(0)$ up to sign. The same determinant argument now gives $n\le r+1$.

Suppose there is one sort and one constant. The constant can be taken as $i_0$, since in a minimum-order observed term of order $a$ one can leave a hole at any leaf and see that the constant itself has factor order $r$. For each term $i$, insert it into $j_0$ and open one of its constant leaves to get a context $c_i$. Then
$$
u_i v_{j_0}=u_{i_0}v_{c_i}.
$$
Over $A_K$ the row module consequently has a second coordinate model sending row $i$ to the substituted $v_{c_i}$ modulo $t^{h-r}$. To see well-definedness, first project to column $j_0$, which detects the row module since its context factor has minimum order. Then divide its value by the substituted $u_{i_0}$ in the sense of the inverse of multiplication from $t^s A_K/t^{h-r} A_K$ onto $t^a A_K$. The displayed identity shows that the images on actual rows belong to $S[t]/(t^{h-r})$. Hence the map is again integral on $E$. Taking the highest coefficient in this model bounds $n$ by $s+1$. The construction of the realizing arrays did not change between the two estimates.

Adding $n\le L$, $n\le r+1$ and $n\le s+1$ gives $3n\le h+2$. Sharpness follows already for a unary letter. Put $m=\lfloor(h+2)/3\rfloor$, $r=m-1$, $s=h-m-r\ge m-1$. Use the sequence
$$
a_j=x^{r+s-j}y^{2j}\quad(0\le j<m),\qquad a_j=0\quad(j\ge m).
$$
Its Hankel matrix factors by the two lists $x^{r-i}y^{2i}$ and $x^{s-j}y^{2j}$ at indices below $m$, extended by zero. Larger index sums vanish by total degree. A realization of rank $b<m$ would by Cayley–Hamilton give $a_b$ in the ideal of the preceding terms, impossible by the strictly smaller $x$ exponent and degree below $h$. This proves Theorem 2. $\square$

For comparison the [denominator chain construction](../HomogeneousTreeHankelRanks/README.md) works in more variables for individually homogeneous answers. The freeness argument here uses two variables and removes that restriction on answers.
