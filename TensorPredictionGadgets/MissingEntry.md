# One missing entry in a planted matrix pencil

**Research draft for review.** This note identifies an equivalent prediction problem for the rare-slice approach to ordinary tensor comparison. The input is a single partially observed array. The hidden value is **one field element**, and the required advantage can be subexponentially small. We give both directions of the equivalence, together with an information bound and a limitation of sampling individual slices.

## 1. The experiment

Fix $k=\mathbb F_q$, $d=\lfloor\sqrt n\rfloor-s$ with $s$ as in [Rare slices](IncidenceGadget.md) and $m=d^2-4$. Assume $d\ge3$. Write an affine pencil
$$
     A(u)=A_0+\sum_{i=1}^{m-1}u_i A_i
       =\begin{pmatrix}C(u)&B(u)\\ E(u)&D(u)\end{pmatrix},
      \qquad C(u)\in k^{d\times d}.
$$
Each $A_i$ is square of side $n$. The following is a sampler, so testing the hypothesis does not require solving a search problem.

1. Draw $u$ uniformly in $k^{m-1}$. Draw all coefficients except $C_0$ independently uniformly, conditioning on $D(u)$ invertible. This conditioning can be done by drawing $D(u)$ uniformly invertible and solving for $D_0$.
2. Set
$$
       C_0=B(u)D(u)^{-1}E(u)-\sum_{i=1}^{m-1}u_i C_i .
$$
3. Hide $u$ and the bottom right entry $z$ of $C_0$. Reveal everything else in the coefficient array, including all the $C_i$ for $i>0$.

Can one predict $z$ with probability at least $1/q+q^{-o(n)}$ in $q^{o(n)}$ time? At $q=2$ this asks for one missing bit. The Schur complement vanishes, so $A(u)$ has nullity exactly $d$. The sampler is the independent uniform pencil conditioned at the chosen affine label on that nullity and the specified invertible block. Indeed given the block condition the nullity forces exactly the displayed value of $C_0$, originally uniform.

**Theorem.** The following tasks are equivalent up to polynomial factors in $n$ and inverse success or advantage, for fixed $q$. In each task take worst time $q^{o(n)}$ and success or advantage at least $q^{-o(n)}$.

* Predict $z$ from the punctured experiment of §1 with the specified advantage over $1/q$.
* Recover the **planted** $u$ from the same punctured experiment with the specified success probability.
* Recover the planted projective line in a uniform $m$-tuple of matrices conditioned at a hidden uniform projective line on nullity exactly $d$.
* Distinguish this last planted law from a uniform $m$-tuple with the specified absolute difference of acceptance probabilities.

The conversions are randomized and use a known lower bound on the advantage or success. By [Rare slices, §§1–4](IncidenceGadget.md) any one of these algorithms would give randomized all-target comparison outside raw source mass $q^{-\Omega(sn)}$, and deterministic exact listing with advice in subexponential mean time and in moments through $p\le c s$. This equivalence concerns the four tasks only. We do not infer their necessity for all possible comparison algorithms.

## 2. From prediction to recovery

The row $a=((C_i)_{dd})_{1\le i<m}$ is independent uniform even after fixing $u$ and the rest of the visible data. The missing scalar has form
$$
                         z=h-a u
$$
for $h=(B(u)D(u)^{-1}E(u))_{dd}$ independent of $a$. Rerun the predictor on the same visible data with this row replaced. For a nontrivial additive character $\chi$ and $\alpha\in k^\times$ consider
$$
                f_\alpha(a)=\mathbb E_{\rm coins}\chi(\alpha\,P(a)).
$$
Here $P(a)$ is the prediction and all other data are fixed. If global advantage is $\epsilon$, on at least an $\epsilon/2$ fraction of choices of the other sampled data including $u$, the conditional success over $a$ and coins is at least $1/q+\epsilon/2$. Character orthogonality then gives
$$
 \sum_{\alpha\ne0}\chi(-\alpha h)
             \mathbb E_a f_\alpha(a)\chi(\alpha a u)
                                       \ \ge\ q\epsilon/2 .
$$
Thus one Fourier frequency $-\alpha u$ has magnitude at least $\epsilon/2$ with the negative-sign transform convention. List heavy frequencies, rescale, and return a uniform list member, removing duplicates and allowing zero as a legitimate candidate.

