# Mixed-unitary detection by a single prescribed covariance

**Claims.** Exact mixed-unitary membership of an explicitly given channel is $\exists\mathbb R$-complete. The inverse-polynomial weak detection problem is strongly NP-hard under deterministic polynomial-time mapping reductions. [Lee and Watrous](https://arxiv.org/pdf/1902.03164#page=18) proved strong NP-hardness via Turing reductions and asked in conclusion item 3 for mapping reductions. Here we give a proposed proof for mixed-unitary detection itself. The [companion proof](Proof.md) addresses their separable-state analogue. These results do not address the stronger distance promises in item 2. No priority claim is made.

Both reductions give rational real Choi matrices of unital channels. Complex unitaries are allowed in decompositions. We use unnormalized Choi matrices. Mixed-unitary means a convex combination of
$$
 \operatorname{vec}(U)\operatorname{vec}(U)^*
$$
for unitary $d$-by-$d$ matrices $U$, using column stacking. Matrix norms are Frobenius unless otherwise indicated. For weak detection take balls in the affine space of trace-preserving, unital, Hermiticity-preserving maps in these coordinates.

The difficulty in passing from existence of a unitary in a prescribed space to mixed-unitary membership is that one particular covariance must be produced **without knowing the solution**. Here a common rotation and independent signs make that covariance constant.

## 1. Linear spaces of matrices

Use the continuous and discrete graph problems of [the companion proof, §1](Proof.md), with $n\ge1$ vertices. Let $E_1,\ldots,E_5$ be real skew-symmetric signed permutation matrices of size $b=32$ satisfying
$$
 E_j^2=-I,\qquad E_jE_k=-E_kE_j\quad(j\ne k).
$$
Explicitly take $Z=\operatorname{diag}(1,-1)$, $J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$ and $E_j=Z^{\otimes(j-1)}\otimes J\otimes I_2^{\otimes(5-j)}$. The first differing active position gives anticommutation. These matrices and $I$ are pairwise orthogonal with squared Frobenius norm $b$. Write $Q(w)=\sum_j w_j E_j$, padding shorter tuples by zero. For real $w$,
$$
 Q(w)^t Q(w)=\|w\|^2 I.
$$
For complex $w$ the identity $\|Q(w)\|_F^2=b\sum_j|w_j|^2$ still holds.

Take a scalar $z$ and a triple $v_i$ for each vertex. Let $F(z,v)$ be the block diagonal linear matrix with the following blocks.

* One scalar block $z$.
* For each vertex both $Q(v_i)$ and $(3z I+4Q(v_i))/5$.
* For each edge $ij$ in one chosen orientation the block $Q((3v_i+4v_j)/5)$.
* Only in the discrete problem, for each vertex and pair of coordinates $p<q$, with $r$ the remaining coordinate, include
$$
 Q\left(f,f,f,f,v_{ir}\right),\qquad f=(v_{ip}+v_{iq})/2.
$$

Let $d$ denote the resulting size. In the complex linear space of these matrices a unitary must have $|z|=1$. After a global phase change $z=1$. Since $A=Q(v_i)$ and $(3I+4A)/5$ are unitary, expanding the latter equation gives $A+A^*=0$. The coefficients of $A$ are therefore real by linear independence of the $E_j$. Now each $v_i$ has length one. The edge block enforces $v_i^t v_j=0$. The last type of block enforces $(v_{ip}+v_{iq})^2+v_{ir}^2=1$, equivalently $v_{ip}v_{iq}=0$. These are exactly the graph conditions. Every graph witness conversely gives a real orthogonal matrix with $z=1$.

## 2. One Choi matrix

Let $L$ be the rational linear map from the coefficient tuple to $\operatorname{vec}(F(z,v))$. Output
$$
 H=L\,\operatorname{diag}(1,I_{3n}/3)\,L^t .
$$
It is positive semidefinite. Its two partial traces are both the identity. To see this, sample $z=1$ and take independent uniform signed coordinate vectors at all vertices, ignoring edges. This distribution has the stated second moment. For every block other than an edge, orthogonality holds pointwise. For each edge the expected squared length of $(3v_i+4v_j)/5$ is one, so both expected matrix products on that block are identities too. Block diagonality proves both trace conditions. Thus $H$ is always a valid channel input.

Given an actual witness, apply an independent uniform sign at each vertex and a common uniform signed coordinate permutation in dimension three. This preserves either graph condition and gives **exactly the same coefficient second moment**, since every unit vector becomes isotropic and the independent signs kill cross terms. Every resulting matrix is orthogonal, so $H$ is mixed-unitary. Conversely, every positive-weight unitary in any decomposition must vectorize into the range of $L$ by positivity. Section 1 recovers a witness from even one such summand. This proves exact hardness for $\exists\mathbb R$ by the continuous reduction. Membership follows from Carathéodory with at most $d^4+1$ summands, writing unitarity and the convex combination equations in real and imaginary parts.

## 3. A direct polynomial gap from 3-COLOR

Use the discrete construction. Let $\varepsilon=10^{-6}$. We first show that a unitary within Frobenius distance $\varepsilon$ of any matrix $F$ in the specified complex space yields a proper coloring. The operator norm of $F$ is at most $1+\varepsilon$, hence
$$
 \|F^*F-I\|_F\le (2+\varepsilon)\varepsilon\le 3\varepsilon.
$$
Each diagonal block has this same defect bound. After a phase change take $z$ real and nonnegative, with $|z^2-1|\le3\varepsilon$ and $z\ge1/2$. For each block $Q(w)$ the normalized trace of the defect gives $|\sum |w_j|^2-1|\le3\varepsilon$. Write $v_i=a_i+\mathrm i b_i$ with real triples. Using the two vertex blocks gives
$$
 \frac{12z}{25}\|Q(v_i)+Q(v_i)^*\|_{\rm op}\le
 3\varepsilon+(9/25)3\varepsilon+(16/25)3\varepsilon=6\varepsilon.
$$
The norm on the left before its scalar multiplier is $2\|b_i\|$ by the Clifford identity. Thus $\|b_i\|\le 13\varepsilon$. In particular $\big|\|a_i\|^2-1\big|\le4\varepsilon$.

Subtracting the norm equations for the last block type and a vertex gives $|2\operatorname{Re}(\overline v_{ip}v_{iq})|\le6\varepsilon$. Thus $|a_{ip}a_{iq}|\le4\varepsilon$ for distinct coordinates. The edge equation gives $|(24/25)\operatorname{Re}(v_i^* v_j)|\le6\varepsilon$, so $|a_i^t a_j|\le7\varepsilon$ on edges. The largest absolute coordinate of $a_i$ exceeds $1/2$ and each other coordinate is at most $8\varepsilon$. Adjacent largest indices cannot agree, since then the absolute dot product would be at least $1/4-128\varepsilon^2$. Reading the largest indices gives the required coloring.

Let $P$ be the orthogonal projector onto the complement of the complex range of $L$. If a mixed-unitary Choi matrix $H'$ satisfies $\|H'-H\|_F\le\delta=\varepsilon^2/d$, then
$$
 \operatorname{tr}(PH')=\operatorname{tr}(P(H'-H))\le d\delta=\varepsilon^2.
