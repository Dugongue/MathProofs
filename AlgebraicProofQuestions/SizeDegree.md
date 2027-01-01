# A size–degree tradeoff for three indispensable equations

[Grochow and Pitassi, Question 7.2](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=40) asks, in particular, for any nontrivial size separation between low-degree and high-degree certificates in the ideal proof system (IPS). Here is a polynomial separation with an exact change of regime. We use polynomial systems, over **any field**. A [separate argument](BoundedWidth.md) gives a different tradeoff for CNFs.

Measure the total degree of the certificate $C(X,Y)$ before substituting the equations for the placeholders. Measure size by the number of binary arithmetic gates in a division-free circuit for $C$, with variables and arbitrary field constants as leaves. The axioms are given separately. We do not include the cost of evaluating the axioms in the size of $C$. An IPS certificate satisfies the polynomial identities $C(X,0)=0$ and $C(X,F(X))=1$. We impose no linearity restriction in proving lower bounds.

**Theorem.** There are minimally inconsistent triples of sparse polynomials on $n$ variables with the following properties.

- The minimum size among all certificates of degree at most $d$ is $\Theta(n)$ for every $2\le d<n^2$.
- The unrestricted minimum size is $\Theta(\log n)$ and is achieved up to constant factors by a certificate of degree $n^2$.

Both upper bounds use certificates linear in the placeholders. In particular the cap $d=n$ and the larger degree $n^2$ give a nontrivial separation. The systems here have growing axiom degree. The result does not establish a superpolynomial lower bound in the description length.

## Construction

With variables $x,t,z_1,\ldots,z_{n-2}$, put $G=\sum_i z_i$ and $M=n^2$, for $n\ge3$. Use

$$
F_1=1-x,\qquad
F_2=t x^M+1-(1-x)G,\qquad
F_3=(1-t)x^M-1+(1-x)G .
$$

The last two sum to $x^M$, incompatible with $x=1$. Omitting the first equation permits $x=0$ and $G=1$. Omitting the second permits $x=1,t=0$, and omitting the third permits $x=1,t=-1$.

Two certificates are

$$
C_{\rm low}=G Y_1+(1-t)Y_2-tY_3,\qquad
C_{\rm high}=Y_2+Y_3+Y_1\sum_{i=0}^{M-1}x^i .
$$

They satisfy both identities by direct substitution. For the second use the pair $(x^j,S_j)$ with $S_j=\sum_{i<j,\,i\ge0}x^i$. Doubling replaces it by $(x^{2j},(1+x^j)S_j)$ and a single increment by $(x^{j+1},S_j+x^j)$. The binary expansion of $M$ gives the stated size.

## Why arbitrary nonlinear certificates meet the same lower bound

Suppose $C$ has degree below $M$ and is independent of some $z_i$. Specialize $t=0$, set all other $z$ variables to zero, and in the substitution identity set $z_i=1/(1-x)$ in the rational function field. Then $F_2=0$ and $F_3=x^M$. Since the missing variable does not occur in $C$, we have a polynomial identity

$$
C(x,0,0,\ldots,0\,;\,1-x,0,x^M)=1 .
$$

Modulo $x^M$ we can replace the last argument by zero. The resulting polynomial has degree below $M$ because all remaining substitutions are affine. Thus it must be identically one. At $x=1$ all placeholders vanish, contradicting $C(X,0)=0$.

Consequently every such certificate depends on all $n-2$ variables $z_i$. A binary circuit with $s$ gates feeding one output uses at most $s+1$ distinct inputs, by counting edges in the connected subcircuit of its ancestors. This proves the linear bound. At degree at least $M$, the estimate $\deg C\le2^s$ gives the logarithmic lower bound. The argument also gives a threshold at arbitrary $M>2$, with unrestricted minimum $\Theta(\min(n,\log M))$.

## Larger gaps with polynomially many coefficients

For every fixed $k\ge2$ and every field there are also triples of the same form for which **every** certificate of degree at most $n$ has size $\Omega_k(n^{k/2})$, while the high-degree circuit still has size $O(\log n)$. Low-degree certificates exist. This is an existence statement with polynomial-size axiom lists for fixed $k$.

Take $G$ homogeneous of degree $k$ in squarefree monomials with $L=\binom{n-2}{k}$ coefficient slots. Use a finite alphabet of coefficients, specified below. Exclude the zero polynomial. The same two certificates work and the low-degree one has degree $k+1$. To achieve $G=1$ use the support of any present monomial and scale one variable by its inverse coefficient.

For a degree-at-most-$n$ certificate set $t=0$ and put

$$
P(x,z,U)=C(x,0,z\,;\,1-x,1-(1-x)U,-1+(1-x)U)-1.
$$

Here $U$ is a fresh indeterminate. Substituting $U=G$ differs from the true substitution only by $x^M$ in the last placeholder. Thus $P(x,z,G)$ is divisible by $x^M$ and has $x$-degree at most $n<M$, so it vanishes. Over the rational function field in $x,z$, the polynomial $P$ in $U$ is nonzero because at $U=1/(1-x)$ it becomes $C(x,0,z;1-x,0,0)-1$, a polynomial taking the value $-1$ at $x=1$ by the zero-placeholder identity. Consequently a fixed certificate works for at most $n$ choices of $G$.

If the field has fewer than $n^2$ elements take the binary alphabet. There are at most $\exp(O((s+1)\log(n+s)))$ circuits of size at most $s$ by listing the two inputs of each gate, the operation and any constants. Hence covering all $2^L-1$ systems requires $s=\Omega_k(L/\log n)$.

Otherwise take an alphabet of $n^2$ elements. For each $k$-subset $S$ set $z$ to its indicator vector. This specializes $G$ to its coefficient on $S$. The specialized $P$ is still nonzero as a polynomial in $U$ over the rational function field in $x$, by the same evaluation at $1/(1-x)$. Thus for each slot at most $n$ alphabet values can pass the test $P(x,\mathbf 1_S,U)=0$ identically in $x$.

Fix a circuit shape of size at most $s$ with variable inputs specified and at most $2s+1$ free scalar slots. For each $S$ and alphabet value take the coefficients of $x^0,\ldots,x^n$ in the test polynomial. These $B=L n^2(n+1)$ scalar tests are polynomials of degree at most $2^s$ in the free slots, by induction on the gates. Only parameter choices actually giving certificates of degree at most $n$ matter, so no higher $x$ coefficients are needed. Each pattern of vanishing and nonvanishing among these tests arising from such a certificate allows at most $n^L$ choices of $G$.

There are at most $\binom{B2^s+2s+1}{2s+1}$ patterns. Indeed, for each realized set of nonvanishing tests take the product of the tests in that set. It is nonzero at its own representative and vanishes on a representative whose nonvanishing set does not contain it. Ordering by set size gives a triangular evaluation matrix. The products are therefore independent in the space of degree-at-most-$B2^s$ polynomials in the slots, proving the bound.

Including shapes, at most

$$
n^L\exp\big(O_k((s+1)^2+(s+1)\log(n+s))\big)
$$

choices can have such a certificate of size at most $s$. For $s\le\sqrt L$ and all sufficiently large $n$ this is smaller than $n^{2L}-1$. This proves the claim. In characteristic zero the alphabet can be the integers from zero through $n^2-1$, even with arbitrary field constants allowed in the proofs. The growth of the axiom description with $k$ is part of this construction.
