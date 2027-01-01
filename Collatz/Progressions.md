# Prescribed first visits in every arithmetic progression

Let $T$ send an even integer to $x/2$ and an odd integer to $(3x+1)/2$, where $x$ denotes the input. We count an odd step when its **input** is odd. All starts and targets in the theorem are positive integers.

Write $d=2^n3^m b$, where $n,m\ge0$ and $\gcd(b,6)=1$. Put

$$
L=\operatorname{ord}_b(2),\qquad t=1+v_3(L),\qquad P=\operatorname{lcm}(2,L),
$$

with $L=1$ for $b=1$. Fix a class $a\bmod d$ and let $q$ count its odd steps in the first $n$ steps. This is well defined since the first $n$ parities depend only on the class modulo $2^n$.

**Theorem.** Choose any $x$ prime to 3, any positive integer $M$ and any integer

$$
r\ge\max(2,t+\lceil\log_3 b\rceil).
$$

Define

$$
k=r+q,\qquad V=MP\left(3(r-1)+3^{\max(0,m+q+1-t)}\right).
$$

At every time $H=n+S$ with $S\ge V+2k+2$, there are at least $M^r$ distinct starts $y\equiv a\bmod d$ satisfying

$$
T^H(y)=x,\qquad T^i(y)>x\quad(0\le i<H),
\qquad \#\{0\le i<H:T^i(y)\text{ is odd}\}=k.
$$

All of these starts can be taken in the same short interval

$$
0<2^H3^{-k}x-y<2^{n+V}.
$$

In particular, taking $M=1$ and the least allowed $r$ gives at most $n+2\lceil\log_3 b\rceil+2$ odd steps and a threshold for $S$ of order $O(b(1+\log b+3^{m+q}))$. For fixed $d,x,k$ as above one can take $M$ proportional to $S$ with a sufficiently small constant. This yields order $S^r$ starts, matching the elementary upper bound $\binom{S}{r}$ from the remaining parity positions. One can also fix the width of the interval independently of $H$ by fixing $M$.

