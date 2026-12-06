# Sharp VC dimension of dense random graphs and random Cayley digraphs

The VC dimension of a graph is the largest \(d\) for which some \(d\) vertices realize all \(2^d\) labels under traces of vertex neighborhoods. The undirected statements below hold for both open and closed neighborhoods. Natural logarithms are used throughout. An additive \(O(1)\) statement means that an interval of fixed radius about the displayed center contains the dimension with probability tending to one.

## Theorem 1. Two regimes for stochastic block graphs

Fix a symmetric \(k\times k\) matrix \(P=(p_{ij})\) with \(0<p_{ij}<1\), and \(\eta>0\). Partition \(n\) vertices into \(k\) parts, each of size at least \(\eta n\), and connect every pair independently with its type-dependent probability \(p_{ij}\). Put
\[
 \ell_{ij}(x)=-x\log p_{ij}-(1-x)\log(1-p_{ij}),\qquad
 R_i=\max_{0\le x\le1}\min_j\ell_{ij}(x),\qquad R=\min_i R_i.
\]
If some minimizing row \(i\) has every \(p_{ij}<1/2\) or every \(p_{ij}>1/2\), then
\[
 \operatorname{VCdim}(G)=\frac{\log n-\log\log\log n}{R}+O_{P,\eta}(1).
\]
In all other cases,
\[
 \operatorname{VCdim}(G)=\frac{\log n-\log\log n}{R}+O_{P,\eta}(1).
\]
In either case a target set contained in a single minimizing part attains the displayed lower bound. The estimates are uniform in the sizes of the parts under the stated lower bounds. They also hold for independent vertex types with fixed positive type weights, by conditioning on the part sizes.

### An occupancy bound

For a fixed target \(S\) of size \(d\), call a profile the vector of numbers of ones prescribed among target vertices of each type. Suppose there are \(M\) distinct patterns of some profile and that an exterior witness of type \(j\) has probability \(q_j\) of realizing each particular pattern of that profile. The only traces involving dependent edges inside \(S\) are those of the \(d\) internal witnesses. Shattering therefore requires at least \(M-d\) external patterns from this profile.

For each witness type, take an independent sequence of draws from its exterior trace law and an independent Poisson number of draws with mean \(2n\). The actual number of witnesses of this type is at most \(n\) and their traces are independent. The probability that all Poisson draw counts reach the actual witness counts is at least \(1/2\) for all sufficiently large \(n\), uniformly in \(S\). For example a Poisson variable of mean \(2n\) has variance \(2n\), so the failure probability is at most \(2k/n\) by Chebyshev. The event comparing the draw counts is independent of the fixed-size draws. Monotonicity of the number of observed patterns in the draw counts shows that the probability of shattering is at most twice the probability that at most \(d\) patterns are absent in the Poisson experiment.

