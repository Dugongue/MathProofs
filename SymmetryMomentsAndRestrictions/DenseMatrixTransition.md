# The symmetry transition for dense matrix spaces

*Research note with informal proofs*

Let $q$ be fixed, $V_1,V_2$ have dimension $n$ over $\mathbb F_q$, and $N=n^2$. Choose a uniform $k$-space $W\subset V_1\otimes V_2$ with $k/N\to\rho\in(0,1/2]$. Let $H$ be its stabilizer under the tensor product action of $\mathrm{GL}(V_1)\times\mathrm{GL}(V_2)$ and $S=|H|/(q-1)^2$. This is left-right equivalence of matrix spaces after inverse transpose on one factor. Annihilators replace $k$ by $N-k$ without changing the law of $S$. Write $r=\rho(1-\rho)$.

**Theorem.** For $b\ge0$ with $b/N\to\beta$ finite,

$$
 \lim_{n\to\infty}\frac1{N^2}\log_q\mathbb E S^b
 =\max\{0,(2-r)\beta-r\}.
$$

Below $\beta_*=r/(2-r)$ the excess over one is at most $q^{-\Omega(n^3)}$. At half width the threshold is therefore **$N/7$ to leading order**. No critical-window assertion is made.

There is a geometric conclusion. Above the threshold, under the probability law proportional to $S^b$, with probability tending to one the space is within $o(N)$ in subspace distance of a space $U\otimes V_2$ or $V_1\otimes U$. Here distance is $\dim(A+B)-\dim(A\cap B)$, and the statement means that distance divided by $N$ converges to zero in probability.

The proof uses two constraints on the same stabilizer. One group element limits the number of possible spaces. Large algebras acting from the two sides reduce the dimension in which a free subspace can still be chosen. We retain both constraints and charge the stronger one, without assuming independence.

## 1. Counting fixed spaces

We use several elementary counts. The number of $l$-spaces in an $m$-space is $q^{l(m-l)+O_q(1)}$ by the Gaussian binomial product. For a square matrix $A$ of side $m$, let $x_{\lambda,j}$ count its Jordan blocks of size at least $j$ at eigenvalue $\lambda$ over a splitting field. Its centralizer dimension is $c(A)=\sum x_i^2$ with indices combined. The dimension of the intertwiner space between two matrices is the dot product of their count vectors, since a pair of blocks gives the smaller size at equal eigenvalue and zero otherwise. Field extension preserves rank.

The number of matrices with given $c$ is at most $q^{m^2-c+O(m)}$. Indeed there are at most $2^m q^m$ rational canonical forms by listing degrees and monic polynomials. The determinant on the centralizer is nonzero at identity and has degree at most $m$. Reduce by the coordinate relations $X^q=X$. A nonzero reduced polynomial in $c$ variables of degree at most $e$ has at least $q^{c-e}$ nonzero values by induction on its leading coefficient in the last variable, with $q-j\ge q^{1-j}$ choices at last degree $j$. Thus there are at least $q^{c-m}$ units, proving the class bound.

For an invertible operator $L$ on the ambient $N$-space let $s=N-\max_i x_i$ using its block counts. The probability of invariance is bounded by

$$
 \Pr(LW=W)\le q^{-\max\{k(N-k)s/N,\ ks-s^2\}+O(N)}. \tag{1}
$$

We take $k\le N/2$ by duality. Represent the space by a uniform injection $F$ from a $k$-space. Invariance gives $LF=FJ$. If $y$ denotes the counts for $J$, then $y\le x$ coordinatewise because the relevant count is the dimension of the shifted kernel intersected with the image of the $(j-1)$st shifted power. This space embeds under $F$. Counting by similarity class as above and dividing by $q^{Nk+O(1)}$ injections, the loss before $O(N)$ terms is at least $k(N-k)-y\cdot(x-y)$.

For $u=y/k$, $v=(x-y)/(N-k)$, one of their squared norms is at least $u\cdot v$. Dot that vector with $x/N$, a convex combination of the two. The result lies between $u\cdot v$ and $\max x_i/N$. This gives the first loss. For the second choose $x_1=N-s$, write $y_1=k-a$ and bound the remaining dot product by $as$. The loss is at least $ks+a(N-2k)-2as+a^2\ge ks-s^2$.

Define $\ell=\max_{g\in H}s(g_1\otimes g_2)/N$ and $z_i(g)=1-c(g_i)/N$. The intertwiner count against a rescaled inverse transpose gives

$$
 (z_1(g)+z_2(g))/2\le s(g_1\otimes g_2)/N\le\ell.
$$

The number of pairs of defect $s$ is therefore at most $q^{2s+O(n)}$ by the matrix count. Positive $s$ is at least $n$ by triangularizing the other factor of a nonscalar component. By (1), strata with given $\ell$ have probability at most $q^{-r\ell N^2+o(N^2)}$.

