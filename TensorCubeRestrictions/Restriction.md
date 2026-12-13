# Comparing ordinary cubes by detecting a small random restriction

**Research draft for review.** Fix a finite field $k=\mathbb F_q$. Let $A$ be a uniform ordinary trilinear form of format $n,n,n$. The three modes have independent changes of basis. For independent uniform injective maps $E,F,G$ into the three spaces, with domain dimensions $a,b,c$, put
$$
                     C=A(E-,F-,G-).
$$
Consider distinguishing two distributions.

* The planted pair is $(A,C)$.
* The independent pair is $(A,C_0)$, where $C_0$ is a fresh uniform array of format $a,b,c$.

The maps and their images are hidden. Both marginal laws are identical between the two experiments. The test sees neither a proposed transporter nor a distinguished vector. It need only return a bit. Its advantage $\epsilon$ is the absolute difference of acceptance probabilities.

**Main conclusion.** A test with constant advantage on a balanced box of side $\lceil5\sqrt n\rceil$ gives randomized comparison on a constant fraction of sources in $q^{O_q(\sqrt n)}\operatorname{poly}_q(n)(1+T)$ time by §5. Here $T$ is the worst-case time of the test. The first four sections prove a simpler version and locate the information threshold.

**First reduction.** Suppose $1\le a\le b,c\le n$, and $a^2=o(n)$. A randomized test of worst-case cost $T$ and advantage at least a known constant $\epsilon>0$ gives a randomized algorithm for unrestricted ordinary cube isomorphism in time
$$
             q^{O_{q,\epsilon}(a^2+\sqrt n)}(1+T)\operatorname{poly}(n).
             \tag{1}
$$
It works on an invariant fraction at least $\epsilon/8$ of uniform first inputs for sufficiently large $n$, in every presentation against every target. On those sources it returns all transporters with probability at least $1-q^{-10n^3}$ per pair. Every returned map is verified even on other sources. There are no false positives. If $T=q^{o(n)}$, this gives the randomized source-fraction objective in [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) for ordinary cubes.

In particular take any slowly growing $L=L(n)\to\infty$ with $L=o(\sqrt n)$, and
$$
        a=\lfloor\sqrt n/L\rfloor,\qquad
        b=c=\lceil20n/a\rceil .
$$
The smaller array has $\Theta(n^{3/2}L)$ entries. Section 4 gives an unconditional test of advantage $1-o(1)$ by exhaustive embedding search. Providing a **fast** test remains the missing step. Section 5 treats the balanced case, at the threshold up to constants. The result is a reduction and gives no unconditional subexponential comparison time.

## 1. Perturbing only the large input

Use $B=gA$ for a positive comparison, with $B(g_1x,g_2y,g_3z)=A(x,y,z)$, and fix any realizing $g$. First draw $E,F,G$ on the source and compute $C$. Present the target in a fresh independent random basis $B'=hB$. The hidden first image is $U=h_1g_1\operatorname{im}E$. For clarity write $P(B',C)$ for the test, suppressing its private coins.

