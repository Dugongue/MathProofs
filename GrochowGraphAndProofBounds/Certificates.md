# Additive polynomials and geometric IPS certificates

[Grochow and Pitassi, Open Question B.4](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=51) asks for a polynomial simulation of IPS by Geometric IPS on Boolean systems. The following gives such a simulation in positive characteristic under a degree restriction only on the original variables of the IPS output. The restriction disappears for multiplicative Boolean systems in characteristic two. We also give a small-orbit result in arbitrary characteristic and determine the exact minimum geometric degree of a family with linear-size IPS proofs.

## Conventions and descent

Work over a field $K$ with division-free binary arithmetic circuits, counting input gates and allowing sharing. A system $F(x)$ includes $b(x_i)$ for every variable, with $b(X)=X^2-X$ in the standard case or $b(X)=X^2-1$ in the multiplicative case. Write $z$ for all placeholders and $B_i(z)$ for the placeholder corresponding to $b(x_i)$. Suppose a size $s$ circuit computes an IPS certificate

$$
C(x,0)=0,\qquad C(x,F(x))=1.
$$

A geometric certificate satisfies $G(0)=1$ and $G(F(x))=0$. These are polynomial identities. Conversely $1-G(z)$ is an IPS certificate.

Use auxiliary indeterminates $Y_i$ distinct from $z$. We only need indices $i$ for which $x_i$ occurs in the circuit. Put $R=K[Y,z]$ and

$$
D=R[x]/(b(x_i)-Y_i:i).
$$

Here $x$ in the ring denotes just those original variables used. Eliminating $Y$ identifies $D$ with $K[x,z]$. Monic division in one variable at a time shows that $D$ is free over $R$ with basis the squarefree monomials in $x$. Translating each $x_i$ by a scalar preserves this basis property. If $P\in R$ satisfies $P(0,0)=1$ and $1-C$ divides $P$ in $D$, then

$$
G(z)=P(B(z),z)
$$

works by substitution. No circuit for $F$ is required.

## Positive characteristic

**Theorem.** Suppose $K$ has characteristic $p>0$ and the degree of $C$ in all original variables together is at most $d$. There is a geometric certificate of size

$$
(s+2)^{O(d+1)}(1+\log p)^{O(1)}.
$$

There is no restriction on the degree in $z$ or on intermediate degrees. For multiplicative systems in characteristic two, the bound improves to $O(s+1)$ for every $d$.

For the last assertion, compute $(1-C)^2$ by squaring each input, replacing $x_i^2$ by $1+Y_i$. Frobenius shows that this gives the required $P$.

In the remaining cases we prove a more general sparse expansion statement. For odd $p$ put $t_i=x_i$ in the multiplicative case and $t_i=x_i-1/2$ in the standard case. Then $t_i^2=\Delta_i$ where $\Delta_i=Y_i+1$ or $Y_i+1/4$, respectively. In standard characteristic two put $t_i=x_i$. Write $t_S=\prod_{j\in S}t_j$ and express

$$
C=\sum_S a_S(Y,z)t_S
$$

in the free basis. Since $C(x,0)=0$, uniqueness after setting $z=0$ gives $a_S(Y,0)=0$ for every $S$. Allow any given list of supports including all nonzero coefficients, with circuits of total size $L$ for the coefficients. Define $r$ to be the number of listed supports for odd $p$, and $\sum_S 2^{|S|}$ over the list in characteristic two. We show that the geometric size is polynomial in $s+L+r+\log p$. In particular, odd characteristic allows arbitrary support widths.

Start with $A_0(T)=T$. For a list of $r$ elements of $D$ to be specified, on processing the next element $v$ use

$$
A_{i+1}(T)=A_i(T)^p-A_i(v)^{p-1}A_i(T).
$$

Every $A_i$ has the form $\sum_{h=0}^i c_{ih}T^{p^h}$, so is additive and linear over the prime field on $D$. The update kills $v$ and retains all previous zeros, including when $A_i(v)=0$. The key is to construct the weights $A_i(v)^{p-1}$ in $R$, so all $c_{ih}$ remain in $R$.