## 2. Unipotent counting and one-sided algebras

In a fixed upper unitriangular group the number of matrices with centralizer dimension $c$ is at most $q^{(n^2-c)/2+O(n\log n)}$. For a unipotent matrix put $D=g-I$ and let $u_j$ count blocks of length at least $j$. A stable first line lies in $\ker D\cap\mathrm{im}\,D^{j-1}$ but outside $\mathrm{im}\,D^j$ for exactly one $j$. There are at most $q^{u_j}$ choices. Quotienting shortens one length-$j$ block because exactly the ranks of powers of exponent less than $j$ decrease by one. Thus $c$ falls by $2u_j-1$. Induction bounds the number of stable full flags by $n!q^{(c+n)/2}$. Multiply the general count by this bound and divide by the number of flags, at least $q^{n(n-1)/2}$. All flags are conjugate, proving the claim.

Use normalized log sizes
$$
 h=N^{-1}\log_q|H|,\qquad a_i=N^{-1}\log_q|\pi_i H|.
$$
Let $\mathcal A_i$ consist of all endomorphisms in mode $i$ preserving $W$ with identity in the other mode. This is a unital algebra. Its units are exactly the kernel on forgetting mode $i$, of normalized log size $k_i=h-a_{3-i}$. Its dimension is $Nk_i+O(n)$ by the determinant argument. The projected group normalizes $\mathcal A_i$.

Use the [Wedderburn–Malcev theorem over perfect fields](https://arxiv.org/pdf/1609.05812#page=1), Artin–Wedderburn and the finite division ring theorem. Each algebra has nilpotent radical and a complementary semisimple algebra of factors $M_b(\mathbb F_{q^f})$. Each factor acts on at least one copy of its simple module of dimension $fb$ by faithfulness. Call a factor large if $b\ge\sqrt n$. For each side set

$$
 C_i=\sum_{\rm large} fb^2/N,\qquad T_i=\sum_{\rm large} fb/n,\qquad u_i=1-T_i.
$$

Count each type of the product once even when its natural module occurs repeatedly. In particular $C_i\le T_i^2$ and small factors contribute $o(N)$ to the quotient algebra dimension.

We shall use
$$
 a_1+a_2\le2\ell+o(1),\qquad
 k_1+k_2\le\ell+(C_1+C_2)/2+o(1). \tag{2}
$$

A uniform element of $H$ projects uniformly to each image. By the first count in §1, both $z_i\ge a_i-o(1)$ hold simultaneously for some element (take errors a large multiple of $\log n/n$). For the second bound each one-sided unit group contains a subgroup of order a power of the characteristic with normalized log size at least $k_i-C_i/2-o(1)$. Take the inverse image of upper unitriangular groups in the semisimple quotient. The radical contributes its full dimension and each large factor contributes $fb(b-1)/2$. These groups are unitriangularizable by orbit counting on vectors and induction on the quotient by a fixed line. Apply the improved count to each group and combine the two elements independently in $H$. This yields the second inequality.

Two more bounds are
$$
 k_i\le (1+C_i)/2+o(1),\qquad
 a_i\le (1+C_i+u_i^2)/2+o(1). \tag{3}
$$

For the first use a composition series of $V_i$ as an algebra module. If the factor dimensions are $d_j$, strictly upper blocks cost at most $(N-\sum d_j^2)/2$ parameters. Diagonal actions cost at most $NC_i+o(N)$ in total, and $\sum d_j^2\ge NC_i$.

For the second, the normalizer preserves the filtration by images of powers of the radical and acts through a common automorphism of the semisimple quotient on the successive layers. Fix the permutation of the simple factors by passing to a subgroup of index at most $n!$. Within each layer separate the isotypic parts of the large factors and collect the remaining small types into one residual block. These subspaces are preserved by the induced action since their central idempotents are fixed or summed over a fixed set. For these refined block sizes $d_j$, off-diagonal freedom is at most $(N-\sum d_j^2)/2$. The common automorphisms on all large factors cost at most $NC_i+o(N)$ in log size. Indeed on each factor an automorphism acts on its center by a field automorphism and, after removing this action, is inner by uniqueness of the natural simple module. After fixing the automorphisms, the remaining freedom on a large isotypic part of multiplicity $t$ costs at most $ft^2$ by its module centralizer. The sum is $o(N)$ since $b\ge\sqrt n$, $t\le\sqrt n$ and $\sum ft\le\sqrt n$. The large blocks have summed squares at least $NC_i$. Residual blocks have total size at most $nu_i$ and may contribute their full squared sizes on the diagonal. Combining terms proves (3).

## 3. How many spaces can support these actions?

Put $u=u_1$, $v=u_2$, $t=uv$. The two semisimple complements act independently. Up to basis changes, their large factors have only $q^{o(N^2)}$ possible representations, by listing the integers $b,f$ and multiplicities, taking the standard simple modules and allowing arbitrary basis changes on both sides. We keep only large factors and the complementary subspaces on which they vanish.

On a large isotypic part in one mode, an invariant subspace is determined by its first matrix-unit row: the diagonal units split the rows and the other units identify their subspaces. The row has ambient dimension at most the block dimension times $n/b$. Accounting for all large factors in the first mode, then those in the second on the remaining summand, costs $q^{o(N^2)}$ choices since the sum of row dimensions is at most $2N/\sqrt n$. The central idempotents separate these summands. The remaining free rectangle has dimension at most $tN$. For a subspace of dimension $yN$ there, the log count is at most $y(t-y)N^2+O(1)$. Thus with

$$
 P=\max\left\{\ell,\ 1-\frac{\max_{0\le y\le\min(t,\rho)} y(t-y)}r\right\}
$$

the probability at the given parameters is at most $q^{-rPN^2+o(N^2)}$. The alternatives in the maximum are separate upper bounds on the same event. The number of parameter sets is $q^{o(N^2)}$, including the integer dimensions, group orders and defects. Also $P\ge1-t$ since for $t\ge2\rho$ the maximum is $\rho(t-\rho)\le rt$, and otherwise it is $t^2/4\le rt$.

## 4. The sharp inequality

We prove $h\le(2-r)P+o(1)$, with a stability statement when $h\to 2-r$. Pass to convergent subsequences of all normalized parameters and omit vanishing errors. Suppose $h\ge(2-r)P$ and $P>0$. Since $2h=a_1+a_2+k_1+k_2$, (2) gives

$$
 (1-u)^2+(1-v)^2\ge C_1+C_2\ge(2-4r)P.
$$

Put $s'=u+v$. If $s'\ge1$, then $(1-u)^2+(1-v)^2\le1-uv$ with equality only when $1-u,1-v$ are both zero or one is one and the other zero. The first case contradicts $P>0$, and the latter requires $r=1/4$, $s'=1$. Thus $s'\le1$. Expanding the last display using $P\ge1-t$ gives $2s'-(s')^2+4rt\le4r$, so $s'\le2\rho$ and $t\le\rho^2$. Hence

