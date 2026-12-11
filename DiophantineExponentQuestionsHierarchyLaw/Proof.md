# Diophantine exponent questions: the hierarchy law (proofs)

Written proof, not independently audited.

## 0. Conventions

A **name** of a real $x$ is a total computable function $n\mapsto r_n\in\mathbb Q$ with $|r_n-r_{n+1}|\le 2^{-n-1}$; then $x=\lim r_n$ and $|x-r_n|\le 2^{-n}$. Let $\mathcal R$ be the set of indices $e$ such that $\varphi_e$ is a name; write $x_e$ for the real named. For a property $\mathcal P$ of reals put $I_{\mathcal P}=\{e\in\mathcal R: \mathcal P(x_e)\}$.

**Upper bound.** $\mathcal P$ is *$\Gamma$ on computable reals* if $I_{\mathcal P}=\mathcal R\cap S$ for some $S\in\Gamma$.

**Completeness.** $\mathcal P$ is *$\Gamma$-complete on computable reals* if it is $\Gamma$ on computable reals and for every $X\in\Gamma$ there is a computable $f$ with $f(n)\in\mathcal R$ for all $n$ and $n\in X\iff f(n)\in I_{\mathcal P}$. (The reduction never leaves $\mathcal R$, so the $\Pi^0_2$ condition "is a name" plays no role in the hardness.)

We use the standard complete sets (Soare, *Recursively enumerable sets and degrees*, Ch. IV): $\mathrm{Inf}=\{n:W_n\text{ infinite}\}$ is $\Pi^0_2$-complete, $\mathrm{Fin}$ is $\Sigma^0_2$-complete, and for every $\Pi^0_3$ set $X$ there is a computable $h$ with $n\in X\iff\forall i\ W_{h(n,i)}\text{ finite}$ (write $X=\{n: \forall i\,Q(n,i)\}$ with $Q\in\Sigma^0_2$ and m-reduce $Q$ uniformly to $\mathrm{Fin}$). By the hierarchy theorem no $\Pi^0_3$-complete set is $\Sigma^0_3$, hence none is $\Sigma^0_2$.

**Basic predicates.** For a computable $x$ and rationals $a$, $c>0$: "$x<a$", "$x\neq a$", "$|x-a|<c$" are $\Sigma^0_1$ uniformly in a name of $x$ (search $n$ with $r_n+2^{-n}<a$, etc.); "$x=a$", "$|x-a|\ge c$" are $\Pi^0_1$. For integers $q\ge1$: $\|qx\|<c$ is $\Sigma^0_1$ and $\|qx\|\ge c$ is $\Pi^0_1$ (only $|p|\le q(|r_0|+2)$ matter).

**Exponents.** $\mu(x)=\sup\{\nu: \ 0<|x-p/q|<q^{-\nu}\text{ for infinitely many }p/q\}$; $\mu=1$ on $\mathbb Q$, $\mu\ge2$ on $\mathbb R\setminus\mathbb Q$. $x$ is *badly approximable* (BA) if $\inf_{q\ge1}q\|qx\|>0$ (this excludes rationals). The pair $(\alpha,\eta)$ is *inhomogeneously badly approximable* (IBA) if $\inf_{q\ge1}q\|q\alpha-\eta\|>0$. For $b\ge2$, $v'_b(x)$ is the Amou–Bugeaud exponent: the supremum of $v\ge0$ such that $|x-a/(b^s(b^t-1))|<(b^s(b^t-1))^{-1-v}$ has infinitely many solutions $(a,s,t)$, $s\ge0,t\ge1$.

## 1. Continued-fraction facts

Let $x=[0;a_1,a_2,\dots]$ with convergents $p_n/q_n$ ($q_0=1$, $q_1=a_1$, $q_{n+1}=a_{n+1}q_n+q_{n-1}$).

**(CF0)** $\frac{1}{(a_{n+1}+2)q_n^2}<\left|x-\frac{p_n}{q_n}\right|<\frac{1}{a_{n+1}q_n^2}$, and $|q_nx-p_n|<1/q_{n+1}\le 1/(a_{n+1}q_n)$.

**(CF1)** $\mu(x)=2+\limsup_{n}\dfrac{\log a_{n+1}}{\log q_n}$.

*Proof.* "$\ge$": by (CF0), $|x-p_n/q_n|<q_n^{-2-\log a_{n+1}/\log q_n}$. "$\le$": let $\nu>2$ and $0<|x-p/q|<q^{-\nu}$ with $q$ large, $\gcd(p,q)=1$. Then $|x-p/q|<1/(2q^2)$, so by Legendre's theorem $p/q=p_n/q_n$ for some $n$, and (CF0) gives $q_n^{-\nu}>1/((a_{n+1}+2)q_n^2)$, i.e. $\nu-2<\log(a_{n+1}+2)/\log q_n$. As $q_n\to\infty$ and $\log(a+2)-\log a\le\log 3$, the claim follows. $\square$

