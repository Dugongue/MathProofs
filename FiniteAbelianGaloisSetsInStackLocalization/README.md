# Finite abelian Galois sets after stack localization

Let $E/F$ be finite Galois with abelian group $G$ in characteristic zero. Let $\rho$ send finite $G$-sets in the Burnside ring $\mathcal B(G)$ to the associated finite étale schemes in $K_0(\mathrm{Var}_F)$, and write $m_H$ for the fixed point marks.

**Theorem.** For $z\in\mathcal B(G)$ the following are equivalent.

1. $\rho(z)$ vanishes in the Grothendieck ring of stacks over $F$.
2. It vanishes in the dimension completion of $K_0(\mathrm{Var}_F)[\mathbb L^{-1}]$.
3. $m_H(z)=0$ whenever all but at most one Sylow subgroup of $H$ are cyclic.
4. $z$ is an integral sum of inductions of inflations of products $\Phi_p\boxtimes\Phi_q$ for distinct primes $p,q$. Here the subquotient is $D_p\times D_q$ for $D_p=(\mathbf Z/p)^2$, with
$$
 \Phi_p=[D_p/1]-\sum_{|L|=p}[D_p/L]+p[\ast].
$$

Moreover, for every $z$ in this Burnside ring,
$$
 \rho(z)=0\text{ after inverting }\mathbb L
 \quad\Longleftrightarrow\quad
 \mathbb L\rho(z)=0\text{ before inverting }\mathbb L.
$$
This criterion leaves open whether conditions 1–4 imply either side.

## From stacks to marks

