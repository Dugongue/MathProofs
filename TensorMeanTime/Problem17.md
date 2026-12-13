# A direct corank-one answer to Problem 1.7

**Research proof for review**

[Li, Li, Qiao, Tao and Wang, §1.5](https://arxiv.org/pdf/2604.00591#page=14) ask in Problem 1.7 for polynomial-time four-tensor isomorphism on a fraction of order $1/q$ of uniform first inputs of side $n$. Here is a separate short argument for that precise milestone. It uses the singular branch of the [even-order draft](Higher.md), simplified to full-rank markings. It requires neither the inverse branch nor a mean-time completion.

**Claim.** For sufficiently large $n$, uniformly in the prime power $q$, a deterministic $\operatorname{poly}(n,\log q)$ test accepts an invariant fraction $\Theta(1/q)$ of first inputs over $k=\mathbb F_q$. On acceptance it decides ordinary four-tensor isomorphism against every target and returns a witness when possible within the same time. Standard field coordinates and ordered modes are used.

## 1. The algorithm

For $q<8$ use the bounded enumeration specified in §2 in place of the nonzero trace tests and normalization below. In that case take $D=C$ on the source and use each nonzero multiple of the target operator when comparing. The scalar centralizer tests are unchanged.

Flatten as a matrix $F$ with rows $(i,u)$ and columns $(x,v)$, both of size $n^2$. Require corank one. Reshape generators of its left and right kernels as $n$ by $n$ matrices $L,R$ and require them both invertible. They are dual forms on the first two and last two factors respectively. Form the operator on factors one and three
$$
 C_{ix,jy}=\sum_{u,v}F_{iu,xv}L_{ju}R_{yv}.
$$
Under a comparison $(g_1,g_2,g_3,g_4)$ the two target generators have the form $L'=\lambda g_1^{-T}L g_2^{-1}$ and $R'=\mu g_3^{-T}R g_4^{-1}$. Thus $C'$ is conjugate by $g_1\otimes g_3$ to $\lambda\mu C$.

Choose four distinct integers $t\ge2$ prime to the characteristic, bounded by 11, the first two $u_0,v_0$ coprime to each other. Use $(3,5,7,9)$ in characteristic two, $(2,5,7,8)$ in characteristic three, and the first four eligible integers otherwise. Require $\operatorname{tr}(C^{u_0}),\operatorname{tr}(C^{v_0})\ne0$. Choose integers $r,s$ with $ru_0+sv_0=1$. Then
$$
 D=C/(\operatorname{tr}(C^{u_0})^r\operatorname{tr}(C^{v_0})^s)
$$
transforms by conjugation alone. Require the following two common centralizers to consist just of scalars, using linear equations.

1. On mode one use the four matrices $\operatorname{Tr}_3(D^t)$, taking the partial trace over mode three.
2. On mode three use all $n^2$ blocks $D_{ij}$ with their rows and columns indexed by $x,y$. A mode-one basis change takes invertible combinations of this family and preserves the centralizer.

A target failing any requirement cannot be isomorphic to an accepted source. Solve for $g_1$ by simultaneous intertwining of the first four matrices. Any invertible solution would identify the solution space with the source centralizer, so demand a one-dimensional space spanned by an invertible matrix. Undo its conjugation on $D'$ and solve for $g_3$ on the individual blocks in the same way. Each map is now determined projectively. Solve $g_1^TL'g_2=L$ and $g_3^TR'g_4=R$. Check whether the resulting transformed tensor is a nonzero scalar multiple of the target and correct the scalar on one mode. Every true isomorphism differs from these proposed maps only by scalars, so the check is complete. This proves correctness on acceptance.

## 2. The source count

The rank count for a uniform $M$ by $M$ matrix gives corank one with probability
$$
 q^{-1}\frac{\prod_{i=1}^M(1-q^{-i})^2}
 {(1-q^{-1})^2\prod_{i=1}^{M-1}(1-q^{-i})}
 =\Theta(q^{-1}).
$$
Indeed count factorizations of rank $M-1$ through an $(M-1)$-space and divide by its general linear group size. All the finite products lie between $1/4$ and $1$ since the first factor is at least $1/2$ and the remaining factors have product at least $1-\sum_{i\ge2}2^{-i}$. Given corank one the two lines are independent uniform by the full left-right action. Each reshaping is invertible with probability at least $1/4$.

Fix such a pair of lines, and first impose only the kernel equations. The tensor is uniform on that linear space. Requiring the kernels to be exactly those lines costs a conditioning factor at most four because the remaining $(M-1)$-square block must be invertible. Use bases with $L=R=I$. Then $C$ is uniform subject to both partial traces being zero. In particular the off-diagonal blocks for either choice of outer mode are independent uniform trace-zero matrices. The next two sections show that both centralizer tests fail with probability $o(1)$ even after the additional conditioning.

For the two nonzero trace tests, the joint uniformity calculation below gives probability $(1-1/q)^2+o(1)$ **before** imposing exact kernels. For $q\ge 8$ a union bound with singularity probability at most $1/(q-1)$ leaves a positive absolute constant. For $q<8$ simply omit the two nonzero requirements and normalization and try all $q-1$ possible target rescalings of $C'$ in the algorithm. This bounded enumeration preserves polynomial bit cost. Thus the claimed source fraction follows. The small-field rule is part of the algorithm throughout.

## 3. Why the four matrices are nearly uniform

Write $Z_{xy}$ for the blocks of $C$ indexed by the third mode. Thus each block acts on mode one. The constraints read $\operatorname{tr} Z_{xy}=0$ and $\sum_x Z_{xx}=0$. We show the four matrices $\operatorname{Tr}_3(C^t)$ have joint total variation distance $q^{-\Omega(n^3)}$ from four independent uniform matrices.

Fix a nontrivial additive character of $k$. A nonconstant frequency has phase
$$
             f=\sum_t\operatorname{tr}((H_t\otimes I)C^t)
$$
with some nonzero coefficient matrix. Let $w$ be the largest index with $H_w\ne0$. Unless $H_w$ is scalar, choose coordinates making an off-diagonal entry nonzero, by extending a vector independent of its image. This preserves the law. Select singleton indices $L_1,L_{w+1}$ for its column and row respectively. For a scalar take equal singleton endpoints.

Put $p=\lfloor n/(4w)\rfloor$. Select disjoint internal sets $L_2,\ldots,L_w$ of size $p$ avoiding the endpoints. In mode three choose disjoint sets $S_1,\ldots,S_w$ of size $p$, and set $S_{w+1}=S_1$. Difference $f$ successively by independent uniform increments $M_i$ supported on the rectangles
$$
             (L_i\times S_i)\ \text{by}\ (L_{i+1}\times S_{i+1}),
                 \qquad 1\le i\le w.
$$
Every entry is free since consecutive sets are disjoint in both coordinates. For a uniform variable on a vector space, the squared absolute character average is at most the average on one difference in any fixed subspace. This is Cauchy–Schwarz over its cosets. Iteration, averaging previous increments as auxiliary variables, bounds the original absolute bias raised to $2^w$ by the character average of the mixed difference.

Expansion kills lower terms, leaving products of the $w$ increments in every order, each once. The $S_i$ force cyclic order. For distinct endpoints only the order beginning at the first edge survives because the wrap from $L_{w+1}$ to $L_1$ requires $H_w$. With equal endpoints there are $w$ equal contributions by cyclicity and $w$ is nonzero in $k$. Consequently the difference is a nonzero multiple of the trace of a product of independent uniform matrices around the dimension sequence
$$
                 p,\ p^2,\ldots,p^2,\ p .
$$

Every internal square matrix of side $p^2$ has corank at least $\lceil p^2/(2w)\rceil$ with probability at most $4q^{-\lceil p^2/(2w)\rceil^2}$ by counting killed subspaces. Otherwise the internal product has rank $R\ge p^2/2$, also true for the empty product. Averaging the two end matrices at fixed internal product gives bias $q^{-pR}$ by character orthogonality. Thus even after the fixed root the bias is at most $q^{-\Omega(n^3)}$. Summing over at most $q^{4n^2}$ characters proves the total variation assertion by Fourier inversion.

## 4. The centralizer tests

For an $n$-square matrix $P$ put $t=n-\max_\lambda\dim\ker(P-\lambda I)$ over a splitting field. The rank of $X\mapsto PX-XP$ is at least $nt$ by triangularizing the right action and solving successively for columns. There are at most $q^{1+2nt}$ matrices of defect $t$ since for $t<n/2$ the large eigenvalue is rational by Frobenius and one can factor the residual matrix through dimension $t$. For larger $t$ use the trivial count.

Four independent uniform matrices have a nonscalar common centralizer element with probability at most $\sum_{t\ge1}q^{1+2nt-4nt}=o(1)$. Conditioning the four matrices to be trace-zero loses at most $q^4$. This proves the first test by §3 and the second by using just four off-diagonal blocks. Scaling each matrix by a nonzero scalar makes no difference. This completes the proof. $\square$

## 5. A nonsquare cut for Problem 1.8

A related argument works when the four dimensions satisfy $a\le b$, $c\le d$, $M=ab\le cd=M+e$ with fixed $e\ge0$ and both $a,c$ sufficiently large. Its source fraction is $\Theta(q^{-(e+1)})$ and time is $\operatorname{poly}(M,q^{e+1})$. For $e=1$ this includes the format $(n-1,n+1,n,n)$, which has no equal-product cut. Here are the changes.

* Require rank $M-1$ and select a nonzero left kernel vector $L$ and a right kernel vector $R$, both of full row rank when reshaped. The probability of this rank is $\Theta(q^{-(e+1)})$ by the same factorization count. Uniform independent kernel subspaces follow by transitivity. There is a suitable pair with conditional probability at least $1/16$ by taking one uniform line from each. Try all source marking products until one passes the tests, and all target marking products for that choice. There are at most $2q^{e+1}$ products. Use unnormalized $C$.
* For probability estimates, fix the left line and the entire right kernel space and then choose a good right line. Conditioning on the other $e$ right directions could destroy the free entries in §3. Instead sum over **bad pairs of lines**. Each fixed pair costs $M+(M+e)-1$ equations. There are at most $4q^{2M+e-2}$ pairs. To make the relative loss $o(q^{-(e+1)})$, the conditional bad probability below is $o(q^{-e})$, uniformly over full-row-rank line pairs. This avoids conditioning on extra directions.
* Put the markings in leading identity rectangles. Both partial traces of the $a$ by $c$ crossed operator vanish and there are no other constraints on it. The other equations use only entries outside the selected rectangle. For this step arrange to recover the smaller of $a,c$ first by exchanging the sides of the cut if needed. In §3 use the minimum of $a,c$ in the definition of $p$. The same Fourier estimate beats all tests on this smaller mode. The four off-diagonal blocks on the larger mode give the second test directly. Both failures have probability $o(q^{-e})$ by §4.
* After finding the first and third maps up to scalar, solve the simultaneous left-right comparison for all $ac$ slices of size $b$ by $d$. Require the source endomorphism pair space to be the equal scalar line. For the unrestricted uniform law, the same defect count with maximum defect $t$ of the two operators bounds the nonscalar exception by $\sum_{t\ge1}q^{2+2(b+d)t-ac\min(b,d)t}$, plus the event that all slices vanish. Here $\max(b,d)/\min(b,d)\le 2\max(a,c)/\min(a,c)$ for large dimensions, so this exception is $o(q^{-(e+1)})$. In the linear comparison an invertible solution forces dimension one by composition. Verify the resulting full map against the original inputs. The successful branch includes the transported marking product of every genuine solution.

The rank and marking event has the required lower bound, and the summed exceptions are smaller. This handles bounded product differences. The general four unequal dimensions in Problem 1.8 remain outside this argument.
