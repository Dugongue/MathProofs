# Null-projection repair: reformulation and obstructions

Let $A$ be a decreasing null sequence and $E$ a compact set of positive measure. One way to build a set of positive measure avoiding $A$ is to start from a host $E$ and delete a null set that meets every affine copy of $A$ inside $E$. We show that this "null-projection repair" is equivalent to the non-universality of $A$, isolate a measure-theoretic obstruction (a measure on the copy set with absolutely continuous projections), and show that periodic hosts can carry a positive-measure family of translates. The main theorem, that independent random hosts always carry such obstruction measures, is proved in [Random cell hosts](RandomCellHosts.md).

## 1. Setting

$|\cdot|$ is Lebesgue outer measure. Throughout, $A=\{a_n\}_{n\ge1}$ with $a_n\downarrow0$ strictly, and $\overline A=A\cup\{0\}$. (Every bounded infinite set contains such a sequence after an affine change, and avoiding a subset suffices for avoiding the set.) For $s\in\mathbb R$ let $\pi_s(x,t)=x+st$, so $\pi_{a_n}(x,t)$ is the $n$-th point of the copy $x+tA$ and $\pi_0(x,t)=x$ is its base. For compact $E$ put
$$D_E=\{(x,t):t\ne0,\ x+tA\subset E\},\qquad X_t(E)=\{x:x+tA\subset E\}=\bigcap_n(E-ta_n),\qquad T(E)=\{t\ne0:X_t(E)\ne\emptyset\}.$$
For compact $E$, if $x+tA\subset E$ then $x=\lim_n(x+ta_n)\in E$, so $x+t\overline A\subset E$; the set $D_E$ is Borel and each $X_t(E)$ is compact.

**Definitions.** A compact $E$ with $|E|>0$ is *null-repairable* if there are sets $Q_n\subset\mathbb R^2$ with $D_E\subset\bigcup_nQ_n$ and $|\pi_{a_n}(Q_n)|=0$ for all $n$. It is *extended null-repairable* if moreover a set $Q_\infty$ with $|\pi_0(Q_\infty)|=0$ is allowed, so that $D_E\subset Q_\infty\cup\bigcup_nQ_n$.

For a compact interval $I\not\ni0$ the *cost* of the band $I$ is the infimum of $|O|$ over relatively open $O\subset[0,1]$ meeting every copy $x+tA\subset E$ with $t\in I$ (for $E\subset[0,1]$). An open set meets $x+t\overline A$ if and only if it meets $x+tA$.

## 2. The route is a reformulation

**Proposition 1.1.** For measurable $E$ with $|E|>0$ the following are equivalent:

1. there are $Q_n$ with $D_E\subset\bigcup_nQ_n$ and $|\pi_{a_n}(Q_n)|=0$ for all $n$;
2. some null set $N\subset\mathbb R$ meets $x+tA$ for every $(x,t)\in D_E$;
3. some measurable $E'\subset E$ with $|E\setminus E'|=0$ contains no affine copy of $A$.

Consequently some compact set of positive measure is null-repairable if and only if $A$ is not universal.

*Proof.* (1)⇒(2): take a Borel null $N\supset\bigcup_n\pi_{a_n}(Q_n)$; if $(x,t)\in Q_n$ then $x+ta_n\in N$. (2)⇒(3): take a Borel null $N'\supset N$ and $E'=E\setminus N'$; a copy in $E'$ is a copy in $E$, so it meets $N\subset N'$, which is impossible. (3)⇒(1): put $Q_n=\{(x,t)\in D_E:x+ta_n\notin E'\}$; then $\pi_{a_n}(Q_n)\subset E\setminus E'$ is null, and every $(x,t)\in D_E$ lies in some $Q_n$, since otherwise $x+tA\subset E'$. For the last claim: a compact avoiding set of positive measure is repairable with all $Q_n=\emptyset$; conversely (3) gives an avoiding set of positive measure, which contains a compact one. ∎

