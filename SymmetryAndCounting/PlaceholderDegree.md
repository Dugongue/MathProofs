# Exact placeholder degree in symmetric IPS

Let $k$ be any field, $G$ a finite group permuting the variables $X$ and the index set $I$ of a finite list of polynomials $f_i\in k[X]$, with $g f_i=f_{gi}$. Assume these polynomials have no common zero over $\bar k$. Use the ideal proof system of Grochow and Pitassi with [the symmetry convention of Dawar, Grädel, Kullmann and Pago, Definition 4](https://arxiv.org/pdf/2504.16820#page=8). A certificate is a polynomial computed by a symmetric circuit with

$$
C(X,0)=0,\qquad C(X,(f_i(X))_i)=1.
$$

The action on placeholders is $gY_i=Y_{gi}$. We minimize the **total degree in the placeholders** $Y$, with no bound on circuit size or degree in $X$. At this level one can work with invariant polynomials. A symmetric circuit gives an invariant polynomial, and the full monomial expansion of an invariant polynomial gives a symmetric circuit by permuting the monomials and their factors, using the same coefficient on each orbit.

## Fixed point criterion

In characteristic $p>0$ let $P$ range over all $p$-subgroups of $G$. In characteristic zero use just the trivial subgroup. For each point $a\in\bar k^X$ fixed by $P$, put

$$
d(P,a)=\min_{i\,:\,f_i(a)\ne0}|P i|.
$$

**Theorem.** The minimum placeholder degree equals

$$
D=\max_{P,\ a\in(\bar k^X)^P} d(P,a).
$$

It can be attained with a certificate multilinear in $Y$. In particular it is a power of $p$ in positive characteristic and is one in characteristic zero. Equivalently, degree at most $b$ is possible exactly when, on every such fixed subspace, the equations in orbits of size at most $b$ already have no common zero. For degree one this tests only the individually fixed equations on each subspace.

This extends the obstruction in [Example 6 of Dawar et al.](https://arxiv.org/pdf/2504.16820#page=9) to a necessary and sufficient condition. All statements concern the polynomial identities themselves, over finite fields as well as infinite ones.

### Necessity

At $a$, expand $C(a,Y)$ into monomials. Coefficients are constant on $P$-orbits. The tuple $(f_i(a))_i$ is $P$-fixed, so each orbit of more than one monomial contributes zero at that tuple in characteristic $p$. In characteristic zero there are no such orbits to consider. The constant term is zero. Thus some nonconstant $P$-fixed monomial survives. Its support contains a whole orbit of violated equations, which costs at least $d(P,a)$ in degree.

### Sufficiency

First work over $\bar k$. For each point $a$, let $H=G_a$ and choose a Sylow $p$-subgroup $P$ of $H$ in positive characteristic, or $P=1$ in characteristic zero. Choose an orbit $O$ as in the minimum defining $d(P,a)$. The product $M=\prod_{i\in O}Y_i$ is $P$-invariant. There is a polynomial $h$ equal to one at $a$ and zero on $Ga\setminus\{a\}$. For each other point use an affine factor in a coordinate distinguishing it from $a$ and multiply the normalized factors. Replace $h$ by $\prod_{s\in P}s h$ to make it $P$-invariant with the same values on $Ga$.

Take the transfer

$$
T_a(X,Y)=\sum_{gP\in G/P} g(h M).
$$

It is invariant, has zero constant term in $Y$, and is multilinear in $Y$ of degree at most $D$. At $(a,f(a))$ the only contributing cosets lie in $H$, all contributing the same nonzero value. Their number $[H:P]$ is nonzero in the field. Hence $u_a=T_a(X,f(X))$ does not vanish at $a$.

The $u_a$ have no common zero, so by the Nullstellensatz they generate the unit ideal of $R=\bar k[X]$. They also generate the unit ideal in $R^G$. Indeed $R$ is integral over $R^G$ by the monic orbit polynomials $\prod_{g\in G}(t-gv)$ for $v\in R$. A maximal ideal containing all the $u_a$ in $R^G$ would lift by lying over to a prime of $R$ containing them, a contradiction. Choose a finite identity $\sum_j b_j u_{a_j}=1$ with invariant $b_j$. Then $\sum_j b_j T_{a_j}$ is the desired certificate.

Finally, apply a $k$-linear functional $\bar k\to k$ taking one to one to the coefficients. This preserves invariance, multilinearity and both identities, since the substituted polynomials are defined over $k$. This proves the theorem.

## Exact answer for the pigeonhole equations

For $N>m\ge1$ take [the pigeonhole system of Definition 19](https://arxiv.org/pdf/2504.16820#page=15) with $N$ pigeons, $m$ holes, and the full independent action $S_N\times S_m$. The equations are

$$
\sum_j x_{ij}-1=0,\qquad
x_{ij}x_{i'j}=0\quad(i<i'),\qquad x_{ij}^2-x_{ij}=0.
$$

The equations indexed by pairs here are unordered. Omitting the Boolean equations gives the same answer. Even without them, each row needs a nonzero entry and different rows must have disjoint supports.

**Corollary.** In characteristic $p>0$ the optimal placeholder degree is

$$
q=\max\{p^e\mid e\ge0,\quad N\bmod p^e\le m\}.
$$

For $N=m+1$ it is the largest power of $p$ at most $N$. Thus in each fixed positive characteristic the degree for one excess pigeon is linear in $N$.

For the lower bound set $r=N\bmod q$. Assign $r$ pigeons to distinct holes and leave all other entries zero. Partition the remaining pigeons into blocks of size $q$. Use the group generated by a cycle on each block. The only violations are the empty rows, in orbits of size $q$. The criterion applies.

For the upper bound fix a $p$-subgroup $P$ and a fixed matrix over $\bar k$. Call a row small if its orbit has size at most $q$. The other orbits have sizes divisible by $pq$, so the number of small rows is at least $N\bmod (pq)>m$. We may assume the small rows sum to one, since otherwise there is a small orbit of violations.

For each small row $i$, its stabilizer $P_i$ acts on the columns, and the entries in the row are constant on these orbits. Every nonsingleton orbit contributes zero to the row sum. There is a column fixed by $P_i$ with a nonzero entry. Choosing one for each row-orbit representative and transporting gives an equivariant map from the small rows to the columns, always choosing a nonzero entry.

Some fiber over a column $j$ has at least two rows. Write $P_j$ for the stabilizer of the column. If every row in this fiber is fixed by $P_j$, any two give a violated collision equation of orbit size at most $[P:P_j]\le q$. Otherwise take a row $i$ in a nontrivial $P_j$-orbit there. The group $P_i$ is contained in $P_j$ by equivariance. Its action on this row orbit has a number of fixed points divisible by $p$, since the total size is divisible by $p$ and each nontrivial $P_i$-orbit has size divisible by $p$. It fixes $i$, so it fixes a second row $i'$ in the same fiber. The violated equation on $i,i',j$ now has orbit size at most $[P:P_i]\le q$. This proves the upper bound in both systems.

For example a symmetric linear certificate exists in positive characteristic precisely when $N\bmod p>m$. The criterion distinguishes existence from size. Its transfer argument makes no assertion of polynomial circuit size.
