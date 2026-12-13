# From a weak restriction test to almost every source by random extension

**Research draft for review.** Work over a fixed finite field $k=\mathbb F_q$ with ordinary trilinear forms, three distinguished modes and independent basis changes. We use the planted box experiment from [Comparing ordinary cubes by detecting a small random restriction](../TensorCubeRestrictions/Restriction.md). At ambient side $N$ the large input $T$ is uniform, and the small input is either its restriction to three independent uniform injective frames of sizes $a,b,c$ or a fresh independent uniform array of that format. No frames are shown.

**Theorem 1.** Suppose that at $N=2n$ a bit test costs at most $T_0$ time, with absolute difference of acceptance probabilities at least a known $\epsilon=q^{-o(n)}$. Assume
$$
                        a=o(n),\qquad a\le b,c\le n .
$$
Then comparison of unmarked ordinary cubes of side $n$ admits the following algorithms with time parameter
$$
          R=q^{O_q(a+\sqrt n)}\operatorname{poly}_q(n,1/\epsilon)(1+T_0).
$$

* A uniform randomized reduction with time at most $R$ returns only verified transporters. Except on an invariant source set of probability at most $q^{-n+o(n)}$, in **every presentation against every target** it lists the entire transporter without repetition with probability at least $1-q^{-10n^3}$ per pair.
* With advice of length at most $R$ after enlarging the polynomial, a deterministic algorithm lists the full transporter exactly on **every** pair. For uniform source the expected time, maximized over presentations and targets before averaging, is at most $R$. The same holds for the root mean square time.

In particular a uniform test family of subexponential cost and inverse subexponential advantage for balanced boxes of side $\lceil5\sqrt N\rceil$ suffices for subexponential randomized comparison on almost every source and for exact subexponential mean time with advice. The test is used at twice the side of the comparison problem. We also give a transfer between testing experiments in §4.

The result is conditional. We do not construct the weak test or a uniform exact replacement for the advice. The proof uses the one-row perturbation idea of the restriction study. A random extension gives concentration for **arbitrary** bounded marked scores, so a global gap is enough.

## 1. Two averaging inequalities

For an injection triple $J$ into larger spaces write $J^*X$ for restriction of a form $X$. All norms and variances below use uniform probability. We use the ordinary orthonormal basis of additive characters indexed by tensors in the dual of the coefficient space. Each frequency has three mode supports, the images of its flattenings. It lies in a product of three subspaces exactly when each support lies in the corresponding subspace. In particular all three supports of a nonzero frequency are nonzero.

**Restriction.** For a function $f$ on arrays of format $a_1,a_2,a_3$, take independent uniform injections $E$ into spaces of sizes $d_i\ge a_i$. For a uniform array $X$ of the larger format,
$$
       \operatorname{Var}_X\mathbb E_E f(E^*X)
       \le \prod_{i=1}^3\frac{q^{a_i}-1}{q^{d_i}-1}
                                      \operatorname{Var}(f).       \tag{1}
$$
Indeed, for each fixed $E$, the nonconstant part of the pullback has the original variance and Fourier support within the product of the frame images. At any fixed nonzero frequency the probability of inclusion is at most the displayed product, by requiring one fixed nonzero vector in each mode support to be included. Cauchy–Schwarz at that frequency bounds the square of the average coefficient by the inclusion probability times its mean squared magnitude. Sum and use Parseval. Each factor is at most $q^{a_i-d_i}$.

**Extension.** Let $\phi(T,U)$ be any real score of absolute value at most one on a cube of side $N$ with three injective frames $U$ of dimensions $(a,b,c)$. Given a cube $A$ of side $n\le N$, take independent uniform frames $E$ of these dimensions inside the old spaces and independent uniform injections $J$ of the old spaces into the new ones. Draw $T$ uniformly conditional on $J^*T=A$. Put
$$
                m(A)=\mathbb E_{E,J,T\mid A}\phi(T,JE).
$$
Then $m$ is invariant under all old basis changes. For uniform $A$,
$$
 \mathbb E m=\mathbb E_{T,U}\phi(T,U),\qquad
 \operatorname{Var}m\le
   \left(q^{-(N-n)/2}+q^{-(3n-a-b-c)/2}\right)^2,                 \tag{2}
$$
where $T,U$ on the right are independent uniform. The mean identity follows by sampling $T$ first and setting $A=J^*T$.

