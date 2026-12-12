# From a hidden low-rank slice to listing all tensor isomorphisms

**Research draft.** Fix a finite field $k=\mathbb F_q$. This paper gives a randomized reduction for ordinary three-tensor isomorphism with a uniform source. Its hypothesis is a weak statistical distinction on smaller random pencils. We also establish the limiting distribution of the corresponding MinRank count and a bound on the Fourier ranks that can detect the planted distribution. The reduction does not supply a fast distinguisher.

## 1. Statement

Write $V=M_n(k)$ and take
$$
          d=\lfloor\sqrt n\rfloor-C,\qquad m=d^2+1.
$$
Here $C$ is a sufficiently large fixed integer. Throughout we take $n$ sufficiently large. An $m$-slice pencil is a linear map $P:k^m\to V$. A label is a projective line $[x]$ in $k^m$. A label is **rare** when the matrix $P(x)$ has kernel dimension at least $d$.

Consider the following two distributions.

* **Uniform.** The $m$ basis matrices of $P$ are independent uniform.
* **Planted.** Choose a uniform label and condition the uniform pencil on that label being rare. Reveal only the pencil.

**Theorem 1.** Suppose a possibly randomized test $D$ on these pencils has absolute difference at least $\epsilon\ge n^{-a}$ between its acceptance probabilities in the two distributions, for some fixed $a$. Write $T$ for a worst-case cost per evaluation with fresh randomness. For a fraction at least $1-q^{-\Omega(\sqrt n)}$ of uniform cubes $A$ there is the following guarantee, simultaneously for all presentations $A'\simeq A$ and all targets $B$.

A single randomized algorithm on $A',B$ lists the entire set of triples of invertible maps over $k$ satisfying
$$
                     A'(x,y,z)=B(fx,gy,hz)
$$
with probability at least $2/3$. Its cost is $q^{O(\sqrt n)}(1+T)$ and **every output triple is genuine on every input**. A known inverse polynomial lower bound for the gap suffices. The algorithm does not need its sign. Random choices below can be made exactly by rejection sampling with an overall timeout, counting a timeout as failure.

In particular a $q^{o(n)}$ distinguisher would imply randomized $q^{o(n)}$ listing on this source class at **fixed** $q$. Equivalently, hardness of the latter task under these parameters implies hardness of the planted distinction. Neither the time nor the success hypothesis requires a worst-case MinRank decision oracle. All distributional assumptions on $D$ concern just the two laws above, and $D$ may behave arbitrarily elsewhere.

The conclusions still hold for either planting variant:

1. The hidden matrix has kernel dimension exactly $d$, uniformly subject to that condition.
2. A uniform $d$-space is chosen in its domain and the hidden matrix is uniform among those killing this space.

Indeed a uniform matrix has probability
$$
 \Pr[\dim\ker M=j]=q^{-j^2}
 \frac{\prod_{i=n-j+1}^n(1-q^{-i})\prod_{i=j+1}^{n}(1-q^{-i})}
      {\prod_{i=1}^{j}(1-q^{-i})}.
 \tag{1}
$$
Choose its kernel and then an injection of the quotient. The Gaussian coefficient counting $j$-spaces lies between $q^{j(n-j)}$ and $4q^{j(n-j)}$, by the product formula. Thus under rare-label conditioning the chance of nullity greater than $d$ is $O(q^{-2d-1})$. In variant 2 the induced map on the quotient fails injectivity with probability $O(q^{-d})$. Given nullity exactly $d$, invariance under invertible row and column operations gives the same law in each case. Both variations change the gap by at most $O(q^{-d})$.

## 2. The count at the threshold

Let $L=(q^m-1)/(q-1)$, $p=\Pr[\dim\ker M\ge d]$ for uniform $M$, and $\gamma_q=\prod_{i\ge1}(1-q^{-i})$. Write $W(P)$ for the number of rare labels. Equation (1) and independence at distinct labels give
$$
  \lambda_n=\mathbb E W=Lp\longrightarrow
  \lambda=\frac{1}{(1-q^{-1})\gamma_q},
  \qquad \mathbb E W^2\le\lambda_n+\lambda_n^2.
  \tag{2}
