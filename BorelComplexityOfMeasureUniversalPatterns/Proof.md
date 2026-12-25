# Borel complexity and genericity of measure-universal patterns

We show that the measure-universal null sequences form a meagre $F_\sigma$ subset of the Polish space of decreasing null sequences, that the same holds for universal compact sets in the hyperspace of $[0,1]$, and that the Erdős similarity conjecture is a lightface $\Pi^1_1$ sentence. All of this rests on the finite-blocker characterisation of non-universality (Proposition 1), which is folklore.

## 1. Setting

$|\cdot|$ is Lebesgue measure. A set $A\subset\mathbb R$ is *(measure) universal* if every measurable set of positive measure contains an affine copy $b+sA$, $s\ne0$; otherwise it is *non-universal*. Supersets of non-universal sets are non-universal. If $E$ has positive measure and contains no affine copy of $A$, then for every $\eta>0$ some compact $K\subset[0,1]$ with $|K|>1-\eta$ contains no affine copy of $A$: take an interval $I$ around a density point of $E$ with $|E\cap I|>(1-\eta)|I|$, a compact subset of $E\cap I$ of measure $>(1-\eta)|I|$, and map it to $[0,1]$ by the increasing affine bijection.

Let $\mathsf S$ be the set of strictly decreasing real sequences $a=(a_n)_{n\ge1}$ with $a_n\to0$, as a subset of $\mathbb R^{\mathbb N}$ with the product topology; we identify $a$ with the set $\{a_n\}$. $\mathsf S=\bigcap_n\{a_{n+1}<a_n\}\cap\bigcap_k\bigcup_n\{|a_n|<1/k\}$ is a $G_\delta$, hence Polish. Unbounded sets are non-universal (an affine copy of an unbounded set is not contained in a bounded set, and every set of positive measure has a bounded subset of positive measure), and every bounded infinite set contains a strictly monotone convergent sequence, which after an affine change lies in $\mathsf S$. So the Erdős similarity conjecture ("no infinite set is universal") is equivalent, in ZFC, to: *every $a\in\mathsf S$ is non-universal*.

For $r\in\mathbb Z$ put $J_r=[2^r,2^{r+1}]\cup[-2^{r+1},-2^r]$; these sets cover $\mathbb R\setminus\{0\}$. For a finite $F\subset\mathbb N$ write $a_F=\{a_n:n\in F\}$. A *rational blocker* is a finite union $H$ of relatively open subintervals of $[0,1]$ with rational endpoints.

## 2. Finite blockers

**Proposition 1.** For $a\in\mathsf S$ the following are equivalent.

1. $a$ is non-universal.
2. For every $r\in\mathbb Z$ and $\eta>0$ there are a finite $F\subset\mathbb N$ and a relatively open $H\subset[0,1]$ with $|H|<\eta$ such that $H\cap(b+sa_F)\ne\emptyset$ whenever $s\in J_r$ and $b+sa_F\subset[0,1]$.
3. As (2), with $H$ a rational blocker.

*Proof.* (1)⇒(2). Let $K\subset[0,1]$ be compact, $|K|>1-\eta$, with no affine copy of $a$ (§1). The set $Q=\{(b,s):s\in J_r,\ b+sa_1\in K\}$ is compact. For every $(b,s)$ with $s\ne0$ some $b+sa_n\notin K$, so the open sets $O_n=\{(b,s):b+sa_n\notin K\}$ cover $Q$, and finitely many, $n\le n_1$, suffice. Put $F=\{1,\dots,n_1\}$ and $H=[0,1]\setminus K$. If $s\in J_r$ and $b+sa_F\subset[0,1]$, then either $(b,s)\in Q$ and some $b+sa_n$, $n\le n_1$, lies in $[0,1]\setminus K=H$, or $(b,s)\notin Q$ and $b+sa_1\in H$.

(2)⇒(3). The set $Z$ of $(b,s)$ with $s\in J_r$ and $b+sa_F\subset[0,1]$ is compact. Each $(b,s)\in Z$ has some $b+sa_n$ ($n\in F$) in $H$, hence in a relatively open rational interval $I\subset H$; and $\{(b',s')\in Z:b'+s'a_n\in I\}$ is relatively open in $Z$. Finitely many such intervals cover $Z$ in this sense; their union is a rational blocker inside $H$.