**(CF2)** $x$ is BA iff $(a_n)$ is bounded (classical; from (CF0) and Legendre).

**(CF3)** If $(a_n)$ is a computable sequence of positive integers, uniformly in an index for it, the real $[0;a_1,a_2,\dots]$ has a name computable from that index: $q_n\ge 2^{(n-1)/2}$ and $|x-p_n/q_n|<q_n^{-2}$, so $r_k=p_{2k+3}/q_{2k+3}$ works.

**(CF4)** If $a_n=\lceil q_{n-1}^{t_n}\rceil$ with $t_n\ge0$, then $|\log a_n-t_n\log q_{n-1}|\le\log2$.

## 2. Upper bounds

**Proposition 2.1.** On computable reals:
1. irrational: $\Pi^0_2$;  $\mu\ge r$ ($r$ rational): $\Pi^0_2$;  $\mu=\infty$: $\Pi^0_2$;
2. BA: $\Sigma^0_2$;  IBA (for computable pairs): $\Sigma^0_2$;
3. $\mu\le r$ ($r$ rational): $\Pi^0_3$;  $\mu=2$: $\Pi^0_3$;  $v'_b=0$: $\Pi^0_3$;
4. for a pair $(\alpha,\beta)$: "$\inf_{q\ge1}q\|q\alpha\|\|q\beta\|=0$" is $\Pi^0_2$; for a quadruple, "$\inf_{q\ne0}|q|\,\|q\alpha_1-\eta_1\|\,\|q\alpha_2-\eta_2\|>0$" is $\Sigma^0_2$;
5. for a power series $f\in\mathbb Z[[z]]$ with computable coefficients: "the Hankel determinants $H_k(f)$ are non-zero along a set of indices with bounded gaps" is $\Sigma^0_2$.

*Proof.* (1) $x\notin\mathbb Q\iff\forall p,q\ (x\ne p/q)$: $\forall\Sigma^0_1$. $\mu\ge r\iff\forall k\,\forall Q\,\exists q>Q\,\exists p: \ 0<|x-p/q|<q^{-r+1/k}$ (the matrix is $\Sigma^0_1$; $q^{-r+1/k}$ is a computable real, compared via rational approximations). $\mu=\infty\iff\forall N: \mu\ge N$.

(2) BA $\iff\exists k\,\forall q\ge1:\ \|qx\|\ge 1/(kq)$: $\exists\Pi^0_1$. IBA likewise.

(3) $\mu\le r\iff\forall k\,\exists Q\,\forall q>Q\,\forall p: \ \big(x=p/q\ \vee\ |x-p/q|\ge q^{-r-1/k}\big)$, a $\forall\exists\Pi^0_1$ form. $\mu=2\iff(\mu\le2)\wedge(x\notin\mathbb Q)$. $v'_b(x)=0\iff\forall k\,\exists N\,\forall(a,s,t)$ with $D=b^s(b^t-1)>N$: $|x-a/D|\ge D^{-1-1/k}$.

(4) $\forall k\,\forall Q\,\exists q>Q: \ q\|q\alpha\|\|q\beta\|<1/k$ is $\Pi^0_2$ (the product of the two distances is $<c$ iff there are rationals witnessing it, $\Sigma^0_1$). The second is $\exists k\,\forall q\ne0$ of a $\Pi^0_1$ matrix.

(5) $\exists G\,\forall n\,\exists k\in[n,n+G]:\ H_k(f)\ne0$; $H_k(f)$ is an integer computable from finitely many coefficients, so the part after $\exists G$ is $\Pi^0_1$. $\square$

## 3. Completeness

**Theorem 3.1 (irrationality).** Irrationality is $\Pi^0_2$-complete on computable reals.

*Proof.* Given $n$, let $E_n$ be the set of stages $s$ at which $W_{n,s}\ne W_{n,s-1}$ and put $x_{f(n)}=\sum_{s\in E_n}10^{-s!}$, computable uniformly. If $W_n$ is finite, $E_n$ is finite and $x$ is rational. If $W_n$ is infinite, the decimal expansion has digit $1$ exactly at the positions $s!$, $s\in E_n$, whose gaps tend to infinity, so it is not eventually periodic and $x$ is irrational. Reduce $\mathrm{Inf}$. $\square$

**Theorem 3.2 ($\mu\ge r$, Liouville).** For each rational $r>2$, "$\mu\ge r$" is $\Pi^0_2$-complete; so is "$\mu=\infty$". For $r=2$, "$\mu\ge2$" is irrationality (3.1).