**Odd characteristic.** Process $v=a_S t_S$ once for each support. With $\Delta_S=\prod_{j\in S}\Delta_j$, we have

$$
A_i(v)^{p-1}
=\Delta_S^{(p-1)/2}
\left(\sum_{h=0}^i c_{ih} a_S^{p^h}\Delta_S^{(p^h-1)/2}\right)^{p-1}.
$$

This follows by extracting $t_S$ from each power in $A_i(v)$.

**Standard characteristic two.** For each listed $S$, process a block consisting of $v=a_S x_T$ for every $T\subseteq S$ in order of increasing cardinality, where $x_T=\prod_{j\in T}x_j$. Under the involution $x_j\mapsto x_j+1$ fixing the other variables and $R$, the change in $v$ is zero for $j\notin T$ and is the earlier element $a_S x_{T\setminus\{j\}}$ otherwise. Thus $A_i(v)$ is fixed by every involution. It lies in $R$, since writing a reduced element as $u+x_j w$ with $u,w$ independent of $x_j$ shows that invariance forces $w=0$. To construct this scalar, take its squarefree constant coordinate using

$$
x_j^{2^h}=x_j+\sum_{\ell=0}^{h-1}Y_j^{2^\ell}.
$$

Consequently the required weight equals

$$
A_i(v)=\sum_{h=0}^i c_{ih}a_S^{2^h}
\prod_{j\in T}\left(\sum_{\ell=0}^{h-1}Y_j^{2^\ell}\right).
$$

The empty product is one. The power identity follows by successive squaring of $x_j^2=x_j+Y_j$.

Both constructions use polynomially many gates in the claimed parameters. The exponents use $O(1+r\log p)$ bits, so each power takes polynomial size by repeated squaring. Each update computes the next row of coefficients from the preceding row by taking $p$th powers, shifting one position and subtracting the weight times the preceding row. All earlier gates can be shared.

Every summand of $C$ is killed, hence $A_r(C)=0$. All weights vanish at $z=0$, giving $A_r(T)|_{z=0}=T^{p^r}$. Therefore

$$
P=A_r(1)=A_r(1-C)\quad\text{in }D
$$

has the required normalization and divisibility, because $A_r$ has zero constant term in $T$.

To obtain the theorem from the sparse statement, retain at each gate the coefficients in $K[z]$ of all original-variable monomials of degree at most $d$. Truncated convolution gives them exactly because higher degrees form an ideal. There are at most $(s+1)^{d+1}$ such monomials, and the output truncation is exact by hypothesis. For each retained monomial translate to $t_i$ and reduce by the quadratic relations. Equivalently, multiply successively by its at most $d$ original-variable factors in the squarefree basis. Each factor produces at most two terms from each incoming term and support size at most $d$ throughout. Thus the coefficient circuits and the expanded list including the subsets in characteristic two cost $(s+2)^{O(d+1)}$. This proves the bound.

## A small orbit in any characteristic

Suppose $b$ is separable. Allow independent exchanges $x_i\mapsto 1-x_i$ in the standard case or $x_i\mapsto -x_i$ in the multiplicative case. If $1-C$ has $q$ distinct translates and original-variable degree at most $d$, a geometric certificate has size polynomial in $s+q+d$.

Indeed the product $Q$ of the distinct translates is invariant. Its circuit has size $O(q(s+1))$ by choosing one representative per translate, which suffices for the nonuniform size question. In a reduced expansion $u+x_i w$ invariance forces $(2x_i-1)w=0$ or $2x_iw=0$ respectively. Each multiplier is nonzero in the domain $D$, so $Q=P(b(x),z)$ for $P\in R$. This gives normalization and divisibility. Since the leading original-variable monomials of distinct $b(x)^\alpha$ are distinct, $\deg_Y P\le qd$.

