# Two parity rules for quadratic cycles

This gives a calculation by hand of the dyadic part of the [denominator theorem](Proof.md). Together with the local-symbol lemma in Section 1 there, it proves the divisibility by 64 without a computer search.

Suppose a rational cycle of length at least three has $v_2(D)=2$, where $D$ is the common positive reduced denominator of the points. Work in $\mathbb Q_2$. The cyclic word of residues of $4x_i$ modulo four, each $1$ or $3$, has the exact period of the cycle. Indeed permanent agreement between two distinct rotations would give valuation $-1$ for every corresponding sum, decreasing the valuation of the corresponding difference at each shift.

Write $a$ for the predecessor of an arbitrary cycle point $b=x_0$, and set

$$
 d_i=2(x_{i+1}-x_i),\qquad s_i=2(x_{i+1}+x_i),\qquad
 e_i=d_i\bmod 2 .
$$

Both $d_i,s_i$ are integral at 2 and have opposite parity since $s_i-d_i=4x_i$. The bit $e_i$ indicates a change of residue in the word. The dynamics gives

$$
 d_{i+1}=d_i s_i/2,\qquad
 s_{i+1}=s_i+(s_i+2)d_i/2. \tag{1}
$$

We prove the following rules at every starting position.

- If $e_0=0$, then $e_1=e_2$.
- If $(e_0,e_1,e_2)=(1,0,1)$, then $e_4=0$.

## A choice of Hilbert entries

The lemma gives $(1+b-a,-s_0/2)_2=1$. Since $(1+b-a)(1+b+a)=1+s_0/2$, the other factor $1+b+a$ also has symbol one against $-s_0/2$, by the identity $(x,1-x)_2=1$. Here $1+s_0/2$ is nonzero. Otherwise $s_0=-2$ and (1) implies $x_2=x_0$, contrary to the period.

Exactly one of $1+b\pm a$ has valuation $-1$ since their sum $2+2b$ has valuation $-1$ and both entries have valuation at least $-1$. Write that one as $t/2$, with $t$ odd, and write the other as $r\in\mathbb Z_2$. Then

$$
 s_0=tr-2,\qquad d_0=(t-2)(r-1),\qquad (t/2,-s_0/2)_2=1 . \tag{2}
$$

The second formula follows by subtracting $4b=t+2r-4$ from $s_0$. All congruences below are in $\mathbb Z_2$.

## First rule

If $d_0$ is even, write $r=1+2l$ and put $v=t-2$. Thus $s_0=v+2tl$, $d_0=2vl$ and $d_1=vl s_0$. By the explicit dyadic Hilbert formula, the exponent of $-1$ in the symbol in (2) is, modulo two,

$$
 -\frac{(t-1)(s_0+1)}4+\frac{t^2+s_0^2-2}8
 =\frac{tl(tl-1)}2 .
$$

On the other hand $s_1+2=tr(1+vl)$. Thus by (1)

$$
 d_1-d_2=d_1(2-s_1)/2
 \equiv l(1+vl)/2\pmod2 .
$$

Indeed $l(1+vl)$ is even and its other multipliers after substitution are odd. The Hilbert exponent is congruent to $l(tl-1)/2$, differing from $l(1+vl)/2$ by $l(l-1)$ modulo two. Hence $d_1-d_2$ is even.

## Second rule

Suppose $d_0$ is odd, $d_1$ even and $d_2$ odd. As $s_1$ is odd, (1) gives $v_2(d_1)=1$ and $s_0=4w$ with $w$ odd. Then $r=(4w+2)/t$ and $d_1=2wd_0$. Modulo eight, using $t^2\equiv w^2\equiv1$, we obtain

$$
\begin{aligned}
 d_0&=(t-2)((4w+2)/t-1)\equiv4w-t,\\
 s_1&=4w+(2w+1)d_0\equiv-(2w+1)t,\\
 s_2&=s_1+(s_1+2)wd_0\equiv2+w-t .
\end{aligned}
$$

Set $L=s_2/2$ and $z=(t-w)/2$, so that $L\equiv1-z\pmod4$. Applying (1) twice gives

$$
 d_4=d_2 L^2+d_2^2 L(L+1)/2
 \equiv \binom{L}{2}\equiv \binom{z}{2}\pmod2.
$$

The last step uses that $\binom{x}{2}=x(x-1)/2$ depends modulo two only on $x\bmod4$ and is unchanged under $x\mapsto1-x$. But the Hilbert exponent for $(t/2,-2w)_2$ is

$$
 -\frac{(t-1)(w+1)}4+\frac{t^2+w^2-2}8
 =\binom{z}{2}.
$$

It vanishes modulo two by (2). This gives the second rule.

## Closing the cyclic argument

If the change bits are constant, the original word has period at most two. Otherwise the first rule forbids two consecutive zeros, since they would force zeros forever. A zero must therefore be followed by two ones. Every zero also has a preceding one, so applying the second rule starting at that preceding one forces the next zero exactly three positions after the given zero. The change bits repeat $011$. Two changes per block restore the original sign after three steps. Hence the exact period is at most three.

In view of [Eliahou and Fares, Proposition 2.1 and Theorem 2.12](https://arxiv.org/pdf/1903.08865), a longer cycle would therefore require $8\mid D$, equivalently $64\mid\operatorname{den}(c)$.