To prove the variance bound split
$$
  \phi(T,U)=f_U(U^*T)+z_U(T),\qquad
  f_U(C)=\mathbb E[\phi(T,U)\mid U^*T=C,U].
$$
The first term contributes $\mathbb E_E f(E^*A)$ with $f=\mathbb E_U f_U$, since given any $E$, $JE$ is a uniform frame. Use (1). For the second term Jensen bounds its squared norm by the mean over $E,J$ of
$$
             \|\mathbb E[z_{JE}(T)\mid J^*T]\|_2^2 .
$$
For these fixed maps conditional expectation retains precisely the frequencies supported within the product of the three images of $J$. But $z_U$ has no frequencies supported within the product of the images of $U$, by its definition. Conditional on $U=JE$ and on $E$, the old images are independent uniform $n$-spaces containing the respective frame images. For any frequency of $z_U$ at least one mode has a support vector outside its frame. Its chance to be retained in that mode is at most
$$
                 \frac{q^{n-a_i}-1}{q^{N-a_i}-1}\le q^{-(N-n)}
$$
by passing to the quotient, where $a_i$ denotes the frame size in that mode. A mode filling the entire new space cannot be the selected mode. Summing over frequencies for this fixed $U$ costs at most $q^{-(N-n)}$, since $\|z_U\|_2^2\le1$. The triangle inequality proves (2).

The spectral split uses the **marked** frame. Conditioning only on the large tensor would lose control of a test depending entirely on the small restriction.

## 2. Applying extension to a hidden signal

We spell out how the hidden frame is used only for analysis and for self-tests. Write $B=gA$ when $B(g_1x,g_2y,g_3z)=A(x,y,z)$, and let $P(T,C)$ denote acceptance probability. Put
$$
                     l=a+\lceil\log_q(8/\epsilon)\rceil .
