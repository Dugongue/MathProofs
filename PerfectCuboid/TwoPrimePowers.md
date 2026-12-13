# Effective finiteness with two variable prime powers

**Theorem.** Suppose an edge $a$ of a primitive perfect cuboid satisfies

$$
N=\frac{a}{\gcd(a,2)}=m Q R,\qquad Q=q^i<R=r^j
$$

where $q,r$ are distinct primes, $i,j$ are positive and $\gcd(m,qr)=1$. Then

$$
Q<120m^{10},\qquad R<\sqrt{2}\,(m Q)^2.
$$

Consequently for each fixed positive integer $m$ there are only finitely many such primitive cuboids, effectively enumerable. The primes and exponents may all vary. The prime 2 is allowed. The bound is intended to prove finiteness. For $i=j=1$ and odd primes, [the two-prime bound](TwoLargePrimes.md) is much smaller.

For context, the case of an edge supported on only two primes already has a full exclusion, see [the EdgeTwoPrimes development](https://github.com/yachi/lean-playground). Here we allow an unrestricted additional factor $m$ and derive explicit bounds in terms of its size. The argument uses the factor pairs from [the single prime-power bound](PrimePowerEdges.md), which gives the stated bound on $R$ immediately. It remains to bound $Q$.

## Orienting the factor pairs

Let $b,c$ be the other edges, $d^2=b^2+c^2$, and $\epsilon_b=\epsilon_c=1$, $\epsilon_d=-1$. For each row $k=b,c,d$ the two factors

$$
\frac{\sqrt{a^2+k^2}\pm k}{\gcd(a,2)}
$$

have product $N^2$. Choose either factor divided by $N$ as $z_k$, and put $Z_k=\max(z_k,1/z_k)$. For $f(z)=z-1/z$ we have

$$
Z_k>1,\qquad f(Z_k)=2k/a,\qquad
\sum_k\epsilon_k f(z_k)^2=0.
$$

All three $Z_k$ are distinct. The largest is less than $\sqrt2$ times the second largest, since $f(v)/f(u)>v/u$ for $v>u>1$. For the two largest ratios $Z_x,Z_y$ and the third $Z_w$ we also have

$$
|Z_x^2-Z_y^2|<Z_w^2+1
$$

by expanding $f^2$.

Let $S_k$ be the smaller of the powers of $q$ in the two factors, and $T_k$ the corresponding power of $r$. Each prime divides both factors in at most one row, since that would make the corresponding partner divisible by that prime, and two such partners would violate primitivity. Thus $S=\prod S_k$ divides $Q$, and $T=\prod T_k$ divides $R$.

We will use a divisibility rule. If $S_k=S>1$, write the other rows' factors as $Q^2u_x,v_x$ and $Q^2u_y,v_y$. Then

$$
S^2\mid\epsilon_xu_x^2+\epsilon_yu_y^2,\qquad
S^2\mid\epsilon_xv_x^2+\epsilon_yv_y^2.
$$

The second assertion follows by reducing the relation on the squared factor differences modulo $S^2$, and the first follows by $u_xv_x=u_yv_y=(mR)^2$ coprime to $S$. Neither signed sum vanishes, since cancellation would make the two partners equal. The same rule holds for $T,R$.

Set $L=m^2$ and $t=R/Q>1$. By orienting the rows we can use either of two forms, according to whether the higher powers of the two primes are in the same factor or opposite factors. Ties may be resolved either way. Write $U_k$ for a positive divisor of $L$, and $U_k'=L/U_k$.

$$
\mathrm{I}:\quad z_k=\frac{U_k QR}{m S_k T_k},
\qquad
\mathrm{II}:\quad z_k=\frac{U_k t S_k}{m T_k}.
$$

Every type II row has $Z_k\le mR$ since $S_k\le Q$ and $T_k\le R$. Call a row with $S_k=T_k=1$ ordinary. At least one such row exists. We may assume $Q>2L$ throughout.

## An ordinary row of type I

This row has $Z_x\ge QR/m>2mR$. At least one other row $y$ must have $Z_y\ge Z_x/\sqrt2>mR$. It is type I and $Z_y=z_y$ since $1/z_y\le m$. Consequently $n_y=S_yT_y<2L$.

If the remaining row is type II, the first two ratios differ by at least $QR/(mn_y)$, by their common denominator. Multiplying by their sum gives

$$
\frac{(QR/m)^2}{2L}<|Z_x^2-Z_y^2|<(mR)^2+1<2L R^2.
$$

This gives $Q^2<4L^3$.

Suppose all rows are type I. If both primes occur on both sides in the same row, or just one prime does so, the divisibility rule gives $(ST)^2\mid U_x^2\pm U_v^2$ for the two ordinary rows $x,v$, with the signs chosen according to their roles. Hence $ST\le\sqrt2 L$. This also holds if $S=T=1$.

If instead the two exceptional rows are different, exchange the prime names locally if necessary so that $n_y=S<2L$ and the last row has $n_w=T$. Applying the rule at $r$ to $x,y$, canceling powers of $q$, gives

$$
T^2\mid U_x^2 S^2\pm U_y^2,\qquad T\le\sqrt2 L S<3L^2.
$$

In all cases $ST\le6L^3$ and $\max_k S_kT_k\le3L^2$. Expand the relation on $f^2$ as

$$
H P^2 + K/(QR)^2=2L,\qquad P=QR/(ST),
$$

where $H=\sum_k\epsilon_k(U_kST/(S_kT_k))^2$ and $K=\sum_k\epsilon_k(U_k'S_kT_k)^2$ are integers. If $K\ne0$, then $(QR)^2\mid K$ and $QR\le3\sqrt2 L^3$. Otherwise $P^2\mid2L$, so $P=1$ by coprimality with $L$. Then $QR=ST\le6L^3$. Both suffice.

## All rows of type II

We first bound $S,T$. If at most one row is exceptional, the two ordinary rows give $(ST)^2\mid U_x^2\pm U_y^2$ by the rule and coprimality, so $ST\le\sqrt2 L$.

Otherwise label the ordinary row $x$, the row with $S_y=S$ by $y$, and the row with $T_w=T$ by $w$. For this paragraph we may exchange the two prime names and reciprocate all oriented ratios, so that $y$ is an edge partner. Write $W=U_x,V=U_y,U=U_w'$ and $W'=L/W$. The factors containing $Q^2$ in $x,w$ have remaining parts $W',UT$, while those containing $R^2$ in $x,y$ have remaining parts $W,VS$. The rule gives

$$
S^2\mid (UT)^2-(W')^2,\qquad T^2\mid(VS)^2\pm W^2.
$$

Let $e=\gcd(U,W')$ and $h=\gcd(V,W)$. Since the least common multiples divide $L$, we have $U/e\le W$, $V/h\le W'$. Cancel the gcds in the divisibilities. In the first, the prime power $S^2$ divides a difference of squares of numbers prime to $S$. For odd $q$ it divides one linear factor, and for $q=2$ one factor has 2-adic valuation exactly one. Hence

$$
S^2\le2(W T+W'),\qquad T\le W'S+W.
$$

In particular $S^2\le2LS+2W^2+2W'\le2LS+4L^2$, giving $S<4L$ and $T\le5L^2$. Returning to the original prime order, we have in all cases

$$
\min(S,T)\le4L,\qquad \max(S,T)\le5L^2.
$$

Now put

$$
H=\sum_k\epsilon_k(U_k S_k T/T_k)^2,\qquad
K=\sum_k\epsilon_k(U_k' T_k S/S_k)^2.
$$

Expanding the relation gives

$$
H(R^2/T)^2+K(Q^2/S)^2=2L Q^2 R^2.
$$

Therefore $(Q/S)^2\mid H$ and $(R/T)^2\mid K$. If either coefficient vanishes, the corresponding square divides $2L$ by the same equation and coprimality, hence equals 1. Since $|H|,|K|\le2L^2 S^2T^2$, in all cases

$$
Q\le\sqrt2 L S^2 T,\qquad R\le\sqrt2 L S T^2.
$$

Taking the smaller bound gives $Q\le80\sqrt2 L^5<120L^5$.

## Mixed types with all ordinary rows of type II

If both primes split in a single row then $(ST)^2\mid U_x^2\pm U_y^2$ for the ordinary rows, so $ST\le\sqrt2 L$. The exceptional type I ratio is at least $QR/(mST)$, while the ordinary ratios are at most $mt$. Hence $Q^2\le\sqrt2 L ST\le2L^2$.

Otherwise label the ordinary row $x$ and choose different rows $y,w$ carrying $S,T$ respectively. If one of $S,T$ is 1 we assign it an unused row. With $W=U_x,V=U_y$ we can orient the ratios as

$$
z_x=Wt/m,\qquad z_y=VAt/m,\qquad z_w=U QR/(mD),
$$

where $A=S$ for type II and $A=Q^2/S$ for type I at $y$. Similarly $D=R^2/T$ for type II and $D=T$ for type I at $w$. Here $U$ is a divisor of $L$, using the reciprocal orientation for type II at $w$. Put $C=Q^2/A$.

Since $Z_x\le mt$ and $Z_y\le mAt$, the largest-ratio bound gives $z_w\le\sqrt2 mAt$, hence $D\ge C/(2L)$.

If $A\ge2L$ then $z_y\ge2mt$, so $Z_w\ge z_y/\sqrt2>mt$. As $1/z_w\le mt$, we have $Z_w=z_w$, and $D\le2L C$. Now $z_y,z_w$ are the two largest ratios and

$$
|z_y-z_w|=\frac{At}{mD}|VD-UC|\ge\frac{At}{mD}.
$$

Multiplying by their sum yields

$$
\frac{A^2 t^2}{L D}\le |z_y^2-z_w^2|<L t^2+1<2L t^2,
\qquad A^2<2L^2D.
$$

If $y$ is type I, then $A\ge Q>2L$ and $C\le Q$, so $Q^2\le A^2<4L^3 Q$.

Otherwise $w$ is type I, and $D=T$. The divisibility rule at $r$ gives $T^2\mid W^2\pm(VA)^2$ if $T>1$, so $D\le\sqrt2 LA$ in any case. The preceding inequality for $A\ge2L$ gives $A<3L^3$, which also holds when $A<2L$. Thus

$$
Q^2=AC\le2L A D\le2\sqrt2 L^2 A^2<27L^8.
$$

This completes all cases. For the final finiteness statement, each allowed $N$ yields at most two choices of $a$, then finitely many pairs of factors of $N^2$. Their differences recover the partner lengths, so every candidate can be tested by integer arithmetic.