For an explicit size bound on descent take a simple root $a$ of $b$ in $K$, and set $M=qd$. Modulo $t^{M+1}$ solve $b(a+u_i)=tY_i$ with $u_i(0)=0$ by successively equating coefficients in $b'(a)u_i+u_i^2=tY_i$. The inverse of $b'(a)$ is a scalar. Evaluate $Q$ on these series using truncated coefficient lists at every gate. The resulting list represents $P(tY,z)$ exactly through degree $M$, hence completely. Summing its entries gives $P(Y,z)$. Each gate requires $O((M+1)^2)$ operations and the root series take polynomial size as well.

## Exact geometric degree for a linear IPS proof

For either separable Boolean convention and $n\ge1$, take original variables $x_1,\dots,x_n,u_1,\dots,u_n$ and equations

$$
b(x_i),\qquad b(u_i),\qquad 1-\sum_{i=1}^n x_i b(u_i)
$$

with respective placeholders $Y_i,Z_i,W$. The IPS certificate $C=W+\sum_i x_i Z_i$ has linear size and original-variable degree one. Its complement has $2^n$ distinct translates. The minimum geometric $W$-degree is $2^n$ and the minimum geometric total degree is $3\cdot 2^{n-1}$.

Indeed, writing $N=2^n$, a geometric certificate must satisfy

$$
G(b(x),Z,1-\sum_i x_i Z_i)=0
$$

because $Z_i\mapsto b(u_i)$ is injective on polynomial rings over $K[x]$ by leading monomials. Thus $G(b(x),Z,W)$ is divisible by $1-W-\sum_i x_i Z_i$ and by all its translates under the independent exchanges of the $x_i$. These $N$ factors are distinct nonassociate primes by linearity in $W$ with common unit leading coefficient and distinct coefficients of the $Z_i$. Their product descends by invariance to $P(Y,Z,W)$, and the quotient also descends by cancellation and invariance. Injectivity of $Y\mapsto b(x)$ gives $P\mid G$. The product itself supplies a geometric certificate since it contains the identity factor and becomes one at $Z=W=0$.

Its $W$-degree is $N$. Before descent it has $x$-degree at most $N$ and joint $(Z,W)$-degree at most $N$. Hence after descent it has $Y$-degree at most $N/2$ and joint $(Z,W)$-degree at most $N$. The coefficient of $Z_1^N$ before descent is, up to sign, the product of $x_1^{N/2}$ and the exchanged variable to the same power. This is up to sign $b(x_1)^{N/2}$ in the standard case and $(1+b(x_1))^{N/2}$ in the multiplicative case. Thus the upper bound on total degree is attained. Every normalized multiple is nonzero, so neither degree can decrease.

Consequently geometric formulas with binary operations require exponential size on this family, since their degree is at most the number of leaves. In fixed positive characteristic the first theorem nevertheless gives polynomial-size geometric circuits.

## A consequence over characteristic zero

For the standard version of this family, a geometric circuit of size $S$ over a characteristic-zero field gives a nonzero univariate polynomial with roots $1,2,\ldots,2^n-1$ and circuit size $O(S+n)$. Indeed set $Y=0$, $W=0$ and $Z_i=2^{i-1}T$. The resulting $f(T)$ has $f(0)=1$. Each integer $j$ in that interval is a subset sum of the powers of two. Use its indicator vector for $x$ in the displayed geometric identity to get $f(1/j)=0$.

For completeness one can reverse $f$ without division. After the substitutions, assign degree bounds $1$ at input gates and the sum of the incoming bounds at each binary operation. At each gate of bound $e$ computing $h$, construct both $T^e$ and $T^e h(1/T)$. The input cases are immediate. At a product multiply the reversed inputs, and at an addition or subtraction multiply each reversed input by the other input's power before combining. This costs a constant number of gates per operation. The final reversed polynomial has the asserted roots and is nonzero. The powers of two in the initial substitution use only repeated doubling, so this implication also preserves constant-free circuits.

These results leave unrestricted circuit simulation open for standard Boolean systems and for multiplicative systems outside characteristic two. The degree separation alone gives no superpolynomial circuit lower bound.
