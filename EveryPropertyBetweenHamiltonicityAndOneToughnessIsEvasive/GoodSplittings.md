# Splittings with a Good product

A positive integer is **Good** if at most one prime $p$ has $p^2$ dividing it. The proof of the main theorem needs, for every non-Good $n\ge 36$, a splitting $n-2=N+m$ with $2\le N$, $m\ge N+2$ and $Nm$ Good. We prove the stronger statement that the odd part of $Nm$ can be taken squarefree. Results of this kind are close relatives of the classical theorem that the number of representations of $s$ as a sum of two squarefree numbers grows linearly in $s$ (Estermann [Es]); we give a self-contained elementary proof with explicit constants, valid from $s=50$ on.

Throughout, $t$ denotes an odd prime, $q_1=3<q_2=5<q_3=7<\dots$ are the odd primes in increasing order, $P_k=q_1q_2\cdots q_k$ (so $P_4=1155$, $P_5=15015$, $P_6=255255$, $P_7=4849845$, $P_8=111546435$), and $\pi_{\rm odd}(x)$ is the number of odd primes $\le x$. Since the odd primes $\le x$ are among the $\lfloor (x-1)/2\rfloor$ odd integers in $[3,x]$,
$$\pi_{\rm odd}(x)\le \frac{x-1}{2}\qquad(x\ge1). \tag{1}$$

## 1. Two constants

**Lemma 1.** $\displaystyle\sigma:=\sum_{t\text{ odd prime}}\frac1{t^2}<0.2084 .$

*Proof.* The odd primes up to $23$ contribute
$$\tfrac19+\tfrac1{25}+\tfrac1{49}+\tfrac1{121}+\tfrac1{169}+\tfrac1{289}+\tfrac1{361}+\tfrac1{529}<0.11112+0.04+0.02041+0.00827+0.00592+0.00347+0.00278+0.00190<0.1939,$$
where each fraction has been replaced by a decimal at least as large. Every prime $t\ge29$ has the form $6j\pm1$ with $j\ge5$, and $(6j+1)^{-2}<(6j-1)^{-2}$. Since $x\mapsto(6x-1)^{-2}$ is decreasing, $(6j-1)^{-2}\le\int_{j-1}^{j}(6x-1)^{-2}\,dx$, so the primes $t\ge29$ contribute at most
$$2\sum_{j\ge5}\frac1{(6j-1)^2}\le 2\int_4^\infty\frac{dx}{(6x-1)^2}=\frac{2}{6\cdot 23}=\frac1{69}<0.0145 .$$
Hence $\sigma<0.1939+0.0145=0.2084$. ∎

For an odd prime $t$ put $g(t)=\dfrac1t-\dfrac2{t^2}=\dfrac{t-2}{t^2}>0$, and let $G_k=\sum_{i=1}^k g(q_i)$.

**Lemma 2.** (a) If $T$ is a set of $k\ge2$ odd primes, then $\sum_{t\in T}g(t)\le G_k$; if $|T|\le3$, then $\sum_{t\in T}g(t)\le G_3$.
(b) $G_3<0.3332$, $G_4<0.4076$, $G_5<0.4727$, $G_6<0.5246$, $G_7<0.5717$.

*Proof.* (a) As a function of a real variable, $g'(t)=(4-t)/t^3<0$ for $t>4$, so $g(5)>g(7)>g(11)>\cdots$. Also $g(5)=\tfrac3{25}>g(3)=\tfrac19>g(7)=\tfrac5{49}$. Hence for $k\ge2$ the $k$ largest values of $g$ on the odd primes are $g(q_1),\dots,g(q_k)$, which gives the first claim; the second follows because $g>0$.
(b) Using upper decimal approximations, $g(3)<0.11112$, $g(5)=0.12$, $g(7)<0.10205$, $g(11)=\tfrac9{121}<0.07439$, $g(13)=\tfrac{11}{169}<0.06509$, $g(17)=\tfrac{15}{289}<0.05191$, $g(19)=\tfrac{17}{361}<0.04710$. Adding successively gives $G_3<0.33317$, $G_4<0.40756$, $G_5<0.47265$, $G_6<0.52456$, $G_7<0.57166$. ∎

