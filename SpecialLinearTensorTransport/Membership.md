# Fourier tests for hidden subspaces at high contraction rank

Fix a finite field $k=\mathbb F_q$. Write a tensor as a pencil $M:X\to\operatorname{Hom}(Y,Z)$ with comparison equation
$$
                      M'(f x)=h M(x)g^{-1}.
$$
We give randomized polynomial-time algorithms for finding frequent directions and for detecting hidden subspaces of labels. They require no given splitting or bound on tensor rank. We then use the tests to recover all comparisons of a distribution of dense cubes.

**High-rank example.** Let $n$ be odd and let $100\le s\le C\log_q n$ for a fixed $C$. In hidden bases take $n-s$ independent uniform alternating $n$-by-$n$ matrices and $s$ independent uniform unrestricted matrices as the slices of $M$. The matrices in both groups are sampled independently, without conditioning on linear independence. All three bases can subsequently be changed arbitrarily.

With probability $1-q^{-\Omega_q(n)}$ over the source, all these conclusions hold.

* The minimum nonzero contraction rank in **each** mode is at least $n-O(\sqrt n)$. The analytic rank is $n-O_q(1)$, and the tensor rank over $k$ is $\Omega(n^2)$.
* There is a randomized polynomial-time algorithm **without an oracle**, given only the source, the parameter $s$ and any target, that lists every comparison. In particular it gives simultaneous determinant witnesses and counts. For each such pair the probability of an incomplete answer is at most $q^{-n}$ over the algorithm's coins. Every returned comparison is verified.
* One can instead fix polynomially many random bits as advice working simultaneously for all good sources and targets of each length. The uniform form of the algorithm uses randomness.

The randomness of the algorithm is used to locate the unknown subspace supporting the alternating part. No decomposition or hidden basis is supplied, and there is no assumption that the target was sampled. In the proof an alternating matrix means the matrix of an alternating bilinear form, including the zero diagonal condition in characteristic two.

This is a sufficient case for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). It concerns independent GL actions. The law of the cube is not uniform on entries, a distinction relevant to [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). Compare [Higher](Higher.md) on hidden triangular structure, [Bypass](Bypass.md) on compressed sums, and [Expand](Expand.md) on common kernels. Here the hidden structure is a change in the probability of full rank, and the signal is visible even when all nonzero slices have nearly full rank. The tests use Fourier coefficients of bounded functions on finite points. They do not compute the determinant character polynomial in [FormalCost](FormalCost.md) or use the formal arithmetic circuit bounds of [OpenAI](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026).

## 1. Searching a Fourier spectrum

Use a fixed nontrivial additive character $\psi$ of $k$, and define for $F:X\to[-1,1]$
$$
            \widehat F(u)=\mathbb E_x F(x)\overline{\psi(u(x))},
               \qquad u\in X^* .
$$
These are all characters, since the character pairing is nondegenerate over the prime field. We also allow a bounded random evaluation returning $F(x)$ in expectation with independent fresh coins per call.

Given $\tau>0$ one can list all $u$ with $|\widehat F(u)|\ge\tau$, including only ones with magnitude at least $\tau/2$, in randomized time polynomial in the dimension, $1/\tau$ and $\log(1/\epsilon)$, besides the cost of the evaluations. The failure probability is at most $\epsilon$.