$$
The factor $1/(1-q^{-1})$ comes from $m=d^2+1$. All expectations in (2) use a uniform pencil.

**Theorem 2.** $W$ tends in distribution to a Poisson variable of mean $\lambda$. More generally the mean is multiplied by $q^b$ if $m=d^2+1+b$ for fixed integer $b$.

To prove this take any fixed factorial moment of order $h$. The contribution from ordered independent label tuples tends to the corresponding power of the mean, by independence of images. Consider a dependent tuple of distinct labels of span dimension $s<h$. There are $O_{h,q}(L^s)$ choices, by choosing a basis subtuple first. Its $s$ independent matrices are simultaneously rare with probability $p^s$. We claim some additional specified label is rare with conditional probability $o(1)$, uniformly in the tuple.

This label is a linear combination of at least two basis labels with nonzero coefficients. Under conditioning on the basis labels being rare, the corresponding matrices remain independent. Except with probability $o(1)$ they have nullity exactly $d$. Absorb nonzero scalars into the matrices and write the combination as $M+D$, where $D=M'+F$ with $M,M'$ independent uniform of nullity $d$ and $F$ independent of these two matrices. The probability that $D$ has rank below $n/2$ is at most $q^{-n^2/4+d^2+O(1)}$ by the Gaussian bound for an unrestricted uniform shift and division by the conditioning probability for $M'$.

Fix now any $D$ of rank at least $n/2$. The uniform kernel $U$ of $M$ meets $\ker D$ nontrivially with probability at most $O(q^{d-n/2})$ by a union bound on lines. Otherwise any $d$-space $J$ killed by $M+D$ must be disjoint from $U$. Given $U$, the random injection defining $M$ must take prescribed values on $d$ independent vectors modulo $U$. This costs at least $nd$ equations before conditioning on injectivity, hence has probability at most $4q^{-nd}$. Sum over at most $4q^{d(n-d)}$ choices of $J$. This proves the claim. Since $L^s p^s$ stays bounded, dependent tuples contribute $o(1)$. The limiting factorial moments determine the Poisson law, proving the theorem.

The planted distribution has density $W/\lambda_n$ relative to the uniform one. In particular the exact MinRank threshold test $W>0$ has limiting distinguishing advantage $e^{-\lambda}>0$. The two laws remain statistically separated as $n$ grows.

## 3. Turning a weak distinction into a label

For background, [Chatterjee, Mu and Vasudevan, §3.3](https://opencryptology.org/2025/1833/versions/20260428T172000Z.pdf#page=15) give a related search-to-decision reduction for planted MinRank. Here we spell out the projective version over any fixed finite field and transfer the resulting success to uniform ambient tensors in §§4–5. No priority claim is made for the underlying Fourier decoding technique.

We first obtain a search algorithm for a uniform $m$-slice pencil. Fix a representative $x$ of a planted label. For $r\in(k^m)^*$ define
$$
                   g_P(r)=\mathbb E_{M,D} D(P+M r),
$$
where $M$ is a fresh uniform square matrix, $(M r)(z)=r(z)M$, and the second expectation includes the randomness of the Boolean test. Use a fixed nontrivial additive character $\psi$ of $k$. The Fourier coefficient at $x$ is
$$
                \widehat g_P(x)=\mathbb E_r g_P(r)\overline{\psi(r(x))}.
$$
Given planting at $x$, the perturbed pencil is again planted at $x$ when $r(x)=0$. If $r(x)\ne0$, it is uniform. Indeed, extend $x$ to a basis. The other columns of the pencil are uniform independent and absorb their shifts even conditional on $M$ and the value at $x$. The hidden value becomes uniform when its shift is nonzero. Thus, averaging over uniform labels and their respective planted pencils,
$$
       \left|\mathbb E_{[x],P\mid [x]\ {\rm rare}}
                      \widehat g_P(x)\right|\ge \epsilon/q .
       \tag{3}
$$
Every choice of representatives works because the average of the character on nonzero field elements is $-1/(q-1)$. As each coefficient has magnitude at most one, a fraction at least $\epsilon/(2q)$ of these instances have magnitude at least $\tau=\epsilon/(2q)$ at the hidden representative.

Here are details of the Fourier search so that the oracle cost is explicit. For a prefix $u$ of frequency coordinates, the sum of squared Fourier magnitudes on that prefix is
$$
             \mathbb E_b\left|\mathbb E_a
                    g_P(a,b)\overline{\psi(a\cdot u)}\right|^2
$$
by Parseval in the remaining coordinates. Estimate this using independent $a,a'$ at the same uniform $b$, taking the real part of the product of two fresh Boolean observations times $\psi((a'-a)\cdot u)$. It is a bounded unbiased estimate per sample. Character values over fixed $k$ can be approximated to accuracy $\tau^2/16$ with polynomially many bits by the convergent power series for the corresponding roots of unity.