The stack ring maps to the dimension completion since the affine line and all $\mathbb L^j-1$ for $j>0$ become invertible there. We use [Ekedahl's stack localization theorem](https://arxiv.org/abs/0903.3143).

Fix a prime $p$. On smooth projective $X/F$ and $j\ge 0$ take
$$
 [X]\mathbb L^{-j}\longmapsto
 [H^{2j}_{\rm et}(X_{\bar F},\mathbf F_p)(j)]
$$
in the split Grothendieck group of finite dimensional continuous $\mathbf F_p$-representations of the absolute Galois group. For fixed $j$ this defines an additive map on the numerator by [Bittner's presentation](https://arxiv.org/abs/math/0111062) and the equivariant cohomology blowup and projective bundle decompositions. The summands are actual direct summands with these coefficients, by the usual pullback, hyperplane and Gysin maps. The projective line formula shows that multiplying the numerator by $\mathbb L$ and raising $j$ by one has no effect. Thus the maps agree on the localization. They vanish on terms of strictly negative virtual dimension by the cohomological dimension bound, since resolution and induction on the boundary express each variety using smooth projectives of no larger dimension. Hence the map factors through the quotient by the negative part of the dimension filtration and so extends to the completion.

Write $z=[S]-[T]$. Vanishing gives isomorphic permutation modules $\mathbf F_p[S]$ and $\mathbf F_p[T]$ by Krull–Schmidt. A stable isomorphism uses only finitely many representations, which factor through a common finite quotient. The resulting isomorphism of permutation modules is $G$-linear by surjectivity onto $G$.

For any $p$-subgroup $P$, take invariants modulo sums of traces from proper subgroups of $P$. On a permutation module this leaves exactly the module on $P$-fixed points, since sums on nonsingleton orbits are traces and traces have zero coefficient on singleton orbits. The construction is $G$-equivariant by commutativity. Hence $\mathbf F_p[S^P]\simeq \mathbf F_p[T^P]$. An element $c$ of order prime to $p$ then has equally many fixed points on these sets as an integer. Indeed lift its eigenvalues from the roots of unity of its order over $\overline{\mathbf F}_p$ to complex roots using one group isomorphism. Each cycle contributes the sum of the roots of its cycle length, zero except for singletons. This gives equality of marks for $P\times\langle c\rangle$, precisely the required family as $p$ varies.

## Decomposition of the kernel

Write $G=\prod P_p$ as a product of Sylow groups. Every subgroup is a product of subgroups of the factors, so $\mathcal B(G)=\bigotimes\mathcal B(P_p)$ over $\mathbf Z$. Put $K_p$ equal to the kernel of the cyclic marks on the $p$-factor. It is a direct summand of the underlying abelian group since the quotient is free. Split each factor as $K_p\oplus C_p$. Joint marks on the whole $p$-factor and cyclic marks on all other factors have common kernel precisely the summands with some $K_q$ for $q\ne p$. Indeed the remaining tensor product maps injectively by injectivity of all marks on $\mathcal B(P_p)$ and cyclic marks on each $C_q$, using freeness. Intersecting these kernels over $p$ leaves exactly the summands with at least two kernel factors. The trivial group case follows directly.

For an abelian $p$-group $P$, the group of cyclic-mark relations is generated integrally by $\Phi_p$ on subquotients, inflated and induced. If $P/H$ is noncyclic choose $H\le J\le P$ with $J/H\simeq D_p$. The inflated and induced relation eliminates $[P/H]$ in favor of terms with strictly larger stabilizers. This leaves only cyclic quotients. Their complex permutation characters are independent, since each lists all characters trivial on the stabilizer, and a character with kernel exactly that stabilizer exists. Ordering by inclusion gives a triangular test. A cyclic-mark relation has zero character, proving the assertion. This is the abelian case of the theory of [Brauer relations](https://ems.press/content/serial-article-files/32073). Tensoring two such generators with transitive sets on the remaining factors gives exactly the inductions of inflations in condition 4. Conversely each of these generators has the stated vanishing marks.

## Annihilating the generators

Use the [permutation torus calculation](../AbelianClassesKilledByStackLocalization/) with $2,3$ replaced by $p,q$. Here are all the parameters and the argument. Put $r=\Phi_p\boxtimes\Phi_q=[S]-[T]$, using positive and negative parts as in that calculation. The two sets have size $N=2p(p+1)q(q+1)$. The line-incidence maps become invertible over $\mathbf Z[1/p]$ and $\mathbf Z[1/q]$ respectively, so the same two-by-two Bézout matrix gives an integral isomorphism of their permutation lattices. The tori twisted by the corresponding torsor are therefore isomorphic.

The associated torus polynomials satisfy $Q_T-Q_S=P(t)r$ by injectivity of marks. Indeed the sets agree on restriction to every proper subgroup, the full mark of $r$ is $pq$, and its regular orbit coefficient is one. Both sets have $2(p+1)(q+1)$ orbits under the full group, and $S$ has $pq$ fixed points while $T$ has none. Thus the difference of the products of $t^{|O|}-1$ over full-group orbits has coefficient $pq$ both in degree $1$ and in degree $N-1$, and zero constant term. This gives a monic $P$ of degree $h=N-1$ with $P(t)=t+t^2 B(t)$. The torus identity gives $P(\mathbb L)\rho(r)=0$.

The logarithmic derivative of the Kapranov series in degrees $1+pqj$ acts as the identity on finite sets for this group, since their subgroup orbit sizes divide $p^2q^2$. It substitutes $\mathbb L^{1+pqj}$ for $\mathbb L$ in the relation, by the affine-line identity. For $0\le j\le h$ combine the resulting relations with the coefficients of $\prod_{i=0}^{h-1}(z-\mathbb L^{pqi})$ in degree $j$. The surviving term is
$$
 \mathbb L^h\prod_{i=0}^{h-1}(\mathbb L^{pqh}-\mathbb L^{pqi})\rho(r)=0.
$$
Every factor is a unit in the stack ring, proving the desired vanishing.

Inflation just uses the torsor for the quotient group. For induction from a subgroup, do the calculation over its fixed field, then forget the structure map to that field. This is additive and commutes with multiplication by polynomials in the affine line, so both polynomial annihilators persist. This proves condition 1 from condition 4.

Finally if $\rho(z)$ vanishes after inverting $\mathbb L$ then condition 1 holds. For each summand in condition 4 we have an annihilator $t(1+tB_i(t))$. Thus $t\prod_i(1+tB_i(t))$ annihilates their sum upon evaluation at $\mathbb L$. It follows that $\mathbb L\rho(z)$ is a polynomial multiple of $\mathbb L^a\rho(z)$ for every $a\ge1$. Some such power is zero, proving the criterion. The converse is immediate.

**Status.** Written proof without formal verification.
