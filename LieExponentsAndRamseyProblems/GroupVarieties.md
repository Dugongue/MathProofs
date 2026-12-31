# Ramsey alternatives for finite members of group varieties

[Youming Qiao, Question 4.3](https://arxiv.org/pdf/2007.12820#page=12) asks whether a group with sufficiently many generators in a variety must contain a large abelian subgroup visible modulo the Frattini subgroup or a relatively free subgroup of prescribed rank. The general answer is negative, even for finite groups of class two. We classify the varieties for which the alternative holds on their finite members.

Let $\mathcal C$ be a variety of groups, that is, the class defined by a set of group identities. Write $F_{\mathcal C,t}$ for its relatively free group on $t$ generators, $d(G)$ for the **minimum** number of generators of $G$, and $\Phi(G)$ for the intersection of its maximal subgroups. We use rank for minimum generator number in the abelian alternative. The counterexamples below have $d(G)=n$ for arbitrarily large $n$, so allowing redundant generators in the question cannot restore the general assertion.

For a prime $p$ put $e_p=p$ if $p$ is odd and $e_2=4$. Write $\mathcal M_p$ for the variety defined by the identities

$$
[[x,y],z]=1,\qquad x^{e_p}=1.
$$

**Theorem.** The following property holds precisely when $\mathcal C$ contains no finite nonabelian $p$-group for any prime $p$, or $\mathcal C=\mathcal M_p$ for some prime $p$.

> For all positive integers $s,t$ and all finite $G\in\mathcal C$ with $d(G)$ sufficiently large in terms of $\mathcal C,s,t$, there is an abelian $S\le G$ with $d(S\Phi(G)/\Phi(G))=s$, or there is a subgroup isomorphic to $F_{\mathcal C,t}$.

In the first case $d(G)\ge s+1$ suffices. In $\mathcal M_p$, for $s,t\ge2$, it suffices that

$$
d(G)\ \ge\ 1+(s-1)
\begin{cases}
\binom t2 & p\text{ odd},\\
\binom t2+2t & p=2.
\end{cases}
$$

Every negative case already fails with $s=2,t=3$. For a locally finite variety, the classification covers all finitely generated members.

## Counterexamples and the case of abelian Sylow subgroups

In a group of class at most two every word collects into powers of its variables followed by powers of the pairwise commutators. In $\mathcal M_p$ the latter have order dividing $p$. For odd $p$ this follows from the exponent law. For $p=2$, the identities $[x,y]^4=1$ and $(xy)^4=x^4y^4[y,x]^6=1$ imply $[x,y]^2=1$. Collection shows that finitely generated members are finite, and their exponent makes them $p$-groups.

Suppose $\mathcal C$ contains a finite nonabelian $p$-group $H$. Its quotient $K=H/[[H,H],H]$ is still nonabelian since the lower central series of $H$ terminates. The exponent of $K$ is divisible by $e_p$, since groups of exponent two are abelian. Collect any law of $K$ in the class-two form

$$
\prod_i x_i^{a_i}\prod_{i<j}[x_i,x_j]^{b_{ij}}=1.
$$

Substituting one variable at a time shows that the exponent of $K$ divides every $a_i$. Substituting a noncommuting pair for two variables and setting the others to the identity forces $p\mid b_{ij}$ for each pair. Thus every law of $K$ holds in $\mathcal M_p$, proving $\mathcal M_p\subseteq\mathcal C$.

If the inclusion is strict, one of the two displayed defining laws of $\mathcal M_p$ fails in a member of $\mathcal C$. By freeness it fails in $F_{\mathcal C,3}$. This rules out an embedding into any member of $\mathcal M_p$.

Take $G=F_{\mathcal M_p,n}$. Its Frattini quotient is $\mathbb F_p^n$, since $\Phi(G)=G^p[G,G]$ by the Burnside basis theorem and the free generators map to a basis of the elementary abelian group of rank $n$. In particular $d(G)=n$. Any two elements whose images there are independent fail to commute. Indeed, choose a linear map to $\mathbb F_p^2$ sending their images to the standard basis. The group of upper unitriangular three-by-three matrices over $\mathbb F_p$ lies in $\mathcal M_p$, and its entries in positions $(1,2),(2,3)$ define a surjection to $\mathbb F_p^2$. Lift the prescribed values on the free generators to these matrices and extend by freeness. The two elements then have commutator with nonzero $(1,3)$ entry, given up to sign by the determinant of their projected vectors. This excludes the abelian alternative for $s=2$. For example, the variety of groups of class at most two and exponent dividing $p^2$ for odd $p$ strictly contains $\mathcal M_p$, as witnessed by a cyclic group of order $p^2$.

Now suppose that $\mathcal C$ has no finite nonabelian $p$-group for any $p$. Every Sylow subgroup of every finite member is abelian. We use the [Guralnick–Lucchini generator bound](https://arxiv.org/pdf/1603.08098#page=1), proved independently by R. Guralnick and A. Lucchini in *Archiv der Mathematik* **53** (1989), pp. 521–523 and 313–317, respectively. For a nontrivial finite group $L$ it gives

$$
d(L)\le 1+\max_{P\ \mathrm{Sylow\ in}\ L}d(P).
$$

Apply it to $L=G/\Phi(G)$. Lifts of generators of $L$ generate $G$, since otherwise a maximal subgroup containing the lifts would project onto $L$. Thus $d(L)=d(G)$. If $d(G)\ge s+1$, some abelian Sylow subgroup of $L$ has at least $s$ cyclic factors and contains an elementary abelian subgroup of rank $s$. A Sylow subgroup of $G$ maps onto this Sylow subgroup of $L$ by the Sylow theorems. The inverse image of the elementary abelian subgroup inside that abelian lift gives $S$.

## An explicit alternating bilinear bound over every field

The next bound concerns the gap stated after [Qiao, Proposition 5.2](https://arxiv.org/pdf/2007.12820#page=16). See also [Chen and Ye, Corollary 6.8](https://arxiv.org/pdf/2510.27387#page=23) for order $st^2$ bounds over perfect fields and other regimes.

**Lemma.** Let $b\colon \bigwedge^2 V\to W$ be linear over an arbitrary field, with $V$ finite dimensional. Call a subspace complete if $b$ is injective on its exterior square and isotropic if $b$ vanishes there. For $s,t\ge2$, if

$$
\dim V\ge 1+(s-1)\binom t2,
$$

then $V$ has an isotropic $s$-space or a complete $t$-space.

**Proof.** Write $b(u,x)$ for $b(u\wedge x)$. Suppose $V\ne0$ has no complete $t$-space. Choose a complete subspace $U$ of maximum dimension $r$, so $1\le r<t$. Set $R=b(\bigwedge^2 U)$ and $E_x(u)=b(u,x)\bmod R$ for $u\in U$. Every $E_x$ has rank less than $r$, since an injective one would extend $U$ to a complete space $U+\langle x\rangle$ of dimension $r+1$.

Some nonzero $u\in U$ has $\operatorname{rank}(x\mapsto E_x(u))\le r-1$. Indeed, over $\mathbb F_q$, if all these ranks were at least $r$, the kernels indexed by the $(q^r-1)/(q-1)$ lines in $U$ would cover a fraction at most $(q^r-1)q^{-r}/(q-1)<1$ of $V$. They must cover all of $V$.

Over an infinite field, take $x$ maximizing $h=\operatorname{rank}E_x$ and $0\ne u\in\ker E_x$. Choose $u_1,\ldots,u_h$ whose images form a basis of $\operatorname{im}E_x$. For any $y$ the exterior product of the images of $u_1,\ldots,u_h,u$ under $E_{x+\lambda y}$ vanishes identically in $\lambda$. Its linear coefficient is the wedge of $E_x(u_1),\ldots,E_x(u_h),E_y(u)$, so $E_y(u)\in\operatorname{im}E_x$. This proves the rank assertion.

It follows that $b(u,-)$ has rank at most $\binom r2+r-1\le\binom t2-1$. Record $u$ and pass to a complement of its line in $\ker b(u,-)$. The dimension drops by at most $\binom t2$. The restriction still has no complete $t$-space. Repeat $s-1$ times and take a final nonzero vector in the remaining subspace. These $s$ vectors are independent and pairwise orthogonal for $b$, proving the lemma.

## From complete spaces to free subgroups

Let $G\in\mathcal M_p$ be finite. Put $V=G/\Phi(G)$ and $Z=\Phi(G)$. The identity $\Phi(G)=G^p[G,G]$ shows that $Z$ is central elementary abelian. For $p=2$ this uses $[x^2,y]=[x,y]^2=1$ and $x^4=1$. Commutators induce an alternating bilinear map $b:V\times V\to Z$ over $\mathbb F_p$. Lifts of a basis of an isotropic $s$-space generate an abelian subgroup with the required image.

For odd $p$ the lemma supplies the other alternative whenever no such isotropic space exists. Lifts of a basis of a complete $t$-space generate a copy of $F_{\mathcal M_p,t}$. Indeed, collect any relation in the lifts, reducing powers and commutator exponents modulo $p$. Projection to $V$ kills the variable exponents by independence, and independence of the commutators then kills the remaining exponents. Thus every relation already follows from the variety laws.

For $p=2$ retain the square map $Q:V\to Z$ given by squaring any lift. This is well defined because $Z$ is central of exponent at most two. In additive notation,

$$
Q(x+y)=Q(x)+Q(y)+b(x,y).
$$

If independent $v_1,\ldots,v_t$ have all the values $Q(v_i)$ and $b(v_i,v_j)$ for $i<j$ jointly independent, their lifts generate a copy of $F_{\mathcal M_2,t}$. In a collected relation, reduce variable exponents modulo four and commutator exponents modulo two. Projection to $V$ forces the variable exponents to be even. Independence of the squares and commutators then forces all reduced exponents to vanish.

It remains to produce these vectors or the isotropic alternative. Work in any nonzero subspace $D\le V$ with the restricted maps and suppose it contains no such list of length $t$. Choose a longest such list of length $r<t$, allowing the empty list. Let $U$ be its span and $R\le Z$ the span of its square and commutator values. Then $\dim R=\binom{r+1}2$. Denote the maps modulo $R$ by $q$ and $b_0$. In particular $q(U)=0$.

Suppose every $b_0(v,-)$ on $D$ with $v\ne0$ has rank at least $2r+2$. For a fraction at most $(2^r-1)2^{-2r-2}<1/4$ of $x\in D$, the map $u\mapsto b_0(x,u)$ on $U$ is noninjective, by the union bound over nonzero $u\in U$. For every other $x$, maximality forces $q(x)\in b_0(x,U)$, since otherwise the list extends by $x$. Indeed $x\in U$ would already imply $q(x)=0$. Thus $q(x+u)=0$ for some $u\in U$. The zero set $A$ of $q$ in $D$ has density $\alpha\ge(3/4)2^{-r}$, since the translates of $A$ by $U$ cover all these $x$.

For $v\ne0$, the intersection $A\cap(A+v)$ lies in the solution set of $b_0(v,x)=q(v)$ and has density at most $2^{-2r-2}$. Averaging over all $v$ counts every ordered pair from $A$ once. Since the rank assumption implies $\dim D\ge2r+2$, this yields

$$
\frac9{16}2^{-2r}\le\alpha^2
\le 2^{-2r-2}+|D|^{-1}
\le\frac12 2^{-2r},
$$

a contradiction. Some nonzero $v\in D$ therefore has full contraction rank at most $\binom{r+1}2+2r+1$. Passing in $D$ to a complement of its line in the contraction kernel costs at most $\binom t2+2t$ dimensions. Iterating as in the lemma proves the asserted bound for $p=2$. The cases $s=1$ or $t=1$ follow by increasing parameters to at least two and taking smaller subgroups, using the free generators for a smaller relatively free subgroup.
