# Prescribing the order of a split prime and an independent ideal class

**Theorem.** Fix a rational prime $p$ and an integer $m\ge2$. For **every sufficiently large integer $n$**, at least
$$
\gg_{p,m} p^{n/(2m)}
$$
distinct imaginary quadratic fields $K$ of odd absolute discriminant at most $4p^n$ have the following properties.

* The prime $p$ splits and either prime $\mathfrak p$ above it has class of exact order $n$.
* There exists an ideal $I$ such that
$$
\langle [\mathfrak p],[I]\rangle\simeq
\mathbb Z/n\oplus\mathbb Z/m
$$
with the two displayed generators in that order. In particular $[I]$ retains order $m$ in $\operatorname{Pic}(\mathcal O_K[1/p])$.

There is no coprimality requirement on $m,n$. Taking $n=\lfloor\log_p(X/4)\rfloor$ gives $\gg_{p,m} X^{1/(2m)}$ such fields up to $X$ with the specified prime order within a bounded additive distance of $\log_p X$. The fields may also be required to have absolute discriminant at least $X^{1/(2m)-\epsilon}$ for any fixed $\epsilon>0$ by discarding at most $O(X^{1/(2m)-\epsilon})$ fields.

For classical constructions with prescribed class group subgroups and splitting conditions see [Yamamoto, Part I, Theorem 2](https://doi.org/10.18910/10165). Here the distinguished class is represented by a prime over a fixed rational prime. We develop the simultaneous norm identities in [the positive-characteristic motivic torsion construction](../EveryPositiveCharacteristicOrder/Proof.md), with two independent residue tests and a count to exclude smaller orders.

## 1. A pair of norms

Choose $c$ in $\{1,\ldots,2m\}$ congruent to $n$ modulo $2m$. Put
$$
k=(n-c)/2,\qquad D=p^k,\qquad b=p^c,\qquad u=Y^m.
$$
Then $m\mid k$. Set $A=(b+1)D-u$, $B=(b-1)D-u$. We have
$$
\Delta=A^2-4p^n=B^2-4Du .
$$
Choose positive $Y$ coprime to $2p(b-1)$ in the range
$$
(\sqrt b-1)^2D<Y^m<(\sqrt b+1)^2D.
$$
Thus $A$ is odd and $\Delta<0$. In $K=\mathbb Q(\sqrt\Delta)$ the integers
$$
\pi=(A+\sqrt\Delta)/2,\qquad \alpha=(B+\sqrt\Delta)/2=\pi-D
$$
have norms $p^n$ and $(p^{k/m}Y)^m$. Both are coprime to their conjugates since $A$ is prime to $p$ and $B$ is prime to $pY$. Consequently
$$
(\pi)=\mathfrak p^n,\qquad (\alpha)=I^m
$$
with $p$ split. The discriminant of $K$ is odd and its absolute value is at most $4p^n$. Require additionally that $Y$ be divisible by a fixed prime $h\equiv11\bmod12$ away from $2p$ and all the possibilities for $b-1$. This makes $\Delta$ a nonzero square modulo $h$ and excludes the two imaginary quadratic fields with units other than signs.

## 2. Independent residue tests

Take $M=\operatorname{lcm}(1,2,\ldots,m)$ and choose two sufficiently large distinct primes $v_1,v_2\equiv1\bmod 2M$ by Dirichlet, avoiding $hp$ and all possible $b-1$. Write $\chi$ for a character of order $M$ at either of them and $\xi$ for a primitive $M$th root of unity. We impose the following conditions at chosen primes of $K$ over $v_1,v_2$.
$$
\begin{array}{c|cc}
 &\chi(\alpha)&\chi(\pi)\\\hline
v_1&\xi&1\\
v_2&1&\xi
\end{array}
$$

Indeed work modulo either $v=v_i$ and seek $w$ representing $\alpha$. The equation for its norm and trace is equivalent to
$$
u=\frac{w((b-1)D-w)}{w+D},\qquad \pi=w+D .
$$
The linear factors $w,(b-1)D-w,w+D$ have distinct roots since $bD(b-1)$ is a unit modulo $v$. Prescribe the first and third character values by the table and choose the second so that $\chi(u)=1$. The number of $w$ satisfying this is $v/M^3+O_M(\sqrt v)$ uniformly in $D,b$. Expand the three character indicators off the roots. Every nonconstant term has a linear factor of multiplicity strictly between zero and $M$, so the [multiplicative Weil bound](https://math.ucr.edu/~mcc/paper/DubProc.pdf#page=2) applies. Exclude also the bounded number of $w$ giving zero discriminant, since $u$ is a nonconstant rational function and $\Delta$ is quadratic in $u$. Then $u$ is an $M$th power, hence an $m$th power. Choose $Y$ accordingly modulo $v$. The equations give a split prime with the desired reductions because $\Delta$ is a nonzero square there.

Together the conditions specify at least one residue class of $Y$ with bounded modulus depending only on $p,m$. The class may depend on $n$. The admissible interval has length
$$
\big((\sqrt b+1)^{2/m}-(\sqrt b-1)^{2/m}\big)p^{(n-c)/(2m)}
\gg_{p,m}p^{n/(2m)} .
$$
For fixed $n$ and field $K$ there are at most four possible $\pi$, since the two prime ideals above $p$ have at most two generators each for their $n$th powers. The trace determines $Y$. Thus we have at least the asserted order of magnitude of distinct fields before excluding smaller orders.

## 3. The exact subgroup

If a prime $l\le m$ divides $n$, then $\mathfrak p^{n/l}$ cannot be principal. Otherwise $\pi$ would be an $l$th power up to sign, contradicted by reduction at $v_2$ with character $\chi^{M/l}$. The signs have trivial character since $2M\mid v_2-1$. Thus if the order is smaller than $n$, it divides $n/l$ for some prime divisor $l>m$ of $n$. For each such $l$, a generator of $\mathfrak p^{n/l}$ has norm $p^{n/l}$ and determines $K$ by its trace, since its ideal is not invariant under conjugation. The trace has absolute value at most $2p^{n/(2l)}$. We discard only
$$
O\big(n p^{n/(2(m+1))}\big)=o(p^{n/(2m)})
$$
fields. In all remaining fields $[\mathfrak p]$ has exact order $n$.

Consider the surjection from $\mathbb Z/n\oplus\mathbb Z/m$ to the indicated subgroup. A nonzero kernel contains an element of prime order $l$. For $l\nmid m$ this is impossible by the exact first order. Otherwise such a relation has the form
$$
[\mathfrak p]^{a n/l}[I]^{b' m/l}=1
$$
with exponents parametrized modulo $l$, omitting the first factor and setting $a=0$ if $l\nmid n$. Raising a principal generator to the $l$th power gives $\pi^a\alpha^{b'}$ up to a sign. The two residue tests with characters $\chi^{M/l}$ force $b'=a=0$ modulo $l$. This contradiction proves injectivity. Finally inverting $p$ removes just the cyclic subgroup of $[\mathfrak p]$ since the other prime above $p$ has inverse class.
