# From a detector of hidden tangent conditions to ordinary tensor search

Let $k=\mathbb F_q$ be fixed. Write a cube as $A:X\to\operatorname{Hom}(Y,Z)$ on three $n$-spaces. For $1\le c<n$ consider this experiment.

1. Choose a uniform projective point $kx$ in $X$ and a uniform matrix $M:Y\to Z$ of corank $c$.
2. Choose a uniform projective line of maps $B:Z\to Y$ with $\operatorname{im}B=\ker M$ and $\ker B=\operatorname{im}M$.
3. Set $A(x)=M$ using a chosen representative and complete $x$ to a basis. On all other basis vectors take independent uniform matrices $N$ satisfying $\operatorname{tr}(BN)=0$.

The law is independent of the choices in step 3 because $\operatorname{tr}(BM)=0$ and scaling $M$ preserves its law. A detector receives only $c$ and the cube. Its advantage is the absolute difference in mean acceptance between this experiment and a raw uniform cube. We call $(kx,kB)$ a mark of type $c$ whenever these constraints hold.

**Theorem.** There are constants $C_q,\kappa_q>0$ such that the following holds with
$$
       L=\lceil C_q n^{1/4}\rceil,\qquad L\le c\le 2L.
$$
Suppose a detector has worst time $T$ and advantage at least a known $\epsilon>0$ for each such $c$. There is a randomized algorithm using
$$
              (1+T)q^{O_q(n^{3/4})}\operatorname{poly}_q(1/\epsilon)
$$
time listing all ordinary isomorphisms to an arbitrary target without repetition, with success probability at least $1-q^{-10n^3}$ for each eligible source-target pair. Eligibility is invariant under arbitrary basis changes and has uniform probability at least $1-q^{-\kappa_q n^{1/4}}$ for sufficiently large $n$. Every returned map is verified.

In particular subexponential time with subexponential inverse advantage suffices for $q^{o(n)}$ search on this set. The theorem is conditional. It supplies neither a fast detector nor a mean-time bound for an exact algorithm on all sources.

The proof has two parts. First a conditional averaging argument recovers a list containing the marked lines, without paying an exponential factor for the dimension of the kernels. Second the kernels and cokernels of enough marks jointly determine all three maps after a search on spaces of dimension $O_q(n^{1/4})$.

## 1. The number of marks

We use the witness counts in [Local tests and intrinsic points](../TensorProjectivePencils/LocalAnchors.md) and the factorial-moment argument in [Large indistinguishable rank classes](../TensorProjectivePencils/RigidLocal.md). Here we require full rank in the witness space. With $D_n=(q^n-1)/(q-1)$ and $\rho_c$ the corank probability, the expected number of marks of type $c$ is
$$
        \mu_c=D_n\rho_c\,\frac{|\mathrm{GL}_c(k)|}{q-1}\,q^{-(n-1)}.
$$
Indeed the remaining $n-1$ basis slices each face one constraint. Uniformly on the indicated interval, $\mu_c$ tends to $q/(q-1)^2$ by the matrix count in the first paper. The planted law, including its marked point and witness line, equals the uniform input law weighted by summing over marks of type $c$ and dividing by $\mu_c$. This follows either by the sampling procedure or by transitivity on the triples $(kx,M,kB)$ with a fixed convention on representatives.

