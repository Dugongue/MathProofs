# Amplifying a noisy binary matching parity by tensor perturbations

**Research draft.** We prove a small-set estimate for the ordinary three-tensor action over every fixed finite field. In characteristic two, alternating multilinearity lets us use this estimate to correct a predictor of matching parity with a small **constant** raw error rate. Errors may be unflagged and concentrated on particular inputs. This yields a conditional route to exact all-target tensor comparison.

Let $G=\mathrm{GL}_n(q)^3$ act independently in the three modes. A raw cube is uniform in the $n^3$ entries. For a binary cube $A$ let
$$
 D(A)=\sum_{\sigma,\pi\in S_n}\prod_i A_{i,\sigma(i),\pi(i)}\in\mathbb F_2.
$$
The action preserves $D$ because this form is alternating multilinear in the slices of **each** mode. For two equal slices the matching terms cancel by exchanging their two assignments. Each invertible binary basis change has determinant one.

**Theorem 1.** For an absolute constant $\epsilon_0>0$, suppose a predictor of $D$ has error at most $\epsilon_0$ over a raw cube and its own coins. Assume worst time $T$ and at most $R$ random bits.

* There is a uniform randomized predictor of raw error at most $2^{-0.7n}$ for sufficiently large $n$. Its time is $(1+T)2^{O(n^{2/3})}$ and its random bit count is polynomial in $n+R$.
* With the pointed-record and fallback results used in [the binary parity reduction](../TensorCubeRestrictions/CubeAlgebra.md), deterministic exact listing of all binary cube isomorphisms is possible with advice polynomial in $n+R$, in mean time $(1+T)2^{O(n^{2/3})}$. The maximum over all source presentations and arbitrary targets is taken **inside** the expectation. The same predictor hypotheses suffice for uniform randomized comparison, with exponentially small error on a $1-2^{-\Omega(n)}$ fraction of source orbits measured by raw input mass.

In particular a deterministic subexponential predictor with sufficiently small constant error suffices for the exact result with polynomial advice. A known raw **mean** time bound can replace $T$ by truncation, assuming initial error at most $\epsilon_0/2$ and increasing the bound by a fixed factor. This note does not construct such a predictor. No assertion about arbitrary positive correlation is required for the theorem.

## 1. Three independent perturbations

For $i=1,2,3$, add an independent tensor $x\otimes M$ with a uniform vector $x$ in mode $i$ and a uniform matrix $M$ in the other modes. Include zero choices. Denote the averaging operator for all three additions by $K$.

**Theorem 2.** Fix $q$. If $0\le f\le1$ is $G$-invariant and $\mathbb E f=\alpha$, then for $1\le k\le n/4$,
$$
  \|Kf\|_2^2\ \le\
   q^{-2k}\alpha+q^{Ck^3}\big(\alpha^{3/2}+q^{-n}\big)                 \tag{1}
$$
for a constant $C$. In particular for $\alpha\le q^{-s}$ with $s_0\le s\le 3n/4$,
$$
                         \|Kf\|_2^2\le q^{-s-cs^{1/3}}.              \tag{2}
$$
Here $s_0,c>0$ depend only on $q$. Choose $k=\lfloor a s^{1/3}\rfloor$ with $a>0$ sufficiently small in (1).

Use a nontrivial additive character $\chi$ of the field and the characters $\chi_T(A)=\chi(\langle T,A\rangle)$ indexed by tensors in the dual cube. For a frequency $T$ its minimal mode supports are the spans of its fibers, of dimensions $r_1,r_2,r_3$. Write $d=r_1+r_2+r_3$. Averaging over the matrix first in a mode-$i$ perturbation leaves the indicator that the vector annihilates the corresponding support. Hence $K$ has eigenvalue $q^{-d}$. Parseval bounds the contribution of $d\ge k$ by the first term of (1).

