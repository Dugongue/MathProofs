# Counting intermediate subgroups by the primes shared by two indices

All groups here are finite. For a set of primes $\pi$ write
$$
                 \ell_\pi(a)=\sum_{p\in\pi}v_p(a),
                 \qquad \pi(a)=\{p:p\mid a\}.
$$
Write $[G:H]$ for an index. If $B\le G$ and $m$ divides $[G:B]$, set
$$
       a=[G:B]/m,\qquad h=\ell_{\pi(m)}(a).
$$

**Theorem 1.** There is an absolute constant $C$ such that
$$
     \sum_{\substack{B\le H\le G\\ [G:H]=m}} [N_G(H):H]
       \ \le\ m^{C+h}
          \prod_{p\mid m} \binom{v_p([G:B])}{v_p(m)}
       \ \le\ m^{C+2h}.                                      \tag{1}
$$
In particular the number of intermediate subgroups is polynomial in $m$ whenever $h$ is bounded. This includes $\gcd(m,a)=1$. Neither $B$ nor $H$ is required to be normal. There is no bound on the primes in $|B|$.

In the transitive action on $G/B$, the unweighted count is the number of invariant partitions into $m$ parts, each of size $a$. Indeed the part containing $B$ is the orbit of $B$ under its setwise stabilizer $H$, and conversely its translates are the parts. The summand is the size of the permutation centralizer of the induced transitive action on the set of parts. The image of the base part determines a commuting permutation, with possible images precisely the points fixed by $H$ on $G/H$, numbering $[N_G(H):H]$.

For soluble $G$ the proof permits $C=1$. The dependence on shared primes is substantial even for vector spaces. For $G=\mathbb F_p^{u+v}$ and $B=0$, the graphs of maps $\mathbb F_p^u\to\mathbb F_p^v$ already give $m^u$ intermediate groups of index $m=p^v$, with $h=u$ and weight $m$ each. In particular a bound on the missing index alone could leave exponentially many guesses even for $m=2$.

## 1. Counting sections with prescribed restrictions

We prove the following lemma, where a section of a surjection is a group homomorphism right inverse to it. Fix an extension
$$
                   1\to Q\to D\to L\to 1
$$
and prescribe a section on $B_0\le L$. The sum is over full sections extending it. For a section $s$ write $c(s)=|C_Q(s(L))|$.

**Lemma 2.** With $e=\ell_{\pi(|Q|)}([L:B_0])$,
$$
                          \sum_s c(s)\le |Q|^{1+e}.            \tag{2}
$$

We may suppose a full section exists. With one such section fixed, others are given by crossed homomorphisms $z$ into $Q$, trivial on $B_0$, for the conjugation action of the section. Thus $z(xy)=z(x)\,{}^x z(y)$. The new action on the kernel is the old action followed by inner conjugation by $z(x)$.

We use two ways to break the sum into smaller sums.

* **Through the kernel.** If $R\le Q$ is normal in $D$, first count projected sections modulo $R$. For each such projection count its lifts as sections in the preimage of the projected complement with kernel $R$, identifying that complement with $L$. The centralizer size for each lift is at most the projected centralizer size times the centralizer size in $R$ by taking image and kernel. Both new exponents $e$ are at most the old one.
* **Through the quotient.** Let $U\triangleleft L$. First fix the restriction on $U$, retaining only restrictions with some full extension. Choose one extending section $s_0$. Put $R=C_Q(s_0(U))$. Differences between full extensions agreeing on $U$ are exactly crossed homomorphisms on $L/U$ into $R$, trivial on $B_0 U/U$, with the action from $s_0$. Indeed computing $z(xu)=z((xux^{-1})x)$ shows that $z(x)$ is fixed by $U$, and it is constant on $U$-cosets. Conversely such a crossed homomorphism inflates. The new weight in $R$ equals the original weight since centralizing the full section requires centralizing the fixed restriction. The identity
$$
                 [L:B_0]=[U:U\cap B_0][L:UB_0]
$$
allows us to charge different prime factors at the two steps.

### Soluble acting group

First suppose $L$ is soluble, with $Q$ arbitrary. Induct on $|L|$. The trivial case is immediate. Choose a minimal normal subgroup $U$ of $L$, elementary abelian of characteristic $p$. Put $e_1=\ell_{\pi(|Q|)}([U:U\cap B_0])$ and $e_2=e-e_1$.

