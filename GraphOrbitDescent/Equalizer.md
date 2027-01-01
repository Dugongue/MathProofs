# Coset intersection by successive equality tests

Let $G$ have a permutation quotient presentation. Write $\mathcal D_{r,h}(t)$ for the following hypothesis. There is a supplied series
$$
             1=K_0\le K_1\le\cdots\le K_r=K
$$
normal in $G$, with $G/K\in\mathcal C_h(t)$. Each $K_i/K_{i-1}$ belongs to $\widehat\Gamma_t$ and its conjugation image on each of its own chief factors has order at most $2^{t^2}$. Take $t\ge5$ and $r,h$ fixed. All logarithms are binary.

**Theorem 1.** Suppose complete string transport on explicit actions and complete affine point transport with permutation source are available for permutation quotients in $\mathcal D_{r,h}(t)$ with time bound
$$
                      2^{O_{r,h}(\log^2(t+2))}L^{O_{r,h}(1)}.
$$
Here $L$ includes the permutation cover, written action and, for affine calls, the prime and permutation source degree at value. Then the intersection of two cosets of arbitrary subgroups of $G$ can be computed with the same bound, returning emptiness or a representative and generators for the whole intersection subgroup. The only table algorithm used is $T_h$ for the top quotient as in [Tables](Tables.md).

We use right actions. Subgroups of permutation quotients and answers for them are represented by full preimages. A supplied series as above passes to a direct square by squaring each term, and to subgroups by intersection. For the bound in each layer, a direct product has a chief series using one coordinate at a time. Intersecting a chief series with a subgroup and refining gives a series of chief factors for that subgroup. The actions on these subfactors are subquotients of the corresponding original actions, so the order bound persists. All chief series give the same multiset up to equivariant isomorphism, by Jordan–Hölder with conjugation operators. Thus all subgroups of $G\times G$ used below satisfy the hypotheses of the two transport algorithms.

## 1. Equality in the top quotient

Write the two cosets as $H_1a_1,H_2a_2$ and let bars denote images modulo $K$. Use $T_h$ in $G/K$ on two individually fixed rows. In row $i$ use the type specifying $\overline H_i$, with source record $\overline H_i$ and target $\overline H_i\overline a_i$. A single right multiplier works precisely when it lies in the intersection of the two projected cosets. Reject if empty, otherwise obtain one common image and generators of $\overline H_1\cap\overline H_2$.

Lift the common image separately to $d_i\in H_i a_i$, by lifting its product with $\overline a_i^{-1}$ into $H_i$ and then multiplying by $a_i$. All pairs from the prescribed cosets that are equal modulo $K$ now form
$$
              B(d_1,d_2),\qquad
              B=\{(p,q)\in H_1\times H_2:\bar p=\bar q\}.
$$
Generate $B$ by lifting every generator of the intersection simultaneously to both subgroups and adjoining the two separate kernels. Quotient kernels, membership words and lifts use the permutation group algorithms of [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). No intersection algorithm for arbitrary subgroups of $G$ has been presumed.

## 2. A single step of equality

Take a descending $G$-chief series from $K$ to $1$. At a step $M>M'$ put $E=M/M'$ and maintain a coset $B(d_1,d_2)$ of exactly the pairs equal modulo $M$. Thus $B$ consists of all $(p,q)\in H_1\times H_2$ equal modulo $M$, and $d_1,d_2$ are equal modulo $M$. Set
$$
                             z=d_1d_2^{-1}\bmod M'\ \in E.
$$
Equality at the new level is equivalent to
$$
             p d_1\equiv q d_2\pmod{M'}
                     \quad\Longleftrightarrow\quad
             p^{-1}q\equiv z\pmod{M'}.
$$
There is a right action of $B$ on $E$ by $x\mapsto p^{-1}xq\bmod M'$, well defined by the congruence and normality. We need transport of the identity to $z$. Its source stabilizer consists of precisely the pairs equal modulo $M'$. Given the transporter $B'(u,v)$, update to $B'(u d_1,v d_2)$. Failure is final.

**Abelian case.** The factor $E$ is elementary abelian. Its action is affine with linear part conjugation by $p$ and translation $p^{-1}q\bmod M'$. Use the assumed affine algorithm. The linear permutation source is the section given by the preimages of $M,M'$ in the permutation cover of $G$, acted on through the first projection of $B$. Equivalently in the double cover take those preimages on the first copy and the trivial group on the second. They are normal in the double cover, and the denominator acts trivially on their section. Restrict to the preimage of $B$. The prime divides the order of the original cover and hence is at most its permutation degree. Coordinates in the elementary abelian section use a basis obtained by membership modulo $M'$ and membership words in that basis with generators of the denominator.

**Nonabelian case.** Here $E=T^j$ for a nonabelian simple group $T$ embedding in $S_t$, since $E$ is a section of $K\in\widehat\Gamma_t$. The number $j$ need not be bounded in terms of $t$. Use [Ye, Chapter 2, final lemma](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) on the simple factors, with its common identifications and faithful action on at most $3t\log t$ letters per factor. These are sections of the permutation quotient $K$ in the sense of the presentation in that chapter. The original cover itself need not have small composition factors. The compact action represents all the induced factor isomorphisms, including conjugations from the ambient group, by compatible letter bijections. We need no enumeration of $E$ or of its automorphisms.

Let $\gamma(g)$ be the permutation of the joint letter set $Y$ induced by $a\mapsto g^{-1}ag$ on $E$, for $g\in G$. In right-action notation $\gamma$ is a homomorphism. On $M$ it factors through a map $\iota:E\to\operatorname{Sym}(Y)$, injective since $E$ is centerless. For $(p,q)\in B$ we have
$$
               \iota(p^{-1}xq\bmod M')
                      =\gamma(p)^{-1}\iota(x)\gamma(q).
$$
Indeed one may lift $x$ to $M$ and take conjugation on $E$ by the product, which again lies in $M$. This formula includes the full displacement $p^{-1}q$, even when the two conjugations differ.

Use the assumed string algorithm on $Y\times Y$ with $(p,q)$ acting by $\gamma(p),\gamma(q)$ on the respective coordinates. Compare the indicator of the diagonal with the indicator of the graph of $\iota(z)$. A graph of a permutation $u$ is carried to the graph of $\gamma(p)^{-1}u\gamma(q)$. The displayed formula and injectivity give exactly the required transporter, including its full stabilizer in $B$. The letter count is at most $3jt\log t$, with $j\le\log|G|$.

## 3. Completion and cost

At the last level every surviving pair is diagonal, so projection to one coordinate returns the full intersection of the original cosets. At every step the new subgroup and its representative are given on the same double cover. For a quotient the full preimage of the diagonal can include unequal lifts, which represent equal elements. Projection still yields the entire required preimage because the two coordinate denominators are included independently.

Chief series, direct simple factors and induced isomorphisms are obtained by the cited quotient and compact-action algorithms. There are at most $\log |G|$ steps. Recompress generators on the fixed cover after each one. Each auxiliary domain and source has size polynomial in $t+L$, and the parameter-dependent calls occur sequentially. This gives the asserted bound. $\square$