Process prefixes by extending each retained one by all $q$ digits. Keep estimates at least $\tau^2/2$, aborting if more than $4/\tau^2$ prefixes survive a step. With all estimates accurate to $\tau^2/4$, Parseval prevents an abort and every frequency of magnitude at least $\tau$ survives. There are at most $O(qm/\tau^2)$ estimates by the cap. Bounded variance and a union bound, using fresh samples for every estimate conditional on previous choices, give success probability at least $3/4$ with $\operatorname{poly}(n,1/\epsilon)$ queries and additional work. This also works for nonprime $q$ since all additive characters are obtained from the stated pairing. Test the returned nonzero frequencies directly for rarity.

Let $F(P)$ be the probability of returning some rare label in this procedure. Under planting it is at least $\Omega_q(\epsilon)$ on average by (3). Hence
$$
        \mathbb E_{\rm unif} WF\ge\lambda_n\Omega_q(\epsilon),
        \qquad \alpha=\mathbb E_{\rm unif}F\ge\Omega_q(\epsilon^2)
$$
by (2), Cauchy–Schwarz and $F^2\le F$. No worst-case assumptions about the responses entered the argument.

## 4. Passing to random cubes

A cube $A$ is viewed as a linear map $k^n\to V$. Define
$$
            G(A)=\mathbb E_{U,R,S} F(R\, A(U\,\cdot)\, S)
$$
where $U:k^m\hookrightarrow k^n$ is a uniform injection and $R,S$ are independent uniform invertible matrices. Thus the procedure on the cube returns the label $[Ux]$ when the restricted search returns $[x]$. The overall output law on labels commutes with all changes of bases, even if $D$ uses the displayed coordinates in an arbitrary way. This follows by absorbing the changes into the distributions of $U,R,S$.

For a uniform cube,
$$
             \mathbb E G=\alpha,\qquad
             \operatorname{Var}G\le (q^m-1)/(q^n-1).
             \tag{4}
$$
For the variance use the additive Fourier expansion on the entries of $A$. For each fixed $U,R,S$ the function depends only on $A U$, so any nonzero Fourier frequency in its support, written as one vector of length $n$ for each matrix entry, has all those vectors in $\operatorname{im} U$. This follows also from invariance under addition of arbitrary pencils vanishing on $\operatorname{im} U$. At a fixed nonzero frequency even one specified nonzero vector belongs to that image with probability $(q^m-1)/(q^n-1)$. Cauchy–Schwarz bounds the squared magnitude of the averaged coefficient by this probability times the mean squared magnitude of the individual coefficients. Sum over nonzero frequencies and apply Parseval to the bounded functions. This proves (4). In particular $G(A)\ge\alpha/2$ except with probability $q^{-\Omega(\sqrt n)}$ by Chebyshev.

## 5. Matching and completeness

