# Determinant characters from tensor products and exterior squares

Work over $k=\mathbb F_3$. Let $H$ be any finite group. Write $R$ for the Grothendieck ring of finite-dimensional $kH$-modules **with short exact sequence relations**, $d:R\to\mathbb Z$ for dimension and $I=\ker d$. Thus $R$ is free abelian on the isomorphism classes of simple modules, by Jordan–Hölder. It is important to use composition multiplicities, including when $3$ divides $|H|$. No decomposition of every module as a direct sum of simples is assumed.

Write $\lambda^j$ for exterior powers on this ring. We use the ordinary second Adams operation. For related work with the different direct-sum relations of Green rings see [Bryant and Johnson](https://arxiv.org/abs/0912.2933). All identities needed below are proved here.

## 1. A binary linear transformation

Put
$$
        B=I/(2I+I^2),\qquad D(\bar x)=\overline{-\lambda^2(x)}
                           \quad (x\in I).
$$
Use additive notation on the group of one-dimensional $k$-representations $L(H)=\operatorname{Hom}(H,\{1,-1\})$ when working over $\mathbb F_2$. Set
$$
        \iota:L(H)\longrightarrow B,\qquad
                     \chi\longmapsto \overline{[\chi]-1}.
$$

**Theorem 1.** The map $D$ is well defined and $\mathbb F_2$-linear, and $\iota$ is injective. For every $n$-dimensional representation $V$ and every $a$ with $2^a\ge n$,
$$
         \boxed{\displaystyle
          D^a\big(\overline{[V]-n}\big)=\iota(\det V).}              \tag{1}
$$
In particular after at most $\lceil\log_2 m\rceil$ iterations, for $m$ the maximum dimension of a simple module, the operator is the projection onto the line characters. Its stable image is exactly that space. The operation requires no character values or group elements if the composition tables for tensor products and exterior squares are known.

**Proof.** For an actual module set $\lambda_t(V)=\sum_i[\Lambda^i V]t^i$. The exterior power filtration of an exact sequence gives $\lambda_t(V)=\lambda_t(U)\lambda_t(W)$ for $0\to U\to V\to W\to0$. Indeed filter exterior monomials by the number of entries from $U$. This proves well-definedness in the ring, with quotients of power series defining virtual operations. In particular
$$
 \lambda^2(x+y)=\lambda^2(x)+xy+\lambda^2(y),\qquad
 \psi^2(x)=x^2-2\lambda^2(x).
$$
The operation $\psi^2$ is additive. On genuine modules it is the class of the symmetric square minus the exterior square, the difference of the two eigenspaces of the flip. The flip on a tensor product of two modules is the product of their flips after reordering factors, so $\psi^2$ is multiplicative. It fixes integers. We use that the characteristic is odd.

For $x,y\in I$, $\lambda^2(x)$ has dimension zero by applying dimension to the generating series. Additivity modulo $I^2$ follows from the displayed formula. Also
$$
 \lambda^2(xy)=x^2\lambda^2(y)+y^2\lambda^2(x)
                         -2\lambda^2(x)\lambda^2(y),
$$
by expanding multiplicativity and cancelling two in the torsion-free group $R$. Thus $D$ descends as asserted. The line map is a homomorphism by the product rule modulo $I^2$. The determinant is additive on exact sequences in the sense of multiplication of characters, giving a homomorphism on virtual modules. The formula
$$
              \det(xy)=(\det x)^{d(y)}(\det y)^{d(x)}
$$
holds by the usual tensor determinant identity and extension by additivity. It kills $I^2$, and it kills $2I$ since $k^\times$ has order two. It gives a left inverse to $\iota$.

For the main calculation use the polynomial
$$
 E(t)=(1-t)^n\lambda_{t/(1-t)}(V)=\sum_{i=0}^n e_i t^i .
$$
We have $e_0=1$, $e_i\in I$ for $i>0$, $e_1=[V]-n$ when $n>0$, and $E(1)=[\det V]$ by the polynomial expansion. Set $e_i=0$ beyond $n$.

We first prove
$$
          \lambda_z(V)\lambda_{-z}(V)
                    =\sum_i(-1)^i\psi^2([\Lambda^i V])z^{2i}.      \tag{2}
$$
On the exterior algebra of $V\oplus V$ interchange the two copies. Splitting this interchange into eigenspaces on $V\oplus V$ gives the left side as the graded difference of the positive and negative eigenspace classes. Splitting instead by bidegree, terms with unequal degrees are exchanged and cancel. In bidegree $(i,i)$ the action is the flip with the exterior sign $(-1)^{i^2}$. This proves (2) even on nonsplit modules.

In formal symmetric variables $u,v$ subject to $u+v=2t$ and $uv=t$, we have $(1-u)(1-v)=1-t$ and $u/(1-u)=-v/(1-v)$. Equation (2) gives
$$
                        E(u)E(v)=\sum_i\psi^2(e_i)t^i.             \tag{3}
$$
For example one may work over the rational function field in $t$ with the two roots of $X^2-2tX+t$, tensoring with $R$ over the integers. Both sides are integral polynomials in $t$ and the calculation descends by torsion-freeness. The square of $u/(1-u)$ is $-t/(1-t)$, giving the indicated signs.

Set $P_i=u^i+v^i=2Q_i$. Here $Q_0=1$, $Q_1=t$ and
$$
                      Q_i=2tQ_{i-1}-tQ_{i-2}.
$$
Expand (3), cancel the diagonal terms $e_i^2t^i$ against the squares in $\psi^2(e_i)$, and divide by two in $R[t]$. This yields the exact identity
$$
 \sum_{i\ge1}-\lambda^2(e_i)t^i
    =\sum_{i\ge1}e_iQ_i(t)
       +\sum_{i>j\ge1}e_i e_j t^j Q_{i-j}(t).
$$
Reduce modulo $2I+I^2$. The second sum disappears, and $Q_i(t)$ reduces to $t^{\lceil i/2\rceil}$. Thus for every $i\ge1$,
$$
                    D(\bar e_i)=\bar e_{2i-1}+\bar e_{2i}.          \tag{4}
$$
Starting at $\bar e_1$ gives the sum through index $2^a$ after $a$ steps. As soon as this reaches $n$ the answer is $\overline{E(1)-1}$. This proves (1), with the zero module immediate. Lines are fixed by (4). Since the classes of the simple modules minus their dimensions span $B$, the stable projection assertion follows. $\square$

**Explicit table form.** Write $x_i=[S_i]-n_i$ for simple modules of dimensions $n_i$, with $x_{\mathbf 1}=0$. If $m_{ij}^l$ is the multiplicity of $S_l$ in $S_i\otimes S_j$ and $b_i^l$ the multiplicity in $\Lambda^2 S_i$, present $B$ by
$$
        \sum_l m_{ij}^l\bar x_l=n_j\bar x_i+n_i\bar x_j,\qquad
        D\bar x_i=n_i\bar x_i+\sum_l b_i^l\bar x_l .
$$
The first expressions are precisely the product relations, since the $x_i$ span $I$. The second follows by expanding $\lambda_t(S_i)(1+t)^{-n_i}$. All coefficients here are taken modulo two. Consequently simultaneous reversal for any list of representations can be read from these tables. A product character is trivial precisely when the corresponding sum of projected vectors vanishes. The attainable sign space is the orthogonal complement of the space of such relations. This is a statement about automorphisms. A transporter requires the basis corrections in the companion argument.

## 2. Extension to every prime dividing the field unit order

Let $k$ now be any finite field and $\ell$ a prime dividing $|k^\times|$. Set $L=\operatorname{Hom}(H,k^\times)$, written multiplicatively. Work first on $I/I^2$, then on $B_s=I/(\ell^s I+I^2)$ for $s\ge1$.

**Theorem 2.** The operation $D_\ell$ induced on $I/I^2$ by
$$
           x\longmapsto \delta(x)=\frac{\psi^\ell(x)-x^\ell}{\ell}
$$
is additive. On $B_s$ the map $\chi\mapsto [\chi]-1$ identifies $L/L^{\ell^s}$ with the stable image of $D_\ell$. For an $n$-dimensional $V$ with $n\ge1$,
$$
 D_\ell^{\,s\lceil\log_\ell n\rceil}([V]-n)
                  =[\det V]-1\pmod{\ell^s I+I^2}.
$$
For $\ell=2$ this is the operation above. Taking the primary parts together recovers all determinant characters over a finite field, given the corresponding representation data. This assertion makes no uniform polynomial cost claim for growing $\ell$.

**Proof.** Use the cyclic permutation of $\ell$ factors on $M^{\otimes\ell}$. It is diagonalizable over $k$. Weight each eigenspace class by the corresponding complex root of unity under a fixed identification of the two groups of $\ell$-th roots. Call the sum $\psi^\ell([M])$. All nonidentity eigenspaces are isomorphic as $H$-modules by permutation of factors. Thus the sum is integral, equal to the invariant class minus any one nonidentity eigenspace class. It is multiplicative by tensor rearrangement. Filtering the tensor power of an extension by the number of submodule factors shows additivity on exact sequences. In the associated graded, mixed choices occur in free cyclic orbits of length $\ell$, which give zero weighted sum since every eigenvalue has the same module. The weighted sum respects that filtration by exactness of the eigenspace functors. It fixes integers and satisfies $\psi^\ell(x)\equiv x^\ell\bmod\ell R$ by the eigenspace description and the binomial formula. This constructs the indicated quotient integrally. Binomial expansion gives additivity on $I$ modulo $I^2$, and
$$
 \delta(xy)=x^\ell\delta(y)+y^\ell\delta(x)+\ell\delta(x)\delta(y)
$$
gives preservation of $I^2$. The determinant gives the same left inverse on lines, now modulo $\ell^s$ powers.

Use formal variables $u_1,\ldots,u_\ell$ with
$$
 \prod_{j=1}^\ell(1+u_j w)=1+t((1+w)^\ell-1).
$$
Then
$$
                    \prod_j E(u_j)=\sum_i\psi^\ell(e_i)t^i.       \tag{5}
$$
Indeed take $u_j=\zeta^j z/(1+\zeta^j z)$ with a primitive complex $\ell$-th root $\zeta$ and $t=c z^\ell/(1+c z^\ell)$, $c=(-1)^{\ell-1}$. This gives the prescribed elementary symmetric functions. On the exterior algebra of $\ell$ copies, compute the graded weighted sum for cyclic rotation using the eigenvalue decomposition on the copies. The result is $\prod_j\lambda_{\zeta^j z}(V)$. Computing it by multidegrees instead, the nonconstant multidegrees cancel in free orbits. Each constant multidegree $(i,\ldots,i)$ contributes $(c z^\ell)^i\psi^\ell([\Lambda^i V])$, including the exterior sign. Multiplying by $(1+c z^\ell)^{-n}$ proves (5), again an integral symmetric identity.

Treat the $e_i$ for $i>0$ momentarily as independent coefficients in the product on the left. The coefficient of $e_i^\ell$ is $t^i$. Every other nonconstant monomial has coefficient divisible by $\ell$ in $\mathbb Z[t]$. Indeed in characteristic $\ell$ all the $u_j$ specialize in a splitting field to the same $\ell$-th root of $t$, and the only terms left are diagonal. Thus after cancelling the diagonal and dividing by $\ell$ we may drop terms in $I^2$. The remaining coefficients are $Q_i=\sum_j u_j^i/\ell$ for $i\ge1$.

Newton's identities give $Q_i\equiv t$ modulo $\ell$ for $1\le i\le\ell$. In detail, the lower power sums are divisible by $\ell$, and in this range their multipliers $\binom{\ell}{r}t$ for $1\le r<i$ also are. The last coefficient is
$$
        (-1)^{i-1}i\binom{\ell}{i}/\ell
            =(-1)^{i-1}\binom{\ell-1}{i-1}\equiv 1\bmod\ell.
$$
After that the recurrence reduces to $Q_i\equiv t Q_{i-\ell}$. Consequently on $B_1$,
$$
           D_\ell(\bar e_i)=\sum_{j=\ell(i-1)+1}^{\ell i}\bar e_j.
$$
Lines are fixed even integrally on $I/I^2$ by the degree-one instance of (5) after diagonal cancellation and division. After $a=\lceil\log_\ell n\rceil$ steps, the class of $e_1$ goes to the sum of the $e_i$ for $i>0$ modulo $\ell$. To lift this assertion use the subgroup $J$ of $I/I^2$ generated by $e_2,\ldots,e_n$. It is preserved since $\deg Q_i\le i$ by Newton's recurrence. The divisibility in the displayed block formula holds **in this subgroup** on these generators, by the integral coefficients $Q_i$ obtained before reduction. In particular $D_\ell^a(J)\subseteq \ell J$, since the block with initial index $i\ge2$ starts beyond $n$ after $a$ steps. The difference between $e_1$ and $[\det V]-1$ lies in $J$. Iterating $s$ times proves the assertion, and applying it to all simples proves the stable image description. $\square$
