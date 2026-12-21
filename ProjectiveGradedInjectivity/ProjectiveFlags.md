# Sharp interpolation for independently varying multiplicities on projective forms

Let $q$ be a prime power, $Q=q^s$, $n\ge2$, and $\mathcal P$ a set of normalized representatives of all projective $\mathbb F_q$-forms in $n$ variables. Work over $\mathbb F_Q$. Fix $k\ge0$ and allow independent integer multiplicities
$$
                   q^k\le m_H\le q^{k+1}\qquad(H\in\mathcal P).
$$
Define
$$
 d_0=q^k+\sum_{H\in\mathcal P}(m_H-q^k),\qquad
 d_j=q^{k+j}\quad (1\le j<n),\qquad D_*=\max_j d_j .
$$
Suppose $Q>D_*$. Define $R_d$ by
$$
           \sum_{d\ge0}R_d z^d=
           \prod_{j=0}^{n-1}(1+z+\cdots+z^{Q-d_j-1}).
$$

**Theorem.**

1. Multiplication by $\prod_H H^{m_H}$ modulo $(X_1^Q,\ldots,X_n^Q)$ has rank $R_d$ on homogeneous inputs of degree $d$. Its first nonzero kernel is at $Q-D_*$.
2. For **arbitrary** forbidden sets $C_H\subset\mathbb F_Q$ of sizes $m_H$, the restriction of degree-at-most-$d$ polynomials to points avoiding all these values has rank at least $\sum_{i\le d}R_i$.
3. The bound is attained at every degree simultaneously, even allowing each list to vary independently between two nested $\mathbb F_q$-subspaces. In particular, the minimum possible number of allowed points is $\prod_j(Q-d_j)$, and the earliest possible nonzero vanishing polynomial has degree $Q-D_*$.

Here row $H$ excludes the values $H(x)\in C_H$. The minimum is over lists of the prescribed sizes. The statement includes all common multiplicities by choosing the adjacent powers bracketing the common value subject to the field-size hypothesis. Compare [Jafari's forbidden-value formulation](https://hexagonmath.org/pdf/2612.04439) and the [Moore determinant obstruction](SharpCharacteristic.md).

## Proof

Take the Moore columns $(X_i^{q^{k+j}})_i$, $0\le j<n$, and multiply just column zero by
$$
                    \prod_H H^{m_H-q^k}.
$$
Every column satisfies the required divisibilities for the module in [Free arrangements](FreeArrangements.md), since $H$ has coefficients fixed by the $q$-power map. The determinant is a nonzero scalar times $\prod_H H^{m_H}$ by the Moore formula. Thus these are basis columns of precisely the displayed degrees. The forward rank formula there proves 1.

For arbitrary forbidden sets, any polynomial vanishing on the allowed points gives, on multiplication by $\prod_H\prod_{a\in C_H}(H-a)$, a polynomial vanishing on the whole field grid. Its leading part therefore belongs to the pure power ideal. Thus the highest-part ideal of the vanishing ideal is contained in the colon for 1. Comparing filtered dimensions proves 2.

Choose nested $\mathbb F_q$-subspaces $U\subset W\subseteq\mathbb F_Q$ of sizes $q^k,q^{k+1}$ and choose any $U\subseteq C_H\subseteq W$ of the prescribed sizes for every row. These subspaces exist since $Q>q^{k+n-1}$. For $V=U,W$ let $L_V(z)=\prod_{a\in V}(z-a)$, an $\mathbb F_q$-linear polynomial map. Lift column zero to
$$
 (L_U(X_i))_i\prod_H\prod_{a\in C_H\setminus U}(H-a).
$$
Lift column $j\ge1$ to $(L_W(X_i)^{q^{j-1}})_i$. Each column has the required highest part. Pairing with the row $H$ yields a multiple of $\prod_{a\in C_H}(H-a)$ in every case. Apply the filtered formula in Free arrangements for equality. The number of points follows by evaluating the series at one, since unrestricted polynomials give all functions on a finite field grid. Below $Q$ the homogeneous input has no truncation relations, so 1 and the attained rank formula give precisely the claimed first failure. $\square$

For equal sizes $m$ this describes a change in the controlling degree. It is $q^{k+n-1}$ until
$$
 (m-q^k)|\mathcal P|>q^{k+n-1}-q^k,
$$
and is $q^k+(m-q^k)|\mathcal P|$ thereafter. Thus merely multiplying the single-level failure loss by $m$ need not give the correct answer.
