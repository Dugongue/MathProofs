# The first symmetry stratum among concise tensors

Fix $d=3,n\ge5$, or $d=4,n\ge4$, or $d\ge5,n\ge3$. Put $L=n^{d-2}$ and $k=2(n-1)(L-2)$. A tensor of side $n$ is concise if every one-mode flattening has rank $n$.

**Theorem.** Among uniform concise tensors over $\mathbf F_q$, the probability of a nontrivial geometric stabilizer scheme of the line in $\mathrm{PGL}_n^d$ is
$$
\binom d2 q^{-k}+O_{n,d}(q^{-k-1}).
$$
Over every algebraically closed field the closure of this exceptional locus has exactly $\binom d2$ components of largest dimension, each of codimension $k$. They are indexed by unordered pairs of modes. Generically the symmetry is a single torus, and a rational ordinary orbit in the generic stratum splits into exactly $(q-1)\gcd(n,q-1)^{d-2}$ special-linear orbits.

This refines *The leading cause of failure of tensor rigidity*, where a rank drop in one mode gives the leading term without conditioning.

## Incidence with no eigenvalue cost

A nontrivial stabilizer has either a nonidentity geometric point or a nonzero tangent vector. Lift the first to a tensor product of matrices and the second to a sum of single-mode operators. In each case take Jordan parts in the individual modes. The product of commuting unipotents is unipotent and the sum of commuting nilpotents is nilpotent. Thus an eigenline is an eigenline for both resulting parts. It suffices to consider semisimple tuples, unipotent tuples, or additive nilpotent tuples, each nontrivial modulo scalars.

For a matrix let $c$ list the column lengths of all Jordan partitions in decreasing order. Write $x=n-\max c$. For semisimple tuples the eigenspace of the combined operator is a sum of joint blocks. There are only finitely many subsets of blocks. Consequently varying the eigenvalues costs no parameters in bounding the union of eigenspaces. Only the decompositions matter. For unipotent or nilpotent tuples the eigenvalues are fixed. In either case a valid parameter cost per mode is
$$
n^2-\sum_i c_i^2\ \le\ f_x=x(2n-x-1).
$$
For semisimple elements this counts the choices of subspaces. For the other cases it is the conjugacy orbit dimension, since the commuting algebra has dimension the sum of the minima of ordered block-size pairs, equal to the sum of column squares.

The maximum eigenspace dimension for two factors is at most the dot product of their profiles in decreasing order, padded with zeros. Indeed the eigenspace equation is an intertwiner equation, pairing eigenvalues by $\lambda\mapsto\rho/\lambda$ for products or $\lambda\mapsto\rho-\lambda$ for sums. Transpose and inversion of invertible blocks preserve sizes. The dimensions are sums of block-size minima for the matched partitions, bounded by sorted pairing. This also applies to a previously combined factor. Given only the total and a cap on its largest column, filling successive columns to the cap and then taking the remainder maximizes the dot product by partial sums.

Sort defects as $x\ge y\ge z\ge\cdots$. A single active mode contradicts conciseness. Let $C$ denote a lower bound for the eigenspace codimension. Subtracting the parameter costs from $C$ bounds the incidence image codimension below. Always $C\ge xn^{d-1}$, and for $x,y\le n/2$ the pair bound gives $C\ge [n(x+y)-2xy]L$.

## Excluding higher defects

We give the inequalities in detail because the smallest formats determine the range.

* For $d\ge4$ and $x\ge2$, $xn^{d-1}-df_x$ increases with $x$. At two its excess over $k$ is $2n^{d-2}-d(4n-6)+4n-4>0$ throughout the range. This follows at the smallest allowed order for each $n$ and the increments are positive.
* For $s\ge3$ active modes all of defect one, the first pair has cap $(n-1)^2+1$ and the triple cap is $(n-2)((n-1)^2+1)+n^2$. The excess is at least $(n-2)^2n^{d-3}-(s-2)(2n-2)$. This is positive except possibly $n=3,d=s=5$. There the successive caps are $2,5,14,41,122$, giving $243-122-20=101>100=k$.
* For cubes and $x\ge4$ use $xn^2-3f_x$, increasing from an excess of $2n^2-18n+56$ at four. For $x=3,n\ge6$ subtract $f_3+2f_y$ from the pair bound. The excess is at least $n^2+8+y(n^2-10n+2)+2y^2$. For $1\le y\le3$ this is positive except at $n=6,y=3$. There a profile $(3,3)$ saves six in parameter cost, and if neither leading profile is $(3,3)$ the pair dot product is at most 14 instead of 18.
* For cubes of side five with $x=3$ the target is 24. If $y\le2$ use $75-18-28=29$. If $y=3,z\le2$ the pair cap is nine, giving $80-36-14=30$. If all three defects equal three, a profile $(2,1,1,1)$ gives a pair cap of seven, hence $90-54$. Otherwise the three profiles are $(2,2,1)$ and give $80-48$.
* For cubes with $x=2,y=1$ use $n(3n-4)-f_2-2f_1>k$. For $x=y=2,n\ge6$ use $4n(n-2)-3f_2>k$. For $n=5,x=y=2$ any defect-two profile $(3,1,1)$ can be paired with another defect-two profile for $70-42$. If the leading two are $(3,2)$ and $z\le1$, use $60-24-8$. For three profiles $(3,2)$ the pair cap 13 gives triple cap $3\cdot13+2\cdot12=63$, hence $62-36=26$.

