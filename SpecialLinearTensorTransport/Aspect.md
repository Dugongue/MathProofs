# Uniform descent from a rectangular exterior or symmetric kernel

Let $k=\mathbb F_q$ be any fixed finite field. Use tensors
$$
                 T\in X\otimes Z\otimes Y,\qquad
                 (\dim X,\dim Z,\dim Y)=(n,a,m)
$$
with independent general linear comparisons $(g,h_Z,f)$. Write
$$
              P=\binom n2,\qquad N=\binom{n+1}2,\qquad
              B=1+PN-n^2=\frac{(n^2-1)(n^2-4)}4 .
$$

## 1. Main theorem

In all the following formats there is a deterministic, always correct algorithm giving witnesses and exact counts for all simultaneous determinant triples **without any TI oracle**. For independent uniform source entries the expected running time is polynomial in the dense input length. The target is arbitrary. The bounds allow changes of bases on both inputs chosen after the sample.

Only integral dimensions are considered and $n$ is sufficiently large. The statements include the formats obtained by replacing $m$ with $na-m$.

* **Arbitrary positive offset.** Let $r\ge1$ be arbitrary and take
  $$
             a=\bigl[B^2+nN(1+B)\bigr]\,r,\qquad
             m=\frac{a(n-1)}2+r .
   \tag{1}
  $$
  In particular the offset can be one, odd, or unbounded. More generally replace the bracket by $B^l+nN\sum_{j=0}^{l-1}B^j$ for any fixed $l\ge2$.
* **Both signs and a range of dimensions.** Choose $(e,d)=(P,N)$ or $(N,P)$. For integers $n/4\le r\le n$ and $64\le b\le C\log_q n$ with any fixed $C$, take
  $$
                  a=dnr-b,\qquad m=\frac{ae}{n}+r .
   \tag{2}
  $$
  Thus the offset can be on either side of either of the two square formats, using the stated complement operation.
* **A second use of the kernel.** For the same choices of $(e,d)$, put $u=nr$ with $u\ge8d^6$. Take
  $$
                  a=\frac{u(d\pm1)}2,\qquad m=\frac{ae}{n}+r .
   \tag{3}
  $$
  Both signs in $a$ are allowed.

These are average-case results for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). For the independent-entry setting see [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). The theorem gives families away from the two exact square formats of [Parity](Parity.md). The aspect ratios are still far from cubes. The theorem does not cover arbitrary $a$ at a specified offset.

**Method.** A nonsquare flattening forces a kernel of dimension at least $nr$. Mark a plane of this dimension inside the kernel. It gives a new tensor and, when its images span the expected dimensions, a quotient tensor. Each of these has an exact uniform law in a counting experiment. Sampling the original tensor and then choosing a plane need not have that law. Instead we sum over *all* possible planes and control the total mass by a constant. Minimizing a computable cost on the source then pays for every required guess on the target. This is why the reduction works even when the observed kernel is larger than its forced dimension.

