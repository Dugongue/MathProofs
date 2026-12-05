# Stronger lower bounds for the geometric Segre border rank of the permanent

Let \(P_n=\sum_{\sigma\in S_n}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}\), with one independent tensor factor per row. Let \(\beta_n\) denote its geometric Segre border rank. We prove, in every characteristic,
\[
 \liminf_{n\to\infty} \frac{n^{1/4}\beta_n}{2^n}
 \ \ge\ \frac{\sqrt2}{\pi}\int_0^\infty
    y^{-1/2}\exp\bigl(-8(y-49/256)^2\bigr)\,dy\ >\ 0.5761 .
\]
The shift changes the leading constant obtained from the unshifted exterior degree by a factor of about \(1.187\). The argument leaves the power \(1/4\) in the denominator. We also give a general lower bound from rectangular exterior maps with prescribed kernels in characteristic zero and characteristic two.

## The exterior rank calculation

Let \(n=a+b+c\) with \(a,b,c>0\), and use an auxiliary space \(W\) of dimension \(w\ge a\). Choose maps \(D_i:K^n\to W\) for \(1\le i\le a\). An exterior row product acts on \(\Lambda^p W\) by wedging with \(D_1v_1\wedge\cdots\wedge D_av_a\). Use the next \(b\) rows as matrix input and the last \(c\) rows as output. Each simple tensor contributes a matrix of rank at most \(d=\binom{w-a}{p}\), where \(0\le p\le w-a\). The rank on the permanent divided by \(d\) therefore lower-bounds \(\beta_n\), by closedness of the matrix rank conditions.

