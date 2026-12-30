# One-vertex detection with Sylow normalizers

Write $K=\operatorname{Aut}(X)$, where $X$ is a finite graph with optional vertex colors. Let $1\ne H\le K$ be nilpotent, and let $\pi$ be the set of prime divisors of $|H|$. Use $P$ for the Sylow $p$-subgroup of $H$. Throughout, equalities about unknown normalizers or centralizers are mathematical conditions. The [verification rules](Verification.md) give polynomial algorithms on specified domains.

## Theorem 1

Suppose $|\pi|\ge2$. Then $H=K$ if and only if both of the following hold.

1. For each $p\in\pi$, $N_K(P)=H$.
2. For each representative $x$ of an $H$-orbit, $C_K(H_x)x\subseteq Hx$.

In condition 2 one may use any of the [enlarged lists](OnePoint.md) for $H_x$, requiring that each listed centralizer preserve $Hx$ setwise. There is no requirement on the classes of the Sylow groups, including the Sylow 2-subgroup. There is no restriction on degrees of irreducible representations.

For a single prime the conclusion and the list alternatives still hold if the first condition includes any one of these additional hypotheses.

* $P$ is abelian.
* $p$ is odd and $N_K(Z(J(P)))=H$, with the convention of the [earlier normalizer argument](../NilpotentGroupRecognition/Hall.md).
* There is a nonidentity $z\in Z(P)$ with $C_K(z)=H$ and $z^K\cap P=\{z\}$.
* Conjugacy in $K$ of two elements of $P$ implies equality modulo $\Phi(P)=P^p[P,P]$.

In each case the hypotheses hold at equality whenever the stipulated group type is applicable. In the third alternative centralizer equality and isolation together already imply $N_K(P)=H$. For arbitrary nilpotent groups the [minimal overgroup theorem](Extension.md) gives a different criterion requiring only the normalizer of $H$ itself and additional tests on nonabelian Sylow groups.

## Normal complements for two or more primes

Assume condition 1. Each $P$ is Sylow in $K$, since its normalizer inside any strictly larger $p$-group would be strictly larger, contradicting $N_K(P)=H$.