The exterior operations are related to [Kothari, Moitra and Wein, Section 2](https://arxiv.org/pdf/2411.14344#page=11). The filtered calculation separates a graded piece from the quotient, a distinction motivated by [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, introduction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). The probability argument here is a finite-field incidence count.

## 2. The two tensors attached to a plane

Let $\mu:X\otimes X\to F$ be exterior multiplication with $F=\bigwedge^2 X$ or symmetric multiplication with $F=S^2 X$. Put
$$
                   e=\dim F,\qquad D=\ker\mu,\qquad d=\dim D.
$$
Thus $(e,d)$ has the two choices in Section 1. For exterior multiplication $D=\Gamma^2 X$ consists of symmetric tensors inside the tensor square. For symmetric multiplication $D$ is the copy of $\bigwedge^2 X$ there, via the alternating sum. These statements hold in characteristic two. Regard $T$ as a map $Y^*\to X\otimes Z$ and form
$$
          L_T=(\mu\otimes 1)(1\otimes T):X\otimes Y^*\to F\otimes Z .
$$
We use
$$
              m=ae/n+r,\qquad u=nr=nm-ae>0 .
$$
Then $\mathcal K_T=\ker L_T$ has dimension at least $u$. A plane below means a $u$-dimensional subspace $H\subseteq\mathcal K_T$.

The inclusion of $H$ gives evaluation
$$
                       \alpha_H:X^*\otimes H\longrightarrow Y^*.
$$
Use the same formula for $\mathcal K_T$ in place of $H$. By definition of the kernel there is an induced tensor
$$
          C_H:H\longrightarrow D\otimes Z,\qquad
                        C_H=(1\otimes T)|_H.
 \tag{4}
$$
Let $\beta_H:D^*\otimes H\to Z$ be its evaluation. The values of $T$ on $\operatorname{im}\alpha_H$ lie in $X\otimes\operatorname{im}\beta_H$. Indeed they are obtained by contracting one $X$ index in (4). We get a quotient tensor
$$
    T_H:Y^*/\operatorname{im}\alpha_H
                      \longrightarrow X\otimes(Z/\operatorname{im}\beta_H).
 \tag{5}
$$
All constructions are intrinsic to the pair $(T,H)$. A comparison maps planes bijectively and induces comparisons on (4) and (5). The $X$ map is unchanged in (5), and the first mode of (4) is acted on by $D(g)$.

If both evaluations are injective the new dimensions of $Z,Y$ in (5) are
$$
                 a'=a-du,\qquad m'=m-nu,\qquad
                 nm'-a'e=Bu .
 \tag{6}
$$
In particular the new offset is $Br$. The large growth factor in (6) allows an offset of one to reach the square format of the other sign after only two steps for (1).

## 3. Simultaneous injectivity

Assume for the general estimates that
$$
                       a\ge 4n^3+4nr .
 \tag{7}
$$
For uniform $T$ we claim
$$
             \Pr(\alpha_{\mathcal K_T}\text{ is not injective})
                         \le q^{-\Omega(an)} .
 \tag{8}
$$
Importantly, the claim is for the whole kernel. It gives injectivity for every plane at once.

For any $l$ and $U\le X\otimes k^l$ write $XU$ for its product span under multiplication in the first factor, and set
$$
                  \delta(U)=\dim XU-(e/n)\dim U.
$$
We use a gap independent of the number of copies,
$$
        U\ne X\otimes W\ \text{for every }W\le k^l
                   \quad\Longrightarrow\quad
                         \delta(U)\ge(n-1)/2 .
 \tag{9}
$$
Here are details supplementing the parallel-copy argument of [OrbitSeed, Section 4](OrbitSeed.md). For a single copy the defect at dimension $j$ is exactly $j(n-j)/2$ in both cases. Project onto one copy and intersect with the remaining copies. The defect is at least the sum of the two resulting defects because the projection of $XU$ is the full product of the projection and its kernel contains the products of the intersection. Induct on $l$. It remains only to treat a full projection with intersection of the form $X\otimes W_0$. After dividing out this intersection and the corresponding $F\otimes W_0$ the defect is unchanged. The subspace is now the graph of a list of endomorphisms of $X$. If all are scalar it was a product. Otherwise take a nonscalar component $A$ and $x$ with $x,Ax$ independent. Project the kernel of the first product coordinate to this component.

* For symmetric multiplication it contains $x(Ay)-y(Ax)$ for every $y$. Modulo $xX$ these span dimension $n-1$, by multiplication with the nonzero class of $Ax$ in the symmetric algebra on $X/kx$.
* For exterior multiplication it contains $x\wedge Ax$ and $x\wedge Ay+y\wedge Ax$. Modulo $x\wedge X$ the latter span dimension $n-2$, and the former supplies one further dimension.

The first product coordinate is full, proving (9).

If injectivity in (8) fails, there is a nonzero relation of tensor rank $l\le n$ in $X^*\otimes\mathcal K_T$, written
$$
           \sum_{i=1}^l \lambda_i\otimes w_i,\qquad
                 \sum_i(\lambda_i\otimes1)w_i=0
$$
with the $w_i$ independent. The list of $w_i$ is a map $Y\to X\otimes k^l$. Its image $U$ is proper by the relation, and cannot be a product by independence. For fixed $U$ there are at most $q^{m\dim U}$ lists. A fixed list costs probability $q^{-a\dim XU}$ for all its members to lie in the kernel. Indeed at each of the $a$ independent output coordinates the uniform tensor row maps onto $XU$. The combined exponent is
$$
                    r\dim U-a\delta(U)
                         \le rn^2-a(n-1)/2 .
$$
The number of subspaces for $l\le n$ is at most $O_q((n^2+1)q^{n^4/4})$ at each $l$, by the Gaussian binomial bound. By (7) these estimates imply (8).

## 4. Counting planes without conditioning on kernel size

Fix a $u$-plane $H$ of the ambient $X\otimes Y^*$ with $\alpha_H$ injective, before sampling $T$. Choose a basis of $H$. Its $nu$ evaluation vectors in $Y^*$ are independent. Consequently the entries of $(1\otimes T)|_H$ are independent uniform in the full space of maps $H\to X\otimes X\otimes Z$. It follows that
$$
                  \Pr(H\subseteq\mathcal K_T)=q^{-aeu}.
$$
Conditional on that event, $C_H$ is exactly uniform in $D\otimes Z\otimes H^*$. Conditional also on its value, $T$ on any fixed complement to $\operatorname{im}\alpha_H$ is independent uniform. Thus (5) has independent uniform entries in any quotient bases fixed by $H,C_H$. This includes conditioning on injectivity of $\beta_H$.

The total mass of the experiment is bounded,
$$
       \sum_{H: \ \alpha_H\text{ injective}}
                       \Pr(H\subseteq\mathcal K_T)
       \le C_q q^{u(nm-u)-aeu}=C_q,
           \qquad C_q=\prod_{i\ge1}(1-q^{-i})^{-1}.
 \tag{10}
$$
In particular if a nonnegative cost of the data on a plane has conditional expectation at most $M$ under this experiment for each fixed plane, the expected sum of those costs over all planes in the observed kernel with injective evaluation is at most $C_q M$. The estimate is valid with exceptional tests set to zero inside the sum. Basis-dependent costs below can be bounded by the maximum over changes of bases. The laws just described use fixed coordinates in their proof, regardless of how a comparison algorithm receives the tensor.

### 4.1. Turning the sum into a search

We seek a list containing every possible $g$ on $X$. Extra matrices are allowed. For such a procedure use a positive score on the source bounding, up to polynomial factors, the list length and work against *any* target. We allow preprocessing on the source to compute the score and the data for the procedure, separately counting that work. The desired estimates are polynomial bounds in expectation for both the preprocessing work and the score, including maxima over source basis changes. The trivial score $q^{n^2}$ allows exhaustive listing of $g$.

First test (8) on the source, taking the trivial procedure on failure. This is affordable by (7)–(8). Otherwise enumerate all the planes of $\mathcal K_T$, in polynomial time per plane by reduced echelon forms. Compute a score $s_H\ge1$ on each, and choose a plane minimizing that score. Against a target first require equality of the two kernel dimensions. Thus the number $J$ of planes is the same. Try every target plane as an image of the selected source plane, retaining all returned candidates. Dimension tests and injectivity requirements involving the selected plane can be imposed on its proposed image. Every actual comparison occurs in one of the branches. The score for this search can be
$$
                     J\min_H s_H\ \le\ \sum_H s_H .
 \tag{11}
$$
There is only one enumeration on the target, irrespective of the number of source planes processed. Both (11) and the sum of source preprocessing times are controlled by (10). This argument can be iterated a fixed number of times. For basis changes, bound each term of the right side by its maximum for that individual plane. The set of all planes is carried bijectively and the attached tensors are carried by changes of bases, so the bound still applies to the maximum on the parent tensor.

## 5. An arbitrary offset via quotient steps

Suppose $a'=a-du\ge n^2$ and the uniform-entry problem of shape $(n,a',m')$ has the list procedure of Section 4.1. Under (7) we can take this procedure back to $(n,a,m)$. Indeed on a plane $H$ use (5) if $\beta_H$ is injective, with the score and preprocessing of the smaller problem. Otherwise use the trivial list with score $q^{n^2}$. Conditional on the plane event, $\beta_H$ is a uniform $a$-by-$du$ matrix. Its failure probability is at most $q^{-a'}$ by the union bound on vectors. The expected charge for this failure is at most one. On success, (5) is uniform and (10)–(11) apply. The mode to recover is literally the same $X$.