For $d<k$, the number of orbits is at most $q^{O(k^3)}$, by specifying the three dimensions and a core tensor on their product. For such an orbit $\mathcal O$ we have
$$
   q^{nd-O(d^2)}\le|\mathcal O|\le q^{nd}.
$$
Indeed independent injections of the three supports suffice, and already varying the support spaces as graphs gives the lower bound. The normalized sum
$$
                 Z_{\mathcal O}=|\mathcal O|^{-1/2}
                         \sum_{T\in\mathcal O}\chi_T
$$
is of norm one. By invariance the squared Fourier mass of $f$ on this orbit equals $|\langle f,Z_{\mathcal O}\rangle|^2$. We bound this coefficient in two cases.

## 2. The fourth moment when mode supports are balanced

Write the minimal supports of an orbit representative as $V_i$. We say the representative is **unbalanced** if there are subspaces
$$
                  H_i\subseteq J_i\subseteq V_i^*
$$
such that contracting $T$ with any member of $H_i$ and any member of $J_j$ gives zero for all ordered pairs $i\ne j$, and
$$
               h=\sum_i\dim H_i > e=\sum_i\operatorname{codim} J_i .
$$
All other representatives are called balanced. The definition is invariant under basis changes.

Suppose the orbit is balanced and $T_1-T_2+T_3-T_4=0$ in this orbit. For each position $a$ and mode $i$, let $P_i$ be the restrictions to the support of $T_a$ of ambient covectors vanishing on all earlier supports in mode $i$. Let $Q_i$ use the later supports instead. Their dimensions are the forward and reverse increments in span dimension at this position. Contracting the relation with lifts of $P_i,Q_j$ kills all terms except possibly $T_a$ whenever $i\ne j$. Thus $T_a(P_i,Q_j,*)=0$ in the indicated modes.

Put $H_i=P_i\cap Q_i$, $J_i=P_i+Q_i$. These satisfy the vanishing condition in both orders. Balance gives
$$
              \sum_i(\dim P_i+\dim Q_i)\le d.
$$
Summing over the four positions and using telescoping in both orders proves that the **sum across modes** of dimensions of the three joint supports is at most $2d$. A single mode can exceed twice its individual support dimension.

There are at most $q^{2nd+O(d^2)}$ such quadruples. Specify bases of the three joint supports, then specify four injections of each original mode support into its joint support. The representative itself is fixed. Character orthogonality now gives
$$
               \mathbb E |Z_{\mathcal O}|^4\le q^{O(d^2)}.
$$
Hölder bounds the squared coefficient by $q^{O(d^2)}\alpha^{3/2}$. This also covers the zero orbit.

## 3. The first absolute moment in the unbalanced case

We show
$$
                   \mathbb E|Z_{\mathcal O}|\le q^{-n/2+O(d^2)}.       \tag{3}
$$
This uses cancellation over frames. A direct fourth moment argument can fail for these orbits.

Use an adapted decomposition $V_i=E_i\oplus U_i\oplus L_i$ where $E_i=J_i^\perp$ and $E_i\oplus U_i=H_i^\perp$. Write $e_i,u_i,h_i$ for these dimensions and $u=\sum_i u_i=d-e-h$. In fixed bases the tensor has the form
$$
         T=T_0+\sum_{i,a}\ell_{ia}\otimes M_{ia},                    \tag{4}
$$
where $T_0$ is supported on the $E_i\oplus U_i$, the $\ell_{ia}$ are the $L_i$ basis vectors and $M_{ia}$ are supported on the two other $E$ spaces. This follows directly from the two-mode vanishing condition. For each $i$ the $M_{ia}$ are independent, and the slices in $U_i$ of $T_0$ are independent modulo their span. Both statements follow from minimality of the original supports, since the $U_i$ slices equal the corresponding slices of $T$.