$$
This is the mean squared Frobenius distance of the constituent unitaries to our linear space, so at least one satisfies the previous bound. Thus NO graphs give distance greater than $\delta$ from the entire mixed-unitary set.

Finally mix $H$ with $I_{d^2}/d$ in proportion $\lambda=\delta/(8d)$. This moves it by at most $2d\lambda$ since the trace is $d$. By [Watrous's ball theorem, reproduced in Lee and Watrous, Theorem 10](https://arxiv.org/pdf/1902.03164#page=13), the depolarizing centre has a mixed-unitary ball of radius $1/[d(d^2-1)]$ in operator norm and hence in Frobenius norm in the stated affine space. A YES instance therefore contains the entire ball of radius $\lambda/[d(d^2-1)]$ about the mixed input by convexity. A NO instance excludes that entire ball by the distance bound. One may take the unary parameter $m=8d^3(d^2-1)/\varepsilon^2$ in the original radius $1/m$ convention. It is polynomial in the graph size. The coefficients of $L$ have fixed denominators. The output entries including the mixing have polynomially bounded numerators and denominators. This proves strong many-one hardness for the specified promise. The exact proof uses the unmixed input.

[Check.py](Check.py) tests the Clifford identities, the discrete norm equations and isotropy on finite orbits. The general promise proof is analytic.
