# Eight consequences of a quantum predictor for Regev encryption

**Credit.** The worst-case lattice consequences rest on Regev's quantum reduction from worst-case lattice problems to learning with errors ([Regev, *On lattices, learning with errors, random linear codes, and cryptography*, STOC 2005; J. ACM 2009](https://doi.org/10.1145/1568318.1568324)). Most implications below are known consequences of that work, made explicit here.

A quantum algorithm that predicts an honestly encrypted random bit with inverse-polynomial advantage would already have worst-case geometric consequences for Regev’s original encryption family. Among them is a shortest-vector decision algorithm with gap $O(n^{3/2}(\log n)^{3/2})$. Two further consequences connect the predictor to a fixed commuting tensor network. Its advantage determines both the entanglement of a plaintext-conditioned average state and the number of copies required to identify the plaintext from that state.

## The hypothesis

Let $n$ be the security parameter. Use the bit-encryption family of Regev, §5, with the first prime $q\ge n^2$ (so $q\le 2n^2$ for large $n$), $m=\lceil 2(n+1)\log_2 q\rceil$ public samples and discretized wrapped Gaussian $\bar\Psi_\alpha$ for $\alpha=1/(\sqrt n(\log n)^2)$. Logarithms without subscripts are natural. Write $X_b$ for the public key and one honest encryption of $b$ under that key. The key is fresh in each independent challenge. Our hypothesis **H** is that a uniform polynomial-time quantum circuit $A$ satisfies

$$
  \Pr[A(X_B)=B]=\tfrac12+\delta_n,\qquad \delta_n\ge 1/p(n),
$$

