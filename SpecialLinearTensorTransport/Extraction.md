# Extracting a mode from an inverse exterior flattening

Let $k=\mathbb F_q$. Write a three-tensor as a map $T:Y\to A\otimes Z$ and comparisons as
$$
                    T'f=(g\otimes h)T .
$$
We seek witnesses and counts for every tuple $(\det g,\det h,\det f)$. Dualizing modes inverts the corresponding coordinates. Put
$$
     \dim A=n,\qquad \dim Z=c,\qquad \dim Y=b=(n-1)c/2,\qquad d=nb .
$$

**Theorem.** The test in Section 1, using only the source entries, has the following properties.

* If it passes, all the requested answers for any target can be computed deterministically in polynomial time over a fixed finite field, without an oracle. In fact every comparison on $A$ is recovered up to scalar by linear equations.
* In every characteristic, for $n\ge15$ and every even $c\ge4n$, the test passes on a nonempty Zariski open subset of the full tensor space. The failure probability for independent uniform entries is at most
  $$
                   \min\{1,(1+34(n^2-1))d/q\}.
  $$
  The operation count of the full algorithm can also be taken polynomial in the input length and $q$.
* For every fixed finite field there are explicit passing tensors for every $n\ge15$ with $c=O_q(n)$, including choices with $c$ a multiple of $2(q-1)$. Taking $n$ a multiple of $2(q-1)$ as well makes all the scalar corrections and the determinant character of the exterior flattening trivial.

The probability estimate is useful for growing fields. The explicit construction makes no frequency assertion for fixed fields. This is a sufficient class for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The format restriction excludes large cubes. The approach is related to the spectral algorithms of [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591). Here an inverse flattening creates the needed dual indices without supplying scalar products on the spaces.

## 1. The test

Use the square exterior flattening
$$
 L_T:A\otimes Y\longrightarrow\bigwedge^2 A\otimes Z,\qquad
                x\otimes y\longmapsto x\wedge T(y).
