# Three simultaneous moduli for Markov uniqueness

ProofAtlas 425 asks whether the maximum $m$ determines a positive Markov triple up to permutation. The large-height result claimed by [Tang and collaborators](https://hexagonmath.org/2612.05259v5) leaves a range of possible exceptions. We give a sufficient condition valid at any height. The argument combines the companion congruences familiar from [Zhang](https://arxiv.org/abs/math/0612620) with the two positive quadratic equations of [Heffern](https://hexagonmath.org/2611.00437v1). We include the derivation so the criterion requires no numerical verification.

## Criterion

Write $t=3m$, $\delta=\gcd(2,m)$ and $n=m/\delta$. For $m>2$ put

$$
U=\max\{F:F\mid n,\ F\le\sqrt n,\ \gcd(F,n/F)=1\}.
$$

**Theorem.** The maximum is unique if any odd prime power dividing either $t-2$ or $t+2$ is at least

$$
U^2+1+\frac{U^4}{t}.
$$

More precisely, in a collision there must be a single coprime splitting $n=FE$, $1<F\le E$, satisfying all the following conditions. Set $R=F^2$ and $H=1+R^2/t$. There must be integers $s,r$ of the same parity with

$$
\frac{2R}{\sqrt{t+2}}\le s<H,\qquad
0\le r\le s-2,\qquad s-r\le \frac{2R}{\sqrt{t+2}},
$$

$$
s^2\equiv R^2\pmod{t-2},\qquad r^2\equiv R^2\pmod{t+2},
\qquad (t+2)s^2-(t-2)r^2=4R^2 .
$$

In particular for **every** pair of odd prime powers $P\mid t-2$ and $Q\mid t+2$, some positive multiples $iP,jQ$ each lie strictly between $R-H$ and $R+H$ and satisfy

$$
0<\big||R-iP|-|R-jQ|\big|\le 2R/\sqrt{t+2}.
$$

Thus even when both prime powers are below the size threshold, the two distances must match within a much narrower interval if $R$ is comparable to $m$. The same $F$ must work for all these pairs.

## From the two occurrences to one quadratic equation

All triples satisfy $a^2+b^2+m^2=3abm$ and are pairwise coprime. Indeed for sorted entries $a\le b\le m$ the quadratic in the last entry takes value $a^2+(2-3a)b^2<0$ at $b$ unless $a=b=1$. Replacing the largest entry by $3ab-m$ therefore gives a positive integer below $b$ and preserves all pairwise gcds. Descent ends at $(1,1,1)$ or $(1,1,2)$.

In a collision write the two occurrences as $(a,b,m)$ and $(c,d,m)$ with $a<c<d<b<m$. To justify the order, the equation at fixed $a$ has at most one root $b\le m$ since the other is $3am-b>m$. Equality of the smaller entries within a triple is excluded by coprimality and $m>2$. On $0<u,v\le m$ with $u,v\ge1$ the expression $u^2+v^2-tuv$ decreases strictly in each coordinate. This forces the reverse order of the second entries.

Put

$$
A=bd-ac,\quad X=tac-ad-bc,\qquad
B=bc-ad,\quad Y=tad-bd-ac .
$$

These are positive by the order and $t=3m$. The following identities hold:

$$
AB=m^2(ab-cd),\qquad
A^2+tAX+X^2=B^2+tBY+Y^2=m^4 .
$$

The first follows by expanding $cd(a^2+b^2)-ab(c^2+d^2)$. For the second take $\lambda+\lambda^{-1}=t$ with $\lambda>1$. The products of $b-a\lambda$ with $d-c\lambda$ and $d-c\lambda^{-1}$ equal $A+X\lambda$ and $-Y-B\lambda^{-1}$ respectively. Multiply each by its conjugate under $\lambda\leftrightarrow\lambda^{-1}$.

No odd prime $p\mid m$ divides both $A$ and $B$. Otherwise dividing by units gives $b/a=d/c$ and $(b/a)(d/c)=1$ modulo $p$, whereas $(b/a)^2=-1$. Thus each exact odd block $p^e$ of $m$ contributes its square to one of $A,B$ by the product identity. The partner $X$ or $Y$ is divisible by the same square. For instance if $p^{2e}\mid A$ and $v_p(X)<2e$, then $X^2$ is the unique term of lowest valuation in the norm identity, impossible.

For even $m$, the other entries are odd and reduction modulo four gives $m\equiv2\pmod4$. Modulo eight, $tab\equiv tcd\equiv6$, so $ab\equiv cd\pmod4$. Since odd squares are one modulo four this gives $bd\equiv ac$ and $bc\equiv ad$ modulo four. All four quantities $A,B,X,Y$ are therefore divisible by four.

Group the odd blocks assigned to the two pairs into products $F\le E$. Then $FE=n$. Divide the pair assigned $E$ by $\delta^2 E^2$. The resulting positive integers, reordered as $x\ge y$, satisfy

$$
x^2+txy+y^2=F^4=R^2 .
$$

In particular $F>1$. This is where the factorization of the maximum fixes the scale in both companion congruences.

## Simultaneous bounds

Put $s=x+y$ and $r=x-y$. Then

$$
R^2=s^2+(t-2)xy=r^2+(t+2)xy.
$$

This gives both congruences and the asserted exact relation. Also $s\le xy+1<H$ and $s<R$. Since $xy\le s^2/4$ we get the lower bound on $s$. Since $x\ge y$, $R^2\ge(t+2)y^2$, giving the bound on $s-r=2y$.

Every odd prime power $P\mid t-2$ is coprime to $R$, so the two factors $R\pm s$ cannot share its prime. Thus one is a positive multiple of $P$. The identical argument applies to $R\pm r$ for $Q\mid t+2$. This proves the distance test and bounds every such prime power strictly by $R+H$, proving the theorem.

For example, if $n=kq^e$ with $q$ prime, $q^e>k$ and $\gcd(k,q)=1$, then $U=k$. A single odd prime power in either companion exceeding $k^2+1+k^4/(3m)$ suffices, irrespective of the number of prime factors of $k$. The argument does not rule out all simultaneous splittings when the companion prime powers are small.