(3)⇒(1). For each $r\in\mathbb Z$ take $F_r,H_r$ with $|H_r|<2^{-|r|}/3$, and put $E=[0,1]\setminus\bigcup_rH_r$. It is closed and $|E|>1-\sum_r2^{-|r|}/3=0$. If $b+sa\subset E$ with $s\ne0$, then $s\in J_r$ for some $r$, and $b+sa_{F_r}\subset E\subset[0,1]$ misses $H_r$, a contradiction. ∎

Compare the finite witnesses in *The two-summand case of the Erdős similarity conjecture with independent dilations* (Hexagon 2612.05234, Proposition 6.3).

## 3. Universal sequences form a meagre $F_\sigma$

For $r\in\mathbb Z$, a finite nonempty $F\subset\mathbb N$ and a rational blocker $H$, let $G_r(F,H)$ be the set of $a\in\mathsf S$ such that $H$ meets every $b+sa_F\subset[0,1]$ with $s\in J_r$.

**Lemma 2.** $G_r(F,H)$ is open in $\mathsf S$.

*Proof.* Its complement in $\mathsf S$ is $\mathsf S\cap\big(\pi(Z)\times\mathbb R^{\mathbb N\setminus F}\big)$, where
$$Z=\{(\alpha,b,s)\in\mathbb R^F\times\mathbb R\times J_r:\ b+s\alpha_n\in[0,1]\setminus H\text{ for all }n\in F\}$$
and $\pi$ is the projection to $\mathbb R^F$. $Z$ is closed because $[0,1]\setminus H$ is closed. If $\alpha^{(m)}\to\alpha$ with witnesses $(b_m,s_m)$, then $s_m\in J_r$, a compact set, and $b_m\in[0,1]-s_m\alpha^{(m)}_n$ is bounded; a subsequence of $(b_m,s_m)$ converges to some $(b,s)$ with $(\alpha,b,s)\in Z$. So $\pi(Z)$ is closed. ∎

**Theorem 3.** The set $\mathrm{NU}$ of non-universal $a\in\mathsf S$ is a dense $G_\delta$ in $\mathsf S$. Hence the universal sequences, if there are any, form a meagre $F_\sigma$ subset of $\mathsf S$.

*Proof.* By Proposition 1,
$$\mathrm{NU}=\bigcap_{r\in\mathbb Z}\ \bigcap_{q\ge1}\ \bigcup_{F}\ \bigcup_{H:\,|H|<1/q}G_r(F,H),$$
with countably many $F$ and $H$; by Lemma 2 this is a $G_\delta$. For density, let a basic open set be given by a prefix $(a_1,\dots,a_n)$ of an element of $\mathsf S$ and a tolerance. Extend the prefix by $a_{n+j}=a_n/(j+1)$, $j\ge1$. The result lies in $\mathsf S$ and in the basic set, and it contains the sequence $(a_n/(j+1))_{j\ge1}$, which decreases to $0$ with ratio $(j+1)/(j+2)\to1$ and is therefore non-universal by the theorem of Falconer and Eigen. So the extension is non-universal. A dense $G_\delta$ in a Polish space is comeagre, and its complement is a meagre $F_\sigma$. ∎

So the universal sequences form a countable union of closed sets $C_{r,q}$, where $C_{r,q}$ consists of the sequences none of whose finite subsets can be blocked, for scales in $J_r$, by an open set of measure less than $1/q$. The conjecture says that every $C_{r,q}$ is empty.

**Proposition 4 (envelope classes).** For $\gamma=(\gamma_n)$ with $\gamma_n>0$ let $\mathsf S_\gamma=\{a\in\mathsf S:a_{n+1}\le\gamma_na_n\text{ for all }n\}$, a closed subset of $\mathsf S$ and hence Polish. Suppose that for every $n\ge1$ there is a non-universal $c\in\mathsf S$ with $c_{j+1}\le\gamma_{n+j}c_j$ for all $j\ge1$. Then $\mathrm{NU}\cap\mathsf S_\gamma$ is comeagre in $\mathsf S_\gamma$.

*Proof.* $\mathrm{NU}\cap\mathsf S_\gamma$ is a $G_\delta$ in $\mathsf S_\gamma$ by Theorem 3. A basic open set of $\mathsf S_\gamma$ is given by a prefix $(b_1,\dots,b_n)$ of some $b\in\mathsf S_\gamma$ and a tolerance. Take $c$ for this $n$ and $\lambda>0$ with $\lambda c_1\le\gamma_nb_n$ and $\lambda c_1<b_n$. Then $(b_1,\dots,b_n,\lambda c_1,\lambda c_2,\dots)$ lies in $\mathsf S_\gamma$ (the condition at index $n+j$ is $\lambda c_{j+1}\le\gamma_{n+j}\lambda c_j$) and in the basic set, and it contains the non-universal set $\lambda c$. So $\mathrm{NU}\cap\mathsf S_\gamma$ is dense. ∎