*Proof.* Build $x=[0;a_1,a_2,\dots]$ stage by stage: $a_s=\lceil q_{s-1}^{\,r-2}\rceil$ if $W_n$ receives a new element at stage $s$, else $a_s=1$. By (CF1),(CF4): if $W_n$ is infinite, $\limsup\log a_{s}/\log q_{s-1}=r-2$, so $\mu=r$; if finite, eventually $a_s=1$, so $\mu=2<r$. For Liouville use $a_s=\lceil q_{s-1}^{\,s}\rceil$ at new elements: $\mu=\infty$ or $\mu=2$. Computability by (CF3). $\square$

**Theorem 3.3 (bad approximability).** BA is $\Sigma^0_2$-complete.

*Proof.* $a_s=1+|W_{n,s}|$. Bounded iff $W_n$ finite; apply (CF2), reduce $\mathrm{Fin}$. $\square$

**Theorem 3.4 (exponent at most $r$; exponent two).** For each rational $r\ge2$, "$\mu\le r$" is $\Pi^0_3$-complete on computable reals. "$\mu=2$" is $\Pi^0_3$-complete, and remains so on the subclass of irrational computable reals given by computable continued fractions.

*Proof.* Let $X$ be $\Pi^0_3$, $n\in X\iff\forall i\ W_{h(n,i)}$ finite. Put $t_i=r-2+2^{-i}$. An *event* is a pair $(i,y)$ with $y\in W_{h(n,i)}$; at stage $s$ add to a FIFO queue all pairs $(i,y)$ with $i\le s$ and $y\in W_{h(n,i),s}$ not yet queued. At stage $s$, if the queue is non-empty pop its head $(i,y)$ and set $a_s=\lceil q_{s-1}^{\,t_i}\rceil$; otherwise $a_s=1$. Every event is queued at some stage and popped later (finitely many items precede it and one item is popped per stage), so the number of $s$ with exponent $t_i$ equals $|W_{h(n,i)}|$.

If $n\in X$: fix $\delta>0$. Only the finitely many $i$ with $2^{-i}>\delta$ have $t_i>r-2+\delta$, and each contributes finitely many stages. Hence for all large $s$, $a_s=1$ or $a_s=\lceil q_{s-1}^{t}\rceil$ with $t\le r-2+\delta$, and by (CF4) $\limsup\log a_s/\log q_{s-1}\le r-2+\delta$. With (CF1), $\mu(x)\le r+\delta$ for every $\delta$, so $\mu(x)\le r$; as $x$ is irrational, $\mu(x)\ge2$.

If $n\notin X$: some $W_{h(n,i)}$ is infinite, so infinitely many $s$ have $a_s=\lceil q_{s-1}^{t_i}\rceil$ and $\mu(x)\ge r+2^{-i}>r$.

Thus $n\in X\iff\mu(x_{f(n)})\le r$, and for $r=2$, $\iff\mu(x_{f(n)})=2$. $\square$

**Theorem 3.5 (inhomogeneous bad approximability).** With $\eta=1/2$ fixed, the property "$(\alpha,1/2)$ is IBA" is $\Sigma^0_2$-complete on computable $\alpha$. Consequently the Littlewood-type property "$\inf_{q\ne0}|q|\,\|q\alpha_1-\eta_1\|\,\|q\alpha_2-\eta_2\|>0$" is $\Sigma^0_2$-complete on computable quadruples (already along $\alpha_2=0,\eta_1=\eta_2=1/2$).

*Lemma A.* If $\|q\alpha\|\ge c/q$ for all $q\ge1$, then $q\|q\alpha-\tfrac12\|\ge c/4$ for all $q\ge1$.

*Proof.* If $q\alpha=m+\tfrac12+\delta$ with $|\delta|=\|q\alpha-\tfrac12\|$, then $2q\alpha=(2m+1)+2\delta$, so $c/(2q)\le\|2q\alpha\|\le2|\delta|$. $\square$

*Lemma B.* If $q_m$ is even and $a_{m+1}\ge1$, then $q=q_m/2$ satisfies $q\|q\alpha-\tfrac12\|\le 1/(4a_{m+1})$.

*Proof.* $\gcd(p_m,q_m)=1$ forces $p_m$ odd, so $p_m/2\equiv\tfrac12\pmod1$. By (CF0), $|q\alpha-p_m/2|=\tfrac12|q_m\alpha-p_m|<1/(2a_{m+1}q_m)$, and multiply by $q=q_m/2$. $\square$

