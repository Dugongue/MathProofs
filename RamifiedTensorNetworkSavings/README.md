# Tensor savings over algebraic residue fields and ramified extensions

Assume the [adelic comparison theorem for tensors](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L386-L414) of the December 12 release. This is a conditional written deduction. It strengthens the [prime-power bound](../PrimePowerSavingsForTensorNetworks/) by allowing arbitrary finite extensions separately at each prime and even denominators in the network maps.

Use the same placement of finitely many sites, with positive half-perimeter $W$, and natural logarithms. Let $T$ be a nonzero integer tensor with geometric value $b=H(T)$. A branch is a product of shared wires followed by a linear map at each site. Each wire costs its length times the logarithm of its alphabet size. A sum of branches of costs $c_j$ has cost $W\log\sum_j\exp(c_j/W)$. In particular a rank-$r$ decomposition into simple tensors costs $W\log r$. Zero may have cost $-\infty$.

**Theorem.** For each selected rational prime $p$ suppose there is a finite extension $E/\mathbb Q_p$ and a network over $E$ of cost at most $b-D_p$ with $D_p>0$, whose output $U$ satisfies
$$
v_p(T-U)\ge s_p>0
$$
entrywise, normalized by $v_p(p)=1$. Only the output has to be integral. If $0<a_p<1$ and
$$
W h(a_p)<(1-a_p)D_p,\qquad h(a)=-a\log a-(1-a)\log(1-a),
$$
then
$$
\boxed{\displaystyle\sum_p a_p s_p\log p\le\log\|T\|_F.}
$$

The fields, their degrees and their ramification indices are unrestricted. For an exact network modulo the $e$th power of a uniformizer one can take $s_p=e/e(E/\mathbb Q_p)$. For an exact network over $\overline{\mathbb F}_p$ one can take $s_p=1$, by lifting its finitely many coefficients to the unramified extension with the required residue field. In particular a fixed positive cost saving over algebraic closures is possible at only finitely many primes, with a product bound independent of the residue degrees.

## Descent after grouping copies

Fix a prime and omit subscripts. Put $d=[E : \mathbb Q_p]$ and let $r$ be the number of sites. Choose a $\mathbb Z_p$-basis of the valuation ring beginning with $1$, possible because $1$ is primitive. Let $\pi$ be the $\mathbb Q_p$-linear projection to the first coefficient. It fixes rational scalars and takes entries of valuation at least $u$ into $p^{\lfloor u\rfloor}\mathbb Z_p$.

For a product of $l$ networks over $E$ on the same sites, the entrywise projection of its output admits a network over $\mathbb Q_p$ with cost bounded by the sum of the costs plus
$$
W r\log d.
$$
Indeed distribute the product over branch choices and at each site combine all its maps into **one** map before expanding in the basis of $E$. The wire tensor has rational coefficients. For each of at most $d^r$ choices of basis elements the remaining multiplier is the projection of their product and can be absorbed at one site. The soft sum gives exactly the stated bound. There is no factor $l$ in the extra cost.

For any such projected network with integral output, we may approximate its output modulo any $p^M$ by an integer tensor of geometric value no greater than this cost. Approximate the finitely many maps by maps over $\mathbb Z[1/p]$, using continuity of the finite polynomial evaluation, even when individual entries have denominators. The output belongs to $\mathbb Z[1/p]\cap\mathbb Z_p=\mathbb Z$. Geometric restriction and the direct sum rule give the bound. In a word containing rational copies of $T$, leave these factors outside the projection and approximation. Each then contributes exactly $b$ by additivity.

## Accumulating fractional precision

Put $k=\lceil an\rceil$. Expand $T^{\otimes n}$ as a product of $U+(T-U)$. The terms with at least $k$ error factors have valuation at least $ks$, since $U$ is integral. Project the remaining sum to $\mathbb Q_p$. Its entries agree with $T^{\otimes n}$ modulo $p^{\lfloor ks\rfloor}$.

Re-expand the remaining errors as differences. After collecting coefficients, there are at most $\binom nj$ distinct words with $j$ copies of $T$ and $n-j$ copies of $U$, for $j<k$. Integer scalar coefficients cost nothing geometrically. Approximate the projected words as above with precision at least $\max(1,\lfloor ks\rfloor)$. Their integer combination $B_n$ has
$$
H(B_n)\le nb+Wr\log d+
 W\log\left(\sum_{j<k}\binom nj e^{-(n-j)D/W}\right).
$$
For $0\le x\le a$ the function $h(x)/(1-x)$ is increasing, so $Wh(x)-(1-x)D$ is bounded above by a strictly negative constant. The binomial entropy estimate thus gives $H(B_n)\le n(b-\eta)$ for some $\eta>0$ and all sufficiently large $n$. Here $d$ is fixed before $n$ tends to infinity.

The residual $R_n=T^{\otimes n}-B_n$ is integral, divisible by $p^{\lfloor ks\rfloor}$, and has $H(R_n)\le nb+o(1)$ by the geometric sum bound. At every comparison place above $p$, the local sum bound and the maximum coefficient norm give
a penalty of $\lambda\lfloor ks\rfloor\log p$ on the residual. Dividing by $n$ and taking the limit yields
$$
P_v(T)\le b-\min(\eta,\lambda a s\log p).
$$
Choose $\lambda>0$ small enough for any chosen finite set of primes so that every minimum takes its second value. Unlisted finite places have no surplus by integrality. The total archimedean surplus is at most $\lambda\log\|T\|_F$. The comparison inequality with normalized local degrees gives the result on cancelling $\lambda$ and taking finite partial sums.

## A consequence for degenerations

Suppose over a finite residue extension a Laurent polynomial network in $z$ outputs $T+O(z^q)$ modulo $p$, with $q\ge1$. Suppose the formal branch expressions before cancellation have no terms below degree $-h$, $h\ge0$. For example, one may sum the pole orders of the site maps in each branch and use the largest such sum. Lift the coefficients to the unramified ring and substitute $z=p^{1/(h+q)}$ in a ramified extension. The terms of the difference from $T$ below degree $q$ have coefficients divisible by $p$ and hence valuation at least $1-h/(h+q)$. The remaining terms have valuation at least $q/(h+q)$. Thus the same product bound holds with $s_p=q/(h+q)$, even if the individual maps now have poles. A uniform bound on $h/q$ therefore suffices for finiteness at any fixed positive saving.
