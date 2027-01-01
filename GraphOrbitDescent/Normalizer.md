# Transitive subgroups and their normalizers

Write $F(G)$ for the Fitting subgroup of $G$ and take all logarithms to base two. Define
$$
                         f_n(b)=b^2+\log n+(\log n)^2.
$$

**Theorem 1.** Suppose $N\le\operatorname{Sym}(\Omega)$ is transitive of degree $n\ge1$ and $\log[N:F(N)]\le b$. For every $D\le N_{\operatorname{Sym}(\Omega)}(N)$,
$$
                             \log[D:F(D)]\le f_n(b).
$$
No restrictions on the primes or the composition factors of $D$ are needed.

## 1. A transitive nilpotent group

First let $P$ be transitive and nilpotent on a set of size $m$, and let $Y$ normalize $P$. Then
$$
                        \log[Y:F(Y)]\le(\log m)^2.
$$
This is the unrestricted linear version of [String, Lemma 2](String.md). We recall the argument.

Identify the set with the product of the prime coordinates, taking for the $p$-coordinate the orbits of the product of the other Sylow subgroups. This is a bijection since each point stabilizer in $P$ is the product of its Sylow intersections, by taking powers. The coordinate relations are invariant under $Y$. On each coordinate, of size $m_p$, the image of $Y$ normalizes a transitive $p$-group.

On this coordinate repeatedly partition by the orbits of the order-dividing-$p$ subgroup of the center of the current transitive $p$-group, each time passing to the faithful action on the partition. Stop at one point. Each chosen characteristic elementary abelian subgroup acts freely, as a central element fixing a point would fix the whole transitive set. Write the dimensions of these subgroups as $a_i$. Thus $\prod_i p^{a_i}=m_p$.

At each level the coordinate image of $Y$ acts by conjugation on the indicated elementary abelian subgroup. The common kernel of these linear actions is a $p$-group. Indeed once the parent blocks of a level are fixed, on the children of any parent the kernel centralizes a regular elementary abelian group and so acts by translations. The successive kernels down the tree therefore have $p$-group factors. The index of the linear kernel is at most
$$
                   \prod_i|\operatorname{GL}_{a_i}(p)|
                         \le p^{\sum_i a_i^2}.
$$
Its logarithm is at most $(\log m_p)^2$. Take the common preimage of all these kernels in $Y$. It is normal and embeds into a product of $p$-groups for the different primes, hence is nilpotent. Summing the bounds proves the assertion.

## 2. Proof of Theorem 1

We may replace $D$ by $DN$. Indeed if $D\le D'$ then $D\cap F(D')\le F(D)$, so the Fitting index cannot increase on restriction. Assume henceforth $N\le D$ and put $F=F(N)$.

Let $\mathcal B$ be the set of $F$-orbits. Conjugation gives an action of $D$ on $N/F$. The kernel $D_1$ has index at most $2^{b^2}$, since a group of order at most $2^b$ has a generating set of size at most $b$ by successive subgroup growth. On $\mathcal B$ the image of $D_1$ centralizes the transitive image of $N$, since $F$ fixes all blocks. This centralizer has size at most $|\mathcal B|$ as the image of one point determines the whole commuting permutation. Let $D_0$ be the kernel on $\mathcal B$ inside $D_1$. Then
$$
                F\le D_0\trianglelefteq D,\qquad
                [D:D_0]\le 2^{b^2}n .
$$

Fix a single block $\Delta\in\mathcal B$. The image $D_0^\Delta$ normalizes the transitive nilpotent group $F^\Delta$. Let $W$ be the preimage in $D_0$ of $F(D_0^\Delta)$. It contains $F$, is normal in $D_0$, and by Section 1 satisfies
$$
                   \log[D_0:W]\le(\log|\Delta|)^2.
$$
This one block suffices. If $y\in N$ and $w\in W$, then $ywy^{-1}w^{-1}\in F$ since $w$ acts trivially on $N/F$. Consequently $yWy^{-1}=W$. Transitivity of $N$ shows that $W$ induces a nilpotent group on every block, conjugate to its image on $\Delta$. It fixes the blocks setwise and embeds in the product of these images, so it is nilpotent. Thus
$$
                       W\le F(D_0)\le F(D),
$$
the last inclusion following from characteristicity inside a normal subgroup. Adding the index bounds proves Theorem 1. $\square$

## 3. A transitive subgroup inside the kernel

**Corollary 2.** Let $N\trianglelefteq J\trianglelefteq L\le\operatorname{Sym}(\Omega)$, with $N$ transitive of degree $n$. Suppose $t\ge5$, $J\in\widehat\Gamma_t$, $L/J\in\mathcal C_h(t)$, and the logarithm of the order of the conjugation image of $N$ on each of its chief factors is at most $t^2$. Put
$$
       \ell=\lfloor\log n\rfloor,\qquad
       b=t^2\ell(\ell+1)/2,\qquad
       w=\left\lceil4\big(t+f_n(b)\big)^2\right\rceil .
$$
Then $L\in\mathcal C_{h+3}(w)$. No chief-image bound on $J$ is assumed, and $N$ need not be normal in $L$.

Indeed [Index, Theorem 1](Index.md) gives $\log[N:F(N)]\le b$. Theorem 1 above gives $\log[J:F(J)]\le f_n(b)$. The assertion now follows from [Automorphisms, Section 3](Automorphisms.md) with $P=J$. The parameter $w$ is polynomial in $t+\log(n+1)$. A subgroup $N$ which is a section of a product of copies of $S_t$ automatically meets the chief-image condition by Index.

More generally if $N$ is subnormal in $J$ by a chain of at most $s$ normal inclusions, use the $s$-fold iterate of $f_n$ in place of $f_n$ in the parameter. Every group in that chain is transitive since it contains $N$. For fixed $s$ the dependence remains polynomial. The normality in each step matters to this argument.
