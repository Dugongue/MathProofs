# Rectangular pencils and deterministic search from partial slice records

**Research draft.** We consider uniform $m\times n\times n$ tensors over $k=\mathbb F_q$ as matrix pencils $A:k^m\to M_n(k)$. Use the convention $P A(w)=B(h w)Q$. The objective is to find all attainable determinant triples, producing one witness for each. The targets are arbitrary.

**Theorem.** Suppose $m\to\infty$.

The proof first treats $q\ge3$ and $m\le 11n/10$ directly. The [subspace lemma](Blocking.md) gives the full range of part 1, including $m=n+1$.

1. For every $q$ and $m\le(2-\eta)n$ with fixed $0<\eta<1$, there is a deterministic comparison algorithm taking
$$
        q^{m/2+O_\eta(\sqrt m+\log(n+1))}\operatorname{poly}(n,\log q)
$$
time. On a source class of probability $1-q^{-\Omega_\eta(m)}$ it is exact against every target. No efficient recognition of that class is claimed.
2. For $m=n+\delta$ with $2\le\delta=o(n)$ a second deterministic algorithm works in **every** characteristic and over every field size. It takes $q^{m/2+O(\sqrt n+\delta)}\operatorname{poly}(n,\log q)$ time with source failure at most $q^{-n/2+O(\sqrt n+\delta)}$.
3. Over every finite field in the range of part 1, including $m=n+1$, randomized comparison takes $q^{m/2+O(\sqrt m)}\operatorname{poly}(n,\log q)$ time with bounded error on a source class of probability $1-q^{-\Omega_\eta(m)}$. It only reports verified witnesses.

The deterministic statements extend [the square search construction](../TensorSearchAndDeterminants/SingularSlices.md). Part 1 uses only the invertible pointed record and a uniform bound for affine families of singular matrices. Part 2 also gives a shorter constant-length path proof for the square case, by replacing the extension-field witness counting with a polynomial pencil kernel.

## 1. Invertible anchors with different label dimension

For each fixed label conditional on invertibility, normalization gives the list $I,A_1,\ldots,A_{m-1}$ with independent uniform matrices of side $n$ after the identity. The [invertible record argument](../TensorSearchAndDeterminants/AverageRecovery.md) applies with decline probability
$$
                q^{-\min(m,n)+O(\sqrt m+\log_q n)}
$$
and worst-case time $q^{O(\sqrt m)}\operatorname{poly}(n,\log q)$. We detail the dimension changes.

The hull cap becomes $t=\lceil2\sqrt m\rceil$. In the joint Fourier estimate let $s=m-O(1)$ be the number of random matrices and retain $N=n^2$. The polar rank bounds there are $(s-2)na$ and $(n-a)^2u$ with the same defects $a,u$. For $a\ge n/2$ the rank grows as $\Omega(mn^2)$ and dominates the $q^{N+s^2}$ possible frequencies. For $a<n/2$ the counting exponents $2na+2su+1$ are dominated by a quarter of the sum of these bounds, with error $q^{-\Omega(mn)}$ after summation over $a+u>0$. The $O(m)$ linear frequencies are harmless. Thus the point bounds including their leading factors hold unchanged.

In the Gram counts and basis changes of §§4–5 of that argument use $m$ in place of the label length throughout. The numerical matrix choices still have ambient dimension $N$. In particular with $g(s)=\binom s2+\epsilon s$ for $\epsilon$ the indicator of odd characteristic, the zero-hull identity is
$$
       3s+g(s)=(m-1)+g(m-1)+m-3-\epsilon,\qquad s=m-2.
$$
Hence the coefficient-vector union still costs only a constant power of $q$ against the random-pair bound. The scalar-projection exception costs $q^{-m+O(1)}$. In the nonzero-hull argument the union over a hull vector costs $q^m q^{-(m-2)}$ and the projection-vector sum costs $q^m q^{-(m-3)}$ as before. Solutions in the span of the two distinguished vectors cost $q^{-m+O(t)}$ including the polynomial choices. The random-pair and minimal-polynomial errors retain exponent $-n+O(t+\log_q n)$. The claimed estimate follows.

Retain all generating word bases. In each equal-record class, map a common reference to each occurrence and store the resulting determinant label modulo the scalar ambiguity. In the order $(P,Q,h)$ this ambiguity is
$$
                 ((ab)^n,b^n,a^m),\qquad a,b\in k^\times .
$$
This follows from uniqueness up to scalar of the conjugator for fixed word bases and the free projective scaling of the anchor. Sorting and keeping one representative per side and determinant label suffices for all determinant ratios. This convention works also for a large pool of occurrences spanning multiple directions.