Fix $k_0=a+\lceil\log_q(8/\epsilon)\rceil$. For a matrix $J$ consisting of $k_0$ covector rows $u_i$ in the first target mode define
$$
 f(J)=\mathbb E_{D_i,P}
            P\left(B'+\sum_{i=1}^{k_0}u_i\otimes D_i,\ C\right)
$$
where the $D_i$ are independent uniform $n$-square matrices and the expectation includes test coins. A sample of this score uses one call. The decoder can evaluate at any $J$ without knowing $U$. Set
$$
       d=\mathbb E_{J: \,J U=0}f(J)-\mathbb E_J f(J).
$$
This is used only in the proof.

Average over a uniform $A$, independent frames and the presentation. The first expectation has exactly the planted acceptance probability. Conditional on the frames in the new coordinates, the added tensor vanishes on their restriction. Translating the uniform tensor by this independent noise leaves its distribution unchanged and preserves $C$.

For the second expectation condition on the moved frames and on $J$. The restriction of the noise to the smaller box is uniform if $J$ restricted to the first frame has rank $a$. Indeed the restrictions of the $D_i$ to the other two frames are independent uniform $b$ by $c$ matrices. Failure has probability at most $q^{a-k_0}$ by testing nonzero vectors. The perturbed large tensor is independent of the noise for a uniform original tensor. Therefore on the rank event its old restriction is independent uniform given the entire perturbed tensor. This proves
$$
                |\mathbb E d|\ge7\epsilon/8 .
$$
The calculation uses a uniform original tensor. It does not assert the same identity for every fixed orbit.

For a fixed presentation of a fixed positive pair write $\rho(A)=\mathbb E_{E,F,G,h}d$. This depends only on the source orbit, since transporting the source frames and independently randomizing the target preserves the joint distribution with the moved frames. In particular it is the same for **each** possible transporter. Since $|d|\le1$, a fraction at least $3\epsilon/8$ of sources has $|\rho|\ge\epsilon/2$, and on each such source a fraction at least $\epsilon/4$ of trials has $|d|\ge\epsilon/4$.

## 2. Recovering a vector from the signal

Use the additive Fourier transform on $k^{k_0\times n}$ with normalized averages and a fixed nontrivial character. The annihilator of $\{J:JU=0\}$ is the space of frequency arrays whose rows, read as vectors, lie in $U$. Its size is $q^{ak_0}$. Character orthogonality gives
$$
                d=\sum_{0\ne Y: \,\mathrm{rows}(Y)\subseteq U}
                          \widehat f(Y).
$$
If $|d|\ge\epsilon/4$, some such coefficient has magnitude at least
$\tau=(\epsilon/4)q^{-ak_0}$. Apply the prefix-energy procedure of [Prediction, §2](Prediction.md), with $nk_0$ coordinates. Its proof works for any bounded score available through independent samples. In $\operatorname{poly}_q(n,k_0,1/\tau)$ calls it lists every coefficient of this magnitude with probability at least $9/10$. Its list size is capped by $4/\tau^2$. No membership test for $U$ is required.

For each nonzero listed frequency choose its first nonzero row $y$ as a column vector, undo $h_1$ on it and compare that point with every projective point of $\operatorname{im}E$ in the source using [Cubes, §§1–3](../TensorMeanTime/Cubes.md) with the first round of parameters. For the desired coefficient the correct point is one of these $q^{O(a)}$ candidates. Outside an invariant source exception of probability $O_q(q^{-3n})$, those same record estimates give a fraction $q^{-\Omega(n)}$ of empty lists, as shown in [Prediction, §3](Prediction.md). Consequently the chance that the random frame contains even one bad point is at most $q^{a-\Omega(n)}$, since the image of every fixed line is uniform. This bound is subtracted before applying the Fourier success guarantee. No independence from $d$ is assumed.

Each transporter is recovered with probability at least $\epsilon/8$ in one trial on the retained sources for large $n$. All lists and timeouts use the caps in the cited proofs. Repeat independently $O_q(n^3/\epsilon)$ times and take the verified union, allowing for all $q^{3n^2}$ possible transporters. The same bounded random sampling conventions as in Prediction suffice. This proves (1). In particular the procedure has no need to identify the correct frequency or recover the whole smaller box. It never assumes an algorithm for certifying that the input is planted.

## 3. Stronger source conditions and exact completion

Suppose instead the orbit averages in §1 have $|\rho|\ge\epsilon/2$ except on a source set of probability $\eta$. The certificate-by-advice argument in [Prediction, §3](Prediction.md) applies also here. To estimate $\rho$ on a self-pair use the identity transporter. Then $U$ is **known** on each trial, so the two expectations defining $d$ can be sampled directly. Use additive accuracy $\epsilon/128$, test $|\widehat\rho|\ge3\epsilon/8$, and test the fraction of empty lists to accuracy $\epsilon q^{-a}/1024$ with cutoff $\epsilon q^{-a}/256$. Every approved source then has $|\rho|\ge\epsilon/4$ and frame failure probability below $\epsilon/64$. All good sources with $|\rho|\ge\epsilon/2$ pass for large $n$. Use half the original Fourier threshold and adjust the repetition constant. One set of random tapes then works simultaneously on all pairs by the same union bound. Exact fallback on every declined source adds mean cost at most
$$
        q^{n/2+O_q(\sqrt n)}
              (\eta+O_q(q^{-3n}))^{1-1/\lfloor c_1\sqrt n\rfloor}
$$
by Hölder and the moments of Cubes. The tapes have length polynomial in the bound (1). This is nonuniform, and an ordinary constant distinguishing advantage does not imply this stronger hypothesis.

## 4. Information content of the smaller array

Let $a\le b,c$, with $ab,ac,bc\ge20n$. For the independent experiment the probability that any embedding realizes the smaller array is at most $q^{n(a+b+c)-abc}$ by counting frames. In the planted experiment an embedding always exists. The stated product conditions give $n(a+b+c)\le3abc/20$. Thus a membership test works information-theoretically.

In fact the embedding is unique up to the three scalar choices of product one with probability $1-q^{-\Omega(n)}$. Fix the original frames $E_1,E_2,E_3$ and consider alternatives $F_i$. Write $d_i$ for their domain dimensions and
$$
                  r_i=\min_{\lambda\in k}\operatorname{rank}(F_i-\lambda E_i).
$$
At fixed $r_i$ there are at most $q^{1+(n+d_i)r_i}$ possibilities by rank factorization. For each $i$ take the largest list of vectors $v_j$ for which all $E_iv_j,F_iv_j$ together are independent. If its length is $l$, their span $S$ has dimension $2l$. If $\dim((\operatorname{im}E_i+S)/S)\ge2$, then modulo $S$ every nonzero $E_i v$ in the quotient forces $F_i v$ onto its line by maximality. Adding vectors in the kernel of the projected $E_i$ shows the projected $F_i$ kills that kernel. Preservation of every line then gives a scalar, so $r_i\le2l$. Otherwise $d_i\le2l+1$. If $l=0$ the dimension is at least two for the formats in use, so $r_i=0$. Hence $l\ge r_i/3$.

Equality of the two restrictions imposes at least $l\prod_{j\ne i} d_j$ independent equations on the uniform cube. Indeed fix the first argument in mode $i$ successively at the chosen $v_j$. The resulting comparisons use disjoint independent slices on both sides, each restricted onto a full smaller rectangle. Taking $r=\max r_i$ gives cost at least $20nr/3$ equations against at most $(n+1)^3q^{3+6nr}$ alternatives. Summing over $r\ge1$ suffices. If all $r_i=0$, unequal scalar product forces the smaller array to vanish, with probability $q^{-abc}$. This proves uniqueness.

For comparison, the [sketch bound](Sketch.md) shows that at most $n^{3/2}/1000$ fixed linear observations of the large input, presented alongside a fresh random group translate, cannot distinguish that model from independence with more than exponentially small advantage. The planted restriction model is exactly such a sketch. Take a fixed coordinate box of the first tensor and the whole second tensor, then move the box by the random transporter. Its three frames become independent uniform injections. Thus the **information threshold up to constants** for arbitrary fixed linear sketches is of order $n^{3/2}$, since a balanced box with sides $\lceil5\sqrt n\rceil$ already distinguishes. This threshold concerns access to information. Section 5 removes the slowly growing volume factor of the first construction.

### Sharp leading constant for a balanced box

For a coordinate box of side $r$, the transition from exponentially small variation to near-perfect distinguishability occurs at $r\sim\sqrt{3n}$. More precisely, the lower side holds whenever $r^2\le 3(n-r)-1$, and the upper side whenever $r^2\ge 3n+1$, for large $n$ near this scale. The latter follows immediately by the first moment bound $q^{3nr-r^3}$ above. We sharpen the lower side here.

Let $Z$ be the density of the planted distribution relative to independent inputs. Use normalized Fourier expansion in the smaller array, keeping the large cube as a parameter. For a nonzero frequency tensor $T$ on the box, the corresponding coefficient of $Z$ is the average character evaluated on all translates of its extension by zero to the large cube. Orthogonality on the large cube gives squared norm exactly $1/|\mathcal O(T)|$ for the large orbit, as in [Sketch](Sketch.md). The zero coefficient is one. Thus the squared norm of $Z-1$ is the sum of these reciprocal orbit sizes.

Group the small frequencies by their three flattening ranks $u,v,w$, all positive. Their mode supports are the minimal subspaces in the three factors containing the tensor in their product, obtained as the images of the flattenings. Choosing these subspaces and then the entries in their product costs at most
$$
             64 q^{u(r-u)+v(r-v)+w(r-w)+uvw}.
$$
The orbit size is at least $q^{u(n-u)+v(n-v)+w(n-w)}$ by varying the three supports. Hence the squared norm contribution at this triple is at most
$$
             64 q^{uvw-(n-r)(u+v+w)}.                      \tag{4}
$$
The exponent is affine separately in each variable. Its maximum on $[1,r]^3$ is attained at a corner. When $r^2\le3(n-r)-1$ and $r\asymp\sqrt n$, it is at most $-r$ at the corner $(r,r,r)$ and at most $-\Omega(n)$ at each other corner. Thus the variation distance is $q^{-\Omega(\sqrt n)}$ at this additive margin, and $q^{-\Omega(n)}$ if $r\le(\sqrt3-\epsilon_0)\sqrt n$ for any fixed $\epsilon_0>0$. This specifies the window without claiming the exact behavior at criticality.

**Limitation for tests above threshold.** Even at $r=\lceil5\sqrt n\rceil$, (4) gives exponentially small advantage to any bounded test whose Fourier expansion in the small argument uses only frequencies with at least one flattening rank $\le \sqrt n/10$. Indeed if $u$ is that small, $uvw\le ur(v+w)/2$, so the exponent is at most $-\Omega(n)(u+v+w)$. Sum (4) over those triples and use Cauchy–Schwarz against the independent-law norm of the test, at most one. The test can use arbitrary dependence on the entire large cube in its Fourier coefficients. In particular this excludes real or complex multilinear polynomials of degree at most $\sqrt n/10$ in indicators of individual small-array entries, since each term has Fourier support on at most that many coordinates. The conclusion concerns exact spectral support, with no restriction on computational time within that class.

## 5. Constant coverage for balanced boxes by a second-moment bound

Here we strengthen §1 to **any** $a=o(n)$. The cost becomes
$$
          q^{O_q(a+\sqrt n)}\operatorname{poly}_q(n,1/\epsilon)(1+T)
          \tag{2}
$$
for any fixed constant advantage $\epsilon>0$, with invariant source coverage $\Omega_q(\epsilon^2)$. In particular $a=b=c=\lceil5\sqrt n\rceil$ works at the information threshold in §4. The proof uses a signed sum over a sequence of noise distributions. Directly averaging the advantages of individual steps would lose a factor of order $a$ in coverage. We control the second moment of the **sum**.

Fix moved frames and write $R$ for their restriction map on large tensors. Write $B$ for the large tensor in these coordinates, $U$ for the first frame image, $H=U^\perp$ in the first dual space, and $W=H\otimes k^{n\times n}\subseteq\ker R$. Define two averaging operators on functions of large tensors by adding $u\otimes D$, with $D$ a fresh uniform square matrix. In $K$ choose $u$ uniform in the entire first dual, and in $L$ choose $u$ uniform in $H$. They commute as averages of translations. Freeze the small argument of the test at $C$ and let $P_C$ be its acceptance probability as a function of the large argument.

For $0\le i< k_0$ set
$$
 d_i(B)=\left[(L-K)K^i P_C\right]\,(B)\big|_{C=RB},
 \qquad S(B)=\sum_{i=0}^{k_0-1}d_i(B).
$$
The small argument does not change inside any operator. Averaging over uniform $B$ absorbs $L$ by a change of variable preserving $C$. Therefore the expectation of the sum telescopes to the contrast of §1 between the planted experiment and the fully perturbed experiment. After averaging over frames, $|\mathbb E S|\ge 7\epsilon/8$.

**Claim.** For any fixed frames and on each nonempty fiber $RB=C$, with its uniform probability,
$$
                \|S\|_2\le 1+\sum_{i\ge0}q^{-i/2}=C_q.
                \tag{3}
$$
Write $(L-K)=(I-K)-(I-L)$. The first sum telescopes pointwise to $(I-K^{k_0})P_C$, bounded by one in absolute value. It suffices to bound the norm of $(I-L)K^i P_C$ on this fiber by $q^{-i/2}$.

Expand $K^i$ by first choosing independent $D_1,\dots,D_i$ and decomposing every random covector as a sum of an independent uniform element of $H$ and a uniform element $v_j$ of a fixed complement. For these data put $s=\sum_j v_j\otimes D_j$. The remaining average $Q_D$ is uniform translation by the subspace $H\otimes\langle D_1,\ldots,D_i\rangle$ of $W$. The operator $Q_D$ is a self-adjoint projection on the original fiber. So is averaging over any subspace of $W$. In particular $L$ is a self-adjoint average of such projections.

Pair $(I-L)K^i P_C$ with an arbitrary function $w$ of norm one on the fiber. Moving the operators preserving that fiber onto $w$ gives
$$
 \left|\mathbb E_{D,v}\left\langle Q_D(I-L)w,\ P_C(\,\cdot+s)\right\rangle\right|
              \le \left(\mathbb E_D\|Q_D(I-L)w\|_2^2\right)^{1/2}.
$$
The translated test can be evaluated off the original fiber and still has absolute value at most one. The vector $w$ is fixed before $D,v$ are sampled. Moving these operators to $w$ is important because $s$ itself depends on $D$.

Decompose the fiber into cosets of $W$ and expand each coset in additive characters of $W$. On one character let $\lambda$ be the probability over one $D_j$ that the character is trivial on $H\otimes D_j$. This is the eigenvalue of $L$. The character is either constant, giving $\lambda=1$, or has a nonzero bilinear pairing of $H$ with the matrix space. In the latter case $\lambda=q^{-r}\le q^{-1}$ where $r\ge1$ is the rank of that pairing. Indeed every character comes from a field-linear functional composed with the fixed nontrivial base character, and a nonzero linear functional on $H$ takes all field values. The probability of survival under $Q_D$ is exactly $\lambda^i$. Thus each squared Fourier weight is multiplied in the displayed expectation by $(1-\lambda)^2\lambda^i\le q^{-i}$, also for $i=0$ with the empty projection equal to identity. Parseval gives the asserted norm bound and proves (3).

Now define $\rho_*(A)$ by averaging $S$ over random presentation and frames for the orbit of $A$. With uniform $A$, the moved frames are independent of the uniform large tensor, so (3) and Jensen give $\mathbb E|\rho_*|^2\le C_q^2$. Cauchy–Schwarz yields
$$
 \Pr\{|\rho_*|\ge\epsilon/2\}\ge (3\epsilon/(8C_q))^2 .
$$
For any such orbit choose $i$ uniformly below $k_0$, add $i$ independent unrestricted perturbations to the large input and keep the small input fixed. Use a **single** fresh row $u$ for the score in §1, averaging over its fresh matrix and the test coins. Its signed contrast between $u\in H$ and unrestricted $u$ now has mean $\rho_*(A)/k_0$ over the trial choices. With probability at least $\epsilon/(4k_0)$ its absolute value is at least $\epsilon/(4k_0)$. Hence use threshold $\epsilon q^{-a}/(4k_0)$ in §2 and increase the repetition count by a factor $O(k_0)$. The record tests use the original tensors, undoing only the basis changes. The frame failure probability is negligible since $a=o(n)$. This proves (2) and the coverage claim. The exact advice variant of §3 also works with the mean contrast $\rho_*/k_0$, adjusting thresholds and sampling costs by polynomial factors in $k_0$.

The main unresolved task is a fast test exploiting the dependence of the arrays. The exhaustive test in §4 involves $q^{n(a+b+c)}$ possible frames. The Fourier argument accelerates the conversion of a test into search and does not evaluate the test itself.
