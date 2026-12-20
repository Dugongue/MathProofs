# One Pauli triple and the sign of every real phase moment

Let $\tau=\tfrac12\operatorname{Tr}$, $|T|=(T^*T)^{1/2}$, and take
$$
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 Y=\begin{pmatrix}0&-i\\i&0\end{pmatrix},\qquad
 Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$
For independent uniform angles $\theta,\phi$ on the circle put
$$
 D(p,z)=\mathbb E\tau |X+ze^{i\theta}Y+ze^{i\phi}Z|^p
      -\mathbb E |1+ze^{i\theta}+ze^{i\phi}|^p.
$$

**Theorem.** For every $0<z\le 10^{-4}$ and every real $p$,
$$
 \operatorname{sgn}D(p,z)=\operatorname{sgn}\big(p^2(p-2)(4-p)\big).
$$
In particular one may fix $z=10^{-4}$ throughout. Both absolute values have a uniform positive lower bound $1-2z$.

The comparison for scalar functions uses independent uniform phases and replaces each summand by its $L^p$ norm. See [Jenkins and Tkocz](https://arxiv.org/abs/2207.09122) and [Hexagon 2612.01548, Chapter 14](https://hexagonmath.org/pdf/2612.01548v2). In the proposed tracial version with positive $p$, the three quantities $(\tau|A_j|^p)^{1/p}$ are $1,z,z$ for $A_j=X,zY,zZ$. Dividing all phases by the first leaves two independent uniform phases. Hence this triple violates the scalar direction in **both** ranges $0<p<2$ and $2<p<4$. For $p>4$ it satisfies the strict scalar direction. The even moments and the two-eigenvalue description for Clifford families are treated in [Hexagon 2612.01548, Chapters 16 and 17](https://hexagonmath.org/pdf/2612.01548v2). The argument below obtains a simultaneous sign rule between the even powers and for negative moments as well. It concerns independent circle phases and leaves the real-sign comparison separate.

## 1. Two real distributions

Write $a=1+2z^2$, $b=2z$, and let $\epsilon$ be a separate uniform sign. Define
$$
 U_z=\epsilon\sqrt{\sin^2\theta+\sin^2\phi+z^2\sin^2(\phi-\theta)},\qquad
 V_z=\cos\theta+\cos\phi+z\cos(\theta-\phi).
$$
The scalar squared absolute value is $a+bV_z$. The matrix squared absolute value has spectral distribution $a+bU_z$ after averaging the normalized trace. Indeed, subtracting $aI$ and dividing by $b$ gives
$$
 iXY\sin\theta+iXZ\sin\phi+izYZ\sin(\phi-\theta),
$$
and the three coefficient matrices $iXY,iXZ,iYZ$ are traceless, square to the identity and anticommute pairwise.

Use $\Delta f=\mathbb E f(V_z)-\mathbb E f(U_z)$, with the scalar term first. For $r=p/2$ we have $D(p,z)=-\Delta[(a+bx)^r]$. The elementary identities we need are
$$
 \Delta 1=\Delta x=\Delta x^2=0,\qquad
 \Delta x^3=\tfrac32 z,\qquad
 \Delta[\log(a+bx)]=0. \tag{1}
$$
Both second moments are $1+z^2/2$. For the third moment the sign kills the matrix term. In the scalar expansion the only surviving terms use all three frequencies and $\mathbb E\cos\theta\cos\phi\cos(\theta-\phi)=1/4$.

For the logarithm the matrix term is the expected logarithm of the absolute determinant, since the trace is normalized. The determinant is
$$
 -(1+z^2e^{2i\theta}+z^2e^{2i\phi}).
$$
Both that logarithmic mean and the scalar logarithmic mean vanish. Expand $\log(1+w)$ in its absolutely convergent series and take real parts. Every positive power has zero mean in either expansion.

## 2. Cubic tails in both directions

For $\sigma\in\{1,-1\}$ and $u\ge0$ write $K_\sigma(u)=\Delta[(\sigma x-u)_+^3]$, where $v_+=\max(v,0)$. We claim
$$
 K_\sigma(u)\ge0\quad(u\ge0),\qquad
 K_\sigma(u)>0.003\quad(0\le u\le1). \tag{2}
$$

First take $z=0$. Condition on $c=|\cos\theta|$, $d=|\cos\phi|$. The conditional law of the scalar variable is the sum of two independent signed lengths $c,d$. In the unconditional matrix expectation we may use $\epsilon\sqrt{c^2+d^2}$ by rotation invariance. Thus the difference for either tail is the mean of
$$
 J_u(c,d)=\tfrac14\left[(c+d-u)_+^3+(|c-d|-u)_+^3\right]
           -\tfrac12(\sqrt{c^2+d^2}-u)_+^3 .
$$
This quantity is nonnegative and nonincreasing in $u$. Indeed $s\mapsto (\sqrt s-u)_+^j$ is convex for $s\ge0$ and $j=2,3$, as follows by differentiation on $s>u^2$ and continuity of the one-sided derivatives at the join for $u>0$. Take $u=0$ directly. Apply Jensen to $(c+d)^2,(c-d)^2$ first with $j=3$ and then with $j=2$ for $-\partial_u J_u$.

The event $c,d\ge0.95$ has probability at least $1/25$, since $\cos(\pi/10)>0.95$. There we have
$$
 J_1\ge0.9^3/4-0.42^3/2>0.145,\qquad
 J_{1.42}\ge0.48^3/4>0.027 .
$$
These give lower bounds $0.145/25$ and $0.027/25$ for the unperturbed averages on $[0,1]$ and $[1,1.42]$ respectively.

Turning on $z$ changes each of $U_0,V_0$ by at most $z$ in the original coupling. Throughout $|U_z|\le1.42$ and $|V_z|\le2.01$. The two tail expectations together change by at most
$$
 3z\big((1.42-u)_+^2+(2.01-u)_+^2\big)
$$
by the mean value theorem. This is below $0.0019$ on the first interval and below $0.0004$ on the second. For $u>1.42$ the matrix tail vanishes. This proves (2).

## 3. One change of sign of the Laplace transform

Taylor's formula at zero, with the remainder integrated separately on the two sides, gives for every $C^4$ function on $[-2.01,2.01]$
$$
 6\Delta f=\tfrac32 z f'''(0)
   +\int_0^{2.01}\!\!\left(f^{(4)}(u)K_+(u)+f^{(4)}(-u)K_-(u)\right)\,du . \tag{3}
$$
In particular $f(x)=(a+bx)^r$ has $\Delta f>0$ for every $r\ge3$.

Put $F(s)=\Delta[e^{-s x}]$ for $s>0$. From (3),
$$
 \frac{6F(s)}{s^3}
 =-\tfrac32 z+s\int_0^{2.01}\left(e^{-su}K_+(u)+e^{su}K_-(u)\right)\,du .
$$
The right side starts negative and increases strictly up to $s=1/3$, since $1-su>0$ throughout the integration interval there. For every $s\ge1/3$ the negative-tail term alone contributes at least $s\int_0^1 K_-(u)\,du>0.001$, which exceeds $3z/2$. Consequently $F$ has a unique positive zero, with sign negative before it and positive after it.

## 4. Logarithmic balance determines every remaining exponent

Write $H(t)=\Delta[e^{-t(a+bx)}]=e^{-at}F(bt)$. It has the same change of sign at some $t_*>0$. For $r<3$ put
$$
 I(r)=\int_0^\infty t^{-r-1}H(t)\,dt.
$$
This converges because $H(t)=O(t^3)$ at zero by (1) and the squared moduli are bounded below by a positive constant. We have $I(0)=0$ by (1) and the identity
$$
 \int_0^\infty (e^{-ty}-e^{-t})\,dt/t=-\log y\qquad (y>0),
$$
obtained by integrating $-e^{-tv}$ in $v$ from $1$ to $y$ and then in $t$. All $y$ used here lie in a fixed compact subinterval of $(0,\infty)$. Thus
$$
 I(r)=\int_0^\infty (t^{-r}-t_*^{-r})H(t)\,dt/t
$$
is strictly positive for $r<0$ and strictly negative for $0<r<3$.

For $r<3$ outside $\{0,1,2\}$ integrate by parts three times to obtain
$$
 I(r)=\frac{\int_0^\infty t^{2-r}H'''(t)\,dt}{r(r-1)(r-2)}
     =-\frac{\Gamma(3-r)}{r(r-1)(r-2)}\,\Delta[(a+bx)^r].
$$
Boundary terms vanish since $H^{(j)}(t)=O(t^{3-j})$ near zero for $j\le2$ and these derivatives decay exponentially at infinity. The positive gamma factor, the signs of $I(r)$ and (3) now give the asserted rule. The three exceptional exponents give equality directly by (1).