**Terminal procedure.** We spell out the source score available in [Parity, Section 5](Parity.md). At dimensions $(n,A,A(n\pm1)/2)$ with $A\ge8n^6$, that argument lists first-mode candidates before doing the ordered comparison. In the plus case pass to the annihilator, using trivial score on failure of injectivity. In the minus format form the exterior matrix with corank $t$. Use trivial score for $t>2n$. Otherwise the source construction has at most $q^{2t}$ choices of target kernel marks. If the algebra generated by the cubic partial trace and its iterated operations is full, use score $(q-1)q^{2t}$. In the exceptional branch compute the commutant dimension $z$ of the 16 marked projections and their evaluations and use $q^{2t+32n+z}$. These scores have polynomial bit size and can be found by polynomial-time linear algebra. Their expectation, even after maximizing over source bases, is polynomial by the estimates there. The proof bounds the maximum by summing over the possible kernel marks, and in the exceptional estimate also over coordinate projections. There is no need to decide the final comparison at the terminal node. In the plus case invert-transpose the candidates from the annihilator step.

Now take exterior multiplication, so $(e,d)=(P,N)$. Write
$$
                b_l=B^l+nN\sum_{j=0}^{l-1}B^j,\qquad b_0=1 .
$$
At $a=b_l r$ with offset $r$ the next step has $a'=(b_l-nN)r=b_{l-1}Br$ and offset $Br$ by (6). Thus at depth $l$ we reach $a_l=B^l r$ and offset $B^l r$, giving
$$
                         m_l=\frac{n+1}2 a_l .