$$
 1-P\le t^2/(4r)\le1/16,\qquad (2-r)(1-P)\le t/2.
$$

Both $k_i\ge h-1\ge(7/4)(15/16)-1>0.64$, so by (3) both $C_i>0.28$ and $u,v<1/2$.

If on side one every limiting $b/n$ is at most $1/2$ (equivalently take the limit of the maximum), then $C_1\le(1-u)/2$ and (3) yields $a_1\le3/4$. Also $a_2\le1-v(1-v)$. Thus $h\le a_1+a_2\le2-r-t/2$, strictly below $(2-r)P$ if $t>0$. The same applies with sides exchanged. Equality at $h=2-r$ here requires $a_2=1$, so $v=0$ and $C_2=1$, forcing a factor of size $b/n\to1$.

Otherwise let the two largest limiting block ratios be $\alpha,\gamma>1/2$. Each such factor has $f=1$ and multiplicity one. Its simple module occurs as a characteristic subquotient of the radical filtration, since no other such large factor can occur in that mode. Thus the projected action preserves a flag with that block and loses at least $\alpha(1-\alpha)$ or $\gamma(1-\gamma)$ in normalized log size by the off-diagonal block count. The product block of the two complements is either entirely present or absent in $W$, since the matrix units generate its full endomorphism algebra. Therefore $\alpha\gamma\le1-\rho$.

Put $x=1-\alpha$, $y=1-\gamma$, $z=x+y-xy\ge\rho$. Then $xy\ge t$ and
$$
 2-h\ge x(1-x)+y(1-y)=z(1-z)+xy(3-2x-2y+xy)\ge r+3xy/4.
$$
Indeed if $z\le1/2$ use monotonicity. Otherwise $z-1/2\le xy$ since $(1-2x)(1-2y)\ge0$, and $(z-1/2)^2\le xy/4$. The coefficient of $xy$ is at least one. This implies the required bound and forces $xy=0$ when $h=2-r$. If $P=0$, (2) gives $a_1+a_2=0$ directly. This finishes the proof, including the fact that every sequence with $h\to2-r$ has a simple block of size $n-o(n)$ in one of its modes.

## 5. Completing the transition

