# The rigid genus and its cyclotomic obstruction

Let $K$ be a global field, $d\ge3$, and $T$ a nonzero tensor with $d$ labeled modes of side $n$. Assume the stabilizer of its line in $\mathrm{PGL}_n^d$ is trivial on geometric points. We do not assume smoothness. The genus consists of rational special-linear classes special-linearly equivalent to $T$ at every completion.

**Theorem.** This genus has one element except in the following case. The field is a number field, $t=v_2(n)\ge3$, and
$$
G=\operatorname{Gal}(K(\zeta_{2^t})/K)
$$
is noncyclic with every decomposition group proper. In this case the genus, based at $T$, identifies with $(\mathbf Z/2)^{d-1}$.

## Descent and determinants

Everywhere locally equivalent tensors are geometrically equivalent by the transporter equations. For such a tensor $T'$ the projective tuple carrying one line to the other is unique. Its coordinates in normalized projective matrix charts are algebraic and fixed by the absolute Galois group, hence purely inseparable over $K$. They belong to $K$ in characteristic zero. In characteristic $p$ a local solution also gives the same coordinates in a completion, by geometric uniqueness (base change to an algebraically closed overfield).

For a global function field $K$ and any place $v$, $K\cap K_v^{p^a}=K^{p^a}$. Indeed a uniformizer $\pi$ in $K$ is a $p$-basis of both fields. Each has degree $p$ over its subfield of $p$-th powers, by the finite extension degree formula from a rational function field in the global case and Laurent series in the local case. Valuation excludes $\pi$ from the powers. Uniqueness of expansion in this basis gives the equality for $a=1$ and iteration proves the rest. Consequently the projective matrices descend. Lift them to rational matrices and rescale the first to carry $T$ exactly to $T'$.

Any two such ordinary transporters differ by scalars with product one. If the determinants are $a_i$, local special equivalence therefore forces $\prod_i a_i=1$ and $a_i\in K_v^{\times n}$ everywhere. Conversely those conditions suffice locally since the last scalar is determined by the product. The same criterion over $K$ shows that the first $d-1$ determinant classes give an exact bijection with

$$
\ker\left(K^\times/K^{\times n}\longrightarrow
\prod_v K_v^\times/K_v^{\times n}\right)^{d-1}.
$$

Indeed any list is realized by diagonal maps after taking the last determinant inverse to the product. Equality of lists modulo powers is precisely special equivalence by comparing the transporters.

## The power kernel

Separate prime powers by Bézout. The characteristic part vanishes by the preceding intersection argument. For any other prime power $m$, Kummer theory identifies the kernel with locally trivial classes in $H^1(K,\mu_m)$. Over $K(\zeta_m)$ these become homomorphisms, necessarily zero by Chebotarev applied to the finite extension they cut out. Thus one is left with cocycles of the cyclotomic group on $M=\mathbf Z/m$, with the natural unit action, trivial in cohomology on each decomposition group. This follows directly by factoring the cocycle through the quotient, since the kernel acts trivially. Chebotarev forces triviality on every cyclic subgroup. In particular a cyclic cyclotomic group gives zero. This covers odd prime powers, powers of two at most four, and all prime-to-characteristic orders over function fields by the cyclic constant field extension.

For $m=2^t$ with $t\ge3$ and $G$ noncyclic, project the units onto the cyclic factor congruent to one modulo four, along $\langle-1\rangle$. The projection on $G$ cannot be injective, so $G=\langle-1\rangle\times\langle a\rangle$ with $a\equiv1\bmod4$ of order at least two. Normalize a cocycle $c$ to have $c(-1)=0$ by cyclic triviality. Commutation gives $2c(a)=0$. Residual coboundaries come from elements killed by two and vanish. The candidate $c(a)=2^{t-1}$ respects the cyclic relation because the order is even and all units fix this value. It is a coboundary on every cyclic subgroup because for $g\ne1$ the ideal $(g-1)M$ contains $2^{t-1}$. Every proper noncyclic subgroup likewise contains $-1$ and projects into the even powers of $a$, so the cocycle vanishes there. This proves the criterion, including ramified places.

## Finite-field comparison

For comparison, over $\mathbf F_q$ the least extension degree making every base-field unit an $n$-th power is
$$
k_0=2^e\prod_{\substack{\ell\mid\gcd(n,q-1)\\\ell\text{ odd}}}\ell^{v_\ell(n)}.
$$
Here $e=0$ if $q$ is even or $n$ is odd, and otherwise $e=\max(1,v_2(n)-v_2(q+1)+1)$.

In fact cyclicity gives the condition $\gcd(n,q^k-1)\mid (q^k-1)/(q-1)$. For every prime dividing $\gcd(n,q-1)$ this requires the valuation of that quotient to be at least $v_\ell(n)$. For odd primes the valuation equals $v_\ell(k)$ by lifting the exponent. For two and odd $q$ it is zero at odd $k$ and equals $v_2(q+1)+v_2(k)-1$ at even $k$. These are precisely the stated conditions on $k$. Primes outside $\gcd(n,q-1)$ impose no condition. The least degree divides $n$.

For example over $\mathbf F_3$ all units are fourth powers over the quadratic extension. This illustrates why the two-adic valuation of $q+1$ matters. For a geometrically rigid tensor over the finite field, a geometric special transporter gives a unique projective tuple defined over the base field by Frobenius. The resulting rational ordinary transporter has determinant product one, so the extension just described suffices. For $d\ge2$ and a fixed such tensor it is necessary for a uniform guarantee over all its geometrically special-equivalent rational targets, by taking a determinant pair $(u,u^{-1})$ with $u$ generating the unit group.

For background see J.-P. Serre, *Galois Cohomology*, and J. Neukirch, A. Schmidt and K. Wingberg, *Cohomology of Number Fields*. The argument concerns the power kernel and makes no identification with a separate Brauer group.
