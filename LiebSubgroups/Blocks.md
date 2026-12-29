# Passing Lieb's subgroup comparison through a system of blocks

Let $H$ be a permutation group preserving a partition into $m$ blocks of size $d\ge2$, with action $Q\le S_m$ on the blocks and kernel $N$. Neither transitivity nor a splitting of the group extension is assumed. For a character $\chi$ of positive degree put
$$
 D_{H,\chi}(A)=\frac1{\chi(1)}\sum_{g\in H}\chi(g)
                 \prod_x a_{x,g(x)} .
$$
We consider complex Hermitian positive semidefinite matrices throughout. Write $P$ for the permanent.

**Block transfer theorem.** Assume the following comparison on the kernel, tested only on block diagonal inputs
$$
   D_{N,\chi|_N}(\operatorname{diag}(B_1,\ldots,B_m))
                     \le\prod_i P(B_i).                       \tag{1}
$$
Then $D_{H,\chi}(A)\le P(A)$ for all inputs if any of the following conditions holds.

* Every orbit action of $Q$, after taking its faithful image, is regular. In particular any abelian block action works.
* The cycle criterion (8) below holds, including on the separate orbit actions. In particular $Q$ may be any subgroup of a transitive group with a base of size $b>0$ satisfying
$$
          2\big[(1+(m-1)(d+1)^{-m/(3b)})^b-1\big]\le1 .
$$
* The block size is at least $\alpha_m(2m-1)/3$, with $\alpha_m=m-1$ for even $m$ and $m$ otherwise. There is no condition on the action on blocks. Section 7 also proves an entrywise absolute version of the Marcus comparison at the logarithmic cutoff.

Section 5 includes all primitive block actions of degree $m\ge29$ outside the alternating and symmetric cases whenever $d\ge29$.

The conclusion holds even with **absolute values on the individual block coset sums**. Condition (1) is necessary for the unstrengthened conclusion by taking $A$ block diagonal. Thus these criteria reduce the comparison to an equivalent one on the kernel. The reduction is useful even when the kernel is not a direct product. For a direct product of groups on the blocks, (1) follows from the local character comparisons by decomposing the restricted representation into irreducible tensor products and taking the degree-weighted average.