We recall the bounded Fourier list procedure of [Prediction, §2](../TensorCubeRestrictions/Prediction.md). At threshold $\tau$ extend frequency prefixes one coordinate at a time. The squared mass of a prefix $w$ is
$$
  \mathbb E_{r,r',v} f(r,v)\overline{f(r',v)}
                          \chi(-w\cdot(r-r')) ,
$$
by averaging on a common uniform suffix and independent uniform prefixes. Estimate the real part using fresh independent samples of the two scores. With polynomially many samples at each node ensure error at most $\tau^2/4$ throughout with probability $.99$ by bounded concentration and a union bound over the capped tree. Keep estimates at least $\tau^2/2$ and cap each level at $4/\tau^2$ by Parseval. Abort on overflow. Approximation of fixed-field characters within a small fraction of this tolerance costs polynomially many bits. This takes $\operatorname{poly}_q(n,1/\tau)$ oracle calls and additional work, yielding planted recovery probability $\Omega_q(\epsilon^3)$ above.

Conversely, an inverter can resample $a$ independently before trying to recover $u$. Use the resulting guess to evaluate the missing entry with the **original** row, returning a fresh uniform scalar if the guessed block is singular. A correct guess always works. For an incorrect guess with invertible block the difference depends on a nonzero linear functional of the unused uniform row and so vanishes with probability exactly $1/q$. An inverter of success $\gamma$ therefore gives advantage $(1-1/q)\gamma$.

## 3. Changing presentations

An ordinary planted-line inverter applies to §1 after guessing the missing entry uniformly and making independent uniform changes in the three modes. Conditional on a correct guess, the label becomes a uniform projective line, the matrix there becomes uniform in its rank class by left-right transitivity, and the other basis slices remain independent uniform. The latter assertion follows by first using a basis beginning with $(1,u)$, in which only the first slice was conditioned. Undo the label change and normalize the first coordinate. This loses at most a factor $q$ in success.

In the reverse direction the uniform projective label has nonzero first coordinate with probability at least $1-1/q$. Given that, its normalized coordinates are $(1,u)$ for uniform $u$. For a uniform rank $n-d$ matrix the indicated block is invertible with probability at least $1/16$. Factor it as a product of independent uniform full-rank factors through dimension $n-d$. The bottom square part of the left factor and the right square part of the right factor are independently invertible with probabilities at least $1/4$ each, since invertibility already ensures full factor rank. Conditioned on both required events, puncturing gives exactly §1. The inverter need not know whether either event holds. This proves the search equivalence.

## 4. From one decision to the planted label

Let $P$ now be a distinguisher. On input pencil $A$ form the bounded score
$$
             f_A(v)=\mathbb E_{M,\mathrm{coins}}P(A+v\otimes M)
$$
for a label covector $v$ and fresh uniform matrix $M$. Conditional on the planted label $x$, if $v x=0$ the perturbation preserves the planted distribution. If $v x\ne0$ it gives an independent-law pencil, since it randomizes the conditioned slice completely and the other basis slices were independently uniform. These assertions average over the planted pencil.

Therefore the difference of the two conditional means of $f_A$, on $v x=0$ and $v x\ne0$, has absolute value at least $\epsilon/2$ for at least an $\epsilon/2$ fraction of planted pairs when the original distinguishing gap is $\epsilon$. Indeed the expectation of the signed difference has magnitude $\epsilon$.

The mean on $v x=0$ minus the unrestricted mean is the sum of Fourier coefficients at the $q-1$ nonzero multiples of $x$. Thus §2 at threshold $\epsilon/(2q)$ recovers the line with probability $\Omega_q(\epsilon^3)$ by choosing from the list. The procedure does not use $x$.

Conversely accept when the output of a planted inverter passes the nullity check. Write $W$ for the number of marked projective labels and $\lambda=\mathbb E_{\rm uniform}W\le1/4$ as in [Rare slices, §1](IncidenceGadget.md). The planted density relative to uniform is $W/\lambda$. On acceptance $W\ge1$, so the uniform acceptance probability is at most $\lambda$ times planted acceptance. The gap is at least $3/4$ times planted inversion success. This completes the equivalence. Uniform finite sampling throughout can be capped to lose an arbitrarily small fraction of the success bounds at polynomial cost by rejection sampling. $\square$

## 5. Information and the sampling obstruction

Even without a fast algorithm there is a substantial prediction signal. Search all affine labels with invertible lower block satisfying the $d^2-1$ revealed equations in §1. Any other fixed label has an independent uniform slice conditional on the planted one, so the probability of satisfying these visible constraints with invertible block is at most $q^{-(d^2-1)}$. The constraints use no missing entry. A union bound over $q^{d^2-5}$ labels gives uniqueness except on probability at most $q^{-4}$. Thus exhaustive prediction attains success at least $1-q^{-4}$. Its exponential cost is the unresolved part.

For an ordinary planted pencil, a fixed $r$-dimensional label subspace sees an exact mixture of independent and smaller planted laws. The planted weight is $(q^r-1)/(q^m-1)$, the chance the hidden line is inside. Outside, conditioning leaves the restriction uniform. This bounds every fixed-subspace test even with unlimited processing. At $r=1$, testing the first matrix for nullity $d$ has gap $(1-p)/L$, where $p$ is the single-matrix probability and $L=(q^m-1)/(q-1)$.

More generally a procedure receiving only answers to individual nullity-$d$ bit queries, chosen adaptively, has advantage at most $t(2p+1/L)$ after $t$ queries. Fix the coins and follow the all-negative path. A divergence from it requires a mark among its fixed queried lines, under either law, so apply the two union bounds. Here $p=\Theta_q(1/L)$, and constant advantage needs order $L$ queries. These observations concern the indicated access models. They leave open direct algebraic processing of the visible pencil.