$$
For each fixed $l\ge2$ this terminal output dimension is at least $8n^6$ for sufficiently large $n$. At every earlier step (7) holds since $b_j\ge B+nN$ for $j\ge1$ and $B$ grows as $n^4/4$. Every $a'$ is at least the terminal output dimension. All intermediate dimensions are integers by (6). Applying the transfer at each of these fixed many steps proves the list result for (1).

## 6. Using the induced symmetric or alternating tensor

For (2) and (3) use (4) directly instead of (5). Its first mode has dimension $d$ with comparison $D(g)$. The following elementary lifting rule applies to this representation and its dual. Given a candidate induced matrix, all possible $g$ are obtainable in polynomial time at fixed $q$.

For $\Gamma^2 X$ and $S^2 X$ use the images of the pure squares of the basis. They determine each corresponding image vector up to at most two choices, by taking square roots of coordinates and testing the square. For $S^2 X$ in characteristic two each coordinate has a unique square root. For odd characteristic use any nonzero coordinate and then the cross coefficients to recover the remaining coordinates. For $\Gamma^2 X$ use the same procedure with the ordinary matrix entries. Fix one choice for the first image vector. The images of its products with the other basis vectors determine their scales uniquely. For $\Gamma^2 X$ the product here means $v\otimes w+w\otimes v$ for independent vectors. Reject any failed test and verify the full induced matrix. For $\bigwedge^2 X$, the images of the pair wedges determine the corresponding two-planes by contractions. Intersect the planes involving a given index to obtain its image line for $n\ge3$. Try all nonzero scales on the first image, then read the other scales from the pair wedges. Use inverse transposes on dual representations. This also explains why no assumption on invertibility of two is needed.

For (3), the uniform tensor (4) has dimensions $d,u,u(d\pm1)/2$ after exchanging the last two modes. Apply the terminal procedure of Section 5 with first size $d$ and second size $u$. Its scores and lists transfer by (10)–(11) and the lifting rule. Both choices of $(e,d)$ satisfy (7) in this regime.

For (2) the following calculation with a small space of relations gives an independent terminal procedure. It uses no square flattening. The induced tensor (4) is uniform on the plane experiment, and we have
$$
               \dim(D\otimes H^*)=du,\qquad \dim Z=du-b.
$$
Take the annihilator of the image of $Z^*\to D\otimes H^*$,
$$
                        J_H\le D^*\otimes H,\qquad l=\dim J_H\ge b.
$$
Choose 64 independent elements, considered as matrices $U_i:H^*\to D^*$. Require their simultaneous endomorphism pairs to be scalar, i.e.
$$
                   L U_i=U_i R\quad(1\le i\le64)
                                \ \Longrightarrow\ (L,R)=\lambda(I,I).
 \tag{12}