The birthday proof of §7 of the cited paper gives part 3 since the invertibility indicators on distinct projective labels are pairwise independent, with common expectation at least $1/4$. The record losses satisfy the bound above in expectation. Thus except with probability $q^{-\Omega_\eta(m)}$ a constant fraction have records. A batch of $O(q^{m/2})$ samples per side finds a match for any fixed attainable triple with probability bounded below by a positive constant. Repeating independently $O(\log(q+1))$ times and taking a union bound over at most $(q-1)^3$ triples gives simultaneous bounded error.

## 2. A singular-shift bound for $q\ge3$

Put $r=\lfloor 9n/10\rfloor$, $t_0=\lceil 2\sqrt n\rceil$. Suppose $D_1,\ldots,D_r$ are specified matrices with pairwise differences of rank at least $n-t_0$. For one uniform matrix $A$, we claim
$$
              \Pr[\text{all }A+D_i\text{ singular}]\le q^{-0.56 n}
$$
for sufficiently large $n$, uniformly over $q\ge3$.

Choose one projective kernel vector at each index if possible. For any independent prefix of $s$ such projective vectors, the probability of its kernel equations is exactly $q^{-ns}$. The total mass of independent prefixes is thus at most $(q-1)^{-s}$. A first dependence at index $s+1$ implies
$$
               \sum_{j=1}^s a_j(D_{s+1}-D_j)v_j=0
$$
for some nonzero coefficient tuple. For uniform independent draws of the vectors before imposing linear independence this costs at most $q^{-n+t_0}$ per tuple by a nonzero coefficient. Union over at most $q^s$ tuples gives a rescaling-invariant event. Conditioning the draws to be nonzero costs a factor at most two. Thus the sum of kernel probabilities for independent prefixes permitting this first dependence is at most $2(q-1)^{-s}q^{s-n+t_0}$. Since $q-1\ge q^{5/8}$ for $q\ge3$ (check $2^8>3^5$ and monotonicity), summing over $s<r$ and including the full independent case proves the bound.

Choose $l=\lceil\log_q n\rceil+1$, $k_0=200l$. First assume $m>2k_0$. Enumerate the points of fixed coordinate subspaces on the two sides of dimensions $d=\lceil(m+k_0)/2\rceil$ and $m+k_0-d$. Every transporter identifies at least a $k_0$-space of the first with a subspace of the second. Use the following source tests.

* Every nonzero label in the first subspace gives a matrix of nullity at most $t_0$, and every invertible one has a record.
* Every $k_0$-space there contains an invertible label.

The first condition costs failure probability at most $4q^{d-t_0^2}+q^{d-\min(m,n)+O(\sqrt m+\log_q n)}$. For the second condition the algorithm simply compares the records found and returns their witnessed triples. The condition guarantees that every transporter is represented, though testing the condition by enumerating all subspaces could exceed the stated cost. For the density estimate, fix one $k_0$-space and expose the matrices of a fixed basis successively. The first $l$ matrices provide at least $r$ coefficient shifts. If their nonzero differences do not meet the rank bound the first source condition has already failed. Otherwise use those fixed shifts at every further exposure. Conditional on the first $l$, the probability of all matrices in the space being singular is bounded by $q^{-0.56n(k_0-l)}$. The union over at most $4q^{k_0(d-k_0)}$ spaces costs $q^{-\Omega(n k_0)}$ since $d-k_0\le 0.55n+1$ and $0.56(199/200)>0.55$.

For small $m\le2k_0$, enumerate all labels on both sides and require just one invertible accepted source label. Its existence with the asserted probability follows from §1. The work is within the stated bound.

**Extension to every field and larger widths.** The [Subspace lemma](Blocking.md) replaces the singular-shift argument and gives part 1 for **all** $q$ and $m\le(2-\eta)n$ for each fixed $0<\eta<1$. This includes $m=n+1$ even over the binary field. Take $k_0=\lceil C_\eta\log(n+1)\rceil$ from that lemma with its ambient margin set to $\eta/4$. For $m>2k_0$ the same source dimension $d$ is at most $(1-\eta/4)n$ for sufficiently large $n$. The probability of any wholly singular $k_0$-space there is $q^{-\Omega_\eta(n\log n)}$. The Fourier estimate and all of §1 use only $m=O(n)$ and $m\to\infty$, so apply throughout this enlarged range. The union over invertible source points loses $q^d$ against $q^{-\min(m,n)+O(\sqrt m+\log_q n)}$. Thus the failure bound is $q^{-\Omega_\eta(m)}$ and the overhead exponent is $O_\eta(\sqrt m+\log(n+1))$. For $m\le2k_0$ the preceding small-width argument suffices. As before the guarantee is on a class of sources, without certifying the subspace condition.