We use the singular branch of [the pointed list construction](../TensorSearchAndDeterminants/SingularSlices.md) with [the constant-length refinement, §2](../ExactAverageTensorSearch/ExactAverage.md). At any fixed line in the first mode, the probability on a uniform cube that the slice is singular and the construction gives no basis triple is at most
$$
                        q^{-n+c\sqrt n}
$$
for a fixed constant $c$ and large $n$. The construction follows successive contraction kernels with caps, then uses ordered matrix combinations and linear algebra to recover bases. Its lists cost $q^{O(\sqrt n)}$ per line and are equivariant under pointed isomorphisms. We always use the full uncompressed lists.

Call a rare label usable when it supplies a nonempty list. In the preceding random restriction procedure drop any proposed label that is unusable in the **ambient** cube. The expected loss in success probability, averaging over cubes and restrictions, is at most
$$
               L q^{-n+c\sqrt n}\le q^{m-n+c\sqrt n}.
$$
Indeed the restriction has only $L$ candidate labels. For fixed $U$ each image label is a fixed line, and the event we use in the union bound ignores how the search selects among them. Take $2C>c+2$. Markov's inequality implies that, except on $q^{-\Omega(\sqrt n)}$ of ambient cubes, the loss is at most $\alpha/4$. Combining with (4) leaves success at least $\alpha/4$.

The expected total number of rare labels of the ambient cube is $O_q(q^{n-m})$ by (2). Except with probability $q^{-\Omega(\sqrt n)}$ it is at most $J=q^{n-m+\lceil\sqrt n\rceil}$. All these final properties are invariant under changes of bases. On such a cube write $p_\ell$ for the probability of producing each usable line $\ell$, including possible failure as missing probability mass. Thus $\sum_\ell p_\ell\ge\alpha/4$ and at most $J$ terms are nonzero.

In one trial draw one label on each input independently. Match all pairs of recovered bases at the two labels whenever both succeed, verifying each resulting triple explicitly. Consider any fixed transporter $(f,g,h)$ of the two inputs. By equivariance the probability of picking a label and precisely its image under $f$ is
$$
                        \sum_\ell p_\ell^2\ \ge\ \alpha^2/(16J).
$$
On this event the transporter is listed, since each source basis triple occurs transported on the target side. This argument requires no assumption on the stabilizer. Taking $O_q(n^2 J/\epsilon^4)$ independent trials with a sufficiently large constant makes the probability of missing **any** transporter at most $1/6$ by the union bound over at most $q^{3n^2}$ triples. Duplicates can be removed by sorting. If there is no transporter, verification forces the empty list. Sampling uniform elements, injections and invertible matrices takes polynomial expected work per draw by the Gaussian product bound. One may cap the total sampling budget at six times a uniform upper bound on its expectation, losing at most another $1/6$ in success probability. The total cost proves Theorem 1. $\square$

This argument also applies to uniform $n$-dimensional matrix subspaces under left-right equivalence. The image of a uniform injective cube is uniform on these subspaces by counting bases. Noninjectivity costs at most $q^{n-n^2}$. In the injective case the label map is uniquely determined by the two ambient maps. The invariance under presentation changes allows arbitrary bases for both matrix spaces.

## 6. Fourier rank of the planted law

Here is an unconditional limitation on tests for the distribution used above. Frequencies on $m$-slice pencils are tuples of $m$ matrices, paired entrywise using $\psi$. For $x\in k^m$ and $H\in V$, the notation $x\otimes H$ means the tuple $(x_i H)_{i=1}^m$.

**Theorem 3.** In planting variant 2, the density relative to the uniform law has nonconstant Fourier support exactly on frequencies $x\otimes H$ with $x\ne0$ and $1\le\operatorname{rank} H\le d$. The total squared Fourier mass for $\operatorname{rank} H=j$ is
$$
                         \Theta_q(q^{-(d-j)^2})
                         \qquad(1\le j\le d).
$$
Consequently any test with values in $[0,1]$ whose Fourier expansion has no such frequencies of ranks above $d-t$ has distinguishing advantage at most $O_q(q^{-t^2/2})$ for integer $0\le t\le d$. For the original planted law or variant 1 add $O_q(q^{-d})$ to this upper bound.