So the route is a reformulation, not a reduction: everything depends on finding a host for which a decomposition can be verified.

**Proposition 1.2.** Let $E\subset[0,1]$ be compact with $|E|>0$. Null repair implies extended repair; extended repair implies that every band has cost $0$; and if every band has cost $0$, then for every $\varepsilon>0$ some compact $E''\subset E$ with $|E''|>|E|-\varepsilon$ contains no affine copy of $A$.

*Proof.* The first implication is trivial. If $E$ is extended repairable, let $N\supset\pi_0(Q_\infty)\cup\bigcup_n\pi_{a_n}(Q_n)$ be null and $O\supset N$ open with $|O|<\varepsilon$. Every copy in $E$ has $(x,t)$ in some $Q_n$ or in $Q_\infty$, so $O$ meets $x+t\overline A$, hence meets $x+tA$; so every band has cost $0$. Finally, with the bands $I_k=[2^{-k},2^k]\cup[-2^k,-2^{-k}]$ and relatively open $O_k$ of measure $<\varepsilon2^{-k}$ meeting all copies in $E$ with $t\in I_k$, the compact set $E''=E\setminus\bigcup_kO_k$ has $|E''|>|E|-\varepsilon$ and contains no copy. ∎

## 3. The obstruction

**Proposition 1.3.** Let $S\supseteq\overline A$ be countable, and let $\mu\ne0$ be a finite Borel measure concentrated on $D_E$ with $(\pi_s)_*\mu\ll\mathcal L^1$ for all $s\in S$. Then for every null $N\subset\mathbb R$, $\mu$-almost every $(x,t)$ satisfies $(x+t\overline A)\cap N=\emptyset$. Hence $E$ is not extended null-repairable.

*Proof.* Enlarging $N$ we may assume it is Borel. Then $\mu(\pi_s^{-1}(N))=(\pi_s)_*\mu(N)=0$ for each of the countably many $s\in S$. In a decomposition as in the definitions, take $N$ Borel null containing all $\pi_{a_n}(Q_n)$ and $\pi_0(Q_\infty)$; then $Q_n\subset\pi_{a_n}^{-1}(N)$ and $Q_\infty\subset\pi_0^{-1}(N)$ have outer $\mu$-measure $0$, and by countable subadditivity $\mu(D_E)=0$, a contradiction. ∎

**Corollary 1.4.** If $|X_t(E)|>0$ for a single $t\ne0$, then $E$ is not extended null-repairable.

*Proof.* Take $\mu=\mathcal L^1|_{X_t(E)}\otimes\delta_t$; then $(\pi_s)_*\mu=\mathcal L^1|_{X_t(E)+st}$ for every $s$. ∎

**Proposition 1.5.** If $T(E)$ is countable, then $E$ is null-repairable if and only if $|X_t(E)|=0$ for every $t$.

*Proof.* If all fibres are null, put $Q_1=\bigcup_{t\in T(E)}X_t(E)\times\{t\}$; then $\pi_{a_1}(Q_1)=\bigcup_t(X_t(E)+ta_1)$ is a countable union of null sets. The converse is Corollary 1.4. ∎

**Proposition 1.6 (sufficient conditions and their limits).**

1. If $|\pi_a(D_E)|=0$ for one $a\in A$, then $E$ is null-repairable. This holds in particular if $\mathcal H^1(D_E)=0$, since $\pi_a$ is Lipschitz.
2. Finite $\mathcal H^1$-measure does not suffice, even for families of copies. If $a_1\le\frac12$, the translation family $P=[0,\frac12]\times\{1\}$ has $\mathcal H^1(P)<\infty$, and $(\pi_s)_*(\mathcal H^1|_P)=\mathcal L^1|_{[s,s+1/2]}$ for every $s$; so by the argument of Proposition 1.3 no null set meets all copies $x+A$, $x\in[0,\frac12]$.
3. If $D_E$ is purely unrectifiable with $\sigma$-finite $\mathcal H^1$-measure, the Besicovitch–Federer projection theorem gives $|\pi_s(D_E)|=0$ only for almost every direction. The directions $s\in\overline A$ form a null set of directions, so nothing follows for them.