## 2. The splitting

**Proposition 1.** For every integer $s\ge50$ there is an integer $N$ with $2\le N\le (s-2)/2$ such that no odd prime square divides $N(s-N)$. For such $N$ the number $N(s-N)$ is Good and $s-N\ge N+2$.

*Proof.* Let $Y=\lfloor (s-2)/2\rfloor\ge (s-3)/2$. Call $N\in[1,Y]$ *bad* if $t^2\mid N(s-N)$ for some odd prime $t$, and *good* otherwise. It suffices to show that there are at least two good $N\in[1,Y]$; then one of them is $\ge2$. For a good $N$, the only prime whose square can divide $N(s-N)$ is $2$, so $N(s-N)$ is Good; and $N\le (s-2)/2$ gives $s-N\ge N+2$.

*When is $t^2\mid N(s-N)$?*

* If $t\mid s$: when $t\mid N$, also $t\mid s-N$, so $t^2\mid N(s-N)$; when $t\nmid N$, also $t\nmid s-N$, so $t\nmid N(s-N)$. Thus $t^2\mid N(s-N)\iff t\mid N$.
* If $t\nmid s$: $t$ cannot divide both $N$ and $s-N$, so $t^2\mid N(s-N)\iff N\equiv0$ or $N\equiv s\pmod{t^2}$. In the first case $t^2\le N\le Y<s$, in the second $t^2\le s-N\le s-1$. So this can only happen when $t^2<s$.

Let $k$ be the number of odd primes dividing $s$, let $R$ be their product, and note that $s\ge R\ge P_k$.

**Case $k\le7$ (union bound).** An interval $[1,Y]$ contains at most $Y/L+1$ integers of a given residue class modulo $L$, and at most $Y/L$ multiples of $L$. Hence
$$\#\{\text{bad }N\}\le\sum_{t\mid s}\frac Yt+\sum_{t\nmid s,\ t^2<s}\Bigl(\frac{2Y}{t^2}+1\Bigr)\le Y\Bigl(2\sigma+\sum_{t\mid s}g(t)\Bigr)+\pi_{\rm odd}(\sqrt s),$$
where we used $\frac1t=g(t)+\frac2{t^2}$ for $t\mid s$ and extended the sum of $2/t^2$ to all odd primes. By Lemmas 1 and 2, $2\sigma+\sum_{t\mid s}g(t)\le 1-\rho_k$ with

| $k$ | $0,1,2,3$ | $4$ | $5$ | $6$ | $7$ |
|---|---|---|---|---|---|
| bound for $2\sigma+\sum_{t\mid s} g(t)$ | $0.4168+0.3332=0.75$ | $0.8244$ | $0.8895$ | $0.9414$ | $0.9885$ |
| $\rho_k$ | $6/25$ | $1/6$ | $1/10$ | $1/20$ | $1/125$ |

(each bound in the second row is at most $1-\rho_k$). Using $Y\ge(s-3)/2$ and (1),
$$\#\{\text{good }N\}\ge Y\rho_k-\pi_{\rm odd}(\sqrt s)\ge\frac{\rho_k(s-3)}2-\frac{\sqrt s-1}2,$$
and this is at least $2$ as soon as $\psi_k(s):=\rho_k(s-3)-\sqrt s-3\ge0$. The function $\psi_k$ is increasing for $\sqrt s\ge1/(2\rho_k)$. We need $s\ge50$ when $k\le3$ and have $s\ge P_k$ when $k\ge4$; at these thresholds, which all exceed $(2\rho_k)^{-2}$,

* $k\le3$, $s=50$: $\psi=0.24\cdot47-\sqrt{50}-3>11.28-7.08-3>0$;
* $k=4$, $s=1155$: $\psi=1152/6-\sqrt{1155}-3>192-34-3>0$;
* $k=5$, $s=15015$: $\psi>1501-123-3>0$;
* $k=6$, $s=255255$: $\psi>12762-506-3>0$;
* $k=7$, $s=4849845$: $\psi>38798-2203-3>0$.