Here is the Goldreich–Levin or Kushilevitz–Mansour search, included to specify its use over $k$ (see [O'Donnell, Section 3.5](https://www.math.tau.ac.il/~amnon/Classes/2016-PRG/Analysis-Of-Boolean-Functions.pdf#page=83)). Split coordinates into a prefix and a suffix. For a candidate frequency prefix $u_0$ the total squared Fourier mass of extensions equals
$$
       \mathbb E_{x_0,x'_0,y}
           F(x_0,y)F(x'_0,y)\psi(u_0(x'_0-x_0)).
$$
This follows by orthogonality over the common suffix $y$. Estimate the real part by independent samples within $\tau^2/8$, using independent evaluations even at repeated points. Keep estimates at least $\tau^2/2$, starting from the empty prefix and extending each survivor by every next coordinate. Parseval bounds the number of survivors per level by $4/\tau^2$ on successful estimates. Impose this cap, aborting on overflow. Ordinary bounded-variable concentration and a union bound over the capped number of calls give the claimed costs. The fixed roots of unity can be approximated with sufficient extra precision within the error allowance.

For example take $F$ to be any rank-profile test of $M(x)$, such as the full-rank indicator. The coefficients transport contragrediently under $f$. Even if the list obtained is not canonical, search the source at threshold $\tau$ and the target at $\tau/2$. All images of all listed source directions will then be among the target candidates with high probability. For automorphisms use two searches of the source as well. This works simultaneously for every comparison of the pair on successful searches. If the source directions span to logarithmic codimension, the ordered basis completion of [Bypass, Section 5](Bypass.md) applies on the dual mode. Thus ordinary TI decisions suffice for full joint determinant recovery under this frequency criterion.

## 2. Image membership without a splitting

For any tensor put $d=\dim Z$, $m(x)=d-\operatorname{rank}M(x)$ and
$$
 \lambda(z)=\Pr_x[z\in\operatorname{im}M(x)],\qquad
 \beta=\mathbb E_x q^{-m(x)} .
$$
The background $\beta$ is the average of $\lambda$ over $Z$. For $\ell\in Z^*$ set $r_\ell=\operatorname{rank}(x\mapsto\ell M(x))$. There is an exact identity
$$
 \lambda(z)-\beta
   =\mathbb E_{\ell\in Z^*} B(\ell)\psi(\ell(z)),\qquad
 B(0)=0,\qquad
 B(\ell)=q^{d-r_\ell}
      \mathbb E_{x: \,\ell M(x)=0}q^{-m(x)}\quad(\ell\ne0).
 \tag{1}
$$
Indeed for fixed $x$, sum all characters annihilating its image and divide by their number. The zero character gives $\beta$. In each other summand the linear constraint has probability $q^{-r_\ell}$. Sampling on that constraint needs only linear algebra.

Consequently if $d-r_\ell\le b$ on all nonzero $\ell$, all directions with $|\lambda(z)-\beta|\ge\tau$ can be found with high probability in time polynomial in the input size, $q^b$ and $1/\tau$. Apply Section 1 to $q^{-b}B$, changing the sign of frequencies if necessary. There can be at most $q^b/\tau^2$ such directions since $0\le B\le q^b$ and $\mathbb E B=1-\beta$.

More generally keep only the terms with $d-r_\ell\le b$. This is an unconditional algorithm for that part of the signal. It differs from (1) uniformly by at most
$$
          \mathbb E_x q^{-m(x)}
           \#\{\ell\ne0:\ell M(x)=0,\ d-r_\ell>b\}.
$$
This discarded mass can itself be estimated to inverse polynomial additive error by sampling uniform $x$, then a uniform element of its left kernel. Thus a few very low ranks need not hurt the search. For example, if the discarded mass is at most $\tau/4$, search the truncated signal at threshold $3\tau/4$ to include every original direction of magnitude at least $\tau$. This also finds negative deviations from the background.

## 3. Detecting a hidden subspace

For a general bounded test $F$ on labels, suppose $X_0\le X$ is an unknown subspace of codimension $s$. Write $L=X_0^\perp$ and $\mu(c)$ for the mean of $F$ on the coset $c\in X/X_0$. Suppose
$$
            |\mu(c)-\mu(0)|\ge \rho>0
                         \quad(c\ne0).
 \tag{2}
$$
Then the frequencies in $L$ of magnitude at least $\rho/(4q^s)$ span $L$. Indeed $\widehat\mu$ on the quotient equals $\widehat F|_L$. If the stated frequencies fail to span, some nonzero $c$ annihilates all of them. Inverting at $c$ and zero gives a difference at most $2q^s\cdot \rho/(4q^s)$.

If also every frequency outside $L$ has magnitude less than $\rho/(8q^s)$, Section 1 at threshold $\rho/(4q^s)$ recovers $L$ as the span of the returned list, hence $X_0$ exactly, in time polynomial in $q^s/\rho$ and the input size. The two hypotheses are invariant under relabelling. The next sections prove both with exponentially high probability in the example.

## 4. Invertibility on a translate of the alternating matrices

Let $\mathcal A$ be the space of alternating forms on $E=k^n$, viewed as matrices $E\to E^*$. For a fixed matrix $D$, assume the polar form $D+D^t$ has rank at least $15n/16$. For uniform $A\in\mathcal A$ put
$$
                      G_D(A)=1_{\det(A+D)\ne0}.
$$
We need two properties.

**Mean.** For all sufficiently large $n$, $\mathbb E G_D\ge 1/4$. To see this, a nonzero $v$ can be in the kernel only if $v^t Dv=0$. Conditional on this fixed-vector isotropy condition the probability is $q^{1-n}$, since $Av$ is uniform on the annihilator of $v$.

Write $u=\operatorname{rank}(D+D^t)$. The number of isotropic vectors is $q^{n-1}+O(q^{n-u/2})$. Indeed for each nontrivial character the normalized sum on $v^t Dv$ has squared absolute value at most $q^{-u}$, by differencing with an independent shift and averaging the resulting linear phase over $v$. Only shifts in the polar radical contribute. This works in characteristic two as well. It follows that the expected number of nonzero kernel vectors is $1+o(1)$. For $q\ge3$ divide by $q-1$ to bound singularity.

For $q=2$ use the next two terms of subspace inclusion-exclusion. For fixed $j\le3$ the expected number $N_j$ of $j$-spaces in the kernel satisfies
$$
        N_j=(1+o(1))\frac{q^{-j^2}}{\prod_{i=1}^j(1-q^{-i})}.
 \tag{3}
$$
Indeed a uniform $j$-space $J$ must be totally isotropic for $v^tDv$, which has probability $q^{-j(j+1)/2}+o(1)$. To verify this, sample an ordered independent basis. At step $i$ the preceding span meets the polar radical nontrivially with unconditional probability $O_q(q^{j-u})$, negligible even after division by any previous fixed positive success probability. Otherwise its polar orthogonal has codimension $i-1$, and restriction there loses at most $2(i-1)$ in polar rank. The same character estimate then gives step probability $q^{-i}+o(1)$ including isotropy. This proves the probability by induction.

Once $J$ is totally isotropic the prescribed $A|_J=-D|_J$ is consistent and has probability $q^{-jn+j(j+1)/2}$, by completing a basis of $J$ and counting free alternating entries. Multiply by the Gaussian binomial coefficient $\binom nj_q$ to obtain (3). The partial sum $1-N_1+qN_2-q^3 N_3$ is a lower bound for invertibility. Indeed on a kernel of dimension $l>0$ the corresponding sum of Gaussian binomial coefficients is $-q^6\binom{l-1}3_q\le0$, by the Gaussian recurrence. On a zero kernel it is one. For $q=2$ the limit is $1-1+2/6-8/168>1/4$.

**Nonconstant Fourier coefficients.** Uniformly in such $D$, each has magnitude $q^{-\Omega_q(n)}$. A character is represented by a bivector $B\in\bigwedge^2 E=\mathcal A^*$, and we consider $B\ne0$. Apply the full subspace inclusion-exclusion formula
$$
         G_D(A)=\sum_{J\le\ker(A+D)}
                 (-1)^j q^{j(j-1)/2},\qquad j=\dim J ,
$$
which follows from the same Gaussian recurrence. At dimension $j$ only totally isotropic $J$ contribute. Integration over $A|_J=-D|_J$ gives zero unless $B\in J\wedge E$, since the parallel subspace consists of all alternating forms on $E/J$. If we ignore both conditions, the absolute bound is
$$
       \binom nj_q q^{j(j-1)/2}q^{-jn+j(j+1)/2}=O_q(1).
$$
Thus we can multiply this bound by the fraction of spaces fulfilling either necessary condition.

For $j\le n/4$, let $H$ be the support of $B$, meaning the image of contraction $E^*\to E$ by $B$. If $B\in J\wedge E$ then $\dim H\le 2j$ by writing it with a basis of $J$ as the first wedge factors. Also $H$ meets $J$ nontrivially since otherwise the quotient is injective on $H$ and hence on $\bigwedge^2 H$, which contains $B$. The latter containment follows at once in a basis extending $H$. A union bound over nonzero vectors of $H$ bounds the required fraction by $O_q(q^{3j-n})$.

For $j>n/4$, take the first $\lfloor n/4\rfloor$ elements of a uniform ordered independent basis of $J$. At step $i$ orthogonality to the preceding elements for the polar form imposes at least $i-1-n/16$ independent linear equations whenever positive. Sampling without the previous span changes the upper bound by at most a factor $(1-q^{i-1-n})^{-1}$ per step. The probability of all these conditions is $q^{-\Omega(n^2)}$. Summing the two ranges proves the Fourier estimate.

## 5. Pulling the test back to random labels

Use $X=k^n$, fix a surjection $\pi:X\to k^s$ and set $X_0=\ker\pi$. Generate the example by
$$
                 M(x)=\mathcal B x+D(\pi x),
$$
where $\mathcal B:X\to\mathcal A$ and $D:k^s\to\operatorname{Mat}_n(k)$ are independent uniform linear maps. This is precisely the stated distribution in adapted bases. For every nonzero $c$ the symmetric or alternating matrix $D(c)+D(c)^t$ has rank at least $15n/16$ except with joint failure probability $q^{-\Omega_q(n^2)}$. Indeed these matrices individually are uniform symmetric in odd characteristic and uniform alternating in even characteristic. For either law the probability of corank at least $j$ is at most
$$
                   \binom nj_q q^{-jn+j(j+1)/2}
                          =O_q(q^{-j(j-1)/2})
 \tag{4}
$$
by testing kernel containment. Take a union bound over $q^s-1$ choices.

Condition on any $D$ passing this test. For $F(x)=1_{\det M(x)\ne0}$, let $m(c)=\mathbb E_A G_{D(c)}(A)$. Odd $n$ gives $m(0)=0$, and $m(c)\ge1/4$ otherwise. Set $H(x)=F(x)-m(\pi x)$. We claim
$$
                \max_u|\widehat H(u)|\le q^{-\Omega_q(n)}
 \tag{5}
$$
except with probability $q^{-\Omega_q(n)}$ over $\mathcal B$.

For a fixed frequency expand the fourth absolute moment as an average over four labels. Terms containing a label outside the span of the other three give zero by independence and centering. Labels in $X_0$ also make their terms zero. Tuples of rank at most two have proportion $O_q(q^{-2n})$. Rank three tuples have proportion $O_q(q^{-n})$, and in a surviving tuple the fourth label is a combination of the first three with all coefficients nonzero.

In the latter case the first three alternating matrices are independent uniform and the fourth is the same combination of them. Expand the four centered functions on $\mathcal A$ in characters. Orthogonality leaves one free frequency, the others being fixed nonzero scalar multiples of it. Frequency zero is absent. The product sum is $q^{-\Omega_q(n)}$ in absolute value by bounding two factors by Section 4 and using Cauchy–Schwarz and Parseval on the other two. Thus
$$
             \mathbb E_{\mathcal B}\sum_{u\in X^*}|\widehat H(u)|^4
                        \le q^{-\Omega_q(n)} ,
$$
proving (5) by Markov's inequality.

Outside $L=X_0^\perp$ the lift of $m$ has zero Fourier coefficients. Also every mean of $H$ on a coset of $X_0$ is bounded by $q^s\max|\widehat H|$ by Fourier inversion on the quotient. Thus (2) holds with $\rho=1/8$ and the off-subspace bound of Section 3 holds for sufficiently large $n$. We obtain the precise subspace $X_0$ by the randomized search. The frequency threshold depends on $s$ and the fixed gap only.

## 6. Recovering the comparison from the subspace

First solve the linear equations on $P:Z\to Y^*$
$$
                 P M(x)\text{ alternating for every }x\in X_0 .
 \tag{6}
$$
The solution space is a line generated by an invertible map with probability $1-q^{-\Omega_q(n)}$. In the original bases it contains the identity. We verify this assertion together with a second linear test.

In any bases choose an invertible generator $P$ of that line. Put
$$
          S(c)=P M(x)+(P M(x))^t,\qquad c=x+X_0 .
$$
This is well-defined by (6). In the original generating bases, with $P=I$, on a fixed quotient basis these are independent uniform symmetric matrices in odd characteristic, alternating matrices in even characteristic. We need a tuple of 100 quotient vectors $c_i$ for which the entire solution space of
$$
                     B S(c_i)=S(c_i) C\quad(1\le i\le100)
 \tag{7}
$$
is the scalar pairs. The first 100 members of the generating quotient basis have this property with probability $1-q^{-\Omega_q(n)}$. No independence between the success events of the several tests will be needed.

Here is a rank estimate proving both assertions. For an $n$-by-$n$ matrix $B$ put $d(B)=\min_{\lambda\in k}\operatorname{rank}(B-\lambda I)$. For $S$ ranging over either the symmetric matrices or the alternating matrices the linear map
$$
                         S\longmapsto B S-S C
$$
has rank at least $n\max(d(B),d(C))/10$ for all sufficiently large $n$.

Indeed take a maximal list of pairs $v_i,B^t v_i$ independent all together. If the quotient by their span has dimension at least two, every vector outside that span maps under $B^t$ into its own line modulo the span, by maximality. By adding a member of the span to representatives of two independent quotient vectors we see that the span is invariant. The induced operator is scalar. Hence the number of pairs is at least $d(B)/2$. With quotient dimension zero or one there are at least $(n-1)/2$ pairs anyway. Retain $j$ pairs, truncating at $\lfloor n/4\rfloor$. Take complementary basis vectors $w$ to these retained pairs. The $j(n-2j)$ equations given by entries
$$
           (B^t v_i)^t S w-v_i^t S C w
$$
are independent since the first terms are distinct off-diagonal coordinates free of the second terms in this basis of arguments. This gives the bound for $B$, and transpose gives the bound for $C$.

For (6) we can use just the necessary equations $P A=A P^t$ on the $n-s$ random alternating matrices. For fixed nonscalar $P$ of distance $d$ the probability is at most $q^{-(n-s)nd/10}$. There are at most $q^{1+2nd}$ such $P$, by factoring a matrix of rank at most $d$. Sum over positive $d$.

For (7) with $\max(d(B),d(C))=d>0$ the probability is at most $q^{-10nd}$ against at most $q^{2+4nd}$ pairs. For distinct scalar matrices all 100 matrices would have to vanish. This proves both probability claims. The second claim used the unconditional generating matrices before enforcing any success events. Having some tuple passing (7) is unaffected by scaling $P$ or changing bases. Find it by trying at most $q^{100s}$ tuples.

For a comparison carrying $X_0$ to $X'_0$, the line test implies
$$
      g^t P' h=\alpha P,\qquad
      g^t S'(\bar f c)g=\alpha S(c)
                        \quad(\alpha\in k^\times)
 \tag{8}
$$
where $\bar f$ is the induced map of quotients. For the tuple found on the source try all $q^{100s}$ tuples $c'_i$ on the target. Solve the linear equations
$$
                         U S(c_i)=S'(c'_i) V .
$$
For a genuine tuple the pair $(\alpha g^{-t},g)$ is a solution. Every other solution differs by common scalar multiplication, since multiplying each unknown on the left by the inverse of the corresponding invertible solution matrix reduces the system to (7). Thus skip all systems whose solution space is not a line. For the others try each invertible solution and each $\alpha\in k^\times$. Set $g=V$, recover $h$ from (8), and recover $f$ uniquely by the original pencil equation using injectivity on labels. Verify the full answer including invertibility. Remove repetitions.

If a required target test fails, return the empty list. For a good source, all true comparisons transport the recovered subspace when the two searches succeed, by the invariant separation in Section 3. Thus this procedure is complete for every target on that event. On nonisomorphic targets verification alone suffices. It can never output a spurious comparison. The use of quotients, line tests and the scalar-pair test is essential since membership in the detected subspace by itself need not determine a comparison.

## 7. Rank guarantees and randomness

For a fixed nonzero $x$, $M(x)$ is uniform alternating or uniform unrestricted. Bound (4) applies to both. For a fixed nonzero $y$, the evaluation map $x\mapsto M(x)y$ in the model bases has independent columns, each uniform on the annihilator of $y$ or on the full space. Project onto the annihilator along any complement. The result is an $(n-1)$-by-$n$ uniform matrix, so the chance of kernel dimension at least $j$ for the original map is at most $\binom nj_q q^{-(n-1)j}$. The same applies to a test in the remaining mode by transposition. Taking $j=\lceil 3\sqrt n\rceil$ and a union bound proves the minimum rank claim, and hence concision for large $n$.

For analytic rank, $q^{-\operatorname{arank} T}=q^{-n}\mathbb E_x |\ker M(x)|$ by character orthogonality. At nonzero $x$ the kernel size has bounded first and second moments by (4), and evaluations at linearly independent labels are independent. Thus the average kernel size over all labels has bounded mean including the contribution one from zero, and variance $O_q(q^{-n})$ since only proportional nonzero pairs contribute. This gives the asserted bound by Chebyshev's inequality.

Finally, in the generating bases the distribution is uniform on a vector space of dimension at least $n^2(n-1)/2$. The number of sums of $j$ rank-one tensors is at most $q^{3nj}$, so even $j=\lfloor n^2/10\rfloor$ is too small except with probability $q^{-\Omega(n^3)}$. All rank bounds persist under arbitrary basis changes.

Uniform field samples can use fixed-length binary strings reduced modulo $q$ with sufficient extra bits to keep total variation below any specified inverse exponential error at polynomial cost. Charge this error to the sampling budget. Choose the failure budgets in Section 1 to sum to at most $q^{-n}$ for the two spectra. One may decrease this to $q^{-4n^3}$ at polynomial cost. A union bound over at most $q^{2n^3}$ pairs then gives the advice assertion, also allowing every permitted $s$ by a further polynomial factor. Advice here means existence, without any uniform deterministic construction. Small fixed sizes may be handled by exhaustive search.

The image formula and the subspace detector both apply to arbitrary inputs as tests. They leave open how to get sufficient Fourier separation on general tensors. In particular the large analytic rank guarantee above is a property of the example and does not imply such separation in general.