**Proof.** For a fixed planted label $[x]$ and fixed kernel space $U$ of dimension $d$, the conditioned pencil is uniform on a linear subspace. The Fourier coefficient of its density equals one on the annihilator and zero elsewhere, by character orthogonality. The defining equations are the entries of $P(x)u=0$ for $u\in U$. Thus the annihilator consists of tuples $x\otimes H$ whose matrix rows, written as coordinate vectors, belong to $U$. Any nonzero such frequency determines the label uniquely. After averaging over $U$ and the label the coefficient at a specified nonzero $x\otimes H$ of rank $j\le d$ is
$$
       \frac{1}{L}\prod_{i=0}^{j-1}\frac{q^d-q^i}{q^n-q^i}
                   =\Theta_q(L^{-1}q^{-(n-d)j}).
$$
Indeed the product is the probability a fixed independent $j$-tuple lies inside a uniform $d$-space. There are $L\Theta_q(q^{2nj-j^2})$ such frequencies, counting rank-$j$ matrices by (1) and taking a fixed representative of each label. Multiply by the squared coefficient and use $L=\Theta_q(q^{d^2})$. Summing over the allowed ranks and applying Cauchy–Schwarz and Parseval to the bounded test gives the asserted bound. Section 1 gives the total variation corrections. $\square$

## 7. Bounds in entry coordinates

The previous spectrum gives a much larger degree bound in the ordinary individual entries. Put $N=mn^2$ and $\rho=1-1/q$. An entry indicator is the real function that is one if a specified entry takes a specified value in $k$, and zero otherwise.

**Theorem 4.** For any fixed $0<\eta<\rho^2$, a test with values in $[0,1]$ representable by a real polynomial of total degree at most $(\rho^2-\eta)N$ in entry indicators has advantage at most $q^{-\Omega_{q,\eta}(\sqrt n)}$. This includes randomized decision trees reading that many individual entries in the worst case, by expanding their accepting paths and averaging. Under planting variant 2 the bound improves to $q^{-\Omega_{q,\eta}(n)}$.

Every monomial involving $b$ distinct entries has Fourier support only on frequencies with at most $b$ nonzero entries. In variant 2, discard the mass of ranks $j<d/2$ at cost $q^{-\Omega(n)}$ by Theorem 3. At each remaining rank all frequencies have equal squared weight. A uniform such frequency is $x\otimes H$, with $x$ a uniform nonzero vector and $H$ an independent uniform rank-$j$ matrix. There are exactly $q-1$ equal representations of this kind for each frequency. Its nonzero fraction is the product of the two nonzero fractions.

Fix any small $\delta>0$. The chance that the nonzero fraction of $x$ is below $\rho-\delta$ is exponentially small in $m$ by the binomial tail bound. Write $H=UV$ for independent uniform matrices of sizes $n$ by $j$ and $j$ by $n$, conditioning both to rank $j$. This gives the desired law by equal factorization counts and the conditioning costs only a bounded factor. Before conditioning, the chance that over $\delta n/2$ rows of $U$ vanish is at most $2^n q^{-j\delta n/2}$. Otherwise, given $U$, the nonzero fractions of entries in the $n$ columns of $UV$ are independent random variables in $[0,1]$ with means at least $\rho(1-\delta/2)$. Their average falls below $\rho-\delta$ with probability at most $\exp(-\delta^2 n/2)$ by Hoeffding's inequality.

Choose $\delta$ so that $(\rho-\delta)^2>\rho^2-\eta$. Since $m\sim n$ and $j\ge d/2$, the squared mass available to the test is $q^{-\Omega_{q,\eta}(n)}$ by summing the rank masses of Theorem 3. Apply Parseval and Cauchy–Schwarz as there, and use §1 for the other planting laws. $\square$

**Corollary.** For tests examining a predetermined set of entries, possibly chosen by randomness independent of the input, missing $\omega(n^2\log n)$ entries on every choice of the set forces advantage smaller than any inverse polynomial. This bound allows an arbitrary function of the observed entries.