Let $J$ count distinct marked points over the interval, and $\mu=\sum_{c=L}^{2L}\mu_c=\Theta_q(L)$. For each fixed $C'>0$ and every integer $j\le C'L$,
$$
                  \mathbb E(J)_j=\mu^j+q^{-n+O_{q,C'}(L^2)}\,O(1).
                  \tag{1}
$$
To apply the factorial-moment proof in the second paper, restrict the coranks to the indicated interval and use $a_c=|\mathrm{GL}_c(k)|/(q-1)$ for the number of potential witness lines. These modifications preserve every estimate there. Conditional on the kernel and image, each witness still leaves the residual slice map a uniform isomorphism. Witness lines are uniform at their rank, the number of possibilities at any one point is at most $q^{4L^2}$, and the direct-sum and extra-point estimates use only these bounds and support containment. Here $2jL=O_q(\sqrt n)$ for fixed $C'$, as needed for the support estimates.

Choose an even integer $j_0$ just above $10(\mu+1)$. The even inclusion-exclusion truncation bounds
$$
       \mathbb E\,2^{-J}
        \le \sum_{j=0}^{j_0}\frac{(-1/2)^j}{j!}\mathbb E(J)_j
        \le e^{-\mu/2}+\frac{(\mu/2)^{j_0+1}}{(j_0+1)!}
                                +q^{-n+O_q(L^2)} .
$$
One can apply Bonferroni after independently retaining each point with probability $1/2$. Markov's inequality gives $\Pr[J<\mu/3]\le e^{-\Omega_q(L)}$. Also $\Pr[J>4\mu]\le e^{-\Omega_q(L)}$ by (1) with $j=\lfloor\mu\rfloor$ and $(J)_j\ge(3\mu)^j$ in that event. By the same-point pair count in the first paper, outside probability $q^{-n+O(L^2)}$ each point in the interval has at most one witness line even allowing other witness ranks.

Set
$$
                     a=\left\lceil\frac{2\sqrt n}{L}\right\rceil .
$$
Choose $C_q$ sufficiently large that $a<\mu/3$ for large $n$. For a mark write
$$
                  K_i=\ker M_i\subseteq Y,\qquad
                  H_i=(\operatorname{im}M_i)^\perp\subseteq Z^* .
$$
Outside probability $q^{-n+O_q(L^2)}$, every tuple of $a$ distinct marked points is independent in $X$ and the families of the $K_i$ and of the $H_i$ form direct sums. Indeed these are the discarded dependent-point and bad-subspace contributions of the proof of (1), bounded there in absolute expectation after summing over all tuples.

## 2. Joint contractions span the first dual space

For every such tuple put $K=\sum_i K_i$ and $H=\sum_i H_i$, of common dimension $p=\sum_i c_i\ge2\sqrt n$. We claim, outside additional probability $q^{-\Omega(n)}$, that all tuples above satisfy
$$
             \operatorname{span}\{\ell A(-)y:y\in K,\ \ell\in H\}=X^*.
             \tag{2}
$$

Fix the independent points and expose the coranks, kernels, images and witness lines for the first $a$ slices as in (1), assuming direct sums. Condition on the $a$ witness equations for every remaining basis slice. These equations are independent. We may omit the cross conditions on the first $a$ matrices in bounding failure. This leaves the first $a$ reduced isomorphisms independent and uniform. The total weight for this calculation, summed over points, coranks and possible witness choices, is at most
$$
           D_n^a\left(\sum_{c=L}^{2L}
                 \rho_c\frac{|\mathrm{GL}_c(k)|}{q-1}\right)^a q^{-a(n-a)}
            =\mu^a q^{a(a-1)}=q^{O_q(L^2)}.
$$

Failure requires a nonzero label $v$ such that the restriction of $A(v)$ to $H\times K$ vanishes. If $v$ is outside the span of the first labels, its matrix is uniform on a translate of the subspace cut out by the $a$ witness equations, given the initial matrices. The probability of this vanishing is at most $q^{-p^2+a}$. Sum over at most $q^n$ labels.

If $v$ belongs to the span, choose an index $i$ with nonzero coefficient and expose the other matrices. Then $M_i$ must have a specified restriction on the sums of the other $H_j,K_j$. These subspaces inject into the dual of the image and the quotient by the kernel of $M_i$, respectively, by directness. Thus a prescribed block of side $p-c_i$ of a uniform invertible matrix is required. Its probability is at most $q^{-(p-c_i)^2}/C_\infty$, by conditioning a uniform matrix on invertibility, where $C_\infty=\prod_{j\ge1}(1-q^{-j})$. Sum over at most $q^a$ labels. Since $c_i\le2L$, both bounds remain exponentially small after paying the displayed total weight. This proves (2).

## 3. Recovering marked lines from the detector

Average the detector over uniform changes of basis on the three modes and call its mean acceptance $f_c(A)$. It takes values in $[0,1]$. This averaging can be sampled with one detector call per sample. For fixed $x,M,B$ of the given type, the mean of $f_c$ on the affine space
$$
          A(x)=M,\qquad \operatorname{tr}(BA(-))=0
$$
is the planted mean. Indeed the three basis groups act transitively on these data. On the matrix modes choose bases of kernel and cokernel matched by the induced isomorphism $B$, and complementary bases matched by $M$. The first-mode group can send $x$ to any prescribed nonzero vector.

Take $s$ independent translations $u_i\otimes N_i$, meaning $v\mapsto u_i(v)N_i$. On the indicated affine space take $u_i$ uniform in $x^\perp$ and $N_i$ uniform in $\ker\operatorname{tr}(B\,\cdot)$, independently. The translation space is exactly the tensor product of these two subspaces, as seen by using $x$ as first basis vector. Each nontrivial additive character of this translation space has mean between zero and $1/q$ on a single translation. It is given by a nonzero bilinear form followed by a fixed nontrivial field character. Averaging the second variable gives the indicator of the left kernel. Parseval shows that the root mean square difference between the translated average of $f_c$ after $s$ steps and its affine mean is at most $q^{-s}$. With both variables unrestricted the same statement holds on the uniform cube space relative to the raw mean.

Choose $s=\lceil 3L+\log_q(1/\epsilon)+10\rceil$. Outside uniform source probability $q^{-\Omega_q(L)}$, for every $c$ in the interval and every mark of that type the constrained and unrestricted averages differ by at least $\epsilon/2$ in absolute value. Indeed bound each deviation exceeding $\epsilon/4$ by $16q^{-2s}/\epsilon^2$ in its law. For the constrained averages sum over marks by the weighting identity and $\sum_c\mu_c=O_q(L)$, and for the others sum over $c$ directly.

Fix such a cube. On unrestricted tuples define the function
$$
          F_c((u_i,N_i)_{i=1}^s)
             = f_c\left(A+\sum_{i=1}^s u_i\otimes N_i\right).
$$
Character orthogonality expresses the difference of averages at a mark as a sum of nonconstant Fourier coefficients of $F_c$ whose frequency pairs are of the form $(\alpha_i x,\beta_i B)$, with arbitrary scalars. Thus one of these has magnitude at least
$$
                          \tau=(\epsilon/2)q^{-2s}.
$$
Crucially the exponent counts only two constraints per step even for growing $c$.

Here is a bounded-time procedure to list all frequencies of magnitude at least $\tau$ in a function with independent $[0,1]$ sample access. Use normalized Fourier coefficients with the usual coordinate pairing and a fixed nontrivial additive character of $k$. For a frequency prefix $\xi$, the sum of squared magnitudes over its extensions is
$$
          \mathbb E_z\left|\mathbb E_y F_c(y,z)\chi(-\xi\cdot y)\right|^2
$$
by Parseval, where $y$ runs over the prefix coordinates. Estimate the real value to error $\tau^2/4$ by using two independent samples of $y$ and of the function given shared uniform $z$, multiplying one weighted sample by the complex conjugate of the other and taking real parts. Extend prefixes one coordinate at a time and keep estimates at least $\tau^2/2$. Abort if a level retains more than $4/\tau^2$ prefixes. On accurate estimates this cannot happen by Parseval, and the procedure retains every required frequency. Bounded-variable concentration and the explicit query cap give simultaneous success probability at least $1-q^{-12n^3}$ for the whole decoding over all $c$, using $\operatorname{poly}_q(n,1/\tau)$ samples. One can allocate half the tolerance to numerical rounding of the fixed field characters and cap independent uniform basis sampling by rejection with negligible additional failure probability.

Take every nonzero first component as a candidate line $kx$. For every nonzero matrix component $B'$ solve
$$
                        A(y)B'=B'A(y)=0
$$
and include the solution line when the solution space has dimension one. For each true mark this space for $B$ is precisely $kx$ outside additional source probability $q^{-n+O_q(1)}$. Indeed in the planted law each independent label $y$ outside $kx$ gives a matrix uniform in the trace hyperplane. The simultaneous zero products impose $2nc-c^2$ conditions on an unrestricted matrix, hence at least $2nc-c^2-1$ on the hyperplane. Union bound over $q^n$ labels and sum with weights $\mu_c$. The growing lower bound on $c$ suffices.

Finally discard candidates failing the exact corank and witness tests. Require that the entire witness space be one-dimensional and its generator have rank equal to the corank. This is linear algebra followed by a rank test. Remove duplicates and cap the retained list at $\lceil4\mu\rceil$. On all eligible inputs, decoding accuracy gives exactly the marked points, including those where the large Fourier coefficient had only matrix components.

## 4. Finishing the comparison

One further generic property is that the only pairs of operators $P,Q$ satisfying
$$
                      P A(x)=A(x)Q\qquad(x\in X)
$$
are equal scalar operators. For an operator let its defect be $n$ minus its largest geometric eigenspace dimension over an algebraic closure. For fixed $P,Q$ the space of intertwining matrices has codimension at least $n$ times the larger defect, by triangularizing one factor and solving successive columns, or transposing to switch roles. A defect at least three therefore costs probability at most $q^{-3n^2}$ over the $n$ slices, before union over $q^{2n^2}$ pairs. If both defects are at most two, both matrices are scalar plus rank at most two over $k$ for large $n$, by Frobenius invariance of the unique largest eigenvalue. There are $q^{O_q(n)}$ such pairs and any nonscalar one costs probability at most $q^{-n^2}$. Unequal scalars require the zero cube.

Run the decoder on both inputs. Choose any $a$ distinct source marks. Try all injective matches with target marks of equal coranks. For each match guess the restrictions of the second-mode transporter $Q$ to the $K_i$ and of $P^{-\mathsf T}$ to the $H_i$, as arbitrary isomorphisms to the respective target spaces. Here the transporter convention is
$$
                   P A(x)=A'(g x)Q.
$$
The number of guesses is at most
$$
                \lceil4\mu\rceil^a q^{2\sum_i c_i^2}
                            =q^{O_q(n^{3/4})}.
$$
For each guess the first matrix $g$ is determined if it exists. Indeed every functional $\ell A(-)y$ on the source for $y\in K,\ell\in H$ is the pullback of the corresponding target functional defined by the guessed images. Use basis pairs and (2), rejecting inconsistent, dependent or singular data whenever the prescribed spanning and isomorphism conditions fail.

With $g$ fixed the transporter equations are linear in $P,Q$. If an invertible solution exists, its inverse identifies all solutions with the source intertwining pairs. Hence on an eligible source it suffices to check the nonzero elements of a one-dimensional solution space, ignoring other dimensions. Verify every resulting transporter against the input, keep only matches satisfying the guesses, and remove duplicates.

All eligibility properties above are invariant, including the bounds on averaged detectors by their basis symmetrization and the intrinsic translation distributions. For a positive target the same properties therefore hold at both ends. For a negative target no guessed answer can pass final verification. Enforce all size limits even on exceptional inputs. The count and noise bounds give the asserted source probability. The two decodings fit the claimed time and success probability, proving the theorem. $\square$
