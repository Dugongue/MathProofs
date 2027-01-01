# A rational three-form with a unique contact plane and no local sum-of-squares certificate

**Theorem.** There is an explicit constant three-form $\phi$ with rational coefficients on standard Euclidean $\mathbb R^{30}$, of comass exactly one and with exactly one oriented calibrated plane, for which $1-\phi$ on the unit simple trivectors is not even locally a finite sum of squares of smooth functions at that plane. This excludes polynomial sum-of-squares certificates of every degree, as well as pointwise norm completion.

In the terminology of Harvey and Lawson, a norm completion would give linear forms $\psi_j$ with $\phi(\xi)^2+\sum_j\psi_j(\xi)^2=1$ on unit simple trivectors. It would imply

$$
1-\phi=\tfrac12(1-\phi)^2+\tfrac12\sum_j\psi_j^2 .
$$

See Harvey and Lawson, *Calibrated geometries*, Question 6.5, and [Sanyal's formulation of the supporting sum-of-squares question](https://publications.mfo.de/bitstream/handle/mfo/3460/OWR_2015_13.pdf#page=49). [Kriebel's four-form obstruction](https://aleckriebel.com/research/grassmann-orbitopes-calibrations-separable-states/) is an existence result via semidefinite lifts. We give a direct example in degree three with a local obstruction at a single contact. No semidefinite nonrepresentability theorem is required.

## 1. A positive sextic

Write

$$
f(x,y,z)=x^4y^2+x^2y^4+z^6-3x^2y^2z^2+
\eta(x^2+y^2+z^2)^3,\qquad \eta=10^{-5}.
$$

By arithmetic-geometric mean the Motzkin part is nonnegative. Thus $f\ge\eta|(x,y,z)|^6$. Here is a separating functional on sextics. Set it to zero on any monomial with an odd exponent, impose symmetry in $x,y$, and specify the remaining values by

$$
\begin{array}{c|rrrrrr}
 &x^6&z^6&x^4y^2&x^4z^2&x^2z^4&x^2y^2z^2\\ \hline
\mathcal L&10000&1&1/2&40&4&1
\end{array}
$$

The form $\mathcal L(g^2)$ on cubics splits by exponent parity. Its blocks for odd $x$ or odd $y$ alone, odd $z$ alone, and all odd are respectively

$$
\begin{pmatrix}10000&1/2&40\\1/2&1/2&1\\40&1&4\end{pmatrix},
\qquad
\begin{pmatrix}40&1&4\\1&40&4\\4&4&1\end{pmatrix},
\qquad (1).
$$

For the first use $x^3,xy^2,xz^2$ or exchange $x,y$, and for the second use $zx^2,zy^2,z^3$. The first has positive definite lower two-by-two block with determinant one and Schur complement $10000-761$. In the second, removing the last unit pivot gives eigenvalues $39,9$. But $\mathcal L(f)=-1+20274\eta<0$. Thus $f$ is not a sum of squares of cubics.

## 2. The form

Let $V$ consist of symmetric four-by-four matrices with purely imaginary quaternion entries, with Frobenius metric. Use indices $0,1,2,3$. Identify imaginary quaternions with oriented $\mathbb R^3$ using $i,j,k$. This is a real Euclidean space of dimension thirty. As in [the Cartan construction](CalibrationFaces.md), set $\Phi(A,B,C)=\langle AB,C\rangle$ with the real Frobenius inner product. This is alternating on skew-Hermitian matrices and bounded by one on unit triples.

For $l=1,2,3$ put $d_l(A)=A_{ll}\in\mathbb R^3$. Define a linear substitution from cubics in $X_1,X_2,X_3$ to three-forms by sending $X_lX_mX_n$ to

$$
\frac{1}{6}\sum_{\sigma\in S_3}
\det\big(d_{a_{\sigma(1)}}(A),d_{a_{\sigma(2)}}(B),d_{a_{\sigma(3)}}(C)\big),
\qquad a=(l,m,n).
$$

This is alternating by symmetry in the labels. Let $\Psi$ be the image of

$$
X_1^2X_2+X_1X_2^2+X_3^3-3X_1X_2X_3+
\eta(X_1+X_2+X_3)^3.
$$

The form of the theorem is $\phi=\Phi-10^{-15}\Psi$. For rational orthonormal coordinates use each of the three imaginary units times the four diagonal units and the following six matrices. Pair up the six real symmetric off-diagonal units $E_{ab}+E_{ba}$ in lexicographic order. For each pair take their sum and difference divided by two. All coefficients are then rational.

## 3. A quantitative comass bound

Take an orthonormal triple $A,B,C$ and put $\delta=1-\Phi(A,B,C)$. The absolute coefficient sum before substitution defining $\Psi$ is at most $6+27\eta<7$, so $|\Psi|\le7$. If $\delta\ge10^{-6}$ then $\phi<1$. Assume $\delta<10^{-6}$ below.

The cyclic products $AB,BC,CA$ have Frobenius norm at least $1-\delta$. Choose a unit column $q$ for the top singular value $\lambda$ of $A$, which is at least $1-\delta$. The top right quaternionic singular line is unique since the sum of squared singular values is one. It is preserved by $A$, which commutes with $A^*A$. In an orthonormal quaternionic basis starting with $q$, the matrix $A$ is block diagonal and its remaining block has squared Frobenius norm at most $2\delta$. These spectral facts also follow by maximizing the Rayleigh quotient of $A^*A$ on the real unit sphere, obtaining an eigenvector, and inducting on its quaternionic orthogonal complement.

In this basis the first row of $B$ has squared norm at least $(1-\delta)^2-2\delta\ge1-4\delta$, by bounding the two blocks in $AB$. The first column has the same norm. Thus all entries outside the first diagonal position have total squared norm at most $8\delta$. The same applies to $C$, since $\|AC\|_F=\|CA\|_F$. With $a=q^*Aq,\ b=q^*Bq,\ c=q^*Cq$, imaginary quaternions of length at most one, we obtain

$$
\|A-q a q^*\|_F,\quad \|B-q b q^*\|_F,\quad \|C-q c q^*\|_F\ \le 3\sqrt\delta .
$$

Telescoping the three arguments of $\Phi$ gives $\det(a,b,c)\ge1-\delta-9\sqrt\delta>1/2$. The matrix with rows $a,b,c$ has least singular value at least $1/3$, since the product of the largest two is at most $3/2$.

Choose the phase of $q$ so its largest coordinate in modulus is real positive, at least $1/2$, taking $a,b,c$ in this phase. In that column of $q a q^*$ the vector of real parts has norm at most $3\sqrt\delta$, since $A$ has purely imaginary entries. Its entries are the negatives of the dot products of $\operatorname{Im}q_j$ with $a$, times the chosen coordinate. Using all three matrices and the singular value bound yields

$$
\|\operatorname{Im}q\|\le18\sqrt{3\delta}.
$$

In fact for the next bound we can use the sharper least singular value $3/5$, since $(1-\delta-9\sqrt\delta)/(3/2)>3/5$. This gives $\|\operatorname{Im}q\|\le10\sqrt{3\delta}$. For the real unit column $p=\operatorname{Re}q/\|\operatorname{Re}q\|$ we have $\|q-p\|\le2\|\operatorname{Im}q\|$. Replacing $q$ by $p$ in the three approximants therefore leaves each error at most $h=100\sqrt\delta\le1$.

Write $\rho=|(p_1,p_2,p_3)|$. On the approximating triple with column $p$, the value of $\Psi$ is precisely $\det(a,b,c)f(p_1,p_2,p_3)$. Each of the three selected diagonal entries in each approximant has norm at most $\rho^2$. Expanding the determinants bounds the change by

$$
7(3h\rho^4+3h^2\rho^2+h^3)\le 21h\rho^3+28h^2 .
$$

It follows by completing a square that

$$
\Psi(A,B,C)\ge \tfrac{\eta}{2}\rho^6-21h\rho^3-28h^2
\ge-\left(\frac{441}{2\eta}+28\right)10^4\delta .
$$

Hence $\phi<1$ whenever $\delta>0$. At $\delta=0$ the errors vanish, the determinant is one and $\phi=1$ exactly when $\rho=0$. This is the single oriented plane of imaginary units in entry $(0,0)$. It attains one, proving the exact comass.

## 4. The local obstruction

For $v\in\mathbb R^3$ near zero take $p=(\sqrt{1-|v|^2},v)$ and the orthonormal frame $p i p^t,p j p^t,p k p^t$. On this smooth family the deficit is exactly $10^{-15}f(v)$. If it were a finite sum of squares of smooth functions, each restricted summand before squaring would be $O(|v|^3)$. Its Taylor terms below degree three would vanish. Comparing terms of degree six would express $f$ as a sum of squares of cubics, contradicting Section 1. This proves the theorem.