If $p\mid |Q|$, there are at most $|Q|^{e_1}$ restrictions to $U$, since adjoining $e_1$ basis elements to $U\cap B_0$ generates $U$. If $p\nmid |Q|$, all sections over $U$ before imposing the restriction are conjugate under $Q$ by Schur–Zassenhaus, using solubility of $U$. The stabilizer under conjugation of a section is exactly its centralizer in $Q$. Thus in either case the sum of the centralizer sizes for possible restrictions is at most $|Q|^{1+e_1}$. By the quotient argument and induction the contribution of each restriction is at most $|R|^{1+e_2}\le |R||Q|^{e_2}$, where $|R|$ is its weight. Summing proves (2).

### General kernel

Now induct on $|Q|$, the case of order one being clear. The kernel argument proves the claim whenever $Q$ has a nontrivial proper subgroup normal in $D$. We can therefore suppose $Q$ is minimal normal.

If $Q$ is elementary abelian of characteristic $p$, choose a Sylow $p$-subgroup $P$ of $L$ containing one of $B_0$. Then $[P:P\cap B_0]=p^e$, and there are at most $|Q|^e$ restrictions on $P$ by successively adjoining generators, each increasing the order by at least $p$. Sections agreeing on $P$ are conjugate by $Q$. Their difference is an additive crossed homomorphism zero on $P$ and thus constant on each left coset of $P$. Its average $b$ over the cosets is defined because $p\nmid[L:P]$. Translating this sum gives $z(g)=b-gb$. A single conjugacy class contributes weight at most $|Q|$, proving (2).

Before treating a product of nonabelian simple groups, consider any acting group $F$ on one nonabelian simple group $T$, with a prescribed section on $V\le F$. We prove (2) here without using induction on the kernel. With one extension fixed let $U\triangleleft F$ be the preimage of the inner automorphism group of $T$. Then $F/U$ is soluble by the Schreier theorem on outer automorphisms of finite simple groups. The number of possible restrictions to $U$ is at most
$$
                          |T|^{\ell_{\pi(|T|)}([U:U\cap V])}.
$$
To see this, for every candidate take the action of its section of $U$ on $T$ by conjugation. These are homomorphisms into $\operatorname{Inn}(T)$, since changing the section acts by inner twists. Together they give a homomorphism into a product of copies of $T$. Its image has order supported on $\pi(|T|)$ and the index of the image of $U\cap V$ divides $[U:U\cap V]$. Adjoin elements to the latter image until the joint image is generated. At most the displayed exponent are needed, since each strict enlargement uses at least one prime factor. On chosen lifts of these elements, each candidate has at most $|T|$ choices per lift. Agreement there implies agreement on $U$ since all actions agree on $U\cap V$, and agreement of actions gives agreement of sections since $Z(T)=1$. This argument bounds a finite set and requires no enumeration algorithm. Now apply the quotient argument with the soluble case for $F/U$, bounding $|R|$ by $|T|$. This proves the single-factor assertion.

In the remaining minimal normal case $Q=T^r$ for nonabelian simple $T$, and $L$ permutes the factors transitively. All sections give the same permutation action on them. Let $t$ be the number of orbits of $B_0$ on the factors. Fix factor $i$, put $F=L_i$, $V=B_0\cap F$, and $b=[B_0:V]$. The restriction of a crossed homomorphism to $F$ followed by component $i$ is a crossed homomorphism into $T$ trivial on $V$. Use the single-factor bound for the corresponding semidirect product. Its exponent parameter satisfies
$$
       e_i=\ell_{\pi(|T|)}([F:V])\le e+\log_2 b,\qquad
       [F:V]=[L:B_0]\,b/r .
$$

For clarity we bound the multiplicity of this restriction. Take $g_j$ carrying $i$ to $j$ with $g_i=1$, choosing one per $B_0$-orbit and obtaining the others by left multiplication by elements of $B_0$. The values $z(g_j)_j$ for the $t-1$ other representatives determine all $z(g_j)_j$ since $z$ is trivial on $B_0$. Together with the local crossed homomorphism these determine $z$. Indeed for $xj=k$, evaluate the component $k$ of the cocycle identity on
$$
                         xg_j=g_k(g_k^{-1}xg_j),
$$
where the parenthesized element belongs to $F$. This determines $z(x)_k$. Moreover a fixed element of $Q$ for the twisted action is determined by its component at $i$, which is fixed by the twisted local action. Thus the global weight is at most the local weight. The sum is bounded by
$$
             |T|^{t-1}|T|^{1+e_i}\le |T|^{r+e}\le |Q|^{1+e}
$$
because $r-t\ge b-1\ge\log_2 b$. This finishes Lemma 2. $\square$

## 2. Passage from sections to subgroups

