# Polynomial-time comparison with one field multiplier on typical tensors

**Research draft.** Fix $k=\mathbb F_q$. For two matrix pencils $T,B:k^n\to M_n(k)$ compare all invertible triples
$$
                  P T(x)= B(fx) Q
$$
over $k$. In this paper a field structure of degree $n$ on each label space is supplied and $f$ must be linear between these field lines. This includes the coset of a Singer torus after identifying the target field line with the source by a given map.

**Theorem.** There is a deterministic polynomial-time source test. For a uniform source, outside probability $q^{-\Omega_q(n^2)}$, it accepts for **every** presentation and **every** such field structure. On acceptance all solutions to every target are listed exactly in deterministic polynomial time. Including the exceptional cases, there is an exact polynomial-space algorithm of polynomial mean bit time, with the same simultaneous quantifiers. The mean conclusion extends to any fixed multiplicity $m$ of the field action using [Repeated factors](Repeated.md).

The earlier [two-copy argument](../TensorSingerSearch/Blowup.md) handles more general diagonal scalings. Here a single unknown field element makes it possible to use just five consecutive Frobenius conjugates. We also give a probability estimate for shorter field orbits that will be useful for [partial constraints](Factor.md). All statements concern supplied constraints.

## 1. A rank gap for three conjugates

Take $E=\mathbb F_{q^d}$ with $C_q\le d\le n$ for a sufficiently large constant $C_q$, put $Q_0=q^d$ and write $F$ for entrywise $q$-power Frobenius. Put $K=\lfloor n/40\rfloor$. For an $n$-square uniform matrix $M$ over $E$ we first show that outside probability $Q_0^{-\Omega(n^2)}$, there are no two $s$-spaces $U,W$ over $E$ such that
$$
               M U,\ F(M)U,\ F^2(M)U\ \subseteq W,
               \qquad K<s<n-K.
$$
By transposing and using annihilators take $a=s\le n/2$ and $b=n-a$. Set $U_i=F^{-i}U$, $W_i=F^{-i}W$ and $V_i=W_i^\perp$ in the dual. We need $M U_i\subseteq W_i$. The linear constraints on $M$ have rank the dimension of the sum of the spaces $U_i\otimes V_i$.

Consider first $i=0,j$ for $j=1$ or $2$, and put
$$
          \delta=\dim(U_0+U_j)-a,\qquad
          \gamma=\dim(W_0+W_j)-a .
$$
The same increment $\gamma$ holds for $V_0,V_j$ relative to $b$. The two spaces of constraints intersect in $(U_0\cap U_j)\otimes(V_0\cap V_j)$ by adapted bases. The rank of the combined constraints is
$$
                     ab+b\delta+a\gamma-\delta\gamma.
$$
To count $U$ take a coordinate chart where $U$ is a graph with matrix $Y$ of size $b$ by $a$. Then $F^jY-Y$ has rank $\delta$. The number of choices for $U$ is at most
$$
               2^n\cdot 4 Q_0^{\delta(n-\delta)} q^{jab}.
$$
Indeed choose a chart, an image of dimension $\delta$, and a map into it. Each entry then has at most $q^j$ preimages under the difference operator. The same estimate applies to $W$ with $\gamma$. Subtracting the two main exponents from the rank leaves
$$
    ab+b\delta+a\gamma-\delta\gamma
          -\delta(n-\delta)-\gamma(n-\gamma)
      =(a-\gamma)(b-\delta)+(\delta-\gamma)^2 .
      \tag{1}
$$
If either pair gives at least $a^2/16$, this suffices. Indeed the losses in the exponents are at most $4ab/d+O(n)$ and $a>n/40$, so choosing $C_q$ large leaves a fixed positive multiple of $n^2$.

Otherwise for each pair both increments exceed $a/2$. If one were at most $a/2$, the squared term would force the other below $3a/4$, and the product would exceed $a^2/16$. Now take the first two constraints and project the third modulo $U_0$ in the first factor and modulo $V_1$ in the second. The first two project to zero and the third has image dimension
$$
       \big(\dim(U_2+U_0)-a\big)\big(\dim(V_2+V_1)-b\big)>a^2/4,
$$
using Frobenius invariance of the increment between consecutive indices. Adding this to the nonnegative surplus (1) for $j=1$ proves the same estimate. The polynomial number of choices of dimensions and increments is harmless.

## 2. Four conjugates force endomorphisms close to scalars

Let $J$ be the algebra of pairs $(R,S)$ intertwining the three matrices of §1, so $R F^i(M)=F^i(M)S$ for $0\le i\le2$. As in [Repeated factors, §§2 and 4](Repeated.md), the exclusion just proved gives the following rank gap for $J$ and $FJ$. Both ranks are at most $K$ or both are at least $n-K$. In fact images give a forbidden pair of spaces if the domain rank is at least the range rank and an intermediate dimension lies between them. In the other ordering use kernels. The small pairs form an ideal with finite field quotient by the power argument there.

For the four matrices through $F^3(M)$ the algebra is $J\cap FJ$. We claim that, still outside probability $Q_0^{-\Omega(n^2)}$, every pair in it differs from a common scalar pair by ranks at most $K$. The primary decomposition and power argument of [Repeated factors, §2](Repeated.md) gives this unless there is a nonlinear dominant factor. In that case the construction of §4 there gives a semisimple pair $(R,S)$, zero off two summands of dimensions at least $n-K$, with a common irreducible dominant polynomial $\phi$ of degree $e\ge2$ and a polynomial $f$ over $E$ injective on the roots of $z\phi(z)$. For $X=R,S$ one has
$$
          X\phi(X)=0,\qquad FX-f(X)=Z_X,\qquad
          \operatorname{rank}Z_X\le K .