So there are at least two good $N$.

**Case $k\ge8$ (inclusion–exclusion).** Let
$$A=\{N\in[1,Y]:\ \gcd(N,R)=1,\ \text{and } t^2\nmid N(s-N)\text{ for every odd prime }t\nmid s\}.$$
Every $N\in A$ is good (for $t\mid s$ we have $t\nmid N$). Let $A_0=\{N\in[1,Y]:\gcd(N,R)=1\}$. Then
$$|A_0|=\sum_{d\mid R}\mu(d)\Bigl\lfloor\frac Yd\Bigr\rfloor\ge Y\frac{\varphi(R)}R-2^k ,$$
because each of the $2^k$ terms differs from $\mu(d)Y/d$ by at most $1$ and $\sum_{d\mid R}\mu(d)/d=\varphi(R)/R$. For an odd prime $t\nmid s$ with $t^2<s$ and a residue $a\in\{0,s\}$,
$$\#\{N\in A_0:N\equiv a\ (\mathrm{mod}\ t^2)\}=\sum_{d\mid R}\mu(d)\,\#\{N\in[1,Y]:d\mid N,\ N\equiv a\ (\mathrm{mod}\ t^2)\}\le Y\frac{\varphi(R)}{Rt^2}+2^k,$$
since $\gcd(d,t)=1$, so each inner condition is a single residue class modulo $dt^2$, containing $Y/(dt^2)+\theta$ integers of $[1,Y]$ with $|\theta|\le1$. Subtracting these sets for all such $t$ and both residues, and using Lemma 1 and (1),
$$|A|\ge Y\frac{\varphi(R)}R(1-2\sigma)-2^k\bigl(1+2\pi_{\rm odd}(\sqrt s)\bigr)\ge\frac{s-3}2\cdot\frac{\varphi_k}2-2^k\sqrt s=:h(s),$$
where $\varphi_k=\prod_{i\le k}(1-1/q_i)\le\varphi(R)/R$ (the $i$-th smallest prime factor of $R$ is at least $q_i$) and $1-2\sigma>1/2$.

Write $h(s)=a(s-3)-b\sqrt s$ with $a=\varphi_k/4<1$ and $b=2^k$. We claim $a\sqrt{P_k}\ge2b$, that is, $w_k:=\varphi_k\sqrt{P_k}/2^{k+3}\ge1$ for all $k\ge8$. For $k=8$: $\varphi_8=\frac{2\cdot4\cdot6\cdot10\cdot12\cdot16\cdot18\cdot22}{P_8}=\frac{36495360}{111546435}>0.32$ and $\sqrt{P_8}>10^4$, so $w_8>3200/2^{11}>1$. For $k\ge8$, $w_{k+1}/w_k=(1-1/q)\sqrt q/2=(q-1)/(2\sqrt q)>1$ with $q=q_{k+1}\ge29$. This proves the claim. Since $s\ge P_k$,
$$h(s)=\sqrt s\,(a\sqrt s-b)-3a\ge\sqrt s\,(a\sqrt{P_k}-b)-3a\ge b\sqrt s-3a\ge2^8\cdot10^4-1>2 .$$
So $|A|\ge3$, and there are at least two good $N$. ∎

**Corollary 2.** Let $n\ge36$ be an integer that is not Good. Then $n-2=N+m$ with integers $N\ge2$ and $m\ge N+2$ such that no odd prime square divides $Nm$.

*Proof.* If $n\ge52$, apply Proposition 1 to $s=n-2\ge50$ and put $m=s-N$. If $36\le n\le51$: a non-Good integer is divisible by $p^2q^2$ for distinct primes $p,q$, hence by $36$ or by a number $p^2q^2\ge 2^2\cdot5^2=100$. So $n=36$, and $34=3+31$ with $3\cdot31=93$ squarefree. ∎

## References

* [Es] T. Estermann, *On the representations of a number as the sum of two numbers not divisible by $k$-th powers*, J. London Math. Soc. 6 (1931), 37–40.
