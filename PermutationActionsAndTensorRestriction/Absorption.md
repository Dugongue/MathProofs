# Which direct factors can a supersolvable group absorb?

Write $\mu(G)$ for the least cardinality of a faithful finite $G$-set, allowing the empty set. Following [Easdown, Hendriksen and Saunders](https://www.maths.usyd.edu.au/u/pubs/publist/preprints/2016/easdown-21.pdf), say that $G$ absorbs $H$ if
$$
                         \mu(G\times H)=\mu(G).
$$

**Theorem.** For a finite group $H$ the following are equivalent.

1. Some supersolvable group absorbs $H$.
2. $H$ is abelian of odd order.
3. Some group $G=P\rtimes C_2$ absorbs $H$, where $P$ is nilpotent of odd order and class at most two.

In addition, for every supersolvable $G$ one has $\mu(G\times C_2^a)=\mu(G)+2a$.

The unrestricted absorber classification of Easdown, Hendriksen and Saunders, Theorem 4.1, permits subgroups of a product of an odd abelian group and generalized quaternion factors. We impose supersolvability on the absorber. In the construction the same involution suffices for arbitrarily many primes and arbitrarily large exponents and ranks.

## 1. Necessity

For supersolvable groups we use the orbit splitting proved in [Minimum faithful permutation actions, §3](Actions.md). Every action can be replaced at no greater degree, preserving its kernel on the socle, by one in which each stabilizer meets the socle in a hyperplane at a single prime and contains all its other prime parts. In particular faithfulness is preserved. Here the socle is the product of all minimal nontrivial normal subgroups, and in a supersolvable group these are normal prime lines.

The 2-part of the socle is central because $\mathbb F_2^\times=1$. Take such a normalized faithful action of $G\times C_2^a$, and let the 2-part of the socle of $G$ have dimension $d$. The 2-marks of the action, meaning the linear functionals defining those hyperplanes, must span a dual space of dimension $d+a$. On restriction to $G$ keep just $d$ of the 2-marked orbits whose functionals project to a basis, and keep all odd-marked orbits. The resulting $G$-action is faithful. Indeed the discarded orbits were trivial on the odd socle and centrality makes the basis test sufficient at two. Each discarded orbit saved at least two points. The reverse bound comes from adjoining disjoint two-point orbits. This proves the asserted equality.

An absorbed factor cannot contain an involution by monotonicity under subgroups. It has odd order by Cauchy's theorem, so it is abelian by the unrestricted classification cited above.

Finally every group as in 3 is supersolvable. On a nontrivial Sylow subgroup of $P$ take the elementary abelian subgroup of central elements killed by its prime. The involution preserves it and has an eigenline since the prime is odd. This gives a normal prime line. Iterate in the quotient, then use the final quotient of order two.

## 2. An odd prime construction

Fix an odd prime $p$, a positive integer $e$, and $d\ge2$. Work over $R=\mathbb Z/p^e$ with
$$
     Z=R^{d+1},\qquad
     \tau(z_0,z_1,\ldots,z_d)=(z_0,-z_1,\ldots,-z_d).
$$
Write $u_i$ for the coordinate forms. For each of the $2d$ forms $\ell=u_0\pm u_i$ with $1\le i\le d$, take a separate copy of the list of **all primitive vectors** in $\ker\ell$. A vector is primitive if its reduction modulo $p$ is nonzero. Write $v_j$ for the resulting list with repetitions, keeping the list labels as part of the indexing. The involution permutes these indices by sending $(\ell,v)$ to $(\ell\circ\tau,\tau v)$.

Let $V$ be the direct sum of one copy of $R^2$ for each index, and put
$$
 B(x,y)=\sum_j\det(x_j,y_j)v_j .
$$
Define $P_p=V\times Z$ by the product
$$
 (x,z)(y,w)=(x+y,z+w+B(x,y)/2).
$$
Bilinearity gives associativity and $B$ is the commutator pairing. The center is exactly $Z$, since each primitive vector has a unit coordinate and one can test a single plane at a time. Permuting the planes as above and acting by $\tau$ on $Z$ defines an automorphism of order two, also denoted $\tau$.

For a linear form $f:Z\to R$ set
$$
 w(f)=\sum_j\log_p |R f(v_j)|.
$$
On the primitive vectors in a single list, the contribution of any form whose restriction to that kernel is surjective is a common positive integer $C$. Indeed each kernel is free of rank $d$, primitive vectors there are precisely the ambient primitive vectors belonging to the kernel, and change of basis takes a surjection to a coordinate form. A primitive $f$ is surjective on a given kernel unless its reduction is proportional to the defining form modulo $p$. The $2d$ defining forms are projectively distinct modulo $p$. Therefore, writing $M=(2d-1)C$,
$$
 \begin{aligned}
 w(f)&\ge M &&\text{for every primitive } f,\\
 w(f)&\ge M+C &&\text{if its reduction is proportional to none of the listed forms},\\
 w(u_0\pm u_i)&=M .
 \end{aligned}
$$

## 3. The orbit cost

Suppose $L\le P_p$ meets $Z[p]=p^{e-1}Z$ in the kernel of a nonzero functional $\lambda$ under the identification $Z[p]\simeq\mathbb F_p^{d+1}$. Then
$$
                       [P_p:L]\ge p^{e+w(f)}
 \tag{1}
$$
for some primitive $f$ reducing to a nonzero multiple of $\lambda$.

Indeed $Z/(L\cap Z)$ has exponent $p^e$ because some $p^{e-1}z$ survives. Project onto a cyclic summand of order $p^e$. This gives a primitive $f$ killing $L\cap Z$, necessarily with the stated reduction, and the central index is at least $p^e$. The image of $L$ in $V$ is isotropic for $fB$. The radical quotient of this pairing has size $p^{2w(f)}$, by the two diagonal coordinates of each alternating plane. Every isotropic subgroup of the quotient has size at most $p^{w(f)}$. Indeed composing with a faithful additive character of $R$ identifies the quotient with its character dual, and the annihilator of a subgroup has size the order of the quotient divided by that subgroup's order. This proves (1).

For $f=u_0+u_i$, equality is attained. In each plane take arbitrary first coordinate and second coordinate annihilated by $f(v_j)$, and in the center use $\ker f$. The product rule gives a subgroup $L_i$, since these planes are jointly isotropic for $fB$. Its index in $P_p$ is
$$
                              m_p=p^{e+M}.
$$
Moreover $L_i$ is normal in $L_i Z$ and the quotient is naturally $R$ via $f$ on $Z$.

## 4. Combining primes with one involution

Choose any finite nonempty list of distinct odd primes with data $e_p,d_p$ as above. Take
$$
                  P=\prod_p P_p,\qquad G=P\rtimes\langle\tau\rangle
$$
using the simultaneous involution. Its socle is $\prod_p Z_p[p]$, with $Z_p$ denoting the center just constructed at $p$. Indeed a minimal normal subgroup in $P$ has prime order and is centralized by its Sylow group. Every minimal normal subgroup outside $P$ would commute with $P$, impossible because the involution acts nontrivially on the center. The center's elementary parts split into eigenlines.

Normalize any faithful action as in §1. Consider one orbit marked at $p$ with stabilizer $U$ and functional $\lambda$. Its index is at least $[P_p:U\cap P_p]$. If $\lambda$ is proportional to a listed form, the stabilizer lies in $P$, since its hyperplane is moved by the involution. Its index in $G$ is then at least $2m_p$ by (1). Otherwise (1) already gives index at least $p^C m_p>2m_p$. The negative eigenspace at $p$ has dimension $d_p$, and each functional and all its conjugates contribute at most one independent restriction there. Consequently
$$
                            \mu(G)\ge\sum_p 2 d_p m_p .
$$
Equality follows from the $d_p$ coset actions at $p$ using the subgroups $L_i$ times all other Sylow groups. The conjugate marks $u_0+u_i,u_0-u_i$ span the whole dual socle at $p$.

In fact $G$ absorbs
$$
                          A=\prod_p R_p^{d_p-1},
            \qquad R_p=\mathbb Z/p^{e_p}.
$$
To see this, in orbit $i$ extend the stabilizer to $G\times A$ as follows. On the selected Sylow factor use the subgroup of $L_i Z_p\times A$ defined by
$$
                           f(z)=a_i,\qquad (l z,a)\in L_i Z_p\times A ,
$$
where $a_i$ is the $i$-th coordinate of the $p$-part of $a$ for $i<d_p$, and is zero for $i=d_p$. Allow the other Sylow factors freely, with no involution in the stabilizer. This is well-defined by the quotient description above. Projection onto $A$ is surjective, and the intersection with $G$ is the old stabilizer. The degree is unchanged.

The socle of the direct product is the product of the socles, by projecting the normal prime lines to each factor. On the enlarged elementary socle each pair of marks is now $u_0\pm u_i-a_i^*$, using the corresponding coordinate form on $A[p]$ and setting the final one to zero. Differences recover every $u_i$ for $i\ge1$. The last sum recovers $u_0$, and the remaining sums recover every new coordinate, since two is invertible. Hence the extended action is faithful, proving absorption.

Every nontrivial odd abelian group embeds in such an $A$ by taking $e_p$ at least the exponent valuation and $d_p-1$ at least the number of cyclic factors at $p$. Restriction to the subgroup gives the required equality. For the trivial group the assertion is immediate. $\square$