First take \(w=n\), \(D_i e_j=z_j^{i-1}e_j\) with distinct \(z_j\) over the algebraic closure. Subset sums of ordered words form a basis for the ordinary images. Equivalently one can compress each group by keeping the increasing ordering of each subset. Identify output subsets with their complements. The matrix sends an input indexed by a \(p\)-subset \(S\) and a \(b\)-subset \(T\) to
\[
 \sum_{\substack{|A|=a\\A\cap(S\cup T)=\varnothing}}
 \Delta_A(e_A\wedge e_S)\otimes x_{A\cup T},
 \qquad \Delta_A=\det(z_j^{i-1})_{1\le i\le a,\ j\in A}.
\]
Both set differences \(S\setminus T,T\setminus S\) index independent blocks. When \(|S\cap T|=j\), their complement has \(m=n-p-b+2j\) labels. On it the block is multiplication from exterior degree \(j\) by the decomposable \(a\)-vector whose coordinates are the Vandermonde minors. This follows by putting the fixed exterior difference first in the basis. The vector is nonzero for \(m\ge a\), and its multiplication has rank \(\binom{m-a}{j}\). Counting the differences gives
\[
 L_n(a,b,p)=\frac{1}{\binom{n-a}{p}}\sum_j
 \binom n{p-j}\binom{n-p+j}{b-j}\binom{n-p-b+2j-a}{j}
 \ \le\ \beta_n .
\]
Impossible binomial coefficients are zero. This proof works over every characteristic. For example \(L_3(1,1,1)=4\), a fact used below for endpoint projections. The exterior multiplication method is related to the recursive Koszul flattenings of Han, Ju and Kim. [Han, Ju and Kim](https://arxiv.org/abs/2503.12032)

## The square-root shift

Fix real \(s\), put \(t=\lfloor n/4+s\sqrt n\rfloor\) and take \(b=c=p=t\), \(a=n-2t\), for sufficiently large \(n\). Setting \(u=t-j\) in the preceding expression gives
\[
 H_n(t)=\sum_{u=0}^t\binom n{2u}
 \frac{\binom{2u}u\binom{2(t-u)}{t-u}}{\binom{2t}t}.
\]
Write \(j=t-u=y\sqrt n\). Uniformly on compact subintervals of \(0<y<\infty\), Stirling's formula gives
\[
 2^{-n}\binom n{2u}\sim\sqrt{\frac{2}{\pi n}}e^{-8(s-y)^2},
 \qquad
 \frac{\binom{2u}u\binom{2j}j}{\binom{2t}t}
 \sim\frac{1}{\sqrt{\pi y}\,n^{1/4}}.
\]
The integer part in \(t\) contributes \(O(n^{-1/2})\) to the standardized shift. The mesh of the \(y\)-sum is \(n^{-1/2}\). For justification at the endpoints, when \(u\ge t/2\) the ratio of the three central coefficients is at most \(C/\sqrt{1+j}\) by the two-sided Stirling estimates. Also \(2^{-n}\binom n{2u}\le Cn^{-1/2}\exp[-c(j/\sqrt n-s)^2]\) in this range. This follows from Stirling on a closed interval of proportions inside \((0,1)\) and the quadratic upper bound for binary entropy about \(1/2\). The normalized contribution from \(j\le\epsilon\sqrt n\) is \(O(\sqrt\epsilon+n^{-1/4})\). The Gaussian bound makes the tail \(j>A\sqrt n\), \(u\ge t/2\), uniformly negligible as \(A\to\infty\). When \(u<t/2\) the first binomial is exponentially small relative to \(2^n\), and the ratio is at most one by Vandermonde's convolution. Thus
\[
 \lim_{n\to\infty}n^{1/4}2^{-n} H_n(t)
  =C(s):=\frac{\sqrt2}{\pi}\int_0^\infty y^{-1/2}e^{-8(y-s)^2}\,dy .
\]
In particular \(C(0)=\Gamma(1/4)/(\pi\,2^{5/4})\). The positive derivative at zero follows by differentiating under the integral. In fact integration of the derivative of \(y^{1/2}e^{-8(y-s)^2}\) gives \(C''(s)+16sC'(s)+8C(s)=0\). At every critical point the second derivative is strictly negative. Also \(C(s)\to0\) as \(s\to+\infty\), by splitting the integral at \(s/2\), and \(C'(s)>0\) for \(s\le0\). Thus the family has a unique maximizing shift. The explicit shift \(s=49/256\) gives \(0.57610<C(49/256)<0.57613\), while \(0.48521<C(0)<0.48524\).

For reproducible numerical enclosures put \(y=z^2\), giving integrand \(2\sqrt2\,e^{-8(z^2-s)^2}/\pi\). On \([0,5/4]\) use intervals of width \(2^{-17}\). The minimum is at an endpoint, and the maximum is at an endpoint or at \(z=\sqrt{s}\). For \(z\ge5/4\) the derivative of the positive exponent \(8(z^2-s)^2\) exceeds \(50\) at both stated shifts, so the tail before the constant factor is at most its first integrand value divided by \(50\). At each endpoint enclose \(e^{-v}\) between \((1-v/2^{23})^{2^{23}}\) and \((1+v/2^{23})^{-2^{23}}\) by directed integer squaring. The verification below uses these bounds.

## A positive second-order term

Let \(s_*\) be the unique maximizer of \(C\) and \(C_*=C(s_*)\). Taking \(t\) to be a nearest integer to \(n/4+s_*\sqrt n\) yields the stronger estimate
\[
 H_n(t)=\frac{2^n}{n^{1/4}}
 \left(C_*+\frac{2s_* C_*}{\sqrt n}+o(n^{-1/2})\right).
\]
In particular this specific lower bound for \(\beta_n\) exceeds \(C_*2^n/n^{1/4}\) for all sufficiently large \(n\).

Here are details that account for the singular summand at the edge of the binomial sum. Write \(N=\sqrt n\), \(s_n=(t-n/4)/N\), \(f_s(x)=e^{-8(x-s)^2}\), \(c_j=4^{-j}\binom{2j}{j}\), and
\[
 I(f)=\frac1{\sqrt\pi}\int_0^\infty x^{-1/2}f(x)\,dx,\qquad
 S_N(f)=N^{-1/2}\sum_{j\ge0}c_j f(j/N).
\]
For \(j\le N\log N\), Stirling, expanded around the symmetric binomial midpoint, gives
\[
  2^{-n}\binom n{2(t-j)}
  =\frac{\sqrt{2/\pi}}{N}f_{s_n}(j/N)
       (1+O((1+\log N)^4/N^2)).
\]
Indeed the standardized displacement is \(O(\log N)\), the binary entropy has zero cubic term at the midpoint, and Stirling's prefactor has zero linear term there. The central-coefficient ratio satisfies \(c_{t-j}/c_t=1+2(j/N)/N+O((1+\log N)^2/N^2)\) by expanding \(\sqrt{t/(t-j)}\) for bounded \(s_n\). The Gaussian estimates above make the tails beyond the logarithmic window smaller than any inverse power of \(N\). It follows that
\[
 n^{1/4}2^{-n}H_n(t)
 =\sqrt{2/\pi}\left(S_N(f_{s_n})+\frac{2}{N}S_N(x f_{s_n})\right)+o(N^{-1}).
\]

For either Gaussian test function occurring here,
\[
 S_N(f)=I(f)-\frac{1}{4N}I(f')+o(N^{-1}).
\]
To verify it, use \(c_j=\Gamma(j+1/2)/(\sqrt\pi\,j!)\). Integration against the gamma density gives the exact identity \(S_N(f)=I(x\mapsto\mathbb E[f(Z_x/N)])\), where \(Z_x\) is Poisson with mean \(Nx\). Taylor expansion contributes \(f(x)+xf''(x)/(2N)\) from the first three terms. On \(0\le x\le\log N\), the integrated Taylor error is \(o(N^{-1})\) since the third derivatives are bounded and
\(\mathbb E|Z_x-Nx|^3\le(3(Nx)^2+Nx)^{3/4}\). On \(x>\log N\), splitting at \(Z_x=Nx/2\) and using the Poisson lower-tail bound \(e^{-Nx/8}\) and Gaussian decay gives a negligible integral. These estimates hold uniformly for \(s_n\) in a fixed bounded interval. Finally integration by parts gives \(I(x f'')=-I(f')/2\).

Substituting the derivative of the Gaussian now gives the expansion at the actual integer parameter,
\[
 n^{1/4}2^{-n}H_n(t)
 =C(s_n)+\frac{2s_n C(s_n)+(3/8)C'(s_n)}{N}+o(N^{-1}).
\]
At the stated choice of \(t\), \(s_n=s_*+O(1/N)\). Since \(C'(s_*)=0\), rounding contributes only \(O(N^{-2})\) to the leading term. Also \(s_*>0\), proving the strict positivity of the second-order coefficient.

## The sharp leading constant for all diagonal exterior parameters

In fact \(\max_{a,b,p}L_n(a,b,p)=\Theta(2^n/n^{1/4})\). For the upper estimate on this particular matrix bound, put \(M=n-a\). Let \(K\) be a fair binomial random variable with \(n\) trials. Independently shuffle \(p\) marked and \(M-p\) unmarked cards. For \(k\le M\) let \(X_k\) count the marked cards among the first \(k\). Directly reindexing the rank sum by \(k=|S\setminus T|+|T\setminus S|\) gives the exact identity
\[
 2^{-n}L_n(a,b,p)=\Pr(K\le M,\ p+K-2X_K=b).
\]
Indeed the term for \(X_k=x\) conditional on \(K=k\) has mass \(\binom{k}{x}\binom{M-k}{p-x}/\binom Mp\). This identity also gives finite bounds directly from binomial coefficients.

For \(M/4\le p\le3M/4\), every atom of \(X_k\) has mass at most \(C/\sqrt{1+\min(k,M-k)}\) with an absolute constant. To see this use the complement sample if needed so its size \(l\le M/2\). The ratio of successive hypergeometric probabilities puts a mode at \(\lfloor(l+1)(p+1)/(M+2)\rfloor\). At that mode Stirling gives an upper bound \(C\sqrt{M/(l(M-l))}\) for \(l\ge16\), since the factorial proportions are bounded away from zero and one and entropy concavity bounds the exponential factor by one. Bounded \(l\) is immediate. The part \(K<n/4\) is exponentially small. For \(M-K\le\sqrt n\), summing the atom bounds against \(\max_k\Pr(K=k)\le C/\sqrt n\) gives \(O(n^{-1/4})\) on \(K\ge n/4\). The remaining atoms are each \(O(n^{-1/4})\).

For \(p<M/4\), the walk \(S_k=k-2X_k\) is a uniform simple walk bridge from zero to \(d=M-2p\). Its expected number of visits to any fixed level is at most its expected number of visits to zero. Here are details of this comparison. Let \(G_j(z)\) count unrestricted walks from zero to \(j\) by length, and \(H(z)\) count first passages to one. Splitting at successive first passages gives \(G_j=H^{|j|}G_0\). The number of length-\(M\) bridges with a marked visit to \(y\) is \([z^M]G_yG_{d-y}=[z^M]G_0G_{|y|+|d-y|}\). This is at most \([z^M]G_0G_{|d|}\) by monotonicity of the binomial coefficients at endpoints of the same parity. The uniform bridge can visit zero only at times \(2i\). At that time \(\mathbb E[3^{X_{2i}}]\le(1+2p/M)^{2i}\), by expanding a product of marked-card indicators and using that the probability of jointly marking \(h\) sampled positions is at most \((p/M)^h\). Thus \(\Pr(X_{2i}=i)\le(3/4)^i\). The expected number of visits is at most four, and weighting each visit by \(\Pr(K=k)\le C/\sqrt n\) bounds the stated probability. Reflecting the walk handles \(p>3M/4\). This proves the upper estimate uniformly. The shifted construction supplies the matching order from below.

We can sharpen this comparison to an exact limit,
\[
 \lim_{n\to\infty}\frac{n^{1/4}}{2^n}\max_{a,b,p} L_n(a,b,p)=C_* .
\]
It suffices to bound the limsup along arbitrary parameter sequences. Pass to a subsequence on which \(p/M\) converges. If it stays separated from \(1/2\), the visit bound above is \(O(1)\) with a constant depending only on that separation. Indeed for \(p/M\le\alpha<1/2\) choose \(z=(1-\alpha)/\alpha>1\) in the indicator expansion to obtain \(\Pr(X_{2i}=i)\le [4\alpha(1-\alpha)]^i\). The limiting case near zero permits any fixed positive \(\alpha<1/2\). Reflection gives the other half. Thus the normalized contribution tends to zero.

Suppose \(p/M\to1/2\). Write \(\Delta=(M-n/2)/\sqrt n\). If \(|\Delta|\to\infty\), on \(|K-n/2|<|\Delta|\sqrt n/2\), \(K\ge n/4\), either the cutoff fails or \(M-K\ge|\Delta|\sqrt n/2\). The atom bound shows this region gives \(o(n^{-1/4})\) before normalization. On its complement use the binomial tail bound and the same atom bound when \(M-K>\sqrt n\), ignoring \(K<n/4\) at exponential cost. When \(0\le M-K\le\sqrt n\) in that complement, each binomial mass is at most \(Cn^{-1/2}e^{-c\Delta^2}\). Summing \(C/\sqrt{1+M-K}\) gives \(o(n^{-1/4})\) there as well. The pointwise Gaussian upper bound used here follows from Stirling on \(n/4\le K\le3n/4\), with the remaining tails absorbed by reducing the absolute exponent constant.

Finally suppose \(\Delta\to2s\) is finite. With \(l=M-K\), the complement sample has size \(l\). Uniformly on \(\epsilon\sqrt n\le l\le A\sqrt n\), its largest hypergeometric atom is \((1+o(1))\sqrt{2/(\pi l)}\). This is Stirling at the mode above: \(p/M\to1/2\), \(l/M\to0\), and rounding the mode by a bounded amount changes the entropy exponent by \(O(1/l)\). The parity condition \(K\equiv b-p\bmod 2\) retains just one of the two lattices of integers. With \(y=l/(2\sqrt n)\) the mesh is therefore \(1/\sqrt n\), the binomial mass is asymptotic to \(\sqrt{2/(\pi n)}e^{-8(s-y)^2}\), and the hypergeometric atom is at most \((1+o(1))/(\sqrt{\pi y}\,n^{1/4})\). The resulting limsup is at most \(C(s)\). The discarded small-\(l\) and large-\(l\) tails vanish by the same uniform atom and Gaussian estimates as before. This exhausts all subsequential limits. The shifted lower bound attains \(C_*\).

## Rectangular maps with prescribed kernels

Fix nonnegative \(k_i\le n\). Over \(\mathbb F_2\), choose any \(D_i \colon \mathbb F_2^n\to\mathbb F_2^w\) whose first \(k_i\) columns vanish. Let \(R_2\) be the rank of the exterior matrix on \(P_n\) with the two ordinary endpoints compressed to subset bases as above. In characteristics zero and two we have
\[
 \beta_n\ \ge\ \sum_i k_i+\ell_b+\ell_c-2+
 \left\lceil\frac{R_2}{\binom{w-a}{p}}\right\rceil
 \qquad(R_2>0).
\]
Here \(\ell_b,\ell_c\) are any lower bounds for the respective geometric border ranks in the characteristic for which the conclusion is asserted.

To prove this, work over an algebraic closure of that characteristic. If a border expression with \(r\) terms exists, use a valuation ring giving an integral family through \(P_n\) with \(r\) generically simple terms. Such a family follows by curve selection in the proper graph closure of the ordered sum of projective simple tensors with coefficients. Allocate distinct terms to the exterior rows, \(k_i\) to row \(i\), and respectively \(\ell_b-1,\ell_c-1\) to the ordinary groups. In proving the inequality by contradiction one can pad to the claimed right side minus one, so enough distinct indices exist. Enlarge each span of marked exterior vectors to a generic \(k_i\)-plane and specialize in the Grassmannian. Call its limit \(E_i\).

In an ordinary group of size \(e\), let \(H_e\) be the span of the ordering sums of \(e\)-subsets. Every nonzero element of \(H_e\) has row border rank at least \(\ell_e\), since restricting to a subset with nonzero coefficient yields a multiple of \(P_e\). The limit of the span of its at most \(\ell_e-1\) marked products is disjoint from \(H_e\). Indeed each vector of the limit lifts in the tautological subbundle to an integral combination over the fraction field, giving it border rank at most the number marked. An integral linear projection can kill the generic marked span and fix \(H_e\) on reduction. Extend a basis of that span's saturated lattice and the constant basis of \(H_e\) jointly to an integral basis. The two endpoint projections therefore remove their assigned terms and preserve the special tensor.

Every tuple of maps vanishing on the \(E_i\) lifts to integral maps killing the chosen generic exterior planes, by a basis extension in each row. The special matrix then has rank at most \(d(r-\sum_i k_i-\ell_b-\ell_c+2)\). This holds for **all** tuples of maps killing those planes.

The existence of such planes is a closed projective incidence over \(\mathbb Z\). In local charts on the product of Grassmannians, form the matrix on the integral permanent for the universal maps from the quotient bundles to a free rank-\(w\) space. The coefficients of each prohibited minor, as a polynomial in the map entries, must vanish. These equations agree on chart overlaps. A characteristic-zero point consequently gives a point in characteristic two by properness. In characteristic two \(P_n\) is the alternating volume tensor, whose projective line is invariant under the common \(\mathrm{GL}_n\) action. The ordinary compression computes the full matrix rank because repeated-label rows and columns vanish and all orderings of a fixed subset agree. The full matrix is equivariant up to invertible changes on the endpoint spaces. The product-of-Grassmannians incidence in that fibre is therefore stable under the upper triangular Borel subgroup. Its fixed point has all the \(E_i\) equal to their standard initial coordinate spaces by dimension. Borel's fixed point theorem applies to this nonempty complete variety over the algebraic closure. The specified binary matrices are therefore admissible, giving the asserted inequality. This transfer uses the projective incidence with universal minor equations. [Borel fixed point theorem](https://www.jmilne.org/math/Books/iAG2022.pdf#page=364)

For each fixed certificate whose endpoint bounds hold in every characteristic, the same conclusion holds away from finitely many primes. Indeed the image of the prohibited incidence is a closed subset of the integer spectrum missing its generic point. The binary calculation additionally excludes the prime two from that exceptional set.

## Explicit finite certificates

The endpoint lower bounds used here are 2 for two rows and 4 for three rows. The two-row tensor is an invertible matrix and the three-row bound follows from the exterior calculation above.

| Rows | Exterior rows | Ordinary inputs | Ambient dimension | Exterior input degree | Prescribed kernel dimensions | Matrix rank | Cost per term | Removed | Lower bound |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 8 | 4 | 2 | 14 | 5 | 0, 0, 1, 2 | 27016 | 252 | 5 | 113 |
| 9 | 5 | 2 | 13 | 4 | 0, 0, 0, 2, 3 | 14024 | 70 | 7 | 208 |
| 10 | 4 | 3 | 12 | 4 | 0, 0, 2, 3 | 26124 | 70 | 11 | 385 |

Each map is specified below by its ordered column masks, with the lowest bit representing the first auxiliary basis vector. Over the binary field, the coefficient on an exterior output mask for an exterior label set A is the sum of the wedges over its bijections with the exterior rows. Equivalently it is the subset sum over S contained in A of the wedge of the image of the indicator of S in each row. Expanding that expression cancels every term missing a label of A, and every surviving term is a bijection. For ordinary input T and exterior input mask J, a nonzero coefficient on H contributes at output (A union T, H union J) when the respective unions are disjoint. The following verifier uses this polarization formula and binary row elimination. The listed ranks were also obtained by exterior multiplication one row at a time and binary column elimination.

Save the JSON block as `certificates.json` and the Python block as `verify.py`. Running `python verify.py certificates.json` checks the matrices. Running `python verify.py` checks the limiting constants. The asymptotics and the geometric incidence argument are written proofs. The final Lean listing checks the binomial reindexing used in the probability calculation.

```json
[
  {
    "n": 8,
    "w": 14,
    "a": 4,
    "b": 2,
    "p": 5,
    "marks": [
      0,
      0,
      1,
      2
    ],
    "rank": 27016,
    "removed": 5,
    "bound": 113,
    "columns": [
      [
        14514,
        1710,
        12138,
        210,
        10077,
        6260,
        14109,
        494
      ],
      [
        10020,
        13157,
        12930,
        8348,
        16042,
        4597,
        6926,
        14364
      ],
      [
        0,
        913,
        1169,
        9176,
        9722,
        14913,
        7698,
        11924
      ],
      [
        0,
        0,
        10024,
        12630,
        1501,
        4977,
        13930,
        14484
      ]
    ]
  },
  {
    "n": 9,
    "w": 13,
    "a": 5,
    "b": 2,
    "p": 4,
    "marks": [
      0,
      0,
      0,
      2,
      3
    ],
    "rank": 14024,
    "removed": 7,
    "bound": 208,
    "columns": [
      [
        6322,
        1710,
        3946,
        210,
        1885,
        6260,
        5917,
        494,
        1828
      ],
      [
        4965,
        4738,
        156,
        7850,
        4597,
        6926,
        6172,
        913,
        1169
      ],
      [
        984,
        1530,
        6721,
        7698,
        3732,
        1832,
        4438,
        1501,
        4977
      ],
      [
        0,
        0,
        5738,
        6292,
        6766,
        4753,
        2557,
        3371,
        198
      ],
      [
        0,
        0,
        0,
        5811,
        654,
        6980,
        1341,
        4898,
        5369
      ]
    ]
  },
  {
    "n": 10,
    "w": 12,
    "a": 4,
    "b": 3,
    "p": 4,
    "marks": [
      0,
      0,
      2,
      3
    ],
    "rank": 26124,
    "removed": 11,
    "bound": 385,
    "columns": [
      [
        2226,
        1710,
        3946,
        210,
        1885,
        2164,
        1821,
        494,
        1828,
        869
      ],
      [
        642,
        156,
        3754,
        501,
        2830,
        2076,
        913,
        1169,
        984,
        1530
      ],
      [
        0,
        0,
        2625,
        3602,
        3732,
        1832,
        342,
        1501,
        881,
        1642
      ],
      [
        0,
        0,
        0,
        2196,
        2670,
        657,
        2557,
        3371,
        198,
        1715
      ]
    ]
  }
]
```

```python
"""Integer interval bounds for the limiting constants and binary exterior certificates."""
from fractions import Fraction
from math import comb
from functools import lru_cache
from itertools import combinations


def exp_bound(x, upper):
    # Euler's two inequalities for exp(-x), followed by directed squaring.
    scale, steps = 1 << 80, 1 << 23
    base = 1 / (1 + x/steps) if upper else 1 - x/steps
    num, den = (scale*base).as_integer_ratio()
    value = (num + (den-1 if upper else 0)) // den
    for _ in range(23):
        value = (value*value + (scale-1 if upper else 0)) // scale
    return value


def integral_bounds(s):
    grid, scale = 1 << 17, 1 << 80
    # Include the maximum 1 when a grid cell contains z^2 = s.
    @lru_cache(maxsize=2)
    def ends(i):
        x = 8*(Fraction(i*i, grid*grid)-s)**2
        return exp_bound(x, False), exp_bound(x, True)
    low = high = 0
    count = 5*grid//4
    for i in range(count):
        a,b = ends(i),ends(i+1)
        low += min(a[0],b[0])
        high += scale if i*i <= s*grid*grid <= (i+1)**2 else max(a[1],b[1])
    # Beyond 5/4 the exponent increases with derivative greater than 50.
    lo = Fraction(low,grid*scale)*Fraction(2*14142135,31415927)
    hi = (Fraction(high,grid*scale)+Fraction(ends(count)[1],50*scale))*Fraction(2*14142136,31415926)
    return lo,hi


def masks(n, k):
    return [sum(1 << j for j in subset) for subset in combinations(range(n),k)]


def matrix_rank(n, w, b, p, columns):
    """Build coefficients by polarization, then eliminate the transposed matrix."""
    a = len(columns)
    space = 1 << w
    all_bits = (1 << space) - 1
    absent = [all_bits // ((1 << (1 << j))+1) for j in range(w)]
    coefficients = []
    for subset in range(1 << n):
        value = 1
        for row in columns:
            vector = 0
            for j in range(n):
                if subset >> j & 1:
                    vector ^= row[j]
            product = 0
            while vector:
                bit = vector & -vector
                product ^= (value & absent[bit.bit_length()-1]) << bit
                vector -= bit
            value = product
        coefficients.append(value)
    # The subset zeta transform extracts the sum over all bijections for |A|=a.
    for j in range(n):
        for subset in range(1 << n):
            if subset >> j & 1:
                coefficients[subset] ^= coefficients[subset ^ (1 << j)]
    source_outer = masks(w,p)
    dest_outer = masks(w,p+a)
    source_words = {t:i for i,t in enumerate(masks(n,b))}
    slices = {}
    for a_mask in masks(n,a):
        # For a fixed exterior output, compress every exterior input into one integer.
        slices[a_mask] = {
            out:sum(1 << i for i,s in enumerate(source_outer)
                    if s & out == s and (coefficients[a_mask] >> (out^s)) & 1)
            for out in dest_outer
        }
    pivots = {}
    tables = {}
    for u in masks(n,b+a):
        entries = [(source_words[u^v]*len(source_outer),slices[v]) for v in slices if u & v == v]
        for out in dest_outer:
            row = sum(table[out] << offset for offset,table in entries)
            while row:
                shift = (row.bit_length()-1)//4*4
                pattern = row >> shift
                table = tables.setdefault(shift,{})
                if pattern in table:
                    row ^= table[pattern]
                    continue
                correction = 0
                bits = pattern
                while bits:
                    pivot = shift + bits.bit_length()
                    if pivot not in pivots:
                        pivots[pivot] = row ^ correction
                        break
                    correction ^= pivots[pivot]
                    bits = pattern ^ (correction >> shift)
                if bits:
                    break
                table[pattern] = correction
                row ^= correction
    return len(pivots)


if __name__ == '__main__':
    import json
    import sys
    from pathlib import Path
    if len(sys.argv) == 1:
        for s in [Fraction(0),Fraction(49,256)]:
            lo,hi=integral_bounds(s)
            print(s, float(lo), float(hi),flush=True)
            if s:
                assert lo>Fraction(5761,10000) and hi<Fraction(57613,100000)
            else:
                assert hi<Fraction(4853,10000)
    else:
        for data in json.loads(Path(sys.argv[1]).read_text()):
            n,w,b,p=data['n'],data['w'],data['b'],data['p']
            a=data['a']
            assert len(data['columns']) == len(data['marks']) == a
            for columns,k in zip(data['columns'],data['marks']):
                assert 0 <= k <= n and len(columns)==n
                assert all(x==0 for x in columns[:k])
                assert all(0<=x<1<<w for x in columns)
            endpoint_lower={1:1,2:2,3:4}
            removed=sum(data['marks'])+endpoint_lower[b]+endpoint_lower[n-a-b]-2
            assert removed==data['removed']
            rank=matrix_rank(n,w,b,p,data['columns'])
            assert rank==data['rank']
            cost=comb(w-a,p)
            bound=removed+(rank+cost-1)//cost
            assert bound==data['bound']
            print(n,rank,cost,bound,flush=True)
```

```lean
import Mathlib.Data.Nat.Choose.Basic
import Lean.Elab.Tactic.Omega

namespace PermanentExterior

/-- A single rank block written in the binomial / hypergeometric coordinates. -/
theorem blockReindex (n a p b j : ℕ) (hp : j ≤ p) (hb : j ≤ b)
    (h : a + (p - j) + (b - j) ≤ n) :
    n.choose (p-j) * (n-(p-j)).choose (b-j) * (n+2*j-(p+b+a)).choose j =
    n.choose ((p-j)+(b-j)) * ((p-j)+(b-j)).choose (p-j) *
      (n-a-((p-j)+(b-j))).choose j := by
  have h₁ : (p-j)+(b-j)-(p-j) = b-j := by omega
  have h₂ := Nat.choose_mul (n := n) (k := (p-j)+(b-j)) (s := p-j)
    (show p-j ≤ (p-j)+(b-j) by omega)
  rw [h₁] at h₂
  rw [h₂]
  have he : n+2*j-(p+b+a) = n-a-((p-j)+(b-j)) := by omega
  rw [he]

end PermanentExterior
```