Summing the probability bound with the moment weight gives the claimed upper exponential rate by maximizing $((2-r)\beta-r)P$ over $0\le P\le1$. The trivial lower bound is one. To reach the other rate take $a=\lfloor k/n\rfloor-1$ full rows and put the remaining fewer than $2n$ dimensions in a disjoint square corner of side $\lceil\sqrt{2n}\rceil$. Preserving the first row subspace costs $a(n-a)+O(1)$ in log group size. Fixing both corner coordinate blocks pointwise costs $O(n^{3/2})$ more by counting images of ordered bases. This one space has $h\ge2-r-o(1)$ and mass $q^{-rN^2+o(N^2)}$.

For subcritical $\beta$, the preceding upper bound gives exponential decay in $N^2$ when $\ell$ is bounded below. For $0<\ell\le\delta$ set $s=N\ell\ge n$. All stabilizing pairs together number at most $q^{2s+o(s)}$ uniformly. For $s\ge n^{3/2}$ this follows from §1. Otherwise the two largest eigenspace codimensions $r_i$ satisfy $nr_i\le N-c(g_i)\le2s$ by the sum of squared block counts. Their dominant eigenvalues are rational by uniqueness and Frobenius. Concentrating the remaining counts gives $2s\ge\sum_i 2r_i(n-r_i)$. Factoring differences from the dominant scalars through their ranks therefore costs at most $q^{2n(r_1+r_2)+O(\log n)}\le q^{2s+o(s)}$, including the sum over ranks. By (1) and a union bound the weighted contribution at each $s$ is at most
$$
 q^{-ks+s^2+2s+O(N)+b(2s+o(s))}.
$$
Since $\rho>2r/(2-r)$, a sufficiently small fixed $\delta$ leaves a loss $\Omega(Ns)$. This gives the stated $q^{-\Omega(n^3)}$ bound after summation. At $\ell=0$ both components are scalar and $S=1$.

For supercritical $\beta$ the rate is strictly maximized at $P=1$ and $h=2-r$. Compactness of the parameter bounds and the matching lower bound imply exponentially small weighted mass outside any fixed neighborhood of these values. By §4 a block of size $n-o(n)$ occurs with probability tending to one, in the sense of normalized size converging to one. Its central idempotent splits off a summand of $W$ that is a full simple module tensored with a subspace of the opposite factor. The remaining ambient dimension is $o(N)$. Extending the simple module to its entire mode changes the subspace distance by at most another $o(N)$, proving the geometric assertion.

## 6. A change in the cost of listing all equivalences

For an algorithm $F$ listing all ambient pairs without repetition, let $H_F(W)$ maximize its bit time over all presentations in the source orbit and all target spaces of the same dimension. Use a write-only output stream. Write $\mathbb E_b$ for expectation under weighting by $S^b$ and normalization. There is a deterministic polynomial-workspace auxiliary algorithm $J$ with the following properties.

* If $\beta>\beta_*$, then $\log_q\mathbb E_b H_J=(2-r+o(1))N$. Every explicit listing algorithm has at least this leading exponent.
* If $\beta<\beta_*$, any deterministic exact listing algorithm $F$ can be combined with $J$ to give an exact algorithm $F'$ with $\mathbb E_b H_{F'}\le O(\mathbb E H_F)+q^{-\Omega(n^3)}$ and polynomial additional workspace.

Compute both one-sided algebra dimensions on the source by linear equations. Suppose the smaller is the dimension $l$ on side two. For each invertible first component $A$ solve linearly for all second components $B$ with $(A\otimes B)W\subseteq W'$ for the target $W'$. Skip this linear space unless it has dimension $l$. Indeed an invertible solution $B_0$ identifies it with the entire second algebra by $B=B_0 C$. Enumerate the retained spaces, outputting exactly the invertible solutions. Swap roles if required. This takes at most
$$
 q^{N+l}\operatorname{poly}(n),\qquad l=N\min(k_1,k_2)+O(n)
$$
operations up to polynomial bit factors. The dimensions are unchanged by the adversarial presentations.

Above the transition the proof of §4 gives a full matrix block of size $n-o(n)$ on one side except for weighted mass exponentially small in $N^2$ at any fixed tolerance. Its units extended by identity give $a_i\ge1-o(1)$ on that side. Therefore $\min(k_1,k_2)=h-\max(a_1,a_2)\le1-r+o(1)$. Outside each fixed tolerance the crude time $q^{2N}\operatorname{poly}(n)$ is absorbed by the exceptional probability. Taking the tolerance to zero proves the upper bound. For the lower bound take the source itself as target and use $h\to2-r$ in probability.

Below the transition race $F$ and $J$ with suppressed output and replay the first to finish. The cost is a constant times the smaller time in a fixed multitape model. Charge $F$ on $S=1$. On $S>1$ the weighted mass is at most $q^{-\Omega(n^3)}$ by applying the subcritical result at $b$ and at one, using $\Pr(S>1)\le\mathbb E S-1$. The crude time of $J$ is absorbed. This proves the transfer without any running-time hypothesis on exceptional presentations.