$$
For uniform $T,U$, set $C=U^*T$, choose $i$ uniformly from zero through $l-1$ and add to $T$ the sum of $i$ independent tensors $u_j\otimes D_j$, with $u_j$ a uniform row on the first mode and $D_j$ a uniform square matrix of side $N$. Write $T'$ for the result. At a row $u$ consider
$$
                   F(u)=\mathbb E_D P(T'+u\otimes D,C).
$$
Let $\phi(T,U)$ be the average over $i$ and initial noise of
$$
             d=\mathbb E_{u: \,uU_1=0}F(u)-\mathbb E_u F(u).
$$
Then $|\phi|\le1$ and
$$
                   |\mathbb E\phi|\ge 7\epsilon/(8l).             \tag{3}
$$
For fixed frames, adding independent noise vanishing on the frame preserves the joint law of $(T,C)$. Thus the first expectation averaged on the uniform input equals the acceptance rate after $i$ unrestricted additions, while the second gives the rate after $i+1$. The sum telescopes. At $l$ steps the rows restricted to the first frame span its dual except with probability at most $q^{a-l}$ by a union bound on kernel vectors. Given the rows on this event, the noise on the box is uniform, since the restrictions of the independent $D_j$ are uniform. The final uniform large tensor is independent of the noise, so its old restriction is an independent uniform small tensor. This proves (3).

For a positive comparison fix any transporter $g$. Draw $E$ on the source and set $C=E^*A$. Independently draw $J$ on the target and extend $B$ uniformly to $T$ with $J^*T=B$. This is efficient by basis completion and filling all unconstrained entries with fresh symbols. The hidden frame is $U=JgE$ and indeed $U^*T=C$. In the analysis $Jg$ is itself uniform and $(Jg)^*T=A$. Thus the expected contrast on each fixed positive pair equals exactly $m(A)$ of (2), for **every** chosen $g$. The computation of $F$ never uses $U$.

By (2) and (3), at $N=2n$,
$$
 \Pr_A\{|m(A)|<\epsilon/(2l)\}
     \le O\big((l/\epsilon)^2(q^{-n}+q^{-3n+a+b+c})\big)
     \le q^{-n+o(n)} .                                          \tag{4}
$$
This is the gain over constant source coverage. It works with arbitrary signed conditional advantages of the original test.

## 3. Recovery, verification and exact completion

Here are details of the decoding and advice steps, following [the planted prediction argument](../TensorCubeRestrictions/Prediction.md) and [the cube record estimates](../TensorMeanTime/Cubes.md), abbreviated C.

Put $\delta=\epsilon/(4l)$. If $|m(A)|\ge\delta$, a fresh trial as above has $|d|\ge\delta/2$ with probability at least $\delta/2$ for each fixed transporter. Under the normalized additive Fourier transform on rows, $d$ is the sum of the nonzero Fourier coefficients of $F$ indexed by vectors in the first frame image $\operatorname{im}U_1$. This is character orthogonality on the annihilator. Some such coefficient has magnitude at least $\tau=(\delta/2)q^{-a}$.

List all coefficients of magnitude at least $\tau$ with success probability at least $9/10$ by the prefix procedure in §2 of the prediction argument. For clarity, the squared mass below a frequency prefix $v$ is
$$
      \mathbb E_{x,x',y}F(x,y)F(x',y)\chi((x-x')v),
$$
with independent prefixes $x,x'$ and shared uniform tail $y$, using a fixed nontrivial additive character. Use the real part and independent bounded samples of the two values with fresh final noise and test coins. Expand retained prefixes by all $q$ symbols, with threshold $\tau^2/2$ and absolute estimation error below $\tau^2/4$. Bounded-variable concentration and a union bound over at most $Nq\lceil4/\tau^2\rceil$ attempts suffice using $\operatorname{poly}_q(N,1/\tau)$ samples. Abort if a level exceeds $4/\tau^2$ retained prefixes. Parseval excludes this on good estimates. The initial noise, $C,T'$ and $J$ are fixed throughout one decoding trial.

Discard zero and frequencies outside $\operatorname{im}J_1$. Pull back each remaining frequency through $J_1$ to a target point and compare with all projective points of $\operatorname{im}E_1$ on the **original** source and target. For a correct frequency one of these pairs corresponds under $g_1$. Use C §§1–3, first round, to compare one successful pointed source record with all target occurrences, and verify each recovered map on the entire original pair. With $D=1$ the record caps give $q^{O_q(\sqrt n)}\operatorname{poly}_q(n)$ time per match attempt, even against an arbitrary target. Sort to remove repetitions.

Let $\beta(A)$ be the fraction of source points with no usable record, including noninjectivity as failure. By the pointed estimate in §3 of the prediction argument, except with probability $O_q(q^{-3n})$ this fraction is $q^{-\Omega(n)}$, invariantly. If $\beta\le\delta q^{-a}/16$, the random frame contains any such point with probability at most $\delta/16$. Subtract this before applying the Fourier success guarantee. On sources satisfying this and $|m|\ge\delta$, each particular transporter is therefore recovered with probability at least $\delta/4$ per trial. Independent repetition $O_q(n^3/\delta)$ times makes the failure probability below $q^{-12n^3}$ even after accounting for all $q^{3n^2}$ possible maps. Random choices can use rejection with bounded attempts as in the prediction argument. Each draw has constant acceptance probability, and polynomially many attempts per draw suffice to make the total truncation error below $q^{-12n^3}$ over the subexponentially many sampler calls. The test itself has its stipulated worst-case resource bound. Together with (4) this proves the first assertion.

**Exact advice.** Estimate $m(A)$ on a self-pair, where $g$ can be taken as the identity and the full frame $JE$ is known. The two expectations defining $d$ can now both be sampled. Estimate $\beta$ on random points. Use errors at most $\delta/4$ and $\delta q^{-a}/128$ respectively, and approve when
$$
             |\widehat m|\ge 3\delta/2,\qquad
             \widehat\beta\le\delta q^{-a}/32.
$$
With $\operatorname{poly}_q(n,1/\delta,q^a)$ samples all estimates on a given input are accurate except with probability below $q^{-10n^3}$. A union bound over all ordered pairs fixes tapes simultaneously giving these accuracies and successful decoding on every eligible positive pair. All approved inputs are eligible. If $|m|\ge 2\delta$ and $\beta\le\delta q^{-a}/64$, every presentation is approved. The tapes fit the stated resource bound. On any declined source call C's total deterministic listing routine at its square-root endpoint.

The invariant event containing all possible declines has probability $\eta\le q^{-n+o(n)}$. If $T_C$ is the running time of that routine maximized over presentations and targets, C gives $\|T_C\|_p\le q^{n/2+O_q(\sqrt n)}$ at $p=\lfloor c_0\sqrt n\rfloor$ for small $c_0>0$. The root mean square contribution of declines is at most
$$
                 \eta^{1/2-1/p}\|T_C\|_p .
$$
More explicitly (4) gives $\eta\le O_q((l/\epsilon)^2q^{-n+a}+q^{-3n})$, so this contribution fits $R$. Exactness holds even on the rare sources where the fallback is slow. Bounded dimensions can use exhaustive search. This proves Theorem 1. $\square$

## 4. Amplifying the test itself by changing both formats

Here is another consequence of the same inequalities. It concerns testing alone, without pointed records or advice. In this section no size is required to be sublinear.

**Theorem 2.** Suppose the original test has absolute gap $\epsilon$ at ambient side $N$ and box dimensions $a_i$. Choose new dimensions
$$
            a_i\le d_i\le n\le N,\qquad
            s=N-n,\qquad t=\sum_i(d_i-a_i).
$$
There is a uniform reduction for distinguishing a planted box of sizes $d_i$ in a cube of side $n$ from independence. On each law its error probability is at most
$$
             O(\epsilon^{-2}(q^{-s}+q^{-t}))+\xi
$$
for any $0<\xi<1/2$. It costs $\operatorname{poly}_q(N,1/\epsilon,\log(1/\xi))(1+T_0)$. In particular, to achieve error $O(q^{-\lambda})$ it suffices that **both** $s$ and $t$ are at least $\lambda+2\log_q(1/\epsilon)$ and that $\xi\le q^{-\lambda}$. The extra box dimensions can all be in one mode.

**Proof.** On input $A,D$ draw a uniform old-to-new injection triple $J$ and a uniform extension $T$ as before. Independently draw uniform $a_i$-frames $E$ inside the $d_i$-spaces. Use $P(T,E^*D)$ as a sample. Write $v(A,D)$ for its conditional expectation. Its means under the two experiments equal the corresponding original acceptance probabilities. Indeed in the planted case $D=H^*A$ for a uniform frame $H$, and $JHE$ is uniform and independent of $T$ in the unconditional experiment. Under independence the fresh subrestriction is uniform and independent of the extension. In particular even a single call transfers the original gap exactly.

Put $f(C)=\mathbb E_T P(T,C)$ for uniform $T$ and independent fixed $C$. On the independent experiment, given $D,E$ subtract $f(E^*D)$ from the score. This leaves a function of $T$ with no constant frequency. Each remaining frequency survives conditioning on $J^*T$ with probability at most $q^{-s}$ over $J$. Jensen and Parseval as in (2) bound the residual contribution to the norm by $q^{-s/2}$. The term $\mathbb E_E f(E^*D)$ has standard deviation at most $q^{-t/2}$ by (1).

For the planted experiment define instead
$$
                    f_U(C)=\mathbb E[P(T,C)\mid U^*T=C]
$$
with $T$ uniform and $U$ fixed. On the planted input $U=JHE$. For fixed $H,E$ and conditional on $U$, the images of $J$ are uniform spaces containing the three frames, so the residual from subtracting $f_U(U^*T)$ has the same $q^{-s/2}$ norm bound by the marked argument in (2). This holds also after averaging $E$ by Jensen. The remaining term after averaging $J,E$ is
$$
                \mathbb E_E \overline f(E^*D),\qquad
                \overline f(C)=\mathbb E_U f_U(C),
$$
since $U$ is uniform given $H,E$. Again $D$ is marginally uniform and (1) bounds the standard deviation by $q^{-t/2}$. Both laws therefore give variance at most $2(q^{-s}+q^{-t})$ for $v(A,D)$.

Estimate the two original acceptance probabilities by simulating the experiments, and estimate $v$ by fresh draws conditional on the given input. Accuracy $\epsilon/8$ in all three estimates with failure probability at most $\xi$ costs $O(\epsilon^{-2}\log(1/\xi))$ repetitions, with the same bounded sampling convention as before. Choose the closer estimated original rate. Whenever $v$ is within $\epsilon/8$ of its corresponding mean and all estimates succeed, this choice is correct. Apply Chebyshev to finish. $\square$

For a balanced test family at side $\lceil5\sqrt N\rceil$ and gap $q^{-o(\sqrt N)}$, one can choose ambient slack and box slack both $o(\sqrt n)$ but growing faster than $\log_q(1/\epsilon)$. This gives vanishing error at box side $(5+o(1))\sqrt n$. For Theorem 1 no extra room inside the small array is needed, since the comparison algorithm can itself draw fresh source frames.
