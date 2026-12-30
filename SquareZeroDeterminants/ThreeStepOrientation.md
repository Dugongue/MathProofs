# Reading the last determinant through a nilpotent matrix of index three

**Research note.** The results below give an exact reformulation, a bound on fixed lists of candidate matrices, and a sufficient condition for a recursive reduction. Finding suitable matrices from the input remains open. The note makes no priority claim.

## 1. The problem and its three possible phases

Let $K=\mathbf F_4$, $\bar x=x^2$, $X^*=\bar X^{\mathsf T}$, and let $\kappa$ denote coordinatewise conjugation. Work in standard bases with independent unitary actions on three tensor factors. Write $n=3m$. The single-cube promise in *One determinant on a balanced cube with a binary presentation* has odd $n$, all flattening Gram matrices equal to the identity, and an ordinary unitary change of bases $U$ taking $B$ to a binary tensor. No $U$ is supplied. Every unitary comparison to $\bar B$ has second and third determinants one. Special comparison implies special binary presentation on this promise.

Write
$$
 D(B)=\{\det g_1:gB=\bar B,\ g_i\text{ unitary}\}.
$$
The question is whether $1\in D(B)$. The first theorem uses only divisibility by three and the existence of a unitary binary presentation. It does not need the Gram equations. The general reduction question is [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

Let $J$ be a direct sum of $m$ nilpotent Jordan blocks of size three. For $N=PJP^{-1}$ set $\theta(N)=\det P$. We will show this is well defined. An eligible matrix is Hermitian, has $N^3=0$ and has $\operatorname{rank}N^2=m$. The two latter conditions force exactly the indicated Jordan type.

Call $N$ compatible with $B$ if one ordinary unitary comparison to $\bar B$ also satisfies
$$
                    g_1N=\bar N g_1 .
 \tag{1}
$$
For Hermitian $N$ the target is just $N^{\mathsf T}$. Marking an endomorphism means including its matrix as an arrow on the named space. The same comparison must transport both that arrow and the cube.

**Theorem 1.** For every such $B$,
$$
 D(B)=\{\theta(N): N\text{ eligible and compatible with }B\}.
$$
In particular an eligible matrix of phase one turns its branch into an ordinary comparison with no determinant condition. A negative answer on one branch alone says nothing about other branches.

**Proof.** In chain coordinates, $J$ acts as multiplication by $t$ on $(K[t]/(t^3))^m$. An invertible commuting map has the same matrix $L$ on each of the three successive layers of the $t$-adic filtration. Its determinant over $K$ is $(\det L)^3=1$. This proves that $\theta$ is well defined. A chain basis, and hence its determinant, can be obtained by choosing vectors whose images under $N^2$ form a basis of its image, and taking each vector with its two iterates in the order for $J$.

Equation (1) implies that $\bar P^{-1}g_1P$ commutes with $J$. Therefore
$$
                \det g_1=\overline{\det P}/\det P=\det P.
 \tag{2}
$$
This part does not require $N$ Hermitian.

For the reverse inclusion take the binary symmetric matrix
$$
 N_0=\bigoplus_{i=1}^m (vw^{\mathsf T}+wv^{\mathsf T}),
 \qquad v=(1,1,0)^{\mathsf T},\quad w=(0,0,1)^{\mathsf T}.
$$
Each block squares to $vv^{\mathsf T}$ and cubes to zero. A binary Jordan basis shows $\theta(N_0)=1$. Given any unitary binary presentation $UB$, take
$$
                  N=U_1^{-1}N_0U_1,\qquad g=\bar U^{-1}U .
$$
Then $N$ is Hermitian, $gB=\bar B$, and (1) holds. The resulting phase is $(\det U_1)^{-1}$. If $H$ is the unitary stabilizer of $B$, replace $U$ by $Uh$ for every $h\in H$. The phases then run through $(\det U_1)^{-1}\det H_1$, where $\det H_1$ denotes the image on the first determinant. This is exactly $D(B)$ since all comparisons are a right coset of $H$. In particular one need not assume that every original comparison is a descent involution. $\square$

The proof does not extract $U$ or $N$ from the cube. For any supplied polynomial list of matrices one can filter by type and phase, add (1), and disjoin the resulting ordinary tests. The packing of bounded-order named systems uses *One three-tensor carrying three arbitrary determinant characters* with zero characters. The disjunction uses the guarded translations of *Reading one moving projective frame for all three tensor determinants*. Unitary conditions are represented by the Frobenius-square subspaces of symmetric squares and their pairings.

## 2. What a partial marking actually removes

Take an arbitrary $N^3=0$ on a measured space of dimension $s$, with $a,b,c$ Jordan blocks of lengths one, two and three respectively. Use a Jordan basis $P$ at the source and its conjugate at the target. These choices matter in this section. Put $K_i=\ker N^i$ with $K_0=0$ and $K_4=K_3$. Define
$$
 Q_i=K_i/(K_{i-1}+N K_{i+1}),\qquad 1\le i\le3 .
$$
Give these spaces the bases from the top vectors of the chains of the indicated lengths. Their dimensions are $a,b,c$. Let a comparison $g$ on the measured space satisfy $gN=\bar N g$, and denote its induced quotient matrices by $L_i$. Then
$$
 \det g=(\det P)(\det L_1)(\det L_2)^2(\det L_3)^3
       =(\det P)\det(L_1\oplus L_2^{-\mathsf T}).
 \tag{3}
$$

Indeed on $K_i/K_{i-1}$ the successive subspaces from the images of $N^j K_{i+j}$ modulo $K_{i-1}$ pick out chains of length at least $i+j$, for $0\le j\le 3-i$. Successive factors, ending with zero, are identified via $N^j$ with $Q_{i+j}$. Thus $L_\ell$ contributes once for each $1\le i\le\ell$. Returning to ambient coordinates gives the factor $\overline{\det P}/\det P=\det P$. Finally every nonzero scalar of $K$ has cube one.

All these subquotients can be attached by inclusions, projections and dual pairings. No choice of lifts of a comparison is imposed by those attachments. The new measured space and its dimension are
$$
          Q_1\oplus Q_2^*,\qquad
          a+b=s-\operatorname{rank} N-\operatorname{rank}N^2.
$$
The equality follows from $\operatorname{rank}N=b+2c$ and $\operatorname{rank}N^2=c$. The measured dimension is independent of the other spaces still present in the instance. For desired value $\delta$ replace the remaining prescription by $\delta/\det P$. At dimension zero check this scalar against one. At dimension $O(\log L)$ for original input length $L$, attach the graded exterior algebra and prescribe the action on its top line. Its dimension is polynomial in $L$.

**A sufficient recursive target.** Fix constants $0<\eta<1$ and $C$. Suppose that on the initial system and every marked descendant a deterministic polynomial-time rule supplies at most $C$ matrices $N^3=0$ on the current measured space, each leaving at most $(1-\eta)s$ measured dimensions. It suffices to have the following coverage guarantee.

Whenever the current prescription is realized by a comparison for which composing with conjugation gives an involution on the named spaces, some candidate is compatible with **one such comparison**. There is no requirement to cover the others.

On the original promise a positive answer supplies such a comparison from a special binary presentation. The square-one condition passes to the indicated quotients, direct sums and duals, since composing with conjugation preserves $N$. Use conjugate bases for all new target data. The covered comparison therefore propagates along at least one path on every positive input. Conversely every completed path supplies a genuine comparison with the original prescribed determinant by (3), whether involutive or not. This proves correctness.

The depth is $O(\log L)$ and the number of leaves polynomial. Retain the original system and append only the elementary subquotient data at each step. Pack at the end, disjoining over complete paths once. In particular the size does not incur a fresh packing overhead at every level. An alternative sufficient target is one polynomial list leaving logarithmic measured dimension immediately.

This criterion concerns the existence of a uniform rule. Even a perfectly balanced rank decrease for a matrix chosen using an unknown descent would not supply such a rule. The descendant carries all earlier constraints and need no longer be an unmarked cube.

**The smallest useful version.** The recursive rule may use only square-zero matrices. A square-zero map of rank $b$ leaves $s-b$ measured dimensions. Taking $b=\lfloor s/2\rfloor$ leaves $\lceil s/2\rceil$. Such a map specifies a subspace $I\subseteq W$ inside the measured space $V$, with $I=\operatorname{im}N$, $W=\ker N$, and an isomorphism $V/W\to I$. For even $s$ at maximum rank, $I=W$. Merely finding a half-dimensional subspace is insufficient. The extra isomorphism is what makes the two determinant contributions equal. A pair of equal contributions becomes one inverse contribution over $K$.

## 3. An extremal property of the length-three choice

Among all individual matrices $A$ of size $n$ whose entire general linear centralizer has determinant one, the largest dimension of the commuting matrix algebra is $n^2/3$. Equality holds exactly for scalar translates of $J$ up to similarity.

To prove this, use the primary decomposition for the action of $K[t]$ by $t=A$. Every elementary divisor $p^j$ must have $3\mid j$. Indeed on that one cyclic summand we may multiply by a unit whose image in $E=K[t]/p$ is any $z\ne0$, and act identically elsewhere. The successive $p$-layers give determinant $\operatorname{Norm}_{E/K}(z)^j$. Norm is onto by cyclicity of finite-field multiplicative groups. Conversely when all lengths are multiples of three, the same layer filtration as in (3), using $p(A)$ on each primary summand, gives determinant one for every commuting invertible map.

Let $b_{p,i}$ count the summands for $p$ of length at least $i$, with $d_p=\deg p$. The space of module maps between summands for the same $p$ has dimension $d_p$ times the shorter length, since the image of the cyclic generator must be killed by its annihilator. Between different primary factors it is zero. Summing gives
$$
 \dim_K C_{\operatorname{End}}(A)
 =\sum_{p,i}d_p b_{p,i}^2
 \le (n/3)\sum_{p,i}d_p b_{p,i}=n^2/3 .
$$
Here every summand has dimension at least three, so $b_{p,i}\le n/3$. Equality forces each nonzero count to equal $n/3$, exhausting the dimension with a single linear $p$ and blocks of length three. This is an extremal statement for a specified kind of mark. It is not a lower bound on general reductions.

## 4. A fixed list of full Hermitian markings cannot suffice

**Theorem 2.** For $n=9r$ with $r$ odd, any list of eligible matrices depending only on $n$ that has a compatible entry for **every positive promised cube** has size at least
$$
                  2^{n^2/6-O(n\log n)} .
$$
The statement even allows all phases on the list. It concerns literal lists tested by (1). It does not address lists built from the input, implicit descriptions, or partial markings.

**A family with few automorphisms.** Take $B_0$ to be the direct sum of $r$ copies of
$$
                C_3=\sum_{a,b,c=1}^3 e_{ab}\otimes e_{bc}\otimes e_{ca}.
$$
This is binary and balanced since each flattening has disjoint row supports of size three. Its first-mode algebra of operators movable to the second mode is
$$
 A_{12}=\{X:(X\otimes 1\otimes 1)B_0=(1\otimes Y\otimes 1)B_0
                         \text{ for some }Y\}.
$$
It is a product of $r$ copies of $M_3(K)$, each acting on its nine-dimensional block with multiplicity three. Indeed contraction on the third mode at one fixed block and pair $c,a$ yields $\sum_b e_{ab}\otimes e_{bc}$. The equation forces the two operators to preserve the respective three-dimensional spans for each such pair, and their restricted matrices are transposes. Varying $a,c$ forces one common matrix on $b$ for that block, and all such matrices work.

Every first component of an automorphism normalizes this algebra. It permutes the central blocks and acts within each, after the permutation, by a tensor product of two invertible three-dimensional maps. To see the latter, an automorphism of the full matrix factor is inner by choosing a basis from the images of matrix units. Removing this inner action leaves the commutant on the multiplicity space. Both determinant contributions are cubes, and permutations have sign one in characteristic two. Thus all first determinants are one, and cyclic symmetry gives the same on the other modes. The number of possible first components $H_1$ is at most $4^{81r}r!$ even allowing arbitrary invertible block maps.

For $U\in\mathrm{SU}_n(2)$ acting on the first mode, put $B_U=(U,1,1)B_0$. Every $B_U$ is a positive promised cube. Special descent is explicit, and all comparison determinants are one by the preceding paragraph. We count $U$ directly, allowing repetitions of the cube.

**Counting semilinear maps.** For a comparison on $B_U$ to its conjugate, the semilinear map $s=\kappa g_1$ is of the form
$$
                       s=U(\kappa h)U^{-1},\qquad h\in H_1 .
$$
Condition (1) requires $sN=Ns$. For a given eligible $N$, the possible antiunitary maps commuting with it form at most one coset of its unitary centralizer.

That centralizer has size at most $2^{3m^2+O(m)}$ for $m=n/3$. Its commuting algebra is $M_m(K[t]/(t^3))$, with $t=N$ fixed by the adjoint. On $V/\ker N^2$ the Hermitian form obtained by pairing $N^2x$ with $y$ is well defined and nondegenerate. Thus reduction modulo $t$ lies in a unitary group of dimension $m$. This has order $2^{m^2+O(m)}$. Indeed every nondegenerate Hermitian space over $K$ has an orthonormal basis by splitting off unit vectors. If all self-pairings vanish, polarization with both $1$ and a nonbinary scalar forces the form to vanish. In dimension $j$ the number of unit vectors in standard coordinates is the count of odd support sizes, $(4^j-(-2)^j)/2$. Multiply over successive orthogonal complements.

For $i=1,2$, in the kernel congruent to one modulo $t^i$, the image of $1+X$ modulo $t^{i+1}$ is determined by the class of $X$. Unitarity forces this class to be fixed by the adjoint since the quadratic term vanishes there. This is a conjugate-linear involution on a $K$-space of dimension $m^2$, so there are at most $2^{m^2}$ choices at each step. In general binary-independent fixed vectors of a conjugate-linear map are $K$-independent, by writing the coefficients in a binary basis $1,\omega$ and applying conjugation to a putative relation. Multiplication of the three bounds proves the centralizer estimate.

**Counting basis changes.** For fixed $s,h$, all $U$ solving the displayed equation form at most a coset of the unitary centralizer of $d=\kappa h$. Its size is at most
$$
                 2^{n(n+1)/2+\lfloor n/2\rfloor}.
$$
Here $d$ need not square to one. To count unitary maps $T$ commuting with $d$, suppose the values of $T$ are known on a subspace $W$ of dimension $k$. Choose a vector $x$ outside it. The possible values $y=Tx$ lie in an affine translate of $(TW)^\perp$ by preservation of pairings, a space of dimension $n-k$ even when $W$ is degenerate.

If $dx$ is independent modulo $W+Kx$, choosing $y$ determines $T$ on two more dimensions since $Tdx=dy$. This costs at most $2(n-k)$ binary digits. Otherwise $dx=ax+w$, $w\in W$, and $dy=ay+Tw$. Differences $z$ of solutions lie in $(TW)^\perp$ and satisfy $dz=az$. If $a=0$ only zero is possible. Otherwise the binary independence observation applied to $a^{-1}d$ bounds the number of solutions by $2^{n-k}$. Thus each single step costs at most $n-k$ digits and each double step costs at most one more digit than two successive single steps. Summing proves the bound.

Finally $|\mathrm{SU}_n(2)|=2^{n^2+O(n)}$ by the unit vector count and the index three determinant kernel. Each eligible matrix can cover at most
$$
       2^{n^2/3+O(n)}\cdot 4^{81r}r!\cdot 2^{n^2/2+O(n)}
       =2^{5n^2/6+O(n\log n)}
$$
choices of $U$. Division proves Theorem 2. $\square$

## 5. The next question

Can a bounded list of **input-dependent square-zero maps of rank at least a fixed positive fraction of the measured dimension** always retain one compatible descent on positive inputs, with the same guarantee on the marked descendants? Equivalently for a square-zero map, the data to recover are the image inside the kernel and the identification of the quotient by the kernel with that image. A solution would give the recursion in Section 2. Theorem 2 gives a reason to work on this selection problem before looking for a universal list of full markings. No construction of that selection rule is established here.