The trivial character of $S_d\wr S_m$ gives Marcus's conjecture on the permanent of a matrix of block permanents. For that special case [Tubbenhauer](https://arxiv.org/pdf/2611.22058#page=22) obtains a much smaller sufficient block size, logarithmic in $m$. The aim here is to cover arbitrary characters and extensions by controlling the cross terms using only (1). For the distinction from ordinary immanants see [Sra's preprint](https://arxiv.org/abs/2612.21528). No ordinary-immanant theorem is needed for the reduction.

## 1. Packet notation and contractions

Realize $A$ as the Gram matrix of vectors $v_{ia}$, $1\le i\le m$, $1\le a\le d$, with inner products conjugate linear in the first argument. Let $P_i=P(A_{ii})$ for its principal blocks. A zero vector makes both sides zero, so suppose all vectors are nonzero. Write $f_i$ for the symmetrization of $\bigotimes_a v_{ia}$ divided by its Hilbert norm. The squared norm before division is $P_i/d!$, positive because the associated polynomial is a product of nonzero linear forms.

For a symmetric unit tensor $f$ of degree $p$, let $\rho_{f,r}$ be the partial trace of $ff^*$ on $r$ tensor slots, and write $\rho_f=\rho_{f,1}$. These are positive semidefinite, of trace one. For $f_i$ the one-slot state $\rho_i$ has rank at most $d$ since its range lies in the span of the $d$ vectors. For a set of indices $I$, let $A_I$ be the principal submatrix on all their blocks and define
$$
      F(I)=P(A_I)/\prod_{i\in I}P_i,\qquad F(\varnothing)=1 .
$$

For symmetric unit tensors $f,g$ of respective degrees $p,q$, with $\odot$ the orthogonal symmetrized product,
$$
  \binom{p+q}{p}\|f\odot g\|^2
    =1+\sum_{r=1}^{\min(p,q)}\binom pr\binom qr
                     \operatorname{Tr}(\rho_{f,r}\rho_{g,r}).   \tag{2}
$$
Indeed expand the symmetrizing projector between $f\otimes g$ and itself. Permutations exchanging $r$ slots between the groups have fraction $\binom pr\binom qr/\binom{p+q}p$, and by symmetry their common matrix element equals that of swapping the first $r$ slots. In an orthonormal basis this is precisely the indicated partial-trace product. All summands are nonnegative. See also [Tubbenhauer, Sections 2 and 7](https://arxiv.org/pdf/2611.22058#page=20) for the symmetric-product approach.

Applying (2) to the normalized products on disjoint index sets gives $F(I\cup J)\ge F(I)F(J)$, since all factorials cancel. In particular
$$
          F(\{i,j\})\ge1+d^2\operatorname{Tr}(\rho_i\rho_j).
                                                              \tag{3}
$$

## 2. Cross-block metric bound

For a positive definite operator $X$ on the Gram space let $P_i(X)$ be the permanent of $(\langle v_{ia},Xv_{ib}\rangle)_{ab}$. Define
$$
  u_{ij}=\inf_{X>0}\left(\frac{P_i(X)P_j(X^{-1})}{P_iP_j}\right)^{1/2}.
$$
Then $0\le u_{ij}=u_{ji}\le1$ and $u_{ii}=1$ by Cauchy–Schwarz on the symmetrized tensor. We have
$$
 u_{ij}\le\|\rho_i^{1/2}\rho_j^{1/2}\|_1,\qquad
 u_{ij}^2\le d\,\operatorname{Tr}(\rho_i\rho_j),\qquad
 F(\{i,j\})\ge1+d u_{ij}^2\quad(i\ne j).                      \tag{4}
$$
Here $\|\cdot\|_1$ is the trace norm. To prove this, diagonalize a positive definite $Y$. On the ordered tensor basis the arithmetic-geometric mean bound gives
$$
  P_i(Y^{1/d})/P_i
    =\langle f_i,(Y^{1/d})^{\otimes d}f_i\rangle
    \le\operatorname{Tr}(\rho_iY).
$$
Use the same bound with $Y^{-1}$ in block $j$. For positive definite $R,S$, set
$$
 Y=R^{-1/2}(R^{1/2}S R^{1/2})^{1/2}R^{-1/2}.
$$
Since $YRY=S$, both $\operatorname{Tr}(RY)$ and $\operatorname{Tr}(SY^{-1})$ equal $\|R^{1/2}S^{1/2}\|_1$. Apply this with $R=\rho_i+\epsilon I$ and $S=\rho_j+\epsilon I$ and let $\epsilon\downarrow0$, using monotonicity of each trace for fixed $Y$. This proves the first bound. The rank bound and Cauchy–Schwarz on singular values give the second, and (3) gives the third.

## 3. A whole coset at a time

Write $D_\pi$ for the contribution to $D_{H,\chi}$ from elements inducing $\pi\in Q$. We claim
$$
        |D_\pi|\le\left(\prod_i P_i\right)\prod_i u_{i,\pi(i)} .
                                                              \tag{5}
$$
For each $i$ choose $X_i>0$. Form a list $L$ by transforming block $i$ by $X_i^{1/2}$, and a list $R$ by transforming block $\pi(i)$ by $X_i^{-1/2}$. These choices are independent across blocks. Every cross inner product from a source slot of $L$ to its assigned destination in $R$ is unchanged for every lift of $\pi$.

For details on the character factor, set $r=\chi(1)$, choose a unitary representation $U$ with character $\chi$ and let $V(g)$ permute tensor slots by $(V(g)t)_x=t_{g^{-1}(x)}$ on pure tensors. Use the unitary representation $W=V\otimes\overline U$. Let $E=|N|^{-1}\sum_{n\in N}W(n)$, an orthogonal projection commuting with $W(H)$ by normality. Choose a lift $g$ of $\pi$ and denote the ordered tensor products of $L,R$ by $\ell,h$. For an orthonormal basis $(e_a)$ of the representation space,
$$
  D_\pi=\frac{|N|}{r}\sum_{a=1}^r
        \langle E(\ell\otimes e_a), W(g^{-1})E(h\otimes e_a)\rangle .
$$
Indeed the inverses of the lifts of $\pi$ form $g^{-1}N$, and $\overline{\chi(k^{-1})}=\chi(k)$ for unitary characters. Cauchy–Schwarz bounds the modulus by the geometric mean of the kernel comparisons on the Gram matrices of $L$ and $R$. Only the principal blocks matter for the kernel, so (1) bounds this by
$$
         \prod_i\sqrt{P_i(X_i)P_{\pi(i)}(X_i^{-1})}.
$$
Taking independent infima gives (5). This step retains all phase cancellation inside a kernel coset.

## 4. The action on blocks

By (5) it suffices to prove
$$
          Z_Q=\sum_{\pi\in Q}\prod_i u_{i,\pi(i)}
                              \le F(\{1,\ldots,m\}).          \tag{6}
$$
For any matching $M$ of the block indices, disjoint supermultiplicativity and (4) give
$$
                  F\ge\prod_{ij\in M}(1+d u_{ij}^2).          \tag{7}
$$
On a cycle of length $l\ge2$ with product of edge weights $t$, rotate a matching of $\lfloor l/2\rfloor$ consecutive alternating pairs. Taking the geometric mean of (7) over these rotations and using convexity of $\log(1+d e^x)$ gives a lower bound $(1+d t^{2/l})^{\lfloor l/2\rfloor}$ on the restricted $F$. The case $t=0$ is immediate. Each nonconstant term of the expansion has exponent at most one in $t$. Thus the bound is at least $1+((1+d)^{\lfloor l/2\rfloor}-1)t$.

Let $C(\pi)=\prod_{l}(1+d)^{\lfloor l/2\rfloor}$ with one factor per cycle. Multiply the cycle estimates, using that dropping edge factors only increases a product. This gives
$$
      F-1\ge(C(\pi)-1)\prod_i u_{i,\pi(i)}\quad(\pi\ne1).
$$
Consequently the cycle criterion is
$$
                     \sum_{\pi\in Q\setminus\{1\}}
                            \frac1{C(\pi)-1}\le1.            \tag{8}
$$
For an action regular on $m$ points, $C(\pi)\ge m$ for all nonidentity permutations, since $3^{\lfloor l/2\rfloor}\ge l$ and a product of integers at least two is at least their sum for two or more factors. For several orbits, restriction to the product of the orbit actions is injective, so the nonnegative sum in (6) is at most the product of the orbit sums. This proves the first assertion.

For the base criterion, $C(\pi)\ge(1+d)^{s(\pi)/3}$ with $s$ the number of moved points. Write $z=(1+d)^{-1/3}$. A uniform translate of the base in the ambient transitive group contains each point with probability $b/m$. Hence $z^{s(\pi)}$ is the geometric mean over these translates $B$ of $z^{(m/b)|\{i\in B\mid \pi(i)\ne i\}|}$. Use the arithmetic mean and sum over $\pi$. On any one translate the restrictions are distinct, and summing instead over all functions into the $m$ labels costs $(1+(m-1)z^{m/b})^b$. Subtract the identity and use $1/(C-1)\le2/C$ to get the stated bound.

Finally for unrestricted $Q$ count permutations by $s\ge2$ moved points. There are at most $m^s$ of them and the sum of the floors of the half cycle lengths is at least $\lceil s/3\rceil$. Put $x=(d+1)^{-1}$, $y=m^3x<1/4$ when $d\ge4m^3$. For $m\ge2$ this yields
$$
 \sum_{\pi\ne1}\frac1{C(\pi)-1}
 \le\frac1{1-x}\sum_{s\ge2}m^s x^{\lceil s/3\rceil}
 \le\frac{1+1/m+1/m^2}{1-x}\frac{y}{1-y}<1.
$$
The one-block case is immediate. Section 7 improves the sufficient block size to quadratic.

## 5. Two primitive ranges

Suppose $Q$ lies in a primitive group $G$ of degree $m$ not containing the alternating group. Each of the following ranges suffices for the transfer.

* $d\ge2$ and $m\ge1024$.
* $d\ge29$ and $m\ge29$.

Indeed, with $b$ a base size and $B=b(m-1)(d+1)^{-m/(3b)}$, the proof of the base criterion bounds the sum in (8) more precisely by $(1+1/d)(e^B-1)$, using $C(\pi)\ge d+1$. In the first range [Halasi, Liebeck and Maróti, Corollary 1.3](https://arxiv.org/pdf/1802.06972#page=2) gives $b\le\sqrt m$. With $r=\sqrt m\ge32$ this gives $B\le r^3 3^{-r/3}\le32^3 3^{-32/3}<1/3$, sufficient.

For the second range we verify base sizes of at most five on $29\le m\le31$, at most six on $32\le m\le35$, and at most $\sqrt m$ for $m\ge36$. We use [Moscatiello and Roney-Dougal, Theorems 1 and 4.3](https://arxiv.org/pdf/2106.01219#page=18), including the classification results used there.

Outside their large-base class, Theorem 1 gives $b\le\lceil\log_2 m\rceil+1$ in our range, enough for $m\ge49$. Indeed it is at most seven through 64 and $j+1\le2^{(j-1)/2}$ for $j\ge7$. On $29\le m\le48$ Theorem 4.3 gives $b<\log_2 m+1$ apart from the listed exceptions. These degrees exclude the Mathieu exceptions. For the binary affine exception only degree 32 occurs and the base size is six. The minus-type symplectic degrees are $2^{a-1}(2^a-1)$ in dimension $2a$, jumping from 28 to 120. For this degree formula, the quadratic forms with fixed nondegenerate polar form $B_0$ have shape $Q_0+B_0(v,\cdot)$ for a fixed minus-type form $Q_0$. Translation by $v$ shows that the form has the same number of zeros precisely when $Q_0(v)=0$. In this case the symplectic transvection $x\mapsto x+B_0(v,x)v$ realizes the change. The difference of zero and one counts multiplies over the $a-1$ hyperbolic planes and one anisotropic plane, giving $-2^a$ and the stated zero count.

In the large-base class $G$ acts within $S_s\wr S_h$ on $h$ coordinates of $k$-subsets with $m=\binom sk^h$. Take complements to have $k\le s/2$. Equality gives an invariant partition into pairs by simultaneous complementation, excluded by primitivity. Thus $s\ge3$. On one coordinate at most $s-1$ subsets distinguish all $s$ letters by membership, by repeatedly separating two yet indistinguishable letters. For $h\ge2$ repeat these rows in all coordinates. Their pointwise stabilizer acts trivially inside each coordinate. Append $\lceil\log_2 h\rceil$ rows coding the coordinates by two distinct subsets. This gives a base of size at most $s-1+\lceil\log_2 h\rceil\le s^{h/2}\le\sqrt m$, using $s+h-2\le s^{h/2}$ from $h=2$ onwards.

For $h=1$, $k=1$ is excluded by hypothesis on $G$. For $k\ge3$ we have $s\ge7$, and $\binom s3\ge(s-1)^2$ for $s\ge8$. The remaining case $s=7$ gives $m=35$, $b\le6$. For $k=2$ we have $s\ge9$. Use disjoint three-vertex paths as the distinguishing edges, leaving one isolated letter when $s\equiv1\bmod 3$. When $s\equiv2\bmod 3$, replace the last path and two spare letters by a four-vertex path and one isolated letter. These incidence patterns are all distinct, and the number of edges is at most $2s/3\le\sqrt{\binom s2}$.

Now $B<3/5$ throughout the second range. For the three ranges of base sizes above use respectively the bounds
$$
    5\cdot28\cdot30^{-29/15},\qquad
    6\cdot31\cdot30^{-32/18},\qquad
    6^3\cdot30^{-6/3}.
$$
Each bound uses monotonic decrease from the first degree of its interval, using $r^3 30^{-r/3}$ with $r=\sqrt m$ in the last interval. Since $(30/29)(e^{3/5}-1)<1$, this proves the assertion.

## 6. A simultaneous reduction of tensor degrees

An additional lower bound retains interactions between many pairs at once. In the normalized symmetric-product formula
$$
    F=\frac{(md)!}{(d!)^m}\big\|\bigodot_{i=1}^m f_i\big\|^2
$$
one may independently replace any unit packet of degree $p$ by a random unit packet of any degree $r$ between one and $p$ having mean outer product $\rho_{f,r}$. Replace the prefactor by the factorial of the new total degree divided by the product of the individual factorials. This operation can only **decrease the expectation**.

Indeed fix the other packets and normalize their product to $g$ of degree $q$. The other packets' normalized factor is unchanged, so it suffices to compare (2). The expected reduced state on $s\le r$ slots stays $\rho_{f,s}$ by consistency of partial traces. Only the binomial coefficients change from $\binom ps$ to $\binom rs$, becoming zero beyond $r$. A finite ensemble always exists by spectral decomposition. Iteration proves the assertion.

For instance, choosing independent unit vectors $x_i$ with $\mathbb E x_ix_i^*=\rho_i$ gives
$$
                 F\ge\mathbb E\,P((\langle x_i,x_j\rangle)_{ij}).
$$
This estimate and (7) are complementary, as the one-slot replacement loses the factor $d$ in each first contraction. We have not proved (6) in general. Neither the unrestricted Marcus comparison nor [ProofAtlas 205](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) follows from these bounds alone.

## 7. Arbitrary block actions with quadratic block size

The cubic estimate in Section 4 can be replaced by
$$
        d\ge \alpha_m(2m-1)/3,\qquad
        \alpha_m=
        \begin{cases}m-1&m\text{ even},\\m&m\text{ odd}.\end{cases}  \tag{9}
$$
This follows from a matching bound which needs no positivity assumption on the spectrum of the matrix of weights.

**Matching lemma.** For any symmetric $m\times m$ matrix $U$ with diagonal one and entries in $[0,1]$,
$$
       P(U)\le\sum_{L\ {\rm matching}}\prod_{ij\in L}
                         \left(\frac{2m-1}{3}u_{ij}^2\right).   \tag{10}
$$

Consider one permutation term. On each nontrivial cycle of length $l$ put $k=\lfloor l/2\rfloor$. Select the $k$ alternating edges starting from a uniformly chosen position along the cycle and multiply their squared weights. For $l=2$ this gives the term itself. For $l\ge3$ the geometric mean of the selected products is the original cycle weight raised to the power $2k/l$, at least the original weight. Hence the arithmetic mean also dominates. Make these choices independently on the cycles. Their union is a matching.

Fix the resulting matching $L$ of size $r\ge1$. We bound its coefficient, namely the sum over original permutations of their probabilities of producing $L$. Contract each selected edge to its own label and remove the single unmatched vertex of each odd cycle of length at least three. Discard the original fixed points. The result is a permutation $\sigma$ of the $r$ labels.

For a cycle of $\sigma$ containing $k$ labels there are two possibilities.

* If its original cycle was even, there are at most $2^k$ choices of orientations for the edges, and the probability of retaining the prescribed alternation is $1/2$ when $k\ge2$. For $k=1$ the transposition gives just one possibility with probability one. This contributes at most $2^{k-1}$.
* Otherwise choose one of $m-2r$ spare vertices and one of $k$ gaps in the cyclic order for its insertion. There are at most $2^k$ orientations. The matching is selected with probability $1/(2k+1)$ since its unmatched position specifies the alternation. Ignoring the need to choose distinct spare vertices across cycles only increases the bound.

Set $b=m-2r$ and $a_k=1/2+bk/(2k+1)$. The coefficient is bounded by
$$
         2^r \sum_{\sigma\in S_r}\prod_{C\ {\rm cycle\ of}\ \sigma}
                                    a_{|C|}.
$$
To bound the sum keep $b$ fixed. Insert labels in increasing order. Given a permutation on $s$ labels, a new singleton multiplies its weight by $a_1$, and insertion in a gap in a cycle of length $k$ multiplies it by $a_{k+1}/a_k\le6/5$. Indeed the ratio for the nonconstant part is $1+1/[k(2k+3)]$. There are $s$ gaps. Therefore the coefficient is at most
$$
  \prod_{s=0}^{r-1}(2a_1+12s/5)
   \le \left(2a_1+6(r-1)/5\right)^r
   = \left(\frac{2m}{3}-\frac15-\frac{2r}{15}\right)^r
   \le \left(\frac{2m-1}{3}\right)^r .
$$
The empty matching has coefficient one. This proves (10).

Average (7) over a uniform maximum matching on $m$ labels. For odd $m$ add a dummy label and delete its edge from a uniform perfect matching. The probability of containing $r$ prescribed disjoint pairs is
$$
       \frac1{\alpha_m(\alpha_m-2)\cdots(\alpha_m-2r+2)}
                     \ge\alpha_m^{-r}.
$$
Expand the average. By (9) each coefficient of a product of squared weights dominates the corresponding coefficient in (10). This gives $F\ge P(U)\ge Z_Q$ for unrestricted $Q$.

**Absolute outer sum for Marcus.** Take instead $u_{ij}=|\langle f_i,f_j\rangle|=|P(A_{ij})|/\sqrt{P_iP_j}$. Then (7) holds with $d$ replaced by $2^d-1$. Indeed in (2) the $r$-slot reduced states have rank at most $\binom dr$ because a symmetrized product of $d$ vectors splits across $r$ slots into a sum indexed by their $r$-subsets. If the flattenings are matrices $B_i,B_j$ with row spaces indexed by the $r$ slots, then
$$
    |\langle f_i,f_j\rangle|^2
       =|\operatorname{Tr}(B_i^*B_j)|^2
       \le\binom dr\|B_i^*B_j\|_{\rm HS}^2
       =\binom dr\operatorname{Tr}(\rho_{f_i,r}\rho_{f_j,r}).
$$
This is the contraction estimate of [Tubbenhauer, Lemma 7A.1](https://arxiv.org/pdf/2611.22058#page=20). Summing the binomial coefficients for $1\le r\le d$ gives the claim. It follows that
$$
         P(A)\ \ge\ P\big((|P(A_{ij})|)_{ij}\big)
          \quad\text{if}\quad 2^d-1\ge\alpha_m(2m-1)/3 .
$$
The numerical cutoff coincides with [Tubbenhauer's Theorem 7C.1](https://arxiv.org/pdf/2611.22058#page=22) for the ordinary block-permanent comparison. Here the matching lemma allows entrywise absolute values on the block permanents even if the resulting real matrix is indefinite.

## 8. A refinement for separated block spans

For the metric weights of Section 2 let $E_i$ be the span of the vectors in block $i$ and $\Pi_i$ the projection onto it. Then
$$
   u_{ij}^2\le d\,\|\Pi_i\Pi_j\|^{2d-2}\operatorname{Tr}(\rho_i\rho_j),
                                                             \tag{11}
$$
using the operator norm. Indeed take $X=Y^{1/d}\oplus tI$ on $E_i\oplus E_i^\perp$, with $Y$ positive definite on $E_i$. Let $t\to\infty$ and write $M=\Pi_i|_{E_j}$. In $P_j(X^{-1})/P_j$ the tensor operator becomes
$$
          (M^{\otimes d})^* (Y^{-1/d})^{\otimes d} M^{\otimes d}.
$$
Apply the tensor arithmetic-geometric mean bound before conjugation by $M^{\otimes d}$. The other $d-1$ slots then carry $M^*M\le\|M\|^2 I$. This bounds the limiting ratio by $\|M\|^{2d-2}\operatorname{Tr}(M\rho_j M^*Y^{-1})$. Apply the metric argument of Section 2 with $R=\rho_i$ and $S=M\rho_jM^*$ on $E_i$. Their trace product is the original overlap. This proves (11).