$$
Require it to be invertible. It satisfies
$$
 L_{T'}(g\otimes f)=(\bigwedge^2g\otimes h)L_T,
 \qquad
 \frac{\det L_{T'}}{\det L_T}=
       (\det g)^b(\det h)^{\binom n2}(\det f)^{-n}.
$$
Thus one obtains a character directly. The conditions in the third claim of the theorem kill this entire character. They also kill the determinants of the universal scalar comparisons $(\lambda I_A,\mu I_Z,\lambda\mu I_Y)$.

Write $\pi:A\otimes A\otimes Z\to\bigwedge^2 A\otimes Z$ for exterior projection. Form
$$
 P=(1\otimes T)L_T^{-1}\pi,\qquad
 R=\operatorname{tr}_1(P)\in\operatorname{End}(A\otimes Z)
$$
using partial trace on the first $A$. Thus $P$ is projection onto $A\otimes T(Y)$ along $\ker\pi$. There is no division by $n$ or by two. For any expression $R=\sum_i B_i\otimes C_i$ in endomorphisms form
$$
 F=\sum_{i,j}\operatorname{tr}(C_i C_j)\,B_i\otimes B_j
                    \in\operatorname{End}(A)^{\otimes2}.
$$
For $F=\sum_i D_i\otimes E_i$ define the linear map
$$
           \Phi(M)=\sum_i\operatorname{tr}(E_iM)D_i .
$$
Use matrix multiplication $\mu(D\otimes E)=DE$ and set
$$
 U=\mu\big((\Phi\otimes1)F\big),\qquad V=\Phi(U^2)U^6 .
 \tag{1}
$$
The last condition of the test is
$$
       \{X\in\operatorname{End}(A):XU=UX,\ XV=VX\}=kI .
 \tag{2}
$$

All contractions are independent of the expressions as tensor sums. Under a comparison the three spaces on which $P$ acts change by $g,g,h$. Hence $R$ transforms by conjugation by $g\otimes h$, $F$ by conjugation on both factors by $g$, and $U,V$ by conjugation by $g$. In the terminology of [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), the trace pairings use shared indices between two sites. Pairing a space with its dual by the identity tensor makes these contractions invariant under the intervening basis changes. The step that depends rationally on the input is obtaining the reverse map $L_T^{-1}$. No asymptotic cost inequality is needed.

## 2. Finishing the comparison

If the source passes, reject failure on the target. Solve $XU=U'X,\ XV=V'X$ for $X:A\to A'$. If an invertible solution exists the solution space has dimension one by (2). Thus reject any other dimension or a singular basis solution, and use each nonzero scalar multiple as $g$.

For that $g$, the problem on the other modes is an ordered matrix tuple comparison. Write $T=\sum_i e_i\otimes T_i$ and $T'=\sum_i ge_i\otimes T'_i$ using a basis of $A$ and its image, so $hT_i=T'_i f$. Compute the space $M$ of such pairs by linear equations. It is a right module under the algebra $D$ of source endomorphism pairs satisfying the self equations, acting by composition. An invertible pair $m$ would give $M=mD$.

Use the finite-algebra algorithms of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) for the radical $J$ of $D$ and explicit factors of $D/J=\prod_i M_{a_i}(K_i)$. Require $M/MJ$ to have the dimensions of the right regular module on every factor. For factor $i$ this means that the first diagonal matrix unit has image of dimension $a_i$ over $K_i$. Choose a basis $w_j$ of that image. Then $\sum_j w_j e_{1j}$ generates the factor module by multiplication by matrix units. Lift the sum over factors to $M$. This lift generates by nilpotence of $J$, hence is invertible whenever an invertible pair exists. Test this directly.

All solutions are this pair times $D^\times$, of order
$$
                  q^{\dim_k J}\prod_i\prod_{j=0}^{a_i-1}
                             (|K_i|^{a_i}-|K_i|^j).
$$
Every unit modulo $J$ lifts to a unit and the kernel $1+J$ has trivial determinants. On the simple modules the determinant of a factor is the norm to $k$ of its determinant over $K_i$, and the two ambient determinants are products of these by a composition series. For each prime $\ell\mid q-1$, take an element of maximal $\ell$-power order in $K_i^\times$. Its norm generates the $\ell$-part of $k^\times$. As in [Residue, Section 1](Residue.md), repeatedly extract $\ell$-th roots starting from a primitive $\ell$-th root until maximal order. Roots of split parts can be found by gcd with $X^{|K_i|}-X$ and trace splitting over the prime field. All these operations have cost polynomial in $q$ and the dimensions.

Put each such element in one diagonal entry and lift to $D$ with identity on every other factor. Close the pairs of determinants under multiplication, recording witnesses. These give the full image, of size at most $(q-1)^2$. Every fiber has equal size by the homomorphism property. Translate by the pair found above and add counts over the disjoint choices of $g$. This proves the algorithmic claim.

## 3. Designing the two operators

We first produce an abstract $F$ satisfying (2), then realize it from tensors. Throughout write $B\odot C=B\otimes C+C\otimes B$, also in characteristic two. Use matrix units of size $n$. In subscripts only, use residues modulo $n$ represented by $1,\ldots,n$. For $0\le i<n$ put
$$
 B_i=E_{i+1,i+7},\qquad C_i=E_{i+7,i},\qquad
 P_i=E_{i+3,i+5},\qquad Q_i=E_{i+5,i+3}.
$$
Set
$$
              F_*=\sum_{i=0}^{n-1} B_i\odot P_i
                        +\sum_{i=1}^{n-1} C_i\odot Q_i .
 \tag{3}
$$
Each summand uses four distinct indices. The offsets row minus column are $-6,7,-2,2$ respectively. Since $n\ge15$, the only nonzero trace pairings between these units are $\operatorname{tr}(P_iQ_i)=1$ and the reverse. Therefore
$$
 U_*=\sum_{i=1}^{n-1}(B_iC_i+C_i B_i)=\sum_{i=1}^{n-1} E_{i+1,i}.
$$
The omission of $i=0$ in the second sum in (3) makes this one nilpotent Jordan block. Pairing against $U_*^2$ picks out precisely the $P_i$ whose two-step interval does not wrap across the end. Acting on a basis vector $e_j$ for $1\le j\le n-6$, the power $U_*^6$ gives $e_{j+6}$ and then $B_{j-1}$ sends it back to $e_j$. The last six vectors are killed. Hence
$$
                  V_*=\operatorname{diag}(I_{n-6},0_6).
$$
A matrix commuting with $U_*$ is a polynomial in it since $e_1$ is cyclic. Each nonconstant power through degree $n-1$ has a separate subdiagonal crossing the cut in $V_*$. Commutation with $V_*$ forces each corresponding coefficient to vanish. This gives (2).

## 4. The two-dimensional output block

Take $Z$ of dimension two with basis $u,v$ and let $T$ send a basis of $Y$ to
$$
               e_i\otimes u+e_{i+1}\otimes v,\qquad 1\le i<n .
$$
For an inverse image under $L_T$, denote its $n$ by $n-1$ coefficients by $a_{ij}$ and use zero columns $a_{i0}=a_{in}=0$. Write the two output components in exterior coordinates as alternating arrays $D,H$, with diagonal zero even in characteristic two. The equations are
$$
              a_{ij}-a_{ji}=D_{ij},\qquad
              a_{i,j-1}-a_{j,i-1}=H_{ij}.
$$
For $j<n$, $a_{nj}=D_{nj}$, and for $i<n$ and $1\le j<n$ we have
$$
               a_{ij}=D_{ij}+H_{j,i+1}+a_{i+1,j-1}.
$$
This proves injectivity and hence invertibility. In the $u,v$ blocks the partial trace of the resulting projector is
$$
 R=\begin{pmatrix}D_0&B\\ C&D_1\end{pmatrix},
 \quad
 D_0=\operatorname{diag}(n-i)_i,\quad D_1=\operatorname{diag}(i-1)_i,
 \quad
 B=\sum_{i<n}i E_{i,i+1},\quad C=\sum_{i<n}(n-i)E_{i+1,i}.
$$
Indeed on input $e_s\otimes u$ trace over the first factor by using $D=e_r\wedge e_s,H=0$ and summing row $r$ of the solution over $r$. Only column $s$ contributes. Its entry in row $r$ is one for $r>s$, zero otherwise, since for $r<s$ the reversed entry occurs later in the recurrence and cancels. With $H=e_r\wedge e_s,D=0$ the only contribution is column $s-1$, equal to one for $r<s$ and zero otherwise. Reapplying $T$ gives the displayed blocks.

Consequently the contribution to $F$ is
$$
                     F_0=D_0\otimes D_0+D_1\otimes D_1+B\odot C .
 \tag{4}
$$
Taking direct sums on $Y,Z$ with $A$ shared preserves invertibility and adds the contributions to $F$, since the trace on $Z$ adds over the blocks. Each summand can be changed independently by a basis change on $A$, conjugating both factors in its contribution.

## 5. Realization over a function field and the probability bound

The matrix $B$ has the term $E_{1,2}$ and $C$ has $E_{n,n-1}$, both with coefficient one. For any distinct $a,b',s,t$ permute the basis so that $1,2,n,n-1$ become $a,b',s,t$. Then conjugate by a diagonal matrix with entries $z$ at $a,s$, $z^{-1}$ at $b',t$ and one elsewhere. Over $k(z)$ the contribution has highest Laurent term
$$
                     z^4 E_{a,b'}\odot E_{s,t}.
 \tag{5}
$$
Indeed the only adjacent pairs in the original chain that go from an index of weight $-1$ to an index of weight $1$ are the two indicated end steps. One is in $B$ and the other in $C$.

Use one such block per summand of (3). There are $2n-1$ blocks, and the rest of the $c/2$ blocks can stay unchanged. This gives $F$ with leading term $z^4 F_*$. By (1) the operators $U,V$ are homogeneous of degrees $2,17$ in $F$, so have leading terms $z^8U_*, z^{68}V_*$. The linear map $X\mapsto([X,U_*],[X,V_*])$ has a nonzero minor of order $n^2-1$. For the same rows and columns with $U,V$ the leading coefficient is that minor, since each selected row scales with the degree of its operator. Hence (2) holds over $k(z)$ in every characteristic.

Writing $\delta=\det L_T$, the matrix $\delta R$ has polynomial entries of degree at most $d$ by the adjugate formula. Thus $\delta^4 U,\delta^{34}V$ have polynomial entries of degree at most $4d,34d$. The above minor for these scaled operators, multiplied by $\delta$, is a nonzero polynomial of degree at most $(1+34(n^2-1))d$. Its nonvanishing implies both required tests. The polynomial zero bound on a finite grid proves the probability claim.

## 6. Realization over each fixed finite field

We now realize (3) exactly over $k$. Keep the permutation in Section 5 but replace the four special diagonal entries by independent variables $x_1,x_2,x_3,x_4$, in the order $a,b',s,t$. Write $F(x)$ for the resulting conjugate of (4). The Laurent coefficient at the character
$$
                          \chi=x_1 x_2^{-1} x_3 x_4^{-1}
$$
is exactly $E_{a,b'}\odot E_{s,t}$ by the same end-step observation.

Let $p=\operatorname{char} k$ and choose a finite extension $K/k$ with $Q=|K|=p^e\ge8$. For a scalar $\alpha\in K$ consider
$$
 \sum_{x\in(K^\times)^4}
    \operatorname{Tr}_{K/\mathbb F_p}(\alpha\chi(x)^{-1})F(x)
           =(Q-1)^4\alpha\, E_{a,b'}\odot E_{s,t}.
 \tag{6}
$$
To verify this, expand the trace in $p$-powers. Character orthogonality selects the terms of weight $\chi^{p^j}$ modulo $Q-1$, for $0\le j<e$. All four coordinates of this weight are nonzero. Any contributing Laurent monomial in $F(x)$ must therefore use all four coordinates, and its exponents must each be $1$ or $-1$ since it comes from two matrix units. For $0<j<e$ one has $1<p^j\le Q/2<Q-2$, so these weights never occur. The surviving $j=0$ contribution is precisely the right side.

Each coefficient on the left is a prime-field element. Realize it by a number of copies between zero and $p-1$. The total number of copies is divisible by $p$ because the coefficients sum to zero by character orthogonality. Pad to $p(Q-1)^4$ copies if desired by adding sets of $p$ identical blocks. This implements (6) by a sum of blocks over $K$.

Choose $\alpha$ with $\operatorname{Tr}_{K/k}((Q-1)^4\alpha)=1$ by trace surjectivity. Restrict scalars from $K$ to $k$ on $Y,Z$ only, using
$$
                  (A\otimes_k K)\otimes_K Z=A\otimes_k Z .
$$
After extension to an algebraic closure this splits into the conjugate blocks indexed by the $k$-embeddings of $K$. Hence $L_T$ remains invertible and the contributions to $F$ sum to the entrywise trace to $k$. This realizes exactly the required dyad. Doing this for the $2n-1$ terms proves the linear bound on $c$ for fixed $k$. Repeating the entire construction $q-1$ times makes $c$ a multiple of $2(q-1)$ and scales $F$ by a nonzero scalar, which leaves (2) unchanged.

The role of this construction is to certify nonemptiness even in small fields. The algorithm of Section 1 takes raw entries and imposes no block structure on its input. The argument gives no analogue of the inverse step for a general rectangular exterior flattening with large kernel or cokernel.