*Proof.* (1) Put $Q_n=D_E$ for the index with $a=a_n$ and $Q_m=\emptyset$ otherwise. (2) and (3) are as stated. ∎

## 4. Periodic hosts with a positive-measure fibre

For integers $q_j$ and $\alpha_j\in(0,1)$ put $H_j=\{y:\|q_jy\|<\alpha_j/2\}$, where $\|\cdot\|$ is the distance to the nearest integer, and $E=[0,1]\setminus\bigcup_jH_j$, a compact set with $|E|\ge1-\sum_j\alpha_j$. Hosts of this periodic form are used in the literature to make the scale set $T(E)$ small; compare Kulkarni and Mora Cuéllar (arXiv:2611.15734). The next proposition shows that this form by itself does not exclude a fibre of positive measure, if the frequencies may be taken large.

**Proposition 1.7.** Let $a_1\le\frac12$ and $\limsup_n\log(1/a_n)/n=\infty$ (true for every sequence with $a_{n+1}/a_n\to0$). Let $\alpha_j\in(0,1)$ with $\sum_j\alpha_j<\frac12$, and let $M_j\ge2^{j+4}$ be arbitrary. Then there are integers $q_j\ge M_j$ such that the host $E$ above satisfies $|X_1(E)\cap[0,\frac12]|>\frac1{16}$. In particular $E$ is not extended null-repairable.

*Proof.* Fix $j$, put $Q_j=2^{j+3}$, $\epsilon_j=1/Q_j$ and $M'=\lceil M_j\rceil$. By hypothesis there is $N$ with $a_{N+1}\le Q_j^{-(N+1)}/M'$. By Dirichlet's simultaneous approximation theorem applied to $M'a_1,\dots,M'a_N$ there is an integer $1\le q'\le Q_j^N$ with $\|q'M'a_n\|\le1/Q_j$ for $n\le N$. Put $q_j=q'M'\ge M_j$. Then $\|q_ja_n\|\le\epsilon_j$ for $n\le N$, and for $n>N$, $0<q_ja_n\le Q_j^NM'a_{N+1}\le\epsilon_j$. So $\|q_ja_n\|\le\epsilon_j$ for every $n$.

If $x\in[0,\frac12]$ satisfies $\|q_jx\|\ge\alpha_j/2+\epsilon_j$ for all $j$, then $\|q_j(x+a_n)\|\ge\alpha_j/2$ for all $j,n$, and $x+a_n\in[0,1]$; so $x+A\subset E$. The set $\{x\in[0,\frac12]:\|q_jx\|<\alpha_j/2+\epsilon_j\}$ is covered by at most $q_j/2+1$ periods of length $1/q_j$, each contributing measure $(\alpha_j+2\epsilon_j)/q_j$, so its measure is at most $(\alpha_j+2\epsilon_j)(\frac12+\frac1{q_j})$. Summing, with $1/q_j\le2^{-j-4}$ and $\sum_j2\epsilon_j=\frac14$,
$$\sum_j(\alpha_j+2\epsilon_j)\Big(\frac12+2^{-j-4}\Big)\le\frac12\Big(\sum_j\alpha_j+\frac14\Big)+\frac1{16}<\frac7{16}.$$
So the good bases in $[0,\frac12]$ have measure $>\frac12-\frac7{16}=\frac1{16}$. The last claim is Corollary 1.4. ∎

Thus a host built to make the scale set small must in addition kill every fixed-scale fibre: by Corollary 1.4, $|X_t(E)|=0$ for every $t\neq0$ is necessary for repair.