for a uniform bit $B$, one fixed polynomial $p$, and every sufficiently large $n$. Define $a_b=\Pr[A(X_b)=1]$. Then $a_1-a_0=2\delta_n$. The accuracy is averaged over key generation, encryption and the circuit’s measurements. A result for one implementation, one fixed parameter set, or a sparse subsequence of dimensions would require a separate argument for the worst-case conclusions below. [Regev, §§4–5](https://cims.nyu.edu/~regev/papers/qcrypto.pdf)

For the finite experiments in 6–8, use a polynomial-bit implementation of the honest sampler at negligible total variation from the stated law. Wrapped normal samples can be truncated and approximated before rounding, increasing precision polynomially with $n$. Uniform choices can likewise be truncated with negligible error. Compile the predictor to a uniform fixed gate set with negligible loss and enlarge $p$ if needed. The advantage and the identities in 6–8 refer to the **actual implemented** predictor and challenges. This convention makes the tensor identities exact. Results 1–5 use the inverse-polynomial advantage transferred to the original law. [Regev, §2](https://cims.nyu.edu/~regev/papers/qcrypto.pdf) · [Aharonov, quantum gate universality](https://arxiv.org/abs/quant-ph/0301040)

**Common reduction for 1–5.** Regev’s Lemma 5.4 carries the acceptance gap $2\delta_n$ for this public-key experiment to a decision-LWE distinguisher for a nonnegligible fraction of secrets. Lemma 4.4 applies because $q$ is prime and polynomial in $n$ and the discrete error is precisely the discretization of $\Psi_\alpha$. It supplies the search-LWE interface on polynomially many samples, including the continuous torus formulation. Both outer reductions use the distinguisher on classical inputs and through its measured output, so a fresh run of the uniform quantum circuit implements each call. The high-success version is available by the paper’s verification and amplification lemmas. Standard reversible implementation of an amplified quantum subroutine allows coherent use where required. The inequalities $\alpha q>2\sqrt n$ and $(\alpha/\sqrt{2\pi})q>2\sqrt n$ both hold eventually. Fixed small ranks can be handled separately in worst-case statements. [Regev, Lemmas 3.6–3.7, 4.4 and 5.4](https://cims.nyu.edu/~regev/papers/qcrypto.pdf)

Throughout, a worst-case lattice input is a full-rank rational basis of positive rank in Euclidean space, with thresholds supplied in binary under the indicated promise. Write $\lambda_i(L)$ for the least radius enclosing $i$ independent vectors, $\mu(L)$ for the covering radius and $L^*$ for the dual. The smoothing parameter $\eta_\epsilon(L)$ is the least $s$ for which $\sum_{0\ne y\in L^*}\exp(-\pi s^2\|y\|^2)\le\epsilon$.

## 1. Sampling a Gaussian on any input lattice

Fix $\epsilon=2^{-n}$. Under H there is a quantum polynomial-time sampler which, for any $L$ and supplied rational $r>\sqrt{2n}\,\eta_\epsilon(L)/\alpha$, has negligible total variation distance from

$$
  \Pr[V=v]=\frac{\exp(-\pi\|v\|^2/r^2)}
  {\sum_{w\in L}\exp(-\pi\|w\|^2/r^2)},\qquad v\in L.
$$


**Proof.** Apply Regev’s Theorem 3.1 with the search-LWE procedure above. The theorem takes the lattice and scale as inputs, and its output law is the discrete Gaussian at that scale up to negligible statistical error. Its only noise-width inequality holds by the choice of $q,\alpha$. The same argument is available for each prescribed negligible smoothing tolerance, which we use next. [Regev, Theorem 3.1](https://cims.nyu.edu/~regev/papers/qcrypto.pdf#page=18)

## 2. Finding a full independent set of short vectors

Under H, a quantum polynomial-time algorithm outputs $n$ independent vectors $v_i\in L$ with bounded-error guarantee

$$
   \max_i\|v_i\|\le\gamma_n\lambda_n(L),
   \qquad \gamma_n=O(n^{3/2}(\log n)^3).
$$


**Proof.** Take $\epsilon=\exp(-(\log n)^2)$. Regev’s smoothing bound gives $\eta_\epsilon(L)\le\lambda_n(L)\sqrt{\ln(2n(1+1/\epsilon))/\pi}=O(\lambda_n(L)\log n)$. Use result 1 at this tolerance. Lemma 3.17 converts the sampler to independent vectors of maximum norm at most $2\sqrt{2}\,n\eta_\epsilon(L)/\alpha$. It tries geometrically spaced scales, so the algorithm can run without knowing $\eta_\epsilon(L)$. Substitution gives the displayed factor. Their integer span may have finite index in $L$. [Regev, Lemmas 2.12 and 3.17](https://cims.nyu.edu/~regev/papers/qcrypto.pdf#page=29)

## 3. Deciding when Gaussian noise smooths a lattice

Under H the following two-tolerance problem is in PromiseBQP. Given $L$ and $d>0$, distinguish

$$
 \eta_{2^{-n}}(L)\le d
 \quad\text{from}\quad
 \eta_{1/n}(L)>g_n d,\qquad
 g_n=2\sqrt n/a=O(n(\log n)^2),\quad a=\alpha/\sqrt{2\pi}.
$$


**Proof.** Chung, Dadush, Liu and Peikert define their torus noise using its standard deviation $a$. Regev’s density proportional to $\exp(-\pi x^2/\alpha^2)$ has precisely this standard deviation before wrapping. Their Theorem 5.5 therefore accepts the search-LWE solver supplied by H with the same modulus and sample access. The YES tolerance is negligible, the NO tolerance inverse polynomial, and $a q>2\sqrt n$. Apply the theorem to $L/d$, using homogeneity of the smoothing parameter. Its success is overwhelming on each promised input. [Chung–Dadush–Liu–Peikert, Definition 5.1 and Theorem 5.5](https://arxiv.org/pdf/1412.7979#page=21)

## 4. A sharper shortest-vector decision gap

Under H, $\mathrm{GapSVP}_{\Gamma_n}$ belongs to PromiseBQP for $\Gamma_n=O(n^{3/2}(\log n)^{3/2})$. The YES promise is $\lambda_1(L)\le d$ and the NO promise is $\lambda_1(L)>\Gamma_n d$.

**Proof.** Put $T=L^*$, $\lambda=\lambda_1(L)$ and $b_n=\sqrt{\ln n/\pi}$. The dual Gaussian bounds give $\eta_{2^{-n}}(T)\le\sqrt n/\lambda$ and $\eta_{1/n}(T)\ge b_n/\lambda$. Use $\Gamma_n=2g_n\sqrt n/b_n$. Choose a rational $s$ strictly between $\sqrt n/(\Gamma_n d)$ and $b_n/(g_n d)$, computable with polynomial precision since their ratio is two. If $\lambda>\Gamma_n d$, then $\eta_{2^{-n}}(T)<s$. If $\lambda\le d$, then $\eta_{1/n}(T)>g_n s$. Complement the bit returned by result 3 on $(T,s)$. The factor is $O(n/(a\sqrt{\log n}))$, giving the claimed exponent. This is a decision algorithm for a gapped length threshold. [Chung–Dadush–Liu–Peikert, Remark 5.6](https://arxiv.org/pdf/1412.7979#page=21)

## 5. Classically checkable packing and covering radii

Under H, a quantum polynomial-time algorithm supplies a pair $(r,R)$ and short certificates on every $L$. Distinct lattice points have distance strictly greater than $r$, and every point of space lies within $R$ of $L$. With bounded error, simultaneously,

$$
  r\ge \lambda_1(L)/(2n\gamma_n),\qquad R\le\sqrt n\,\gamma_n\,\mu(L).
$$

These are the separation and covering fields of the registered `D5.S3.Fourier.DeloneModelSetCertificate.Certificate` for the periodic model set $L$ (trivial internal group and full window).

**Proof.** Run result 2 on $L$ and $L^*$, boosting simultaneous success above $2/3$ by repetition and taking the shortest valid independent list in each run. Let $M,N$ be the largest primal and dual vector norms respectively. Output $r=1/(2N)$ and $R=\sqrt n\,M/2$ along with both lists. Membership and independence can be checked with rational arithmetic. For nonzero $x\in L$, at least one supplied dual vector $w$ has nonzero integral pairing with $x$. Thus $\|x\|\ge 1/N>r$. Nearest-plane rounding in the sublattice generated by the primal list leaves at most half a Gram–Schmidt length in each orthogonal direction. Each length is at most $M$, proving coverage by $R$. Both radii have exact representations by their rational squares.

Validity holds for **every** pair of lists passing those checks. For quality, Banaszczyk’s transference bound gives $\lambda_1(L)\lambda_n(L^*)\le n$, so $N\le\gamma_n n/\lambda_1(L)$. The covering inequality $\lambda_n(L)\le 2\mu(L)$ gives $M\le2\gamma_n\mu(L)$. These yield both quality bounds. The special case supplies metric data for the existing interface on periodic carriers. [Regev, Lemma 2.3](https://cims.nyu.edu/~regev/papers/qcrypto.pdf) · [Guruswami–Micciancio–Regev, Lemma 4.3](https://cseweb.ucsd.edu/~daniele/papers/CoveringRadius.pdf)

## 6. A one-round classical test for quantum advantage

Assume H **and classical bit security** for the same challenge family, meaning every uniform classical probabilistic polynomial-time predictor has at most negligible advantage. There is a classical polynomial-time verifier that sends one batch and receives one answer. The honest quantum prover passes with overwhelming probability. Every uniform classical polynomial-time prover passes with negligible probability, including provers that correlate their answers across the batch.

**Proof.** Use a fixed integer polynomial upper bound $p$ on $1/\delta_n$, sample $k=\lceil 2n p(n)^2\rceil$ independent labeled challenges, send the public transcripts, and check whether the fraction of correct answers is at least $1/2+1/(2p(n))$. Independent honest runs fail with probability at most $\exp(-k/(2p(n)^2))$ by Hoeffding.

For soundness let $U$ be an independent uniform bit and let $X$ have the unlabeled transcript marginal. The distributions $(B,X_B)$ and $(U,X)$ are classically computationally indistinguishable. Indeed, for a test $D$ try a fair guess $u$ and return $u$ if $D(u,x)$ accepts, otherwise return $1-u$. Its prediction advantage is exactly the difference between the acceptance probabilities of $D$ on the two joint laws. Reversing the output handles the opposite sign. For polynomially many independent pairs, replace the pairs one at a time. A uniformly random replacement position gives a uniform one-pair test whose signed advantage is the total acceptance difference divided by $k$. Honest samples for the other positions are efficient to generate. Once all labels are independent, conditional on the answer vector the number correct is $\mathrm{Binomial}(k,1/2)$. The same Hoeffding bound now bounds acceptance. Add the negligible hybrid error. [Hoeffding](https://doi.org/10.1080/01621459.1963.10500830) · [Brakerski et al., related tests of quantumness under different assumptions](https://arxiv.org/abs/2005.04826)

## 7. Encoding prediction advantage as exact multipartite entanglement

For any implemented predictor satisfying H, there is a pair of plaintext-conditioned average states in the project’s fixed commuting tensor family. The average for 0 is fully separable. The average for 1 has negativity exactly $\lambda_m\delta_n/2$ across every cut separating its endpoints. Every proper physical marginal of either state is exactly maximally mixed. Here and in result 8, $m\ge1$ denotes the **number of network flag sites**, independent of the encryption sample count, and $\lambda_m=1/(4b^m)$ for the fixed integer bulk parameter $b>1$.

**Proof.** For a supplied transcript $x$, flip a fair coin. Use $A(x)$ on one branch and $1-A(Z)$ on the other, with $Z$ independently generated from the unlabeled honest marginal. This calibration needs no estimate of $a_0$ or $a_1$. Given label $j$, the acceptance probability averaged over freshly generated inputs is

$$
 p_j=\tfrac12\big(a_j+1-(a_0+a_1)/2\big)
     =\tfrac12+(2j-1)\delta_n/2 .
$$

Use this output to select the two fixed circuit boundaries, discarding the selection bit and all challenge registers. The project’s boundary identity is affine in acceptance, so averaging gives $F_j=1/2+(2j-1)t$, where $t=\lambda_m\delta_n/2$.

For completeness, each physical flag is a uniform letter and a uniform two-bit Pauli key. Conditional on the flag word, the endpoints have a Pauli conjugate of $\sigma(F)=F\Phi+(1-F)(I-\Phi)/3$, where $\Phi$ projects onto the preferred Bell state. The conjugating key is the sum of the individual keys. The partial transpose has one eigenvalue $1/2-F$ and three equal positive eigenvalues $(1+2F)/6$. Orthogonal flag blocks add their negative eigenvalue masses across an endpoint-separating cut. For $F\le1/2$ each two-qubit block is separable by the two-qubit PPT criterion, and including the product flag projectors gives full separability. For $F=1/2+t$ the total negativity is $t$. Tracing either endpoint leaves a maximally mixed single-qubit marginal in each block. Tracing any flag averages a uniform Pauli on one endpoint, giving two maximally mixed endpoints. Further traces give the claim for every proper subset. These are ensemble-average conclusions at fixed plaintext. [MathProofs circuit boundary, §§1–2](https://github.com/Dugongue/MathProofs/blob/ccc18e0c219f9a381b20e7aaafd68868b02ad84e/HypotheticalPBQPCrossovers/Network.md) · [Horodecki–Horodecki–Horodecki, two-qubit separability](https://arxiv.org/abs/quant-ph/9605038)

## 8. Tight copy cost for the two encrypted-bit ensembles

Fix one hidden label $j$ and supply independently regenerated copies of its physical output in result 7. To identify $j$ with error at most $1/3$ for either label, the optimal number of copies is

$$
     \Theta((\lambda_m\delta_n)^{-2})
       =\Theta(b^{2m}/\delta_n^2).
$$

This holds even for joint quantum measurements on all copies. The advantage in the formula is the **actual** $\delta_n$ of the implemented predictor. The experiment supplies the physical flags and endpoints only.

**Proof.** The two states share an eigenbasis. Read the physical flags, correct the Pauli key, and measure the endpoints in the Bell basis. The indicator of the preferred Bell sector has probability $1/2-t$ or $1/2+t$. Conditional on that indicator, the distribution of every remaining outcome is independent of the label. Conversely, every joint quantum measurement is a stochastic postprocessing of the product eigenbasis outcomes, because the two tensor-power states are diagonal there. Hence the full quantum experiment is equivalent to distinguishing the two Bernoulli product laws.

The one-copy Hellinger affinity is $\sqrt{1-4t^2}$. It multiplies across independent copies. Cauchy–Schwarz applied to $(\sqrt P-\sqrt Q)(\sqrt P+\sqrt Q)$ gives total variation at most $\sqrt{1-(1-4t^2)^k}\le 2t\sqrt k$. Error at most $1/3$ under each label forces total variation at least $1/3$, and therefore $k\ge1/(36t^2)$. Thresholding the number of preferred outcomes at $k/2$ gives error at most $\exp(-2kt^2)$ by Hoeffding. Taking $k\ge(\ln 3)/(2t^2)$ proves the upper bound. In particular, a nonnegligible predictor advantage and a chain length linear in $n$ coexist with an exponential source-copy requirement. [Hoeffding](https://doi.org/10.1080/01621459.1963.10500830) · [MathProofs copy model, §4](https://github.com/Dugongue/MathProofs/blob/ccc18e0c219f9a381b20e7aaafd68868b02ad84e/HypotheticalPBQPCrossovers/Network.md)

## Verification and attribution

All eight results have written proofs. Results 1–4 instantiate named reductions. Result 5 connects lattice transference and covering bounds to the registered Delone interface. Result 6 uses a private-label experiment and a hybrid argument. Results 7–8 specialize the project’s commuting circuit boundary to a centered predictor. The Lean companion checks the two fidelity identities and the finite product inequality used in the copy lower bound in Lean 4.33.0. The independent transitive-axiom audit reported `propext`, `Classical.choice` and `Quot.sound`. The cryptographic reductions, geometric algorithms, entanglement proof and testing theorems are paper-level. Priority for the combinations has not been established. [Lean companion](Calibration.lean)