*Proof of 3.5.* Build $\alpha=[0;a_1,\dots]$. At each stage append $a=1$, except when $W_n$ receives its $k$-th element: then (i) if the current last denominator $q_{\rm last}$ is even, append $1$ (the new denominator $q_{\rm last}+q_{\rm prev}$ is odd because $q_{\rm prev}$ is odd); (ii) now $q_{\rm last}$ is odd: append $a\in\{1,2\}$ with $a\equiv q_{\rm prev}\pmod 2$, making the new denominator $q_m=aq_{\rm last}+q_{\rm prev}$ even; (iii) append $a_{m+1}=k+2$. If $W_n$ is finite, all but finitely many partial quotients are $\le2$, $\alpha$ is BA (CF2), and Lemma A gives IBA. If $W_n$ is infinite, Lemma B gives $q$ with $q\|q\alpha-\tfrac12\|\le1/(4(k+2))$ for every $k$, so the infimum is $0$. Reduce $\mathrm{Fin}$. For the quadruple, $\|q\cdot0-\tfrac12\|=\tfrac12$ and $\|{-q}\alpha-\tfrac12\|=\|q\alpha-\tfrac12\|$, so the product infimum is $\tfrac12\inf_{q\ge1}q\|q\alpha-\tfrac12\|$. $\square$

## 4. Consequences (the part no instance gives alone)

**Corollary 4.1 (certificate gap).** Let $S$ be any $\Sigma^0_2$ set of indices with $S\cap\mathcal R\subseteq I_{\mu=2}$ (a $\Sigma^0_2$ *sufficient criterion* for exponent two). Then $S\cap\mathcal R\ne I_{\mu=2}$; in fact for the reduction $f$ of 3.4 (with $r=2$) there is $n$ with $\mu(x_{f(n)})=2$ and $f(n)\notin S$. The same holds with $\Pi^0_2$ in place of $\Sigma^0_2$.

*Proof.* Otherwise $X=f^{-1}(S)$ would be $\Sigma^0_2$ (resp. $\Pi^0_2$) and $\Pi^0_3$-complete. $\square$

By 2.1(5), the bounded-gap Hankel criterion (Bugeaud–Han–Wen–Yao), and every criterion of the form "some reduction modulo a prime is a quadratic irrational over $\mathbb F_p(z)$" (a $\Sigma^0_1$ condition once a relation is certified), are $\Sigma^0_2$ criteria. Corollary 4.1 says that as *general* tools on computable reals they cannot capture exponent two. It does not say anything about Mahler values specifically: whether some $2$-Mahler value $f(1/b)$ with $\mu=2$ has Hankel determinants vanishing along arbitrarily long gaps is open (Question 1 in the README).

**Corollary 4.2 (no uniform exponent oracle below $0''$).** The map $e\mapsto\mu(x_e)$ on irrational computable reals is not computable from $0''$ in the sense that $\{e: \mu(x_e)\le2\}$ is not $\Delta^0_3$. Each individual statement "$\mu(\xi)=2$" for a fixed computable $\xi$ is a single true or false $\Pi^0_3$ sentence; the theorems of the instance table are true $\Pi^0_3$ sentences, and families of them indexed by integers (all $b\ge2$, all $(t,s)$) remain single $\Pi^0_3$ sentences.

**Remark 4.3 (where each question sits).** Statements whose failure is witnessed by one approximation ("$\mu\ge r$", irrationality, Littlewood at one pair) are $\Pi^0_2$: "infinitely many good approximations". Statements asserting a uniform lower bound for $|x-p/q|$ with a fixed constant are $\Sigma^0_2$ (BA, IBA, the inhomogeneous Littlewood counterexamples, Hankel gap certificates). Statements asserting a bound on an *exponent*, which quantifies over all $\varepsilon$ and allows finitely many exceptions for each, are $\Pi^0_3$ ("$\mu\le r$", "$\mu=2$", "$v'_b=0$"). The theorems in Section 3 show that, on computable reals, each level is attained exactly.

## 5. What is not proved

- $\Pi^0_3$-completeness of $v'_b=0$, and of $\mu=2$ inside the class $\{\sum_{n\in A}b^{-n}:A\text{ computable}\}$ (the class of Hexagon 2612.01206). The combinatorial criterion of 2612.01206 is itself a $\Pi^0_3$ condition on $A$, which is consistent with completeness; a proof needs control of periodic windows across inserted blocks.
- $\Sigma^0_2$-completeness of the inhomogeneous Littlewood property on quadruples with algebraically independent coordinates (the setting of 2612.01238); our reduction uses the degenerate $\alpha_2=0$.
- Whether the index set of homogeneous Littlewood counterexamples, which is $\Sigma^0_2$ and empty if and only if Littlewood's conjecture holds, is $\Sigma^0_2$-complete when non-empty.