[Monks, Monks, Monks and Monks, Theorem 4.1](https://www.mathematicalgemstones.com/maria/papers/mmmm.pdf) give a general back-tracing bound of $2(b-1)\operatorname{ord}_b(3/2)+n+1$ odd steps for $b>1$. They also give stronger results for special moduli. Here the logarithmic bound works for every $b$ and allows the total time and odd count to be prescribed in the indicated ranges. This is an existence and multiplicity theorem. For an asymptotic count in a different regime see [Sparse first visits](../CollatzSparseVisits/SparseVisits.md).

## 1. A radix lemma

Let $D=\{1,2,4,8\}$. For each $h\ge2$, the sums

$$
\sum_{i=0}^{h-1}3^i d_i,\qquad d_i\in D,
$$

include every integer prime to 3 in an interval $[A_h,B_h]$ of width $3(3^h-1)/2$.

Start with $A_2=4,B_2=16$. The translates $3+D,6+D,12+D$ contain all the required integers. Inductively set $A'=3A+1,B'=3B+4$. Both endpoints always equal 1 modulo 3. For a target $3u+1$ in the new interval we have $A\le u\le B+1$. At least one of $u,u-1$ belongs to $[A,B]$ and is prime to 3, including at the two boundaries. This uses digit 1 or 4. For $3u+2$ we have $A\le u\le B$. If $3\mid u$ then $u\ge A+2$ and we take $u-2$ with digit 8. Otherwise we take $u$ with digit 2. This proves the induction, and the width satisfies $w'=3w+3$.

## 2. Lifting with ordered exponents

**Lemma.** For any $h\ge\max(2,t+\lceil\log_3 b\rceil)$, integer $z\ge0$ and integer $W$ prime to 3, the congruence

$$
\sum_{i=0}^{h-1}3^i2^{e_i}\equiv W\pmod{b3^{h+z}}
$$

has at least $M^h$ solutions with $V_0>e_0>\cdots>e_{h-1}\ge B$ for any nonnegative integer $B$ and integer ceiling

$$
V_0\ge B+MP\left(3(h-1)+3^{\max(0,z+1-t)}\right).
$$

Indeed the interval in Section 1 contains at least $b3^t$ consecutive integers since $3^h\ge b3^t$. A representative of $W$ modulo $b3^t$ there is automatically prime to 3. Represent it with the indicated digits, initially taking the exponents in $\{0,1,2,3\}$ without any order constraint.

Changing an exponent by a multiple of $P$ preserves its power modulo $b3^t$. More precisely $v_3(2^P-1)=t$ by the lifting-the-exponent identity applied to $4^{P/2}$. Thus the powers of $2^P$ modulo $3^{t+j}$ run through the full subgroup equal to 1 modulo $3^t$, with period $3^j$. This also follows by cubing successively, which increases the valuation by exactly one each time.

Choose exponents in the order $i=0,\ldots,h-1$, retaining each initial residue modulo $P$. Leave the as yet unchosen exponents at their initial values in the congruence. Before position $i$, the residual is divisible by $3^{t+i}$. For $i<h-1$ make it divisible by $3^{t+i+1}$ by varying $e_i$ in its class. After division by $3^i$ this asks for a single lift of the current power from modulus $3^t$ to $3^{t+1}$. The permissible exponents form one class modulo $3P$. All later modifications preserve the lift. At the last position the required modulus after division is $3^{z+1}$, so the period is $P3^{\max(0,z+1-t)}$.

At each stage choose any of the $M$ largest admissible exponents strictly below the preceding one, starting with ceiling $V_0$. Each choice costs at most $M$ periods in the downward direction. The bound on $V_0$ therefore keeps even the smallest final choice at least $B$. This proves the lemma.

## 3. From the congruence to a first visit

Choose a positive representative $a$ and put $c_0=T^n(a)$. For any integer $u$,

$$
T^n(a+2^n u)=c_0+3^q u .
$$

This follows step by step, since the difference before step $i<n$ is divisible by $2^{n-i}$. Apply the lemma with $h=r$, $z=m+q$, $B=0$, $V_0=V$ and $W=2^S x-3^r c_0$. Write $N=\sum_i3^i2^{e_i}$. Then

$$
w=(2^S x-N)/3^r\equiv c_0\pmod{b3^{m+q}},
\qquad y=a+2^n(w-c_0)/3^q .
$$

Thus $y$ is integral and in the prescribed class, with $T^n(y)=w$.

In the next $S$ steps, prescribe odd positions $e_{r-1}<\cdots<e_0$ numbered from zero. Composing the indicated affine branches gives numerator $3^r w+N$ over denominator $2^S$, since each odd offset is multiplied by 3 at every later odd step. Integrality of the endpoint enforces every prescribed parity. Indeed reducing the numerator modulo 2 forces the first choice, as the constant term is odd exactly for an initial odd step. Cancel that step and repeat. Hence the endpoint is $x$ and distinct exponent choices give distinct starts.

There are at least $S-V\ge 2k+2$ final halvings. Tracing them backwards gives strict increase to at least $2^{2k+2}x$. Every other inverse step is either doubling or $(2u-1)/3\ge u/3$ on positive integer inputs, and at most $k$ steps are of the latter kind. All earlier values therefore exceed $x$. Finally every odd position $p$ in the whole word satisfies $p<n+V$. The difference $2^H3^{-k}x-y$ is the sum of the $k$ contributions $2^p/3^j$ with $j=1,\ldots,k$ in chronological order. This proves the stated interval bound.

## 4. Scope

Taking $x=1$ gives starts converging for the first time at an exact time in every progression. Conversely, convergence of every member of any one fixed progression implies convergence of every positive integer. The theorem covers every target prime to 3, and every positive starting value reaches such a target after at most its initial halvings and one odd step. The distinction between **some** and **every** member of the progression is essential. The construction leaves the universal conjecture open.