$$
On failure use trivial score. Otherwise require equal relation dimensions on the target plane and try all ordered images $U_i'$ in its relation space, at most $q^{64l}$ choices. Solve $L U_i=U'_i R$. A real comparison gives such a pair with $L=D(g)^{-t}$, since the relation space transforms by $D(g)^{-t}$ on its first factor and the induced plane map on its second. If an invertible pair exists then composing with its inverse identifies the solution space with (12). Thus keep only lines with invertible generators, try all common multiples, and use the lifting rule. The score can be $q^{64l}$ up to constant factors.

Here are the estimates that allow arbitrary choices of bases and of the 64 elements.

* For a uniform map to $Z$ from a $du$-space the chance of kernel dimension at least $b+j$ is at most $C_q q^{-j(b+j)}$, by counting $(b+j)$-planes killed. This applies to $J_H$ by transposition. Hence $\mathbb E q^{64l}=O_q(q^{64b})$, polynomial for the allowed $b$.
* For 64 independent uniform $d$-by-$u$ matrices, the probability of failure of (12) is at most $q^{-\Omega(n^2)}$, with exponent at least $2n^2$ for sufficiently large $n$. To see the margin, let $i,j$ be $d,u$ minus the respective largest geometric eigenspace dimensions of $L,R$. For each fixed $i,j$ the number of pairs is $O_q(q^{2di+2uj})$. Indeed on either side an eigenspace larger than half has rational eigenvalue by Frobenius, so count the difference from a scalar as a low-rank matrix. Otherwise the trivial count suffices. For each fixed pair the intertwining subspace has codimension at least $\max(ui,dj)$. A cyclic generator of a Jordan block of $R$ of size $s$ has image in a kernel of dimension at most $s(d-i)$ by the equation. Sum over blocks, and apply the transpose argument for the other bound. For large $n$ we have $1/4\le d/u\le4$, so $2di+2uj\le16\max(ui,dj)$. Every nonzero maximum is at least $n^2/4$. Unequal scalar pairs require all matrices to vanish. These estimates prove the claim.
* We cannot replace the chosen elements of $J_H$ by independently sampled matrices without an argument. Instead sum over all ordered independent bad tuples in the ambient $du$-space. Each one belongs to $J_H$ with probability $q^{-64(du-b)}$. Their number is at most $q^{64du-2n^2}$ by the preceding bound. Thus even existence of a bad independent tuple costs at most $q^{64b-2n^2}$, which absorbs the trivial score on that event.

These estimates give the required basis-uniform score bounds. The elementary inequality (7) holds for (2) since $d=\Theta(n^2)$ and $r\ge n/4$. This proves the list result for the remaining formats.

## 7. Completing the comparison

Given a list of possible first maps, remove duplicates and check each by the ordered matrix tuple algorithm of [Extraction, Section 2](Extraction.md). In coordinates $T=\sum e_i\otimes T_i$, write the target in the basis $ge_i$ and solve
$$
                           h_Z T_i=T'_i f^{-t}.
$$
The ordered procedure gives witnesses and exact determinant counts by the endomorphism algebra and the field norms on its simple factors. Use the inverse of the determinant coordinate for $f^{-t}$. Distinct first maps give disjoint sets of comparisons, so summing counts and retaining witnesses completes the algorithm. The procedure does not require the full comparison group to be small.

For a complementary format with third size $na-m$, first test injectivity on that label space into $X\otimes Z$. Failure on the source has probability at most $q^{-m}$ and can be handled by exhaustive enumeration of $g$ with the ordered algorithm. Here $m\gg n^2$ in the displayed families. For injective source require injectivity on the target. Use the annihilator in $X^*\otimes Z^*$ with any basis as the new tensor of third size $m$. It is uniform as a subspace conditional on the first injectivity test, equivalently the span of $m$ independent uniform columns conditioned to have full rank. This conditions on an event of probability bounded below. The list bounds were uniform under changes of bases. Invert-transpose its first-mode candidates and do the final ordered comparison on the original inputs.

The descent uses genuinely nonsquare maps and many potential kernel planes. A typical kernel need not be canonically based. The bounded expected **total** weight (10), together with minimizing the cost of the source branch, supplies the complexity control.
