# Growing slice counts and complementary lists

Use the rectangular and form families of *Fixed numbers of matrix slices over every finite field*, with its special-linear actions. Fix an anchor length $k\ge3$ satisfying that paper's rectangular margin when relevant. Denote the smaller side or variable dimension by $a$ and the slice ambient dimension by $s$. Constants may depend on $k$ and the fixed margin.

**Frame theorem.** For any $k\le m\le s$, on independent lists of length $m$ there is an invariant recognizable source class with conditional failure probability $q^{-\Omega(a)}$ under uniform sampling. Decision against every target and exact transporter counts on this class cost
$$
q^{km}\operatorname{poly}(a,m,\log q)
$$
deterministically. Witness recovery has the same bound for polynomially bounded characteristic. In particular the bound is polynomial when $km=O(\log_q a)$.

Seek an ordered $k$-frame in the source image whose strict endomorphism space consists of scalars, using polar matrices for quadratics in characteristic two. Enumerate frames in coefficient coordinates. Failure is bounded by failure on the first $k$ entries of a random ordered basis, which form a uniform independent $k$-list. Apply the cited strict estimate conditioned on independence. The test is invariant under all ordinary changes.

Fix one successful frame $M_i$. Reject a dependent target. Enumerate ordered target frames $N_i$ modulo common scalar, normalizing the first nonzero coefficient to one. For each solve
$$
A M_i=N_iY.
$$
If there is an invertible pair, composing with its inverse identifies the solution space with the strict endomorphisms, so the line of solutions determines both projective matrices. For rectangles use $A,Y^{-\mathsf T}$ as the two transformations. For congruence require that $A M_i A^{\mathsf T}$ be a common nonzero multiple of $N_i$, testing the full substituted polynomials for quadratic inputs. Every congruence transporting the frame up to scalar gives a strict pair by taking the corresponding multiple of $A^{-\mathsf T}$ as $Y$.

Test the resulting transformation on the entire image. Independence determines its coefficient map uniquely. Each successful normalized frame gives one projective choice of the nonslice transformations, and each such choice gives exactly one normalized frame. For representatives inducing coefficient matrix $P$, impose determinant one on each scaled nonslice transformation. Also impose $\lambda^m\det P=1$ where $\lambda$ is the product of the two row and column scales, or the square of the congruence scale. An inverse coefficient convention gives the same equation. For ordinary slice changes omit this last condition. These scalar equations have fixed size and polynomially bounded exponents. Smith reduction and the cyclic power tests of the cited paper give exact counts and the stated recovery bound. Sum over the frames. For unconditioned lists one may additionally decline dependent sources at cost at most $\sum_{i=0}^{m-1}q^{i-s}$ in probability.

## Complementary length without a fixed rank cutoff

For $l=s-k$ there is a deterministic partial algorithm of expected polynomial cost over the uniform source, uniformly in the target and field, with **unconditional** probability of declining at most $q^{-\Omega(a)}$. The same comparison and count conclusions hold whenever it accepts the source.

Let $j$ be the source kernel dimension. Reject a different target rank. The image annihilator has dimension $k+j$ in the dual representation. Conditional on $j$ it is uniform. For $0\le j\le k$ use the fixed-slice theorem on this dual format (symmetric bilinear and quadratic spaces are dual partners in characteristic two). At $j=0$ carry the complementary volume as in the cited theorem. At positive $j$ use ordinary small slice changes, keeping the other modes special. For $j>k$ use the frame theorem on the annihilator with $m=k+j$. The uniform failure estimate follows in all branches. For every positive $j$ each accepted nonslice transformation has
$$
q^{j(l-j)}|\mathrm{SL}_j(q)|
$$
lifts on the original domain, since the quotient map is prescribed, the off-diagonal block is free and the kernel determinant is prescribed.

A union bound over $t$-planes in the kernel gives $\Pr(j\ge t)\le4q^{-t(k+t)}$. Thus the contribution of the large-kernel branch to the expected exponential factor is bounded by
$$
4\sum_{j>k}q^{k(k+j)-j(k+j)}=4\sum_{j>k}q^{k^2-j^2}=O(1).
$$
This includes frame search even when recognition fails. For a worst-case polynomial cap at fixed field, decline $j>k+\lfloor C\log_q a\rfloor$ with any fixed $C>0$. The added failure is at most $q^{-\Omega((\log_q a)^2)}$. The exponential failure guarantee above uses expected cost.