## 3. A singular pencil lemma

Take two independent uniform $n$-square matrices $L,R$ subject to one missing column of $L$ and one missing row of $R$, meaning these are set to zero. With probability at least $1-O(nq^{-n+1})$, $\det(L+tR)$ is a nonzero polynomial. The same error bound up to a factor $q^b$ holds after forcing $b$ further individual entries zero, by conditioning.

Indeed otherwise clear denominators of a nonzero right kernel vector over $k(t)$. Let $U$ be the span of its coefficients, of dimension $s$. The consecutive coefficient equations and the two end equations give $R U\subseteq L U$ and $\dim LU\le s-1$, since the first nonzero coefficient is killed by $L$. Hence both images lie in a common $(s-1)$-space $W$. For each $U,W$ the unrestricted cost is $2s(n-s+1)$ independent equations, against at most $16q^{s(n-s)+(s-1)(n-s+1)}$ choices. This leaves $n+1$ in the exponent. The missing column saves $n-s+1$ equations only if $U$ contains its coordinate line, reducing the counting exponent by $n-s$. The missing row saves $s$ only if $W$ is in its hyperplane, reducing the counting exponent by $s-1$. These counts follow by passing to the quotient or hyperplane in the Gaussian formula. The two exceptions together therefore lose at most two in the net exponent. Summing over $s$ proves the claim.

## 4. Short alternating paths

Take $m=n+\delta$ as in part 2. Use subspaces of dimensions $\lceil m/2\rceil$ and $m+1-\lceil m/2\rceil$, requiring a nonempty list at every enumerated source point. For singular initial slices use the construction in [Singular slices, §§3–6](../TensorSearchAndDeterminants/SingularSlices.md) with the following modifications. Start at the given projective $x_1$ and take thirteen large-mode vertices along
$$
                 x_1,y_1,x_2,z_1,x_3,y_2,x_4,z_2,\ldots,y_6,x_{12},z_6,x_{13}.
$$
Each intervening vertex is a right or left kernel line of both neighboring matrices, alternating sides. At a return to the large mode the kernel has dimension at least $\delta\ge2$. Avoid the incoming line. The next small-mode move always exists by squareness.

Enumerate all choices, discarding dependence within any mode and capping kernel dimensions at $\delta+\lceil 2\sqrt n\rceil$. The probability of any excessive dimension in any mode is at most $12q^{m-4n}$ by the Gaussian kernel bound. For a fixed independent prefix with $j$ edges, the edge constraints have probability at most $q^{-nj+\binom j2}$ by completing the marked vectors to bases. There are at most $q^{mj}$ such prefixes. At a small-mode move a dependent new line costs at least $n-1-j$ fresh equations as in the cited argument. At a return, a dependent new line **different from the incoming one** has nonzero projection modulo the incoming line. In the slice of the fresh intervening vertex its incoming line is killed and at most $j$ other entries are prescribed. The new line therefore costs at least $n-j$ fresh equations. Summing over the bounded-length prefixes and the bounded-dimensional previous spans costs $q^{-n+O(\delta+1)}$. Outside this event some independent path completes, since an entire kernel of dimension at least two cannot consist of the incoming line.

Conditional on a specified independent path, the thirteen matrices are independent with at most one missing row and one missing column each. The first has just a missing column and the last just a missing row. By §3 try $D=M_1+tM_{13}$ over a fixed extension of size greater than $n$, enumerating $t$ there. Except with probability $O(nq^{-n+1})$ some choice works. The no-common-subspace argument of §6 of the cited paper applies unchanged. For dimensions $2\le s\le n-2$ at least $13s(n-s)/4$ conditions are paid against counting exponent $2s(n-s)$. At either endpoint at most two matrices have the exceptional missing column or row, so at least eleven pay $n-2$ conditions each. Thus the basis queue from $y_1$ using the field coefficients of $D^{-1}M_i$ spans except with probability $q^{-n+O(1+\log_q n)}$. Complete the three bases as in that paper, trying all path scalings. The records commute with transport, and their basis determinant ratios recover every attainable triple.

Summing the conditional errors over path events costs a factor $q^{O(\delta+1)}$. Together with §1 and the source subspace union bound this proves part 2. For the original square case one can instead take twelve large-mode vertices in the original cyclic path. The first and last still satisfy §3 with at most 22 additional forced diagonal zeros between them. The same pencil proof removes the logarithmic path-length factor in the square search bound.