In that experiment the appearance counts of the different patterns are independent Poisson variables of mean \(\mu=2n\sum_j q_j\), by factorizing the Poisson-multinomial generating function. Thus each pattern is absent independently with probability \(e^{-\mu}\). For \(M>d\),
\[
 \Pr(S\text{ shattered})\le
 2(d+1)M^d\exp\bigl(-(M-d)e^{-\mu}\bigr).
 \tag{1}
\]
Indeed one can choose up to \(d\) patterns allowed to be absent, then require presence of all the others. If \(\mu\le\frac14\log M\) and \(M\ge c d^4\), the right side is at most \(\exp(-c' d^3)\) for all sufficiently large \(d\), since \(M\le2^d\). When \(d\) is of order \(\log n\), this dominates a union bound over all at most \(n^d\) choices of \(S\).

### Upper bounds

For each row \(i\), choose a maximizer \(x_i\) defining \(R_i\). Write \(d_i=|S\cap V_i|\). Form a profile with the number of ones in part \(i\) nearest to \(x_i d_i\). For every exterior type \(j\), each particular pattern in the profile has probability at most
\[
 \exp\left(-\sum_i d_i R_i+C_P\right).
 \tag{2}
\]
Rounding changes the logarithm of the probability by a bounded amount because the slopes of all \(\ell_{ij}\) are bounded. To ensure enough patterns, take a part with \(d_i\ge d/k\) and, if needed, move its count into \([4,d_i-4]\). This changes the logarithm by only a further constant. The profile now contains at least \(\binom{\lfloor d/k\rfloor}{4}\ge c_P d^4\) patterns.

This gives the upper bound with the triple logarithm for every \(P\). Take \(d=\lceil(\log n-\log\log\log n)/R+C\rceil\). Then \(n e^{-Rd}\le e^{-RC}\log\log n\). Since \(\log M\ge4\log d+O_P(1)\) and \(\log d\sim\log\log n\), taking \(C\) large makes \(2n\sum_jq_j\le\frac14\log M\). Apply (1) and its union bound.

For the double-logarithm upper bound, suppose all minimizing rows have an interior maximizer. If at least \(d/2\) of the target vertices lie in nonminimizing parts, (2) improves to \(\exp(-(R+\delta)d+C_P)\) for a fixed \(\delta>0\), given by half the smallest positive gap \(R_i-R\). Use the polynomial-sized profile above and \(d=\lceil(\log n-\log\log n)/R+C\rceil\). Its Poisson mean tends to zero. If at least \(d/2\) lie in minimizing parts, choose an interior maximizer for a minimizing part with \(d_i\ge d/(2k)\). The rounded count in this part stays bounded away from both endpoints in relative terms, so \(M\ge \exp(c_Pd)\). For example \(\binom mt\ge (m/t)^t\) for \(t\le m/2\), and the same bound applies after replacing \(t\) by \(m-t\). At the double-logarithm center plus \(C\) we have \(2n\sum_j q_j\le C_P' e^{-RC}\log n\), and choosing \(C\) large makes this at most \(\frac14\log M\). This completes the upper bounds.

### Lower bounds and the criterion

For a fixed target set of size \(d\) in a minimizing part \(i\), a pattern of relative weight \(x\) has realization probability \(\exp(-d\ell_{ij}(x))\) for each exterior witness of type \(j\). Some type therefore has probability at least \(e^{-dR}\). At least \(\eta n/2\) exterior witnesses of that type are available for large \(n\). A union bound for all \(2^d\) patterns gives failure probability at most \(2^d\exp(-(\eta n/2)e^{-dR})\). This tends to zero at \(d=\lfloor(\log n-\log\log n)/R-C\rfloor\) for large enough \(C\).

If every entry of a minimizing row \(i\) lies below \(1/2\), every \(\ell_{ij}\) increases with \(x\). Thus \(R_i=-\log p_0\) where \(p_0=\max_jp_{ij}\). Use only exterior witnesses of one type with probability \(p_0\), and count patterns by the number \(a\) of zeros. A pattern in that layer has probability \(e^{-dR}\gamma^a\) with \(\gamma=(1-p_0)/p_0>1\). If every entry lies above \(1/2\), the same argument uses the largest available nonedge probability \(p_0=\max_j(1-p_{ij})\) and counts the number \(a\) of ones. In either case, if \((\eta n/2)e^{-dR}\ge C_0\log d\) with \(C_0\gamma^a\ge a+2\) for each integer \(a\ge0\), the probability of a missed pattern is at most
\[
 \sum_{a=0}^d \binom da d^{-C_0\gamma^a}\le(d+1)d^{-2}.
\]
This gives the lower bound at \(d=\lfloor(\log n-\log\log\log n)/R-C\rfloor\), with \(C\) sufficiently large.

Finally, a row with a \(1/2\) entry has an interior maximizer at \(x=1/2\), since that entry makes the minimum everywhere at most \(\log2\), and at \(1/2\) every entry gives at least \(\log2\). If a row has entries strictly on both sides of \(1/2\) and none at \(1/2\), the minimum increases near \(x=0\) and decreases near \(x=1\). At \(0\) its minimizing affine functions are the ones with the smallest edge probability, and at \(1\) they have the largest. The finite family and the strict signs of the active slopes near the endpoints imply that neither endpoint is a maximizer. This identifies exactly the two cases in the theorem.

## Theorem 2. Uniform crossover for dense Erdős–Rényi graphs

Fix \(0<\epsilon<1/2\). Let \(p=p_n\in[\epsilon,1-\epsilon]\) vary arbitrarily with \(n\), and put
\[
 a=\min(p,1-p),\qquad r=\log(1/a),\qquad \lambda=\log\frac{1-a}{a},\qquad
 F(t,\lambda)=\frac{t}{1+\lambda t}\log(2+\lambda t).
\]
Then for \(G(n,p)\), uniformly in \(p\),
\[
 \operatorname{VCdim}(G)=\frac{\log n-\log F(\log n,\lambda)}{r}+O_\epsilon(1).
 \tag{3}
\]
Thus the unbiased case has center \((\log n-\log\log n)/\log 2\). At every fixed unequal bias the center is \((\log n-\log\log\log n)/r\), up to a bounded error. The moving-bias formula includes the intermediate scales.

### The profile estimate

Counting the number \(j\) of more probable bits in a target word, every pattern of layer \(j\) has probability \(q_j=a^d e^{\lambda j}\), with \(M_j=\binom dj\) patterns. For \(\lambda\) in a fixed bounded interval and any fixed integer \(J\ge4\),
\[
 \max_{J\le j\le d/2}e^{-\lambda j}\log M_j\ \asymp\ F(d,\lambda),
 \qquad
 \max_{0\le j\le d}e^{-\lambda j}\big(\log M_j+\log(d+1)\big)\ \asymp\ F(d,\lambda).
 \tag{4}
\]
The constants can depend on the upper bound on \(\lambda\) and on \(J\). When \(\lambda d\le2\), take \(j=\lfloor d/2\rfloor\) for the lower bound. When \(\lambda d>2\) and \(\lambda\le1/J\), take \(j=\lfloor1/\lambda\rfloor\) and use \(\log M_j\ge j\log(d/j)\). When \(\lambda\ge1/J\), take \(j=J\) and use \(F(d,\lambda)\asymp\log d\), uniformly on that compact interval. For the upper bound use \(\log M_j\le j\log(ed/j)\) for \(j\ge1\). When \(\lambda d>2\), substituting \(s=\lambda j\) bounds this expression multiplied by \(e^{-\lambda j}\) by
\[
 \lambda^{-1}e^{-s}s\big(\log(e\lambda d)+|\log s|\big)
 \le C\lambda^{-1}\log(2+\lambda d)\le C'F(d,\lambda).
\]
For \(\lambda d\le2\) the elementary bound \(\log M_j\le d\log2\) suffices. Also \(F(d,\lambda)\ge c\log(d+1)\) uniformly. Indeed if \(\lambda d\le\sqrt d\) then \(F(d,\lambda)\ge c\sqrt d\), and otherwise the logarithm in its numerator is at least \(\frac12\log d\) while \(d/(1+\lambda d)\) is bounded below. This proves (4).

For \(d\) within a constant of the center in (3), \(d\asymp_\epsilon\log n\) and \(F(d,\lambda)\asymp_\epsilon F(\log n,\lambda)\), by direct comparison of the three factors of \(F\). At the center minus \(C\), rounded down, \((n-d)a^d\ge c e^{rC}F(\log n,\lambda)\). The second inequality in (4) and a union bound show the failure probability for any fixed \(d\)-set is at most \(\sum_j M_j e^{-(n-d)q_j}\le(d+1)^{-2}\) with \(C\) large enough. At the center plus \(C\), rounded up, choose a layer \(j\ge4\) with \(e^{-\lambda j}\log M_j\ge cF(d,\lambda)\). Then \(2n q_j\le\frac14\log M_j\) for \(C\) large enough. Its \(M_j\ge\binom d4\) and (1) apply. This proves (3).

## Theorem 3. The same bounded error for Bernoulli Cayley digraphs

Let \(H\) be an arbitrary group of order \(n\) and sample a set \(A\subseteq H\) by independently including each element with probability \(p\in[\epsilon,1-\epsilon]\). The digraph has out-neighborhood \(gA\) at \(g\in H\), and its VC dimension obeys (3), uniformly over \(H\) and \(p\). The same estimate holds if membership of the identity is fixed to \(0\) or \(1\). With a random identity all loops have the same random status. This is the Bernoulli translate model with independent choices at \(h\) and \(h^{-1}\) when these are distinct. An inverse-symmetric generating set has a different sampling law.

### Lower bound via a target with small translated overlaps

For any integer \(d=O(\log n)\) choose \(S\subset H\) of size \(d\) so that the nonidentity differences \(s t^{-1}\) with \(s,t\in S\) have multiplicity at most two. During greedy construction exclude existing vertices and any new \(x\) for which \(xs^{-1}\) or \(s x^{-1}\) equals an old nonidentity difference for some old \(s\). For an old set of size \(m\) this excludes at most \(m+2m^3\) choices. Among the new differences, each of the two forms is injective as a function of \(s\), so each new multiplicity is at most two. The construction continues to size \(d\) for large \(n\).

The event that a witness \(g\) realizes one particular pattern on \(S\) depends on the Bernoulli variables in \(g^{-1}S\). Distinct such translates intersect in at most two points by the difference multiplicity bound. The dependency graph joining intersecting translates has maximum degree at most \(d^2\). Use only \(g\notin S\) so that the argument also works with fixed identity status. If the prescribed pattern has probability \(q\), two intersecting events have joint probability at most \(q^2\epsilon^{-2}\): inconsistent prescriptions have joint probability zero, and a consistent shared coordinate changes the independent product by a factor at most \(\epsilon^{-1}\).

For completeness, in the Janson version of Suen's inequality, if \(X=\sum_g I_g\) is a sum of Bernoulli indicators with a dependency graph, set \(\mu=\sum_g\mathbb E I_g\), \(\Delta=\sum_{\{g,h\}\ \mathrm{edge}}\mathbb E(I_g I_h)\) over unordered edges, and \(\delta=\max_g\sum_{h\sim g}\mathbb E I_h\). Then \(\Pr(X=0)\le\exp(-\mu+\Delta e^{2\delta})\). Here \(\mu=(n-d)q\), \(\Delta/\mu\le\frac12 d^2q\epsilon^{-2}\), and \(\delta\le d^2q\). Each \(q\le(1-\epsilon)^d\), so for \(d\asymp_\epsilon\log n\) this gives \(\Pr(X=0)\le\exp(-(n-d)q/2)\) uniformly. The lower proof of (3) now applies with the factor \(1/2\) absorbed into the constant \(C\). [Janson, new versions of Suen's inequality](https://www2.math.uu.se/~svantejs/papers/sj121.pdf)

### Upper bound via absence and certification of distinct patterns

Now \(S\) is arbitrary. Fix a layer of \(M=\binom dj\) patterns with common probability \(q=q_j\) per witness \(g\notin S\). The same dependency graph maximum degree bound \(d^2\) holds even when pairwise intersections are large. Each given pattern is absent among the exterior witnesses with probability at least \((1-2q)^{n-d}\ge e^{-4nq}\) for large \(n\). To see this, use the quantitative local lemma implication \(\Pr(\bigcap_g\overline E_g)\ge(1-\theta)^N\) for \(N\) events of probability at most \(\theta(1-\theta)^D\) and dependency degree at most \(D\). It follows by induction that \(\Pr(E_i\mid\bigcap_{j\in B}\overline E_j)\le\theta\) for each conditioning set \(B\). Split \(B\) into neighbors and nonneighbors of \(i\). Conditioning only on the nonneighbors leaves \(\Pr(E_i)\) unchanged, and the conditional probability of avoiding the neighbors is at least \((1-\theta)^D\) by the induction hypothesis. Multiplying the resulting avoidance probabilities gives the implication. Take \(\theta=2q\) and \(D=d^2\), since \(d^2q=o(1)\).

Let \(Y\) be the number of distinct layer patterns appearing among exterior witnesses. Each generating coordinate can affect the traces of at most \(d\) witnesses, since \(h\in g^{-1}S\) fixes \(g=sh^{-1}\) for a choice of \(s\in S\). Each configuration with \(Y\ge b\) has a certificate consisting of the bits of one chosen witness per pattern for \(b\) different patterns, using at most \(db\) coordinates. Any configuration with \(Y\le c<b\) differs from it in at least \((b-c)/d\) certificate coordinates, because at least \(b-c\) of the chosen witnesses must cease certifying their own patterns. Put weight \(1/\sqrt{db}\) on each certificate coordinate and zero elsewhere. The weights have Euclidean norm at most one. Hence every configuration with \(Y\ge b\) has convex distance at least \((b-c)/(d^{3/2}\sqrt b)\) from the event \(Y\le c\). Here convex distance is the supremum over nonnegative weights of norm at most one of the minimum weighted number of differing coordinates. Talagrand's product-space inequality gives
\[
 \Pr(Y\le c)\Pr(Y\ge b)
 \le \exp\left(-\frac{(b-c)^2}{4d^3b}\right).
 \tag{5}
\]
The probability space has independently sampled generating coordinates, even when the identity coordinate is fixed. [Talagrand, product-space convex distance](https://www.numdam.org/item/PMIHES_1995__81__73_0/)

Take \(d\) to be the center in (3) plus a sufficiently large constant, rounded up, and choose \(j\ge12\) using (4). Then \(M\ge\binom d{12}\), \(4nq\le\frac14\log M\), and the expected number of missing patterns is at least \(u=M^{3/4}\). Since the missing count is at most \(M\), the event \(Y\le M-u/2\) has probability at least \(u/(2M)\). Shattering requires \(Y\ge M-d\). Use (5) with \(c=M-u/2\) and \(b=M-d\). For large \(d\) we have \(b-c\ge u/4\). Therefore
\[
 \Pr(S\text{ shattered})
 \le 2M^{1/4}\exp\left(-\frac{M^{1/2}}{64d^3}\right).
\]
The exponent is at most \(-c d^3\) and the prefactor contributes only \(O(d)\) to the logarithm. The union bound over all \(n^d\) target sets tends to zero. This proves the Cayley upper bound.

## Prior work and verification status

McDonald, Sahay and Wyman ask in §5.3 about the behavior of the VC dimension in dense Erdős–Rényi and random Cayley graphs. Anthony, Brightwell and Cooper derive sparse Erdős–Rényi thresholds at fixed dimension. Rodgers and Sahay give the leading law and an interval of radius \(10\log_{1/a}\log_{1/a}n\) in the fixed-bias Bernoulli Cayley model. The contribution here is a uniform bounded-error asymptotic throughout the dense bias crossover in both models and a two-regime classification for every fixed dense finite block matrix. Godbole, Pinella and Zhuang study random covering arrays requiring all target sets of a given size to be shattered, an adjacent occupancy problem. The deterministic Paley-graph conjecture concerns a different model. This is a written probability proof with explicit use of Janson–Suen and Talagrand for Theorem 3. Specialist originality review and formal verification are pending. [McDonald–Sahay–Wyman, §5.3](https://arxiv.org/pdf/2210.03789#page=20) · [Anthony–Brightwell–Cooper](https://doi.org/10.1016/0012-365X(94)00187-N) · [Rodgers–Sahay](https://doi.org/10.1002/rsa.70089) · [Godbole–Pinella–Zhuang](https://arxiv.org/abs/1301.6371)