$$
Here $\deg f\le e$. The common field quotient in that argument is the quotient of $FJ$, containing the images of the semisimple pair and its Frobenius.

For a bound valid even at large **constant** $d$, we count using equations of bounded degree. Fix $\phi,f,Z_X$ and a diagonal matrix $\Lambda$ of the eigenvalues with multiplicity, in a splitting field. In the $2n^2$ entries of $X,A$ impose
$$
        XA=A\Lambda,\qquad (FX-Z_X)A=A f(\Lambda).
$$
Require $A$ invertible. In each group of columns of $A$ for one eigenvalue, specify a set of rows on which this group is the identity matrix. Every admissible $X$ has such an eigenbasis in some chart. The number of charts is at most $2^{n^2}$, and at most $(n+1)^n$ lists of eigenvalues suffice.

At a solution write $H=A^{-1}\dot A$ and $Y=A^{-1}\dot X A$. Differentiation gives $Y=H\Lambda-\Lambda H$ and $f(\Lambda)H=Hf(\Lambda)$ since $FX$ has zero derivative. Thus $H$ is block diagonal by eigenvalue, and the pinned identity rows force all its blocks to vanish. Hence $Y=0$. The simple-zero bound of [Repeated factors, §3](Repeated.md) over the splitting field gives at most $(q+2)^{2n^2}$ solutions per chart. The argument only uses simple zeros, so singular solutions with $A$ noninvertible do not affect it.

Counting the two errors by rank factorization and the polynomial choices shows that the total number of pairs to consider is at most
$$
             Q_0^{4nK+O_q(n^2/d+n)}.
$$
For each pair, $RM=MS$ imposes at least $(n-K)^2(1-1/e)$ conditions on the uniform $M$, by extension-linearity on the dominant summands. Since $4nK\le n^2/10$ and $e\ge2$, increasing $C_q$ proves the claim.

## 3. Simultaneous use on a ground pencil

For **every** vector $v\in E^n$ whose entries span $E$ over $k$, the random matrix $T(v)$ is uniform over $E$, entry by entry. So is $M=F(T(v))$. The probability that $T(v)$ has rank at most $2K$ is at most $4Q_0^{-(n-2K)^2}$. Taking a union over at most $Q_0^n$ choices of $v$ in the estimates of §§1–2 and this rank estimate gives, except with probability $Q_0^{-\Omega_q(n^2)}$, both conclusions simultaneously.

* $T(v)$ has rank greater than $2K$.
* Every pair intertwining $T(F^i v)$ for $1\le i\le4$ differs from a common scalar by ranks at most $K$.

These conclusions persist under changes of ground bases. They hold for every $C_q\le d\le n$ simultaneously with exceptional probability $q^{-\Omega_q(n^2)}$.

Now let $d=n$ and select the first simultaneous eigenvector $v$ for the source field action as in [Repeated factors, §1](Repeated.md). Its conjugates form a basis and therefore its coordinates span $E$ over $k$. Choose the corresponding target vector $w$. The desired maps have $f(v)=\alpha w$ and $f(F^i v)=\alpha^{q^i} F^i w$.

Apply the source test and search of [Repeated factors, §§5–6](Repeated.md) with $m=1$ and $b=4$. Explicitly, use the matrix of the linear equations in $(P,Q)$
$$
             P T(F^i v)-\alpha^{q^i} B(F^i w)Q=0,
                     \qquad 0\le i\le4 .
$$
At the source identity the derivative in a direction $\Delta$ applied to $(I,I)$ has only the first component $-\Delta T(v)$. If this lies in the image of the displayed linear system at the identity, the realizing pair intertwines the last four matrices. Its first component then has rank at most $2K$. This forces $\Delta=0$ by the two conclusions above. Test this implication and that the full ground endomorphism space consists of scalars by elimination. The latter fails with probability $q^{-\Omega(n^2)}$ by [Repeated factors, §1](Repeated.md).

At every genuine solution the corresponding rank minors have a nonzero differential by the same transport argument as in that paper. The polynomial-size chart family there and univariate root finding recover every candidate in polynomial time. Verification on the full ground pencil is exact and lists every scalar multiple. This proves the claimed source test and search.

## 4. Including the exceptional inputs

For multiplicity $m$ fixed, $d=n/m$, there are at most $q^{mn}$ label maps to try by enumerating $m$ by $m$ matrices over the field of degree $d$. On a source decline use the ground-pair enumeration of [Diagonal parameters, §3](../TensorSingerSearch/Torus.md), costing at most
$$
                q^{mn}|\mathcal E(T)|\operatorname{poly}_{q,m}(n)
$$
in polynomial space, where $\mathcal E(T)$ is the full ground endomorphism space. Its expected cardinality in excess of $q$ is $q^{-\Omega(n^2)}$ there. The probability of any decline is $q^{-\Omega_{q,m}(n^2)}$ by §3 for $m=1$ and by [Repeated factors](Repeated.md) otherwise. Both quantities are controlled simultaneously under presentation changes. Thus even with arbitrary target and constraints the mean charge of completion is negligible. This proves the total mean assertion. $\square$
