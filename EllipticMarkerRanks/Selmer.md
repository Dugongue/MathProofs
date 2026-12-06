# Certified BSD rank equality for the Fermat cubics of parameters 657 and 1729

For $E_k:x^3+y^3=kz^3$ with identity $(1:-1:0)$, the algebraic and analytic ranks agree for each of these explicit curves:
 
| $k$ | Conductor $N$ | Mordell–Weil rank | Analytic rank | Certified interval |
|---:|---:|---:|---:|---|
| 1729 | 80,714,907 | 2 | 2 | $90233\le\Lambda_E''(1)\le90387$ |
| 657 | 1,294,947 | 3 | 3 | $27432\le\Lambda_E'''(1)\le27444$ |

The completed function is $\Lambda_E(s)=(\sqrt N/(2\pi))^s\Gamma(s)L(E,s)$. The proof pairs elementary modular reductions and the classical $3$-isogeny descent with a replayable certificate for the first derivative whose vanishing is compatible with the algebraic lower bound. It also gives $\Sha(E_k/\mathbb Q)[3^\infty]=0$ in both examples. The algebraic ranks were already known. The deliverable is an independently replayable proof of the rank equality, with explicit derivative intervals and no priority claim for the values of the ranks.

## 1. Where Selmer converses apply

The full $p$-power Selmer corank is the Mordell–Weil rank plus the corank of the $p$-primary Tate–Shafarevich group. A finite-level Selmer dimension only bounds this corank from above after accounting for the rational torsion. The October 2026 all-prime converse preprint treats coranks zero and one. Burungale–Tian separately treat the rank-zero $2$-converse for abelian two-division fields. Their later CM leading-term work assumes analytic rank one. Calonge Fabregat's recent rank-two result concerns $p$-adic leading coefficients and states a conjectural comparison with the complex leading coefficient. These results leave the general complex rank-two converse open. [All-prime Selmer converse, Theorem 1.1](https://github.com/openai/math/tree/main/preprints/The-Selmer-converse-for-elliptic-curves-at-every-prime-October-7-2026), [Burungale–Tian, rank-zero $2$-converse](https://arxiv.org/abs/2611.11566), [CM BSD in analytic rank one](https://arxiv.org/abs/2611.29641), [Calonge Fabregat, rank-two $p$-adic quotient](https://arxiv.org/abs/2611.09192).

Wu–Zhu already give infinitely many rank-two Fermat cubics together with prescribed elementary $3$-primary Tate–Shafarevich groups. Their Selmer calculation alone gives no complex derivative bound on that family. Naccarato obtains infinitely many twists of analytic rank in $\{2,4\}$ under GRH, a separate analytic result with a different family. The Manin construction of a marked CM curve supplies Mordell–Weil and Selmer information, so a complex nonvanishing calculation is the additional step taken here. [Wu–Zhu](https://arxiv.org/abs/2611.29541), [Naccarato, Theorem 1.1](https://arxiv.org/abs/2611.21447).
 
The following is an unconditional sufficient criterion for a fixed elliptic curve over $\mathbb Q$. Suppose its Mordell–Weil rank $r\in\{2,3\}$ is certified, its functional equation has sign $(-1)^r$, and an enclosure for $\Lambda_E^{(r)}(1)$ excludes zero. Then analytic rank equals $r$. Indeed, modularity and Gross–Zagier–Kolyvagin imply that analytic rank zero or one would equal the Mordell–Weil rank. Hence the analytic rank is at least two. The sign gives the lower bound three when $r=3$, and the nonzero derivative supplies the upper bound. This uses no approximate vanishing test. [Kolyvagin, Finiteness of $E(\mathbb Q)$ and the Tate–Shafarevich group](https://www.mathnet.ru/php/getFT.phtml?jrnid=im&paperid=1191&what=fullteng), [Gross, account of Kolyvagin's work](https://users.dm.unipi.it/lombardo/Kolyvagin/Gross.pdf).

## 2. Exact arithmetic for the two curves

Away from the identity a short model is $Y^2=X^3-432k^2$, with
$$
X=12kz/(x+y),\qquad Y=36k(x-y)/(x+y).
$$
The rational $3$-torsion is trivial. In fact the $3$-division polynomial of the short model is $3X(X^3-1728k^2)$. The candidate $X=0$ gives negative $Y^2$, and the second factor has no rational root for either $k$. In particular the dimension of $E_k(\mathbb Q)/3E_k(\mathbb Q)$ equals the Mordell–Weil rank.

For $k=1729=7\cdot13\cdot19$, use the two points $(1:12:1)$ and $(9:10:1)$. At $p=5,11$ the cubic map is bijective and $\#E_k(\mathbb F_p)=p+1$. Reduction followed by multiplication by $(p+1)/3$ gives a map from $E_k(\mathbb Q)/3E_k(\mathbb Q)$. In the short model the pairs of images are $(2,1),(2,1)$ at 5 and $O,(5,5)$ at 11. The two maps certify independent classes. In the explicit Selmer matrix for cubic twists, the rows correspond to the three split primes and the character modulo 9, with columns $7,13,19$. Taking primitive roots $3,2,2$ modulo these primes, a matrix, up to multiplication of rows by a nonzero scalar, is
$$
\begin{pmatrix}1&0&2\\2&2&2\\0&2&1\\2&1&0\end{pmatrix}.
$$
It has rank two over $\mathbb F_3$. By the paired descent, the two isogeny Selmer dimensions are $1$ and $2$. Their sum minus one bounds the full $3$-Selmer dimension. Thus this dimension is exactly two and $\Sha[3]=0$. Every nonzero $3$-power torsion class would produce a nonzero class of order three, proving $\Sha[3^\infty]=0$. [Wu–Zhu, Proposition 3.1, (3.2), and Appendix B](https://arxiv.org/html/2611.29541v1).

For $k=657=3^2\cdot73$, use the three integral projective triples
$$
P=(7:17:2),\qquad Q=(56:163:19),\qquad R=(-2890:2971:147).
$$
Their membership is by substitution. The reduction at 5, followed by multiplication by 2, sends $P,Q,R$ to $O,(3,2),(3,2)$. At 7 there are nine points, all killed by 3, as can also be checked on the short curve with constant term $2\bmod7$. The images $P_7=(6,1)$ and $Q_7=(5,1)$ generate, and $R_7=(0,4)=P_7-Q_7$. Thus a relation with coefficients $(a,b,c)\bmod3$ in $E_{657}(\mathbb Q)/3E_{657}(\mathbb Q)$ has $a+c=0$, $b-c=0$ at 7, and $b+c=0$ at 5. These imply $a=b=c=0$. The two rows of the Selmer matrix are the cubic character at 73 and the extra character modulo 9. Both rows are zero: $9^{24}\equiv1\bmod73$ and $73\equiv1\bmod9$. The two columns are for 3 and 73, with diagonal entries forced by the zero row-sum condition. The paired descent gives an upper bound $2+2-1=3$ for the full $3$-Selmer dimension. It follows that the rank is three and $\Sha[3^\infty]=0$. [Elkies–Rogers, §§3 and 5](https://arxiv.org/pdf/math/0403116), [examples of rational points for $k=657$](https://www.kaynet.or.jp/~kay/misc/nn657.html).

The conductor formula for the $3$-isogenous curve gives $N=27\cdot1729^2$ at $k=1729$ and $N=3^5\cdot73^2$ at $k=657$. Both curves have additive reduction at every bad prime. For the root number the local contribution at 3 is $-1$ for $k\equiv\pm1,\pm3\bmod9$, and $+1$ otherwise. For a prime $p\ne3$ the contribution is $-1$ exactly if $p\mid k$ and $p\equiv2\bmod3$. The real contribution is $-1$. All the non-3 prime factors here split in $\mathbb Q(\sqrt{-3})$, so the signs are $+1$ and $-1$, respectively. They also follow from the proved $3$-parity theorem and the Selmer calculation. [Elkies–Rogers, conductor formula](https://arxiv.org/pdf/math/0403116#page=3), [Birch–Stephens root-number formula as given by Das–Jha, (0.1)](https://arxiv.org/pdf/2508.05361#page=1), [Dokchitsers, $p$-parity with a $p$-isogeny](https://arxiv.org/abs/1207.0431).


## 3. Certified analytic nonvanishing

Put $\alpha=2\pi/\sqrt N$ and $f(t)=\sum_{n\ge1}a_n e^{-\alpha nt}$, where $a_n$ are the Fourier coefficients of the modular form for $E$. Split the Mellin integral at $t=1$ and use the Fricke transform $f(1/t)=w t^2 f(t)$. This gives
$$
\Lambda_E(s)=\int_1^\infty f(t)\bigl(t^{s-1}+w t^{1-s}\bigr)\,dt .
$$
For $r=2$ with $w=+1$, or $r=3$ with $w=-1$, it follows that
$$
\Lambda_E^{(r)}(1)=2\int_1^\infty f(t)(\log t)^r\,dt .
\tag{1}
$$
The coefficient bound $|a_n|\le \tau(n)\sqrt n\le 2n$, obtained from the prime-power Hecke recurrence and the Hasse bounds, justifies differentiation under the integral.

The script computes the coefficients exactly. The coprime coefficients multiply. At additive bad primes the Euler factor is 1. At a good prime $p\equiv2\bmod3$ the cube map gives $a_p=0$. For good $p\equiv1\bmod3$ write $b=-432k^2$. For $p>16$, use the unique lift of the following residue of $a_p$ inside the Hasse interval:
$$
a_p\equiv [X^{p-1}](X^3+b)^{(p-1)/2}
=\binom{(p-1)/2}{(p-1)/3} b^{(p-1)/6}\pmod p .
$$
This follows by summing the quadratic character values modulo $p$, since the largest exponent is less than $2(p-1)$. At any smaller good split prime, point counting gives the trace. The recurrence is $a_{pn}=a_p a_n-p a_{n/p}$ when $p\mid n$, and $a_{pn}=a_p a_n$ otherwise.

Choose an integer $R$ with $1/R<\alpha$. The replay obtains $R=1430$ for $k=1729$ and $R=182$ for $k=657$. Use the smallest power of two $T$ strictly above $80R$. The integration range through $T$ is a union of intervals $[u,2u]$, where $u=2^j$, with 64 equal subintervals in each. The integral enclosure uses three separate errors.

**Quadrature.** For $0\le i\le4$,
$$
|f^{(i)}(t)|\le \frac{8\cdot2^i i!}{\alpha^2t^{i+2}} .
$$
Indeed $x^i e^{-x/2}\le 2^i i!$ and $\sum_{n\ge1}n e^{-yn}=1/(4\sinh^2(y/2))\le 1/y^2$. Write
$$
\frac{d^j}{dt^j}(\log t)^r=t^{-j}P_j(\log t),\qquad
P_0(L)=L^r,\qquad P_{j+1}=P_j'-jP_j.
$$
For $u=2^\ell$, bound $|P_j|$ using the absolute values of the coefficients and $\log t\le\ell+1$. If those bounds are $g_j$, the fourth derivative of the product on $[u,2u]$ is at most
$$
R^2u^{-6}\sum_{i=0}^4 \binom4i8\cdot2^i i!\,g_{4-i}.
$$
Composite Simpson's error is at most $u(u/64)^4/180$ times this fourth derivative bound. It applies directly to the infinite series.

**Fourier truncation at the samples.** At $t$ retain $m=\lfloor50R/t\rfloor$ terms. With $q=e^{-\alpha t}$, the absolute Fourier tail is at most
$$
2q^{m+1}\left(\frac{m+1}{1-q}+\frac{q}{(1-q)^2}\right)
\le 4R(50R+1+2R)(3/8)^{50}.
$$
Here $q^{m+1}<e^{-50}<(3/8)^{50}$ and $1-q\ge1/(2R)$. For the weighted sample sum multiply this bound by $(T-1)(\log_2 T)^r$, using nonnegative Simpson weights whose sum is $T-1$.

**Integral tail.** For $t\ge T$, $q<1/2$, so $|f(t)|\le8e^{-t/R}$. Also $(\log t)^r\le t^r$. The integral tail is bounded by $8\int_T^\infty t^r e^{-t/R}\,dt$, evaluated by repeated integration by parts with $e^{-T/R}\le(3/8)^{\lfloor T/R\rfloor}$.

Each sampled value is enclosed using outward-rounded integer arithmetic with scale $2^{100}$. The script encloses $\pi$ by the alternating arctangent series in Machin's identity and encloses $\sqrt N$ by integer square root. It reduces the calculation of $e^{-x}$ to $0\le x\le1$ by halving, uses terms up to degree 40 with remainder at most $1/41!$, and squares back. It evaluates $\log t$ by extracting the power of 2 and expanding $2\,\mathrm{arctanh}((r_0-1)/(r_0+1))$ for $r_0\in[1,2]$, bounding the remainder by a geometric series. Signed Horner evaluation keeps interval endpoints throughout the truncated Fourier sum. The final output uses exact rational errors and integer-rounded endpoints.

The two replays give $T=131072,16384$ and integer upper bounds $39,3$ on the total error before doubling the integral. Both derivative intervals in the table exclude zero. Combined with the arithmetic and functional-equation signs, (1) proves the stated rank equalities.

The [standalone Python certificate](selmer_fermat_certificates.py) uses the standard library and was run successfully on both exact inputs. The computations certify individual curves of ranks two and three with conductors above $500000$. Both algebraic rank results have prior sources, and no claim of priority for these individual analytic ranks or of a general higher-rank converse is made.


[Reproducible certificates](Verification.md).