We use the [core-free maximal subgroup bound of Liebeck, Pyber and Shalev, Theorem 1.4 and the paragraph following it](https://www.ma.imperial.ac.uk/~mwl/WALL.PDF#page=2). In particular for a nonabelian simple group the number of maximal subgroups of index $j$ is at most $j^D$ for some absolute $D$, absorbing the leading constant for $j\ge2$. Take $C\ge\max(1,D+2)$. The general proof uses the classification of finite simple groups through this bound and the [structure of outer automorphism groups](https://pure-oai.bham.ac.uk/ws/portalfiles/portal/147250970/LUCCHINI_et_al_2020_Forum_of_Mathematics_Sigma.pdf#page=22).

Fix a set of primes $\pi$ containing $\pi(m)$ throughout the induction and use $h=\ell_\pi(a)$, allowing this potentially larger exponent. Denote the binomial product in (1) by $D(M,m)$ for $M=[G:B]$. Equivalently it counts ways to select prime factors of product $m$ from a labeled factorization of $M$ into primes. In particular
$$
                  D(M_1M_2,m)=\sum_{d f=m}D(M_1,d)D(M_2,f),
$$
using zero for impossible selections.

Induct on $|G|$. For $m=1$ or $m=|G|$ the assertion is immediate. For simple $G$ only the nonabelian case remains. For each contributing $H$, its normalizer is proper. Choose a maximal subgroup $W$ containing the normalizer. If $j=[G:W]$ then $j\mid m$, and the weight in $W$ is unchanged. The exponent $h$ is also unchanged as $[H:B]$ is unchanged. Counting over all $W$ by induction, the ratio of the resulting upper bound to $m^{C+h}D(M,m)$ is at most
$$
                     \sum_{j\ge2} j^{D-C}\le \sum_{j\ge2} j^{-2}<1 .
$$
Here $D(M/j,m/j)\le D(M,m)$ by adjoining fixed labeled factors for $j$.

Otherwise choose $1<N\triangleleft G$ proper. Write
$$
  J=H\cap N,\qquad L=HN/N,\qquad
  d=[N:J],\qquad f=[G/N:L],\qquad m=df .
$$
The corresponding base subgroups are $B_1=B\cap N$ and $B_2=BN/N$, with indices $M_1,M_2$ multiplying to $M$. Put $h_1=\ell_\pi([J:B_1])$, $h_2=\ell_\pi([L:B_2])$, so $h=h_1+h_2$.

Fix $J,L$ which occur. In
$$
                      (N_G(J)\cap HN)/J
$$
the inverse image $HN$ depends only on $L$. The displayed group projects onto $L$ with kernel $Q=N_N(J)/J$, of order $q$ dividing $d$. The possible groups $H/J$ are sections agreeing on $B_2$ with the prescribed lift $BJ/J$. In fact $B\cap J=B_1$ and $B$ normalizes $J$ for a pair which occurs. The choices of sections determine $H$ by taking preimages.

The weight of $H$ is at most
$$
                  [N_{G/N}(L):L]\, |C_Q(H/J)|.
$$
Indeed the kernel contribution is $[N_N(H):J]$. Within $Q$, normalizing the complement means centralizing it, since each conjugate must project to the same element of $L$. Conversely such normalization lifts since $H$ contains $J$. Lemma 2 therefore bounds the sum over lifts by
$$
               [N_{G/N}(L):L]\,[N_N(J):J]\, d^{h_2}.
$$
The extra factor is allowed since $\pi(q)\subseteq\pi$ and $q\le d$.

Now sum independently over the two smaller groups. For fixed $d,f$ the result is at most
$$
        d^{C+h_1} f^{C+h_2} d^{h_2} D(M_1,d)D(M_2,f)
             \le m^{C+h}D(M_1,d)D(M_2,f).
$$
The convolution proves the first bound. For the second use $\binom{u+v}{u}\le(u+1)^v\le 2^{uv}$ for $u\ge1$, by encoding the positions of the other $v$ symbols by their gaps. Put $u=v_p(m)$, $v=v_p(a)$ and take $\pi=\pi(m)$. This gives $D(M,m)\le m^h$. For soluble groups no nonabelian simple base case is used and we may take $C=1$. $\square$

**An exact consequence.** If $G$ is soluble and $\gcd(m,a)=1$, the sum is at most $m$. For $B=1$ this also follows from Hall conjugacy, since one class of index-$m$ subgroups has total weight $m$. The relative bound allows arbitrary $B$, even when its order contains every prime dividing $m$. Our argument does not require the action on $G/B$ to be faithful.

