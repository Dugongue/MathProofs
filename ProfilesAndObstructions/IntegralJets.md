# The lattice of truncated cosine and sine in an exponential basis

For $d\ge1$ work in $\mathbb Q[t]/(t^{d+1})$. Which rational pairs $(A,B)$ have $A\cos t+B\sin t$ in the integer span of $\exp(jt)$ for integer $j$?

**Criterion.** Require $A,B$ integral and impose the following conditions, with $v_p$ the prime valuation.

* Primes $p\equiv1\pmod4$ impose nothing further.
* For $p\equiv3\pmod4$ put $e=v_p(d!)$, $s=v_p(d)$. Both entries must be divisible by $p^{e-s}$. In addition $p^e$ must divide $A$ for even $d$ and $B$ for odd $d$.
* Write $d=n+r$, $n=4m$, $0\le r<4$, $h=v_2(n!)-m$. For $r=0$ require $2^h\mid A$ and $2^{h-v_2(n)+1}\mid B$. For $r>0$ require $2^h$ dividing both. For $r=2,3$ also require $2^{h+1}\mid A+B$.

In particular at $d=8$ the lattice is $2016\mathbb Z\times504\mathbb Z$. Substitution of the first Chern class of an ample line bundle on a smooth complex projective eightfold preserves this test, since the top power is nonzero and the powers have distinct degrees. The criterion concerns integral combinations of Chern characters of powers of that line bundle only.

## Proof

Set $u=\exp(t)-1$. Its linear coefficient is one, so its powers through degree $d$ give a rational basis. The required span is exactly the integer span of those powers by the binomial theorem in both directions, including the integral series for negative integer exponents. With $P_k=\prod_{j=0}^{k-1}(i-j)$, the coefficient of $u^k$ is

$$\frac{A\operatorname{Re}P_k+B\operatorname{Im}P_k}{k!},$$

by expanding $(1+u)^i$. Rows zero and one give integrality of $A,B$.

For $p\equiv1\pmod4$ there is a square root of $-1$ modulo $p$ by cyclicity of the multiplicative group. Lift it to any prime power by correcting one digit at a time, since twice the root is a unit. Evaluating the falling product at opposite integer lifts modulo $p^{v_p(k!)}$ gives zero in each case by ordinary binomial integrality. Adding and subtracting proves divisibility of both components whenever the exponent is positive.

For $p\equiv3\pmod4$ every $i-j$ has norm prime to $p$. The determinant of the component rows $P_{d-1},P_d$ is the norm of $P_{d-1}$, so both coordinates must be divisible by $p^{e-s}$. This handles all earlier rows and suffices when $s=0$. Otherwise reindex the nonzero indices by $j\mapsto d-j$ to get $\overline{P_d}\equiv(-1)^d P_d\bmod p^s$. Thus the imaginary component for even $d$, or real for odd $d$, vanishes modulo $p^s$. The other is a unit modulo $p$ by the norm test. Row $d$ gives exactly the remaining condition.

At two set $\pi=1+i$, so $2$ is a unit times $\pi^2$. The factor $i-j$ has $\pi$-valuation one for odd $j$ and zero otherwise by its norm. Thus $Z_k=P_k/2^{\lfloor k/4\rfloor}$ is Gaussian integral with $\pi$-valuation zero for residues zero and one modulo four, and one otherwise. In the latter case both components are odd. Row $k$ now requires the dot product with its components divisible by $2^{h_k}$ for $h_k=v_2(k!)-\lfloor k/4\rfloor$, a nondecreasing sequence.

For $n>0$ let $s=v_2(n)\ge2$. Reindexing as before gives

$$\frac{\overline{Z_n}}{Z_n}=\prod_{j=1}^{n-1}\left(1+\frac n{i-j}\right)\equiv1\pmod{\pi^{2s-1}}$$

in the localization at $\pi$. Hence $2\operatorname{Im}Z_n$ is divisible by $2^s$ since an ordinary integer has even $\pi$-valuation. The real component is odd. Put $b=h_{n-1}=h-s+1$. Rows $n-1,n$ have odd determinant modulo two since the former has both components odd and the latter has odd real and even imaginary part. They force both entries divisible by $2^b$, enough for all earlier rows. Row $n$ then requires precisely $2^h\mid A$.

Row $n+1$, when present, multiplies $Z_n$ by $i-n$, so its imaginary component is odd and $2^h\mid B$ follows. For $n=0$ this initial condition already holds by integrality. The next two rows, when present, have both components odd and exponent $h+1$, giving exactly the sum condition. This proves necessity and sufficiency.