A uniform orbit member results from uniform independent injections of the three $V_i$ into ambient $n$-spaces. Hold the $E_i$ frames fixed and average first over extensions to $E_i\oplus U_i$, then over assignments to $L_i$. Write $W_i$ for the frame span of $E_i\oplus U_i$ in the ambient space, and use the same letters for the embedded $E_i,M_{ia}$. We justify the following estimate for the **unnormalized mean character**, uniformly for the fixed $E$ frames,
$$
   \mathbb E_A\left|\mathbb E_{U,L}\chi_{T_{\rm embedded}}(A)\right|
                    \le q^{-nh-nu/2+O(d^2)}.                       \tag{5}
$$

### Removing injectivity in the last frames

For a fixed $U$ extension, let $B_i$ be unrestricted uniform linear assignments of the $L_i$ frames. Injectivity modulo $W_i$ has probability bounded below by a positive field constant, independent of the frame choice, by sequentially exposing columns. Impose this event by expanding
$$
    {\bf1}[\ker(B_i\bmod W_i)=0]
     =\sum_{S_i\le\ker(B_i\bmod W_i)}
              (-1)^{b_i}q^{\binom{b_i}2},\qquad b_i=\dim S_i .
$$
For a kernel of dimension $m$ the sum equals $\prod_{j=0}^{m-1}(1-q^j)$ by expanding the product, using the recurrence for subspace counts obtained by intersection with a hyperplane. There are $q^{O(d^2)}$ terms and their coefficients have the same bound.

Choose bases of $L_i$ adapted to $S_i$ and use the corresponding new slices $M_{ia}$ in (4). Fix the assignments of the first $b_i$ vectors in the $W_i$ frame by specifying their coefficients there. This costs $q^{O(d^2)}$ choices, each of probability $q^{-bn}$ for $b=\sum b_i$. The remaining $h-b$ unrestricted images enter (4) linearly. Averaging their characters imposes on $A$ orthogonality to the subspace
$$
             N=\sum_i (\text{ambient mode }i)
                      \otimes\langle M_{ia}:a>b_i\rangle .
$$
This space depends only on the fixed $E$ frames and the chosen subspaces in the expansion. It has dimension at least $n(h-b)-O(d^2)$ by using just the complements to the $E_i$ in the ambient modes, giving disjoint coordinate blocks. Hence the indicator costs at most $q^{-n(h-b)+O(d^2)}$ in expectation.

### Retaining cancellation in the middle frames

After fixing the preceding choices let $F(U)$ be the embedded $T_0$ plus the assigned terms for $a\le b_i$. Conditional on $A\in N^\perp$, orthogonality gives
$$
 \mathbb E_A\left|\mathbb E_U\chi_{F(U)}(A)\right|^2
                 =\Pr_{U,U'}[F(U)-F(U')\in N].