Indeed if $b$ entries are missing, greedily choose at least $b/(n^2+mn)$ missing triples with distinct label coordinates and distinct row coordinates. Each choice discards at most $n^2+mn$ triples by those two coordinates. Any detectable frequency must vanish on the selected triples. As before ignore ranks below $d/2$. With the same independent factors before conditioning, all columns of $V$ are nonzero except at cost $nq^{-j}$. Given such $V$, the selected entries of $x\otimes UV$ are independently nonzero with probability $\rho^2$ since they use different coordinates of $x$ and different rows of $U$. Here $x$ is first taken uniform without the nonzero restriction. Conditioning $x,U,V$ on the required ranks costs only a constant factor. Thus the detectable squared mass is at most
$$
    O_q\left(q^{-\Omega(n)}+nq^{-d/2}+(1-\rho^2)^{b/(n^2+mn)}\right).
$$
The same Cauchy–Schwarz bound and total variation corrections prove the claim. The order $n^2\log n$ is meaningful. Omitting $a$ whole slices leaves the threshold test on the remaining labels with advantage at least $q^{-a}(e^{-\lambda}+o(1))$ for $a=O(\log n)$. Indeed the hidden label lies in the restricted coordinate space with probability $(q^{m-a}-1)/(q^m-1)$. Otherwise the restriction is uniform. On containment, the threshold test always accepts, whereas in the uniform case the probability of observing no rare labels is at least $e^{-\lambda}+o(1)$ by comparison with the full space. Consequently the displayed advantage is a lower bound.

These statements address the information needed from entry coordinates. General algorithms can read the entire input in polynomial time. Finding a fast distinguisher after doing so remains open here.

## 8. Trading the number of slices for a weaker gap

**Corollary.** Let $t=t(n)\ge1$ be a known integer with $t=o(n)$, and replace the parameters by
$$
                 d=\lfloor\sqrt{n-8t}\rfloor-C,\qquad m=d^2+1 .
$$
A distinguishing advantage at least $q^{-t}$ on these parameters, under **any one** of the three planting laws in §1, suffices for randomized listing in time
$$
                        q^{O(\sqrt n+t)}(1+T)
$$
with the guarantees of Theorem 1. Thus even a subexponentially small gap can suffice, provided it holds at the corresponding reduced number of slices.

**Proof.** We cannot discard a total variation error of order $q^{-d}$ when $t$ is large. Instead use the actual planted density $L_*$ for the given variant throughout. All three densities have bounded second moment under uniform sampling. For the original law use (2). For planting exact nullity use (2) with the exact-nullity count and probability, which have the same limiting mean as before. For the hidden kernel space use Parseval and sum the squared masses from Theorem 3, including one for the constant frequency. Its proof uses only $m=d^2+1$, and holds uniformly here.

The perturbation in §3 leaves the planted law at the selected label unchanged when $r(x)=0$ and gives a uniform pencil otherwise, for all three versions. The hidden label is always rare. With $\epsilon=q^{-t}$ the Fourier procedure therefore gives $\mathbb E_{\rm unif}L_*F=\Omega_q(\epsilon)$ and hence $\alpha=\Omega_q(\epsilon^2)$. Bounded-variance estimation, prefix caps and character precision still cost only a polynomial in $n,1/\epsilon$.

Now $n-m\ge8t+(2C-o(1))\sqrt n$. The probability bound from (4) for $G<\alpha/2$ is $O_q(q^{m-n+4t})$, and the probability that unusable labels cost more than $\alpha/4$ is $O_q(q^{m-n+c\sqrt n+2t})$ in the notation of §5. Both are $q^{-\Omega(\sqrt n)}$ for the same sufficiently large $C$. The remaining argument uses $J=q^{n-m+\lceil\sqrt n\rceil}=q^{O(t+\sqrt n)}$ and proceeds as in §5. This proves the corollary. $\square$
