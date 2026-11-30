# Four sequence conjectures

## A194558. A factorial clears every denominator

Paul D. Hanna asks whether all the numbers $a_N=\lfloor N/2\rfloor![x^N]A(x)$ are integers, where $G_j=x+xG_j^j$ and $A=\exp(\sum_{j\ge1}G_j^j/j)$. The answer is yes. [Catalogue](https://lefttosolve.com/p/oeis-a194558) · [Hanna's definition and examples](https://oeis.org/A194558)

The defining recursion gives $G_j\in x\mathbb Z[[x]]$ and $G_j-x\in x^{j+1}\mathbb Z[[x]]$. Thus $G_j^j=x^j+E_j$ with $E_j\in x^{2j}\mathbb Z[[x]]$. The terms $x^j/j$ exponentiate to $(1-x)^{-1}$. In the remaining product $\prod_j\exp(E_j/j)$ a choice of multiplicities $r_j$ has integral numerator and denominator $\prod_j j^{r_j}r_j!$. To contribute through degree $N$ it must have $s=\sum j r_j\le\lfloor N/2\rfloor$. The quotient
$$
\frac{s!}{\prod_j j^{r_j}r_j!}
$$
counts permutations of $s$ labels with precisely $r_j$ cycles of length $j$. Every summand therefore has denominator dividing $\lfloor N/2\rfloor!$. Multiplication by $(1-x)^{-1}$ preserves that conclusion. Only finitely many choices enter each coefficient.

The proof gives the same bound for arbitrary integer series $E_j$ of order at least $2j$. More generally order at least $dj$ gives the factor $\lfloor N/d\rfloor!$ for any positive integer $d$.

## A398064. A truncated Euler sum converges to Hadamard's gamma function

For every complex $x$, with the real logarithm used in $n^{x+1}$, David Ulgenes's limit is
$$
\lim_{n\to\infty}n^{x+1}\sum_{j=0}^n\frac{(-1)^j}{n+j}\binom{x}{j}=H(x+1).
$$
In particular $x=-3/4$ gives the entry's value at $1/4$. [Catalogue](https://lefttosolve.com/p/oeis-a398064) · [Ulgenes's conjecture](https://oeis.org/A398064) · [Hadamard's defining formula in digamma notation](https://www.luschny.de/math/factorial/hadamard/HadamardsGammaFunctionMJ.html)

Write $b(s)=\int_0^1 t^{s-1}/(1+t)\,dt$ for $\Re s>0$. By expansion, or by the digamma series, its continuation is $(\psi((s+1)/2)-\psi(s/2))/2$. Thus $H(x+1)=b(-x)/\Gamma(-x)$ with removable values filled in.

When $\Re x<0$, put $c_j=(-1)^j\binom{x}{j}$. The gamma ratio gives $c_j\sim j^{-x-1}/\Gamma(-x)$. The finite sum, after scaling, is a Riemann sum for $t^{-x-1}/((1+t)\Gamma(-x))$ on $(0,1]$. For rigor, the part $1\le j\le\epsilon n$ is bounded in absolute value by a constant times $\epsilon^{-\Re x}$, using $|c_j|\le C j^{-\Re x-1}$. The $j=0$ contribution is $n^x\to0$. On $[\epsilon,1]$ the gamma ratio estimate is uniform as $n\to\infty$. This gives $b(-x)/\Gamma(-x)$ directly.

When $\Re x>-1$, the infinite sum is $B(n,x+1)$ by integrating the binomial series against $t^{n-1}$ on $[0,1]$. Absolute convergence after integration follows from the same coefficient bound, with finite support for nonnegative integral $x$. After scaling, the beta integral tends to $\Gamma(x+1)$. For nonintegral $x$ the omitted tail converges, after scaling, to
$$
\frac{1}{\Gamma(-x)}\int_1^\infty\frac{t^{-x-1}}{1+t}\,dt
=\frac{b(x+1)}{\Gamma(-x)}.
$$
Indeed the tail beyond $Mn$ is $O(M^{-\Re x-1})$ uniformly in $n$, and the portion from $n$ to $Mn$ is an ordinary Riemann sum. For nonnegative integral $x$ the tail is eventually zero. Hence the limit on this half-plane is the holomorphic function $\Gamma(x+1)-b(x+1)/\Gamma(-x)$. Both expressions agree on $-1<\Re x<0$ by the two limit calculations. The identity theorem identifies the latter function with $H(x+1)$ throughout $\Re x>-1$. Together the half-planes cover all complex $x$. The infinite-sum comparison itself uses $\Re x>-1$.

## A263789. The leading constant for a fixed number of cyclic valleys

For fixed $k\ge1$ the number $T(n,k)$ of permutations of $n$ distinct labels with exactly $k$ valleys in cyclic reading order satisfies
$$
T(n,k)\sim n\,2^{n-2k}k^{n-1}.
$$
Rotations are distinct in $T(n,k)$. Work first with oriented circular orders modulo rotation, each of which has $n$ linear representatives. [Catalogue](https://lefttosolve.com/p/oeis-a263789) · [Václav Kotešovec's conjecture and Andrew Howroyd's relation to peak numbers](https://oeis.org/A263789)

Color the $n$ labels by $2k$ numbered colors. Within successive colors sort the labels alternately up and down, then join the lists in the indicated cyclic order. Call a circle long if it has $2k$ alternating extrema and consecutive extrema are at least four edges apart. When every color contains at least five labels, the result is long. At each junction the last comparison of one list and first comparison of the next have opposite signs. Exactly one of the two labels next to the junction is an extremum, determined by the crossing comparison.

A long circle has exactly $k\,2^{2k}$ colorings obtained by marking its runs in this fashion. Choose which of its $k$ rising runs gets color one, then assign each extremum independently to the incoming or outgoing run. Every resulting list contains at least the three interior labels of its run. Conversely any coloring with lists of size at least five is recovered by this rule. Distinct marked choices for a long circle have distinct colorings. Hence the number of long circles lies between the number of colorings with all lists of size at least five divided by $k\,2^{2k}$ and $(2k)^n/(k\,2^{2k})$.

There are $O_k(n^4(2k-1)^n)$ colorings with a list of size at most four, by choosing the color and the labels it receives. Every circle with $k$ valleys that is not long can also be encoded by such a coloring. Assign each extremum to the outgoing run, numbering runs cyclically starting with a rising run. A run of fewer than four edges gives a list of at most three labels. Each coloring decodes to only one circle. Short circles therefore contribute at most the same error. Multiplying the leading term by $n$ gives the claim, with an exponentially smaller error for each fixed $k$.

## A063337. The weight in the newform dimension is shifted

For the space in the title the proposed $72k-155$ is false. For every integer weight $k\ge2$ the exact answer is
$$
\dim S_k^{\rm new}(\Gamma_1(64))=72k-83.
$$
At weight $3$ the dimension is $133$, whereas the conjectured value is $61$. If $a(k)$ means the numerical sequence as tabulated, its terms from index $3$ correspond instead to the dimensions at weight $k-1$. The first tabulated term is $-1$ at index $2$ and cannot be a vector-space dimension. [Catalogue](https://lefttosolve.com/p/oeis-a063337) · [Sequence and offset](https://oeis.org/A063337)

Apply Greg Martin's Theorem 13. At $N=2^6$, its two main factors are $s_1^\#(64)=(1-2^{-2})^3=27/64$ and $u^\#(64)=2^{6-4}(2-1)^3((6+1)2-6+3)=44$. The correction containing $\mu(64)$ is zero. The other corrections involve $(\mu*\mu)(64/i)$ for $i=1,2,4$, all zero because the exponents of $2$ exceed two. The result is $(k-1)64^2(27/64)/24-44/4=72k-83$. In particular $72k-155$ is exactly the weight-$(k-1)$ formula for $k\ge3$. This is a consequence of an existing general theorem. [Martin, Theorem 13 and Definition 13′](https://personal.math.ubc.ca/~gerg/papers/downloads/DSCFN.pdf)