Fix $p$ and choose any other prime $s\in\pi$ with Sylow subgroup $Q$ of $H$. For $A\le P$ and $g\in N_K(A)$, both $Q$ and $gQg^{-1}$ centralize $A$. They are Sylow $s$-subgroups of $C_K(A)$. Hence there is $c\in C_K(A)$ with $cg\in N_K(Q)=H$. Conjugation by $g$ on $A$ now agrees with that by the $p$-part of $cg$, since all other Sylow factors of $H$ centralize $P$. Thus $N_K(A)/C_K(A)$ is a $p$-group for every $A\le P$. By [Frobenius's normal complement theorem, Craven §1.2](https://assets.cambridge.org/97811070/05969/excerpt/9781107005969_excerpt.pdf#page=8), $K$ has a normal $p$-complement $T_p$.

Intersecting all $T_p$ gives $N\triangleleft K$ of order prime to $|H|$. In the map $K\to\prod_p K/T_p$, each $P$ fills precisely its own factor and maps trivially to the others. Hence $K=N\rtimes H$. This argument uses the presence of a second prime in an essential way.

## Single-prime alternatives

For abelian $P$ use Burnside's normal complement theorem. For the odd-prime condition on the Thompson subgroup use the Glauberman–Thompson theorem. Both are recorded in [Craven, Theorems 1.13 and 1.18](https://assets.cambridge.org/97811070/05969/excerpt/9781107005969_excerpt.pdf#page=9). Each gives the same decomposition.

For the third alternative, a normalizer of $P$ must fix $z$ by isolation. Thus $N_K(P)=H=P$ and $P$ is Sylow. The [generalized Glauberman theorem, Theorem 3.1](https://arxiv.org/pdf/1901.07048#page=4) makes $z$ central modulo $N=O_{p'}(K)$, the largest normal subgroup of order prime to $p$. The odd-prime version uses the classification of finite simple groups. Now $\langle z\rangle N$ is normal. For any $g\in K$, the conjugate of $\langle z\rangle$ by $g$ is Sylow in this subgroup and can be conjugated back by a member of $\langle z\rangle N$. This adjustment can be made in $N$, since the extra factor $\langle z\rangle$ normalizes itself. By isolation the adjusted element centralizes $z$. Thus $K=NC_K(z)=NH$.

Here is the precise transfer fact for the fourth alternative, also used in [the minimal overgroup argument](Extension.md). Let $P$ be Sylow in any finite group $G$. Suppose $G$-conjugate elements of $P$ agree modulo $\Phi(P)$. Choose representatives $t_i$ of the cosets $t_iP$ and write $g t_i=t_{g i}u_i(g)$ with $u_i(g)\in P$. The sum of the classes of $u_i(g)$ in $P/\Phi(P)$ defines a homomorphism by multiplying the equations and reindexing. For $g\in P$ each cycle of length $m$ on the cosets contributes the class of a conjugate of $g^m$ lying in $P$, hence that of $g^m$ itself. The restriction to $P$ is therefore multiplication by $[G:P]$ on this quotient, invertible modulo $p$. This gives

$$
           (G'G^p)\cap P=\Phi(P).
$$

By [Tate's transfer theorem, equivalence of (ii) and (iv) in Theorem 3.2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2D8C914CDC4E50919BF771D35D779620/S1446788714000834a.pdf/the-number-of-profinite-groups-with-a-specified-sylow-subgroup.pdf#page=6) with intermediate group $P$, we have $O^p(G)\cap P=1$. Here $O^p(G)$ is the smallest normal subgroup with $p$-group quotient. It is a normal $p$-complement. More generally the same conclusion holds if every homomorphism $P\to\mathbb F_p$ extends to $G$, since this gives the same intersection equality. Apply the result to $G=K$.

## Producing the translation

If $N\ne1$, choose any prime $q$ dividing $|N|$ and fix $p\in\pi$. The number of Sylow $q$-subgroups of $N$ is prime to $p$. Hence at least one, say $Q$, is invariant under $P$. If another were invariant, the set of elements of $N$ conjugating the first to the second would be $P$-invariant and have size $|N_N(Q)|$ prime to $p$. It would contain a $P$-fixed conjugator. Yet $C_N(P)=1$ by condition 1 and $N\cap H=1$. This proves uniqueness. Since $P$ is normal in $H$, $Q$ is invariant under $H$.

The elements of $Z(Q)$ of order dividing $q$ thus form a nontrivial elementary abelian $H$-invariant subgroup $R$ of $N$. It can be replaced by an irreducible $H$-submodule when needed. The [one-vertex lemma](OnePoint.md) contradicts condition 2, including its enlarged-list versions. Thus $N=1$. The converse is immediate since all centralizers in $K=H$ preserve every $H$-orbit. This construction needs no solvability assertion on $N$.

## Consequence for transitive colors

If every color is a single $H$-orbit, condition 2 is automatic. More generally one needs it only in colors with multiple $H$-orbits. The same applies to any fixed invariant vertex refinement. In particular if $|\pi|\ge2$ and $H$ is transitive on each color, the Sylow normalizer equalities **alone** imply $H=K$.

The first condition can sometimes be replaced by the joint equalities $N_K(P)=H$ for a specified set of Sylow subgroups together with direct Sylow order checks for the others. To see the exact scope, assume all $P$ are Sylow in $K$ and two distinct primes have the displayed normalizer equality. For every prime one of these two can serve as the other prime in the fusion proof. For the uniqueness argument choose one of these two. Thus the conclusion still holds. The criterion does not assume an algorithm for computing Sylow orders of the unknown group.