$$
We claim membership implies $W_i=W'_i$ for each $i$. Contract in mode $i$ by any ambient covector vanishing on $W'_i$. It kills $F(U')$ and all terms in $N$ with free leg in another mode because those terms have their mode-$i$ leg in $E_i$. The result on $F(U)$ must therefore lie in the full span of the $M_{ia}$. The assigned terms contribute only in that span. Independence of the $U_i$ slices modulo this span forces the covector to vanish on the entire $U_i$ frame of the first extension. Thus $W_i\subseteq W'_i$ and dimensions agree.

For fixed $U$, independent uniform extensions $U'$ have this coincidence with probability at most $q^{-nu+O(d^2)}$, by counting the $u_i$-spaces modulo $E_i$ in each mode. Cauchy–Schwarz now gives the factor $q^{-nu/2+O(d^2)}$ in conditional first absolute moment. Multiplying by the two costs above and summing proves (5). The argument takes absolute values **after averaging the middle frames**, which is needed when $u$ is large.

Finally multiply by $\sqrt{|\mathcal O|}\le q^{nd/2}$. The exponent in (5) becomes $-n(h-e)/2+O(d^2)$, proving (3). Since $|f|\le1$, the squared coefficient on this orbit is at most $q^{-n+O(d^2)}$. Combining both cases over the low orbits proves Theorem 2.

## 4. Local correction for binary parity

A basic identity is
$$
 D(A)=D(A+x\otimes B)+D(A+x\otimes C)+D(A+x\otimes(B+C)).            \tag{6}
$$
For fixed $x$, the dependence on the matrix perturbation is affine. In the slice expansion any two perturbed slices are proportional and have zero contribution. This argument works in every mode. Take independent $x_i,B_i,C_i$ in the three modes, with each uniform in its own space. Apply (6) successively. The resulting 27 queries each have marginal law $K$ from $A$ and their binary sum is exactly $D(A)$. They need not be independent.

Set $\tau=1/1000$. For a predictor $P_j$ let $\mathcal B_j$ be the inputs where its coin error is greater than $\tau$. We enforce invariance of this set by first applying an independent uniform change of bases to the input at each top-level call of $P_j$, including $P_0$. Bounded exact sampling on the success branch suffices. Try a constant number of independent raw matrices per mode and take the first invertible one, returning zero if any mode fails. The success probability of each raw draw is bounded below by an absolute constant, so the failure probability can be made at most any fixed $\rho>0$. On failure the error indicator is invariant as well. The starting bad density is at most $(\epsilon_0+\rho)/\tau$. Choose both constants sufficiently small that it is at most $2^{-s_0}$ and $\rho\le \tau/4$, enlarging $s_0$ as needed below.

For the next level take a majority of a sufficiently large constant odd number of trials, each using the sum of the preceding predictor's 27 answers. If
$$
                 K{\bf1}_{\mathcal B_j}(A)\le\tau ,
$$
a single trial has error at most $54\tau$ by a union bound. This condition holds on the whole orbit if it holds at $A$, since the noise commutes with $G$. Consequently, with independent trials or the sampler below, majority error is below $\tau/2$ before allowing for failure of outer basis sampling. Hence
$$
   \Pr(\mathcal B_{j+1})\le\tau^{-2}
                          \|K{\bf1}_{\mathcal B_j}\|_2^2.
$$
By (2), a density bound $2^{-s}$ improves to $2^{-s-c's^{1/3}}$ up to $s=3n/4$, for an absolute $c'>0$ and sufficiently large $s_0$. A deterministic schedule of $O(n^{2/3})$ levels suffices. For instance the steps to double $s$ from $s_*$ are at most $1+O(s_*^{2/3})$ and these costs form a geometric sum. Once density is below $2^{-3n/4}$ it stays so by the same estimate at $s=3n/4$.

Finally take an independent majority of $O(n)$ runs to reduce coin error outside the last bad set to at most $2^{-n}$. This follows by bounding the probability of at least half the trials failing by $2^m\tau^{m/2}$ for $m$ trials. The raw error is at most $2^{-3n/4}+2^{-n}$ as claimed.

### Keeping the random tape short

Here are details to obtain the stated polynomial randomness. Within each of the 27-query trials use a single common child tape, independent of the perturbations. It gives each child the required marginal, sufficient for the union bound. Between the $m$ majority trials at a level we need only small pairwise covariance.

For a trial tape of length $a$, take a common uniform string $U$ and use $U+S_j$ for each trial, where the $S_j$ are independent copies of a distribution whose nonconstant binary character biases have magnitude at most $\eta$. Choose a binary extension field of cardinality between $2a/\eta$ and $4a/\eta$, two independent uniform elements $v,w$ and any nonzero binary linear functional $\lambda$ on the field. Use
$$
                       S=(\lambda(wv^i))_{0\le i<a}.
$$
For a nonempty set of indices, the corresponding sum of powers is a nonzero polynomial of degree below $a$. Outside its roots averaging in $w$ gives character mean zero. This proves the bias bound. Field construction takes polynomial time in $a$ at fixed $\eta$, even by testing all monic polynomials for divisibility by polynomials through half their degree.

For an indicator $F$ of one trial's error, conditional independence given $U$ gives pairwise covariance $\operatorname{Var}_U\mathbb E_S F(U+S)\le\eta^2$ by Parseval. Thus the variance of the mean is at most $1/m+\eta^2$. Take $m$ large and $\eta$ small absolute constants so Chebyshev gives majority error at most $\tau/2$ for expectation at most $54\tau$. This argument holds conditionally on the presented cube and the successful outer basis choice.

The tape length at a level is the preceding length plus $O(n^2)$ perturbation and basis bits and $O(\log(a+2))$ shift bits, with absolute constants. Over $O(n^{2/3})$ levels, including the independent final majority, the total is polynomial in $n+R$. Time for the constant branching recursion is $2^{O(n^{2/3})}$ times the predictor cost and polynomial tape overhead. To justify linear dependence on $1+T$ even for long tapes, one may use independent coins throughout when $R$ is large enough that the whole recursion tree has polynomially many nodes in $n+R$. Otherwise $R\le2^{O(n^{2/3})}$, so all polynomial tape overhead is absorbed. As usual only bits that the time bound allows reading need be supplied.

## 5. Exact comparison despite undetected errors

We detail this step because an erroneous predictor cannot by itself certify a negative answer. We use the following earlier results from [the binary parity reduction, §§1–2](../TensorCubeRestrictions/CubeAlgebra.md) and [the cube comparison estimates](../TensorMeanTime/Cubes.md).

1. For first-mode labels $x$ put $A(x)=\sum x_iA_i$. The marked vector
   $v(A)=\sum_x x\det A(x)$ is equivariant under the induced label maps and vanishes with probability $O(2^{-n})$. It is computable with $O(n^4)$ queries to $D$, each a fixed invertible linear transformation of the raw array.
2. At every nonzero mark simultaneously, except on an invariant source event of probability $2^{-n+O(\sqrt n)}$, a complete source record is available. Its success can be tested. On success it gives all transporters to a specified target mark in $2^{O(\sqrt n)}$ time, allowing arbitrary targets and including verification and duplicate removal.
3. Exact total comparison has a fallback with second moment norm $2^{n/2+O(\sqrt n)}$ and fourth moment norm at most the same bound, for time maximized over source presentations and targets.

For clarity, the query identity in item 1 follows by retaining the degree-$n$ monomials of $\det A(x)$ involving every variable other than possibly $x_c$ to compute $v_c$. The squarefree contribution is $D$. For a repeated slice $j\ne c$ and omitted slice $c$, split its two uses onto rows $i<l$ by projections $P_i,P_l$. The contribution for this row pair is $D$ with the $j,c$ slices replaced by $P_iA_j,P_lA_j$. By multilinearity this is the sum of four values with those slices replaced by
$$
              (U A_j,\ A_c+\epsilon P_l A_j),
      \quad U\in\{S,S+P_i\},\qquad\epsilon\in\{0,1\},
$$
where $S$ swaps rows $i,l$. Both choices of $U$ are invertible. Each query preserves the raw uniform distribution, so using the amplified predictor gives a candidate vector with raw error $O(n^4)2^{-0.7n}$.

On a cube $A$, randomly present it by a fresh uniform change of bases, compute this candidate and transport it back. Output zero on basis-sampling failure, which can be reduced to probability $2^{-n}$ with $O(n)$ attempts. Denote the resulting law by $\nu_A$. Crucially $\nu_A$ transports under **every** isomorphism even where the predictor is inaccurate. The probability over sources that $\nu_A$ fails to give some nonzero vector mass at least $9/10$ is at most $2^{-0.7n+O(\log n)}$ by item 1, uniform preservation and Markov's inequality. This exceptional event is invariant.

Use a fixed list of $O(n^3)$ random tapes for this construction such that for every cube and every vector all empirical frequencies are within $1/32$ of their probabilities. Such tapes exist by the exponential tail bound for independent indicators and a union bound over at most $2^{n^3+n}$ pairs. They are the advice. Their lengths are polynomial in $n+R$. No efficient deterministic construction of this list is claimed.

On the source use a nonzero vector of empirical frequency at least $3/4$ if available. Otherwise fall back. If the complete source record at the chosen mark fails, also fall back. On the target require a nonzero vector of empirical frequency at least $2/3$, rejecting if absent. Every isomorphism must send the source mark to this unique target mark because its transported probability is at least $3/4-1/32$, hence its target empirical frequency at least $3/4-2/32>2/3$. Pointed comparison is therefore exact, even if both marks disagree with the intended vector.

On the complementary invariant good event described above every source presentation avoids fallback. By Hölder with the fourth moment, fallback contributes at most
$$
         2^{n/2+O(\sqrt n)}
               \left(2^{-0.7n+O(\log n)}+2^{-n+O(\sqrt n)}\right)^{3/4}
$$
in mean. This proves the exact comparison conclusion. For uniform randomized comparison draw the tapes afresh and stop with failure instead of falling back. Except with probability $2^{-\Omega(n^3)}$ these tapes satisfy all the frequency bounds, and the same proof works on all good sources against every target.

## 6. A different one-bit observable

**Theorem 3.** The comparison conclusions of Theorem 1 also hold if the predictor instead estimates the first coordinate of $v(A)$ with sufficiently small constant raw error. Equivalently the predicted bit is the parity of invertible slices among labels in a specified affine hyperplane $x_1=1$.

To see this, write $\gamma(A)$ for the error probability of the bit predictor under a uniform change of bases and its own coins. With sufficiently small initial raw error, Markov's inequality gives
$$
                \Pr_A\big(\gamma(A)>1/16\big)\le\epsilon_0/4.
$$
To predict $u v(A)$ for a nonzero row $u$, sample a change of bases whose induced label map has first row $u$, uniformly subject to this constraint. This is uniform basis completion and independent changes in the other modes. Predict zero directly for the zero row. Uniform $u$ gives error at most $\gamma(A)$ before sampling failures. Bounded sampling adds at most $1/32$ by taking sufficiently many attempts. For instance the probability that uniform additional rows complete a fixed nonzero row is bounded below by an absolute constant.

For each coordinate $i$ add the predictions at $u$ and $u+e_i^\top$ with $u$ uniform. The result has error at most $2(1/16+1/32)$ when $\gamma(A)\le 1/16$. By independent majority repetitions and a union bound one obtains the **whole vector** with error at most $\epsilon_0/4$ on those inputs using $O(n\log(2n))$ calls, with constants depending on $\epsilon_0$. Thus a small constant raw vector error is available.

The vector admits a correction identity of bounded size. Under a perturbation $x\otimes M$ in either matrix mode, each evaluated determinant changes by a rank-one update and is affine in $M$. In the first mode make a label change so that only one slice varies. In the polynomial for $v_c$, obtained by retaining terms involving every variable except possibly the $c$th, each variable has exponent at most two for $n\ge2$. Each monomial uses the varying slice at most twice. Thus the vector has degree at most two in $M$ in any first-mode direction. Vanishing of third differences gives
$$
         v(A)=\sum_{0\ne b\in\mathbb F_2^3}
                         v\left(A+x\otimes\sum_{j=1}^3 b_jM_j\right)
$$
for arbitrary matrices $M_1,M_2,M_3$. This follows by expanding each monomial of degree at most two and summing over the three bits.

Use independent uniform matrices here and the three-term identities in the other two modes. The 63 queries have marginal distribution $K$. Run §4 with whole-vector majority, returning zero if no strict majority exists. Transport the output back when randomizing presentations. The bad probability of a single trial on the specified sources is at most $126\tau<1/2$, sufficient for the same proof with adjusted constants. Use §5 directly on the resulting vector law. This proves Theorem 3.

The two observable reductions leave open how to construct either fast predictor. The unrestricted subexponential comparison problem remains open in this analysis.