Only two active defects one remain. For unipotent factors write $I+X,I+Y$ with square-zero rank-one $X,Y$. Moving the second factor to the opposite side by inversion gives the same equation as for nilpotents,
$$
(X\otimes I+I\otimes Y)T=0
$$
with identities on the remaining factors understood. Simultaneously scaling $X,Y$ by a nonzero constant preserves this equation, so the incidence fibers have dimension at least one. This improves the codimension bound $k$ to $k+1$.

In the semisimple case the eigenvalue matches give a partial matching between the two pairs of eigenspaces. Conciseness forces a perfect matching. Crossing the dimensions gives only $2(n-1)L$ dimensions in the eigenspace, strictly less than $((n-1)^2+1)L$. The remaining possibility is
$$
T\in(U\otimes B\oplus l\otimes m)\otimes R,
\qquad V_1=U\oplus l,\quad V_2=B\oplus m ,
$$
where $l,m$ are lines and $R$ is the tensor product of the other modes. This family always has the reciprocal scaling torus on $l,m$.

## Uniqueness and counting

For the chosen pair the displayed family is the image of an irreducible vector bundle of base dimension $4(n-1)$ and fiber dimension $((n-1)^2+1)L$. Generic conciseness follows from an invertible slice and generic full rank in the other flattenings of the large block. For the latter, the opposite dimension $(n-1)^2 n^{d-3}$ is at least $n$, so full rank is a nonempty open condition for each such mode.

Writing the slices as matrices $M_i$, the space of pairs $XM_i=M_iY$ generically has dimension two. It contains the block projections, with the second acting on the dual space. Equality is witnessed by the identity, a diagonal with distinct entries, and $\operatorname{diag}({\bf1}{\bf1}^{\mathsf T},1)$. The first identifies $X,Y$, the second forces diagonality and the third makes the large block scalar. The unique rank-one idempotent of this algebra recovers the splitting, with dualization in the second mode. Thus the image has codimension exactly $k$.

Another pair would involve some mode $j$ outside the chosen pair. Some nonzero covector there would give a contraction of rank at most one in the other member of that new pair. Project onto the original large block. For a fixed covector its contraction is arbitrary in the remaining large-block tensor space. The matrix in question has sides $u,v$ with $uv=(n-1)^2 n^{d-3}$ and $u=n-1$ or $n$. In all permitted cases $(u-1)(v-1)>n-1$ (the option $u=n$ needs $d\ge4$). Hence even after varying the covector this cannot hold generically. This closed incidence condition separates the components.

Away from the lower dimensional loci, every geometric point and every tangent witness must therefore come from this same splitting. The matched eigenvalues force reciprocal ratios, or opposite differences in the Lie case. The stabilizer contains the torus and has tangent dimension one, so is smooth and equals it.

The universal incidences just used have bounded complexity for fixed $n,d$, uniformly in the characteristic. For example Jordan witnesses can be written with change-of-basis matrices and their inverses, and nonvanishing by adjoining inverse variables. All open exceptions in the bundle argument use minors or projective covector incidences. The affine Bézout bound and degree under projection bound the degrees of their image closures in terms of $n,d$. A locus of dimension $h$ and bounded degree contributes $O_{n,d}(q^h)$ points by successive coordinate slices. In particular the exceptions in the bundle as well as the lower-dimensional images cost one power of $q$.

The unique geometric splitting of a rational generic point is fixed by Frobenius. Each complementary hyperplane and line has $q^{n-1}(q^n-1)/(q-1)$ choices. The two independent choices and the bundle fiber give the leading coefficient one per pair. Conditioning on conciseness changes no leading coefficient by the elementary flattening rank estimate. Finally the ordinary stabilizer on the generic rational stratum consists of scalar tuples of product one and the split reciprocal torus. Its determinant image has size $(q-1)((q-1)/\gcd(n,q-1))^{d-2}$. Taking the index proves the assertion.

For background on degree bounds see J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*. All asymptotics here hold at fixed format.
