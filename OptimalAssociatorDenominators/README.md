# Optimal denominators of rational associators and the integral Tate line of multiple zeta values

For each prime $p$ put
$$
b_p(N)=\left\lfloor\frac{N}{p-1}\right\rfloor,\qquad
A_p(N)=b_p(N)+v_p(b_p(N)!),\qquad D(N)=\prod_p p^{A_p(N)} .
$$
The product is finite. We use the Drinfeld associator normalization with parameter $1$, so the coefficient of $xy$ is $1/24$.

**Theorem 1.** For every rational associator in this normalization the common denominator of its coefficients in degree $2n$ is divisible by $D(2n)$. There is one rational **even** associator attaining equality in every even degree. Its odd components vanish. This part uses classical associator theory alone.

**Theorem 2, conditional.** Let $L$ be the integral span of all convergent numerical multiple zeta values including $1$, and put $t=\zeta(2)$. Then
$$
L\cap\mathbb Q[t]=
\bigoplus_{n\ge0}\mathbb Z\,\frac{t^n}{H_n},
\qquad H_n=\frac{D(2n)}{24^n}\in\mathbb Z .
$$
Moreover the inclusion of this subring in $L$ has a graded ring retraction over $\mathbb Z$ killing all odd weights.

For Theorem 2 assume the [numerical Hoffman basis theorem across weights](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) of OpenAI's December 12 manuscript and [Hirose's confluence reduction, Theorem 4](https://arxiv.org/pdf/2610.23719#page=2). These are manuscript inputs to a written argument.

## The compulsory divisors

Use the [equations and conventions of Alekseev, Podkopaeva and Ševera](https://arxiv.org/pdf/1002.2331#page=4), abbreviated APS. We recall the depth-one calculation to fix all normalizations. Substitute
$$
x=\begin{pmatrix}u&0\\0&0\end{pmatrix},\qquad y=E_{12},
\qquad z=-x-y
$$
in an associator $\Phi$. This is valid as a formal computation since its logarithm is a Lie series without linear term and the commutator ideal here is abelian. Write
$$
\Phi(x,y)=1+f(u)y,\qquad \Phi(z,x)=1+g(u)y.
$$
The coefficient of $u^j$ in $f$ is that of $x^jy$. In this matrix algebra the logarithm of the associator at arguments $X,Y$ equals
$h(\operatorname{ad}X,\operatorname{ad}Y)[X,Y]$
for a symmetric series $h$. Indeed the two adjoint operators commute on the commutator ideal, and interchanging the arguments negates the logarithm, so one may symmetrize $h$. Consequently $g(u)=u h(-u,u)$ is odd and $\Phi(y,z)=1-f(-u)y$.

The upper-right entry of the hexagon
$$
e^{x/2}\Phi(z,x)e^{z/2}\Phi(y,z)e^{y/2}\Phi(x,y)=1
$$
gives
$$
e^{u/2}g(u)-(e^{u/2}-1)/u-f(-u)+1/2+f(u)=0 .
$$
Adding the equation at $-u$ gives $g(u)=1/u-1/(2\sinh(u/2))$. Substitution yields
$$
f(u)-f(-u)=\tfrac12\coth(u/2)-1/u,
\qquad [x^{2j-1}y]\Phi=\frac{B_{2j}}{2(2j)!}.
$$

The coefficient functional of a group-like series is a shuffle character. For any nonempty word $w$, its $m$-fold shuffle power divided by $m!$ is an integral sum of words, by the free action permuting the labelled copies. Hence $([w]\Phi)^m/m!$ is an integer linear combination of coefficients of degree $m|w|$. Products of such combinations are handled by shuffle again.

For $p$ odd set $k=b_p(2n)$ and $2a=2n-k(p-1)$. The coefficient at $x^{p-2}y$ has valuation $-1$ by von Staudt–Clausen. Take its $k$th divided power and multiply by the $a$th ordinary power of $[xy]\Phi$. The latter is a unit for $p\ge5$, and $a=0$ for $p=3$. The resulting degree-$2n$ combination has valuation $-k-v_p(k!)$. At two take $([xy]\Phi)^n/n!$, of valuation $-3n-v_2(n!)=-A_2(2n)$. This proves the required divisibility at every prime.

## Preserving the sharper bound under parity

[APS, Remark 4.2](https://arxiv.org/pdf/1002.2331#page=11) gives a rational associator $\Phi$ with denominator dividing $D(N)$ in every degree. This uses their sharper bound $a_p(N)$, denoted here by $A_p(N)$. Their evenness remark for the larger bound uses surjectivity of truncation maps. We give a direct parity argument for the sharper bound.

Let $\iota$ negate both variables. It preserves the associator equations, since the hexagon with opposite parameter follows by inversion, swapping two arguments and cyclic permutation. Use the [simply transitive action in APS](https://arxiv.org/pdf/1002.2331#page=5) to choose $g\in\mathrm{GRT}_1(\mathbb Q)$ with
$$
T_g\Phi=\iota\Phi,\qquad T_g Z=Z(gxg^{-1},y)g .
$$
The operator is linear on series and unipotent on each degree truncation. By equivariance and freeness $\iota g$ is the group inverse of $g$, so $\iota T_g\iota=T_g^{-1}$. Define
$$
\Psi=T_g^{1/2}\Phi
=\sum_{j\ge0}\binom{1/2}{j}(T_g-1)^j\Phi.
$$
Only finitely many summands affect any fixed degree. This is an associator, since replacing $1/2$ by an indeterminate gives polynomial identities at each truncation which hold at all nonnegative integers by the group action. Also $\iota\Psi=T_g^{-1/2}\iota\Phi=\Psi$.

Here is the needed divisibility in this binomial sum. Give a coefficient of $\Phi$ degree equal to its word length. Every positive-degree coefficient of $g$ is a sum of homogeneous integer polynomials in the coefficients of $\Phi$, each term containing a factor $2$ and at least one odd-degree coefficient. Indeed solve $T_g\Phi=\iota\Phi$ recursively. In degree $N$ the new unknown occurs with coefficient one. The direct difference is $((-1)^N-1)\Phi_N$, and every correction contains an earlier positive-degree coefficient of $g$. Ordinary series inversion at constant term one has integral coefficients. This proves the claim by induction.

Every application of $T_g-1$ introduces at least one such positive-degree factor of $g$. Hence a term contributing to degree $N$ in $(T_g-1)^j\Phi$ is an integer multiple of
$$
2^j\prod_i c_i,\qquad \sum_i n_i=N,
$$
where $c_i$ are coefficients of $\Phi$ in degrees $n_i$ and at least $j$ of these degrees are odd. At an odd prime the binomial coefficient is integral and $A_p$ is superadditive, so the bound persists.

At two the binomial coefficient has valuation $-j-v_2(j!)$. The displayed factor $2^j$ cancels the first loss. For the other loss, let $s_2$ count binary ones. Then
$$
A_2(N)-\sum_i A_2(n_i)
=\sum_i s_2(n_i)-s_2(N)\ge j-s_2(j)=v_2(j!).
$$
Indeed remove one unit from each of $j$ odd degrees and use subadditivity of $s_2$ on the remaining degrees and the removed sum $j$. Thus every term satisfies the sharper bound at two as well. The compulsory divisors already proved give equality, completing Theorem 1.

## The integral retraction

By the assumed numerical basis theorem, $L$ is graded by weight. The shuffle rule gives multiplication over $\mathbb Z$ and puts $x^m/m!$ in $L$ for each individual nonempty multiple zeta value $x$. This is the same free permutation argument on the corresponding admissible words.

The rational character supplied by $\Psi$ is well defined on the numerical multiple zeta algebra. Indeed Hirose's theorem reduces admissible words modulo confluence relations to Hoffman words, which evaluate independently by assumption. Hence every rational linear relation is a confluence relation after using the standard depth signs. Every associator annihilates these relations by [Furusho's pentagon theorem](https://www.math.nagoya-u.ac.jp/~furusho/paper/confluence.pdf#page=2). Pair a word with the coefficient in reverse order, including the sign $(-1)^{\rm depth}$ in the convention of Hirose. The shuffle rule gives a character $\chi$ with $\chi(t)=-1/24$. Evenness gives zero on all odd weights. Its values on $L_{2n}$ lie in $D(2n)^{-1}\mathbb Z$.

In particular if $ct^n\in L$ for $c\in\mathbb Q$, then $c\in H_n^{-1}\mathbb Z$. The integer $H_n$ has valuation $v_p(n!)$ at $p=2,3$, and $k+v_p(k!)$ at $p\ge5$ for $k=b_p(2n)$. We show this upper bound is attained. At two and three use $t^n/n!\in L$. At $p\ge5$ use
$$
\frac{\zeta(p-1)^k}{k!}\,t^{n-k(p-1)/2}\in L.
$$
By Euler's even zeta formula and von Staudt–Clausen, $\zeta(p-1)/t^{(p-1)/2}$ is rational of valuation $-1$ at $p$. Thus for each prime dividing $H_n$ one has an element on the rational line with precisely the desired local denominator. Together with $t^n$ these elements generate $t^n/H_n$ by Bézout. This proves the intersection formula, using weight separation for polynomials.

Finally on $L_{2n}$ send $x$ to $(-24)^n\chi(x)t^n$ and on odd weights send it to zero. The intersection formula and denominator bound show this map lands in the asserted integral subring. Multiplicativity follows from the character, including products of two odd weights, and the map fixes every rational multiple of $t^n$ in $L$. This is the required retraction.