*Example.* For constant $\gamma_n\equiv\gamma\in(0,1)$, $\mathsf S_\gamma$ is the space of sequences with $a_{n+1}\le\gamma a_n$, and the hypothesis holds with the geometric sequence $c_j=\gamma^j$, which is non-universal by the theorem of Jiang and Xi on sequences with $\liminf c_{j+1}/c_j>0$ (arXiv:2610.11449). So the generic sequence with all ratios at most $\gamma$ is non-universal, although for most individual such sequences, for example $2^{-2^n}$, this is open.

## 4. Universal compact sets

Let $\mathcal K$ be the hyperspace of nonempty compact subsets of $[0,1]$ with the Hausdorff metric; it is compact.

**Theorem 5.** In $\mathcal K$ the non-universal compact sets form a dense $G_\delta$, and so do the null compact sets. Hence the generic compact subset of $[0,1]$ is a null set that is not universal, while the universal compact sets form a dense meagre $F_\sigma$.

*Proof.* *Characterisation.* Proposition 1 holds verbatim for a compact $P$ in place of $a$, with condition (2) reading "$H$ meets every $b+sP\subset[0,1]$ with $s\in J_r$": for (1)⇒(2) take $H=[0,1]\setminus K'$ for a compact $K'$ of measure $>1-\eta$ avoiding all copies of $P$; (2)⇒(3) and (3)⇒(1) are as before.

*Openness.* For $r$ and a rational blocker $H$ the set $\{P\in\mathcal K:H\text{ meets every }b+sP\subset[0,1],\ s\in J_r\}$ is open: its complement is the projection, along the compact set of admissible $(b,s)$ (here $s\in J_r$ and $b\in[-2^{r+1},1+2^{r+1}]$), of the closed set $\{(P,b,s):b+sP\subset[0,1]\setminus H\}$; the map $(P,b,s)\mapsto b+sP$ is continuous, and $\{L\in\mathcal K:L\subset C\}$ is closed for closed $C$. As in Theorem 3, the non-universal compact sets form a $G_\delta$.

*Density of non-universal sets.* A compact set with nonempty interior is non-universal: a compact set of positive measure with empty interior contains no interval, hence no affine copy of it. Such sets are dense: add a short interval near a point.

*Null sets.* For compact $P$, $|P|<1/q$ if and only if $P\subset O$ for some open $O$ with $|O|<1/q$, and then every compact set close enough to $P$ lies in $O$. So $\{P:|P|<1/q\}$ is open, and the null compact sets form a $G_\delta$, dense because finite sets are dense.

*Universal sets are dense.* Finite sets are universal (by the Lebesgue density theorem) and dense.

The intersection of two dense $G_\delta$ sets in the compact metric space $\mathcal K$ is comeagre. ∎

## 5. Logical form

**Theorem 6.** The statement "every $a\in\mathsf S$ is non-universal", and hence the Erdős similarity conjecture, is equivalent in ZFC to a lightface $\Pi^1_1$ sentence. Consequently it has the same truth value in every transitive model of ZFC; in particular its truth value cannot be changed by forcing.

*Proof.* By Proposition 1, $a\in\mathrm{NU}$ if and only if
$$\forall r\ \forall q\ \exists F\ \exists H\ \forall b\ \forall s\ \Big[\big(s\in J_r\wedge b+sa_F\subset[0,1]\big)\rightarrow\exists n\in F:\ b+sa_n\in H\Big],$$
where $r,q$ range over integers, $F$ over finite subsets of $\mathbb N$ and $H$ over rational blockers with $|H|<1/q$ (all coded by natural numbers), and $b,s$ over reals. The matrix is arithmetical in $(a,b,s)$, and so is the condition $a\in\mathsf S$. The class of $\Pi^1_1$ formulas is closed under number quantifiers and universal real quantifiers, so "$\forall a\,(a\in\mathsf S\to a\in\mathrm{NU})$" is $\Pi^1_1$. By Mostowski's absoluteness theorem, $\Pi^1_1$ sentences are absolute between the universe and every transitive model of ZFC, in particular between a model and its forcing extensions (see T. Jech, *Set Theory*, third edition, Springer 2003, Chapter 25). ∎

Whether an effective version of the compactness argument in Lemma 2 shows that $\mathrm{NU}$ is even lightface $\Pi^0_2$ on $\mathsf S$ is left open here.
