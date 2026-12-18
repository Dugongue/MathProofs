# Encodings of square-zero modules into finite algebras

> Informal written proofs for review; not independently audited, not formalised. References: **ALG**, "the input report" and "the idealization report" mean [AlgebrasAndHilbertSchemes.md](../ConciseMinimalBorderRankConsequences/AlgebrasAndHilbertSchemes.md); "the square-zero-modules report" means [CommutingMatricesAndQuot.md](../ConciseMinimalBorderRankConsequences/CommutingMatricesAndQuot.md); "the core report" means [CoreTheorem.md](../ConciseMinimalBorderRankConsequences/CoreTheorem.md) (its Theorem 4 is the collision lemma). **HI** (or **H**) is the hardness input: NP-hardness of principal-component membership for concise square-zero modules, from the unaudited packages [ConciseUniversality](../ConciseUniversality/) and [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/). The other notes of this package are referred to by topic: soundness ([SoundnessOfTheIdealization.md](SoundnessOfTheIdealization.md)), encodings ([Encodings.md](Encodings.md)), counterexamples ([SmoothingsAvoidingTheModule.md](SmoothingsAvoidingTheModule.md)), binding tensors ([BindingTensors.md](BindingTensors.md)).



Field $\mathbb C$. Algebras are finite-dimensional, commutative, associative, unital. An algebra of dimension $N$ is *smoothable* if its point in the variety $\mathrm{Alg}_N$ of structure constants lies in the (Zariski = Euclidean) closure of the $\mathrm{GL}_N$-orbit of $\mathbb C^N$. A pair (algebra, ideal of dimension $k$) is a *smoothable pair* if it lies in the closure of the orbit of ($\mathbb C^N$, a coordinate ideal of dimension $k$). For an algebra $A$ of dimension $N$ write $\mathcal Y^{\rm sm}_k(A)\subseteq\mathrm{Gr}(k,A)$ for the set of $k$-dimensional ideals $L$ with $(A,L)$ a smoothable pair; it is closed and stable under $\mathrm{Aut}(A)$, and $A$ is smoothable iff $\mathcal Y^{\rm sm}_k(A)\neq\emptyset$ for one (equivalently every) $k$ (choose $k$ of the $N$ points of a smoothing and pass to a convergent subsequence of the coordinate ideals).

**The hard modules.** $U=\mathbb C^r$, $M=M_0\oplus M_1$, $\dim M_0=a$, $\dim M_1=b$, $a+b=n=r+1$, $\tau:U\to\mathrm{Hom}(M_0,M_1)$ injective and concise (no common kernel, images spanning $M_1$). $M$ is a module over $E=\mathbb C\oplus U$ ($U^2=0$), $u$ acting by $\iota(\tau(u))$ ($M_0\to M_1$, zero on $M_1$); $E$ acts faithfully and $\dim E=\dim M=n$. $M$ is *principal* if the tuple $(\iota(\tau(u_k)))_k$ is a limit of simultaneously diagonalizable tuples. Hardness input H (unaudited repository packages ConciseUniversality and the earlier package MinimalBorderRankOfConciseTensorsIsNPHard): deciding principality is NP-hard; the hard no-instances can be taken in the *collision shape* (the rank-one locus of $\mathbb P(\tau(U))$ is $r-1$ reduced isolated points). The idealization of the earlier report is $A(\tau)=E\ltimes M$, bigraded by $\deg U=(1,0)$, $\deg M_0=(0,1)$, $\deg M_1=(1,1)$; known there: $(A(\tau),M)$ is a smoothable pair iff $M$ is principal, and $M$ principal $\Rightarrow A(\tau)$ smoothable.

## 1. Verdict table

| # | Claim | Status | Rests on | New relative to the earlier report |
|---|---|---|---|---|
| 1 | **Locality.** $A_1\times A_2$ is smoothable iff $A_1$ and $A_2$ are. Every encoding that adjoins idempotents, extra points, or puts gadgets on another support point decouples into independent problems | PROVED | CEVV Lemma 4.2 (read) for $\Leftarrow$; Riesz-projection idempotent lifting, §2.1 | partly (the $\Rightarrow$ proof is ours; the fact is folklore) |
| 2 | **No cyclic form of the module.** $M$ is not cyclic over any commutative subalgebra of $\mathrm{End}(M)$ containing $E$; so no encoding presents the given module as the regular module of an algebra (a Hilbert-scheme point) without changing it | PROVED | §2.2 | yes |
| 3 | **Reduced-base lemma.** If $(B,N)$ is a limit of pairs (reduced algebra of dimension $\dim B$, module) then $B\ltimes N$ is smoothable | PROVED | §3.1 | partly (ALG Lemma 3.1 is the case $N$ regular) |
| 4 | **Transposed route.** $A(\tau)$ is also the idealization of $N=U\oplus M_1$ over $\mathbb C\oplus M_0$. If $\tau^{\mathsf T}(M_0)\subseteq\mathrm{Hom}(U,M_1)$ is a limit of spans $\{GP_{U,i}-P_{W,i}G\}_{i=0..a}$ ($G\in\mathrm{Hom}(U,M_1)$, $P_{U,i}$, $P_{W,i}$ complete systems of projections) then $A(\tau)$ is smoothable, with no principality of $M$ needed | PROVED (sufficiency); whether it ever applies to a non-principal $M$: OPEN | §3.2 | yes |
| 5 | **The obstruction on the hard instances.** On a collision-shape $\tau$ whose rank-one points span $\ge a$ dimensions, $L=K\oplus M_1$ with $K$ spanned by $a$ rank-one directions is an $n$-dimensional ideal of $A(\tau)$ with $L$ a principal module, $A(\tau)/L$ smoothable and $L^2=0$: it passes every first-order necessary condition for $L\in\mathcal Y^{\rm sm}_n$ that I know | PROVED | §3.3; the square-zero-modules report, Cor. 2.3(i) | yes (sharpens ALG §4.1 to the hard instances) |
| 6 | **A family of encodings with the nested theorem.** For $k\ge2$, $A_k(\tau)=\mathbb C[U]/(U)^k\ltimes M$: $(A_k(\tau),M)$ is a smoothable pair iff $M$ is principal; $M$ principal $\Rightarrow A_k(\tau)$ smoothable. These are exactly the idealizations of $M$ over quotients of $\mathbb C[U]$ by $\mathrm{GL}(U)$-stable ideals | PROVED (hardness of the pair problem MODULO H) | §4.1 | yes ($k=2$ is ALG) |
| 7 | **Socle reduction (one named lemma).** For every $k\ge2$: $M$ principal $\iff\mathcal Y^{\rm sm}_n(A_k(\tau))\not\subseteq\Sigma_k:=\{L: L\cap S^{k-1}U\ne0\}$. Hence soundness of $A_k$ ($A_k(\tau)$ smoothable $\Rightarrow M$ principal) is equivalent to the **Socle-Avoidance Lemma**: if $\mathcal Y^{\rm sm}_n(A_k(\tau))\ne\emptyset$ it contains an ideal meeting $S^{k-1}U$ trivially | PROVED (the equivalence); the lemma OPEN | §4.2 | yes ($k=2$ is ALG Lemma 3.3(ii) rephrased) |
| 8 | **No combinatorial escape.** For every local base $B$ and every idealization $B\ltimes M$ there are graded $n$-dimensional ideals meeting $\mathrm{soc}(B)$. No Hilbert-function, socle or grading constraint on an idealization can force the relevant ideal to be $M$ | PROVED | §4.3 | yes |
| 9 | **$k=3$ trade-off.** In $A_3(\tau)$ the active alternatives of claim 5 are not ideals and the transposed route of claim 4 does not exist; but inert alternatives $J\oplus M_1$ ($J\subseteq S^2U$, $\dim J=a$) pass the same first-order tests for **every** $\tau$, and the dimension count that proves generic $A(\tau)$ non-smoothable proves nothing for any $A_3(\tau)$. $k\ge4$ adds further inert alternatives. Verdict: $A_2=A(\tau)$ remains the best idealization | PROVED (each statement); "best" is a judgement | §4.4 | yes |
| 10 | **Gorenstein trivial extension.** For every positively graded local $A$: $A$ smoothable $\iff\mathcal Y^{\rm sm}_{\dim A}(A\ltimes A^*)\not\subseteq\{L:L\cap\mathrm{soc}(A)\ne0\}$. So the Gorenstein encoding has the same socle form, stacked on top of the one for $A(\tau)$ | PROVED | §5.1 | yes (ALG had the easy arrow only) |
| 11 | Gorenstein bases $(1,r,1)$, fibre products $A\times_E A=E\ltimes M^{\oplus2}$, gluing with rigid pieces | no easy direction for Gorenstein bases (the quadric is not known to the reduction); fibre products: easy direction PROVED, soundness OPEN and weaker; rigid gluing: no mechanism | §5.2 | yes |
| 12 | Maximal-ideal form: $A$ smoothable $\Rightarrow\mathfrak m$ principal (as a module over the generators); converse would give soundness for free (low part $=\mathbb C$) but is a symmetrization problem | $\Rightarrow$ PROVED; $\Leftarrow$ OPEN | §5.3 | yes |

## 2. Kills

### 2.1 Non-local encodings (claim 1)

**Lemma 2.1.** A finite algebra $A=A_1\times A_2$ is smoothable iff $A_1$ and $A_2$ are.

*Proof.* $\Leftarrow$: CEVV, Lemma 4.2 (statement and proof read: the Chinese remainder theorem defines a rational map $\mathrm{Hilb}\times\mathrm{Hilb}\dashrightarrow\mathrm{Hilb}$ sending pairs of reduced schemes to reduced schemes). $\Rightarrow$: let $\mu_t\to\mu$ in $\mathrm{Alg}_N$ with $\mu_t\cong\mathbb C^N$, and let $e$ be the idempotent of $A=(\mathbb C^N,\mu)$ with $eA=A_1$. Multiplication $L^t_e$ by the vector $e$ in $\mu_t$ converges to $L_e$, a projection, so for $t$ near $0$ the spectrum of $L^t_e$ lies in two small discs around $0$ and $1$. In $\mu_t\cong\mathbb C^N$, $L^t_e$ is diagonal in the idempotent basis, and its Riesz projection $P_t$ for the disc around $1$ is multiplication by the idempotent $\varepsilon_t=\sum\{e_i(t): e(p_i)\text{ near }1\}$. Riesz projections depend continuously on the operator when no eigenvalue crosses the contour, so $P_t\to L_e$. The unit $1_t$ of $\mu_t$ converges to the unit of $\mu$ (it is the unique solution of the linear system $\mu_t(u,\cdot)=\mathrm{Id}$, uniquely solvable at $t=0$). Hence $\varepsilon_t=P_t(1_t)\to e$, the subalgebras $\varepsilon_t\mu_t\cong\mathbb C^{\dim A_1}$ converge in the Grassmannian to $eA$ with converging structure constants, and $A_1$ is smoothable. $\square$

Consequence: any gadget supported at a second point of $\mathrm{Spec}$ (adjoined idempotents, extra reduced points, a non-local base) contributes an independent factor. Since a module over a commutative algebra splits along its idempotents, a module cannot straddle two points either. Only local encodings can couple the module to anything.

### 2.2 The module cannot be made cyclic (claim 2)

**Lemma 2.2.** Let $E'\subseteq\mathrm{End}(M)$ be a commutative subalgebra containing $E$. Then $M$ is not a cyclic $E'$-module.

*Proof.* A faithful cyclic module over a commutative algebra is isomorphic to the algebra, so $\dim E'=\dim M=n=\dim E$ and $E'=E$. But $M/\mathfrak m_EM=M/M_1\cong M_0$ has dimension $a\ge2$ on the hard instances, so $M$ is not cyclic over $E$. $\square$

Principality depends only on the image algebra (the square-zero-modules report, Lemma 3.1, reproving Jelisiejew–Šivic Lemma 4.21). Since cyclic modules are exactly Hilbert-scheme points, every encoding of the hardness into $\mathrm{Hilb}$ must change the module (idealize it, enlarge it, dualize it). This is why all candidates below are idealizations or their relatives.

## 3. Smoothing mechanisms for idealizations

### 3.1 The reduced-base lemma (claim 3)

**Lemma 3.1.** Let $B$ be an algebra and $N$ a finite $B$-module. Suppose there are algebra structures $B_t\cong\mathbb C^{\dim B}$ on the vector space of $B$ and $B_t$-module structures $N_t$ on the vector space of $N$ converging to those of $B$ and $N$. Then $B\ltimes N$ is smoothable. If moreover $N'\subseteq N$ is a subspace that is a $B_t$-submodule for all $t$, then $(B\ltimes N,N')$ is a smoothable pair.

*Proof.* With idempotents $e_1,\dots,e_m$ of $B_t$, $N_t=\bigoplus e_iN_t$ and $B_t\ltimes N_t\cong\prod_i(\mathbb C\ltimes e_iN_t)\cong\prod_i\mathbb C[x_1,\dots,x_{d_i}]/(x)^2$, $d_i=\dim e_iN_t$. Each factor is smoothable ($d_i+1$ affinely independent points contracted by a homothety; CEVV note every $(1,d)$ algebra is smoothable), so the product is (Lemma 2.1). The structure constants of $B_t\ltimes N_t$ converge to those of $B\ltimes N$, and the smoothable locus is closed. For the pair: $N'$ is an ideal of each $B_t\ltimes N_t$, a product of ideals $(e_iN')$ of the factors, each $(\mathbb C[x]/(x)^2,\text{subspace of }(x))$ a smoothable pair (contract points of a coordinate simplex, the ideal being the functions supported on a subset of the non-origin vertices); products and limits preserve smoothable pairs. $\square$

ALG Lemma 3.1 is the case $B=E$, $N=M$, $N_t$ regular.

### 3.2 The transposed route (claim 4)

$A(\tau)$ depends only on the bilinear map $U\times M_0\to M_1$, $(u,m)\mapsto\tau(u)m$, which is symmetric in its two inputs up to swapping. So $A(\tau)=B'\ltimes N$ with $B'=\mathbb C\oplus M_0$ ($M_0^2=0$), $N=U\oplus M_1$ ($N^2=0$), $m\in M_0$ acting by $u\mapsto\tau(u)m$, $M_1\mapsto0$. Write $\iota'(X)$ for $X\in\mathrm{Hom}(U,M_1)$ placed as the nilpotent $U\to M_1$ block of $\mathrm{End}(N)$, and $\tau^{\mathsf T}(m)=\tau(\cdot)m$; conciseness makes $\tau^{\mathsf T}$ injective, so $\dim\tau^{\mathsf T}(M_0)=a$.

**Proposition 3.2.** Let $U=\bigoplus_{i=0}^{a}U_i$, $M_1=\bigoplus_{i=0}^{a}W_i$ (summands may be zero) with projections $P_{U,i}$, $P_{W,i}$, and $G\in\mathrm{Hom}(U,M_1)$. Put $X_i=GP_{U,i}-P_{W,i}G$. If $\tau^{\mathsf T}(M_0)=\mathrm{span}(X_0,\dots,X_a)$, or is a Grassmannian limit of such spans, then $A(\tau)$ is smoothable.

*Proof.* $\sum_iX_i=G-G=0$. Let $g_\sigma=\begin{pmatrix}1&0\\G/\sigma&1\end{pmatrix}$ on $N=U\oplus M_1$ and $Q_i=g_\sigma\,\mathrm{diag}(P_{U,i},P_{W,i})\,g_\sigma^{-1}=\begin{pmatrix}P_{U,i}&0\\X_i/\sigma&P_{W,i}\end{pmatrix}$. The $Q_i$ are complementary idempotents, so $D_\sigma=\mathrm{span}(Q_i)\cong\mathbb C^{a+1}$, and $\sigma Q_i\to\iota'(X_i)$. Write $\tau^{\mathsf T}(m_j)=\sum_i\lambda_{ij}X_i$ for a basis $m_j$ of $M_0$ and put $Y_j(\sigma)=\sigma\sum_i\lambda_{ij}Q_i\to\iota'(\tau^{\mathsf T}(m_j))$. Then $\mathrm{Id},Y_1,\dots,Y_a$ is a basis of $D_\sigma$ for small $\sigma$, and $Y_jY_l=\sigma\cdot\big(\sigma\sum_i\lambda_{ij}\lambda_{il}Q_i\big)\to0\cdot\iota'(\cdot)=0$, so $D_\sigma\to B'$ as algebras while $N$ is a $D_\sigma$-module throughout. Lemma 3.1 gives smoothability of $B'\ltimes N=A(\tau)$; closedness handles limits of spans (choose $\tau_j\to\tau$ with $\tau_j^{\mathsf T}(M_0)$ equal to the approximating spans). $\square$

In coordinates, for $u\in U_j$: $\tau(u)=\sum_{l\ne j}(G_{lj}u)\otimes(\lambda_j-\lambda_l)$, where $\lambda_i\in M_0^*$ are the coefficient functionals. So the route covers tensors supported on "root vectors" $\lambda_j-\lambda_l$ of an $a$-simplex in $M_0^*$. A soundness proof for $A(\tau)$ must show that no hard no-instance lies in the closure $\Theta$ of these tensors (or in the larger set where $(B',N)$ is any limit of $(\mathbb C^{a+1},\text{module})$). I could not decide whether $\Theta\subseteq\{\tau: M\text{ principal}\}$: a parameter count bounds $\dim\Theta$ above by roughly $8a^2$ in format $b=a+1$, against the upper bound $7a^2+a-1$ for the principal locus (the square-zero-modules report §3.3), so the counts do not decide it; a lower bound on $\dim\Theta$ would.

### 3.3 The active alternative on the hard instances (claim 5)

**Proposition 3.3.** Let $\tau$ be in collision shape and suppose its rank-one directions $u_1,\dots,u_{r-1}$ ($\tau(u_i)=w_i\beta_i^{\mathsf T}$) span a subspace of dimension $\ge a$ (true if they are linearly independent, since $r-1\ge a$). Let $K$ be spanned by $a$ independent ones. Then $L=K\oplus M_1$ is an $n$-dimensional ideal of $A(\tau)$ and

- (N1) $L$ is a principal module over $\mathbb C[U\oplus M_0]$;
- (N2) $A(\tau)/L$ is smoothable;
- (N3) $L^2=0$, so $L$ is its own candidate complementary ideal ($L\subseteq\mathrm{ann}(L)$, $\dim L=n$).

*Proof.* Ideal: $U\cdot K=0$, $M_0\cdot K=\tau(K)M_0\subseteq M_1$, everything kills $M_1$. (N1): $U$ acts on $L$ by zero; $m\in M_0$ acts by $S_m:K\to M_1$, $S_m(u_i)=\beta_i(m)w_i$, so the tensor $\sum_i\beta_i\otimes u_i^*\otimes w_i$ of the square-zero module $(K\to M_1)$ has rank $\le a\le\max(a,b)$, and the square-zero-modules report Corollary 2.3(i) makes it principal; zero operators do not change principality. (N2): $A/L=\mathbb C\oplus U/K\oplus M_0$ with square-zero maximal ideal. (N3): $U^2=0$, $U\cdot M_1=M_0\cdot M_1=0$. $\square$

So the bad ideals of ALG §4.1 are not merely possible in general: on exactly the instances the reduction produces, specific ones pass every first-order test. Excluding them needs a second-order (extension-class) argument: the $A$-module $A$ is a non-split extension of $A/L$ by $L$ with cocycle given by $\tau$ on $M_0\to M_1$, and must be a limit of split extensions with disjoint supports.

## 4. The family $A_k(\tau)$ and the socle reduction

### 4.1 Nested theorem for every $k$ (claim 6)

Let $B_k=\mathbb C[U]/(U)^k$ ($k\ge2$), acting on $M$ through $B_k\to E$ (so $S^{\ge2}U$ acts by $0$), and $A_k(\tau)=B_k\ltimes M$, of dimension $\binom{r+k-1}{r}+n$, computed from $\tau$ in polynomial time for fixed $k$. $A_2(\tau)=A(\tau)$. The $\mathrm{GL}(U)$-stable ideals of $\mathbb C[U]$ are graded (scalars) with each graded piece $0$ or all of $S^dU$ (irreducibility), hence equal to $(U)^k$; so $B_k$ are the only bases that are quotients of $\mathbb C[U]$ by $\mathrm{GL}(U)$-stable ideals and map onto $E$. Such uniformity matters because the reduction does not know the circuit configuration that witnesses principality (§5.2).

**Theorem 4.1.** For every $k\ge2$: $(A_k(\tau),M)$ is a smoothable pair iff $M$ is principal. In particular $M$ principal $\Rightarrow A_k(\tau)$ smoothable, and deciding smoothability of the pair is NP-hard modulo H.

*Proof.* ($\Rightarrow$) As in ALG Theorem 3.2: lifts of $u_k$ act on the coordinate ideals $L_t\to M$ by commuting diagonalizable operators converging to $\iota(\tau(u_k))$.

($\Leftarrow$) By ALG Theorem 2.1, $\tau(U)\subseteq\lim S_j$ with $S_j$ spanned by at most $n$ rank-one matrices of zero sum. All $S_j$ (after passing to a subsequence) have one dimension $d$, with $r\le d\le n-1=r$; a zero-sum family spanning $r=n-1$ dimensions has exactly $n$ members and only the all-ones relation, i.e. it is a circuit. Choose bases $\tau_{j,k}\to\tau(u_k)$ of $S_j$; by closedness of the set of $\tau$ for which the pair is smoothable it suffices to treat $\tau_j$. Write $\tau_{j,k}=\sum_{i=1}^n a_{ki}R_i$. The points $a_i=(a_{1i},\dots,a_{ri})\in\mathbb C^r$ are affinely independent: the rows of $(a_{ki})$ are independent because the $\tau_{j,k}$ are, and $(1,\dots,1)$ is not in the row space because $\sum_ic_k a_{ki}=1\ \forall i$ would give $\sum_kc_k\tau_{j,k}=\sum_iR_i=0$. The dilation of the square-zero-modules report Lemma 2.1 gives rank-one idempotents $e_i(t)$ summing to $\mathrm{Id}_M$ and a scalar $\sigma(t)\to0$ with $Y_k(t)=\sigma(t)\sum_ia_{ki}e_i(t)\to\iota(\tau_{j,k})$; the joint eigenvalues of $(Y_k(t))_k$ are the points $\sigma(t)a_i$.

Add a set $P$ of $\binom{r+k-1}{r}-n$ generic points. Affinely independent points impose independent conditions on polynomials of degree $\le1$, hence on degree $<k$, and generic further points impose independent conditions on the remaining space; so no nonzero polynomial of degree $<k$ vanishes on $\Pi=\{a_i\}\cup P$, whose size is $\dim\mathbb C[U]_{<k}$. The homothety family $\sigma(t)\Pi$ has ideals converging to the ideal of lowest-degree forms of $I(\Pi)$, which contains $(U)^k$ and has the same colength, so equals it. Let $B_t=\mathbb C[U]/I(\sigma(t)\Pi)$ (reduced, structure constants in the monomial basis of degree $<k$ converging to those of $B_k$). $B_t$ acts on $M$ by $y_k\mapsto Y_k(t)$: polynomials vanishing on $\sigma(t)\Pi$ vanish at the joint eigenvalues. Monomials act by $Y(t)^\alpha\to\iota(\tau)^\alpha$, which is $0$ for $|\alpha|\ge2$, so the module structures converge to that of $M$. Lemma 3.1 with $N'=N=M$ gives that $(A_k(\tau_j),M)$ is a smoothable pair. $\square$

### 4.2 The socle reduction (claim 7)

Grade $A_k(\tau)$ by weight $d$ on $S^dU$, $k$ on $M_0$, $k+1$ on $M_1$; this is an algebra grading, so $\lambda(s)=s^{\text{weight}}$ acts by automorphisms. $A_{<k}=B_k$ and $A_{\ge k}=M$.

**Lemma 4.2 (top flow).** If $L\in\mathcal Y^{\rm sm}_n(A_k)$ and $L\cap B_k=0$ then $M\in\mathcal Y^{\rm sm}_n(A_k)$.

*Proof.* $\lim_{s\to\infty}\lambda(s)L=\bigoplus_d\mathrm{pr}_d(L\cap A_{\le d})$ lies in $\mathcal Y^{\rm sm}_n$ (closed, $\mathrm{Aut}$-stable). Its components of weight $<k$ vanish because $L\cap A_{<k}=0$; it has dimension $n=\dim A_{\ge k}$, so it is $A_{\ge k}=M$. $\square$

**Theorem 4.3.** $M$ is principal iff $\mathcal Y^{\rm sm}_n(A_k(\tau))\not\subseteq\Sigma_k=\{L:L\cap S^{k-1}U\ne0\}$.

*Proof.* If $M$ is principal, $M\in\mathcal Y^{\rm sm}_n$ by Theorem 4.1 and $M\cap B_k=0$. Conversely let $L\in\mathcal Y^{\rm sm}_n\setminus\Sigma_k$. $L\cap B_k$ is an ideal of the subalgebra $B_k$; a nonzero ideal of a local algebra meets its socle, and $\mathrm{soc}(B_k)=S^{k-1}U$. So $L\cap B_k=0$, Lemma 4.2 gives $M\in\mathcal Y^{\rm sm}_n$, and Theorem 4.1 gives principality. $\square$

**Socle-Avoidance Lemma $(\mathrm{SA}_k)$, the single open statement.** If $A_k(\tau)$ is smoothable, then some smoothable-pair ideal of dimension $n$ meets $S^{k-1}U$ trivially. $\mathrm{SA}_k$ on the hard no-instances is equivalent to soundness of $\tau\mapsto A_k(\tau)$ there, hence (with H) to NP-hardness of smoothability via this encoding. Note $\Sigma_k$ is a single Schubert-type closed condition, and $\mathcal Y^{\rm sm}_n$ contains the limits of all $\binom{N}{n}$ coordinate ideals of every smoothing; for each fixed $t$ some coordinate ideal is transversal to the lift of $B_k$ (matroid exchange), so $\mathrm{SA}_k$ is a statement about transversality surviving the limit.

### 4.3 No combinatorial escape (claim 8)

**Proposition 4.4.** Let $B$ be a local algebra, $N$ a $B$-module of dimension $n$, and $s\in\mathrm{soc}(B)$ nonzero (homogeneous if graded). Then $sN$ is a proper submodule, and for every submodule $L_N\supseteq sN$ of dimension $n-1$ (these exist, $B$ being local), $L=\mathbb Cs\oplus L_N$ is an $n$-dimensional ideal of $B\ltimes N$ meeting $\mathrm{soc}(B)$.

*Proof.* $s$ is nilpotent on $N$, so $sN\ne N$; $B\cdot sN=sN$ since $Bs=\mathbb Cs$. Composition series of $N/sN$ have one-dimensional factors. Closure: $Bs=\mathbb Cs$, $N\cdot s=sN\subseteq L_N$, $BL_N\subseteq L_N$, $N\cdot L_N=0$. $\square$

So for every idealization the set $\Sigma$ of Theorem 4.3 contains ideals, graded ones included; soundness can never follow from ideal combinatorics, Hilbert-function or socle-dimension constraints alone. It must use smoothability itself (second-order data). Two kinds arise: if $s$ acts nontrivially on $N$ ("active socle", forced when $B=E$, where $\mathrm{soc}(E)=U$) and if $s$ acts by zero ("inert socle", forced as soon as $B\to E$ has a kernel, since $\mathrm{soc}(B)\subseteq\ker(B\to E)$ whenever $u\cdot B$ must be large; see 4.4).

### 4.4 The $k=3$ trade-off (claim 9)

**(a) Active alternatives vanish.** Let $L=L_B\oplus L_M$ be a graded $n$-dimensional ideal of $A_3$ with $L_B\cap U\ne0$. Graded means $L_B$ contains some $0\ne u\in U$; then $L\supseteq\mathbb Cu\oplus u\cdot U\oplus\tau(u)M_0$ with $\dim u\cdot U=r$ ($\mathbb C[U]$ is a domain) and $\tau(u)M_0\ne0$, so $\dim L\ge r+2>n$. Hence graded members of $\mathcal Y^{\rm sm}_n(A_3)$ have $L_B\subseteq S^2U$, which acts by zero on everything ($S^2U\subseteq\mathrm{soc}(A_3)$). (For $k\ge4$, $L=\mathbb Cf\oplus f\cdot U$ with $f\in S^{k-2}U$ is an inert $n$-dimensional ideal with $L_M=0$, so larger $k$ only adds alternatives.)

**(b) The transposed route disappears.** In $A_3$, $\{x\in\mathfrak m/\mathfrak m^2:x^2=0\}=M_0$ ($(u+m)^2=u^2+2\tau(u)m$ and $u^2\ne0$ in $S^2U$), so every automorphism preserves $M_0$; an idealization presentation $B''\ltimes N''$ with $N''^2=0$ needs $B''$ a subalgebra containing a complement of $M_0$, hence $U$ and $U^2=S^2U$, so $B''\supseteq B_3$ and $N''=M$ up to automorphism. By Lemma 3.1 the only reduced-base route is the one through $M$, which forces principality.

**(c) Inert alternatives pass all first-order tests for every $\tau$.** For any $a$-dimensional $J\subseteq S^2U$, $L=J\oplus M_1\subseteq\mathrm{soc}(A_3)$ is an $n$-dimensional ideal; as a module it is zero (principal); $L^2=0$; and $A_3/L\cong\big(\mathbb C[U]/((U)^3+J)\big)\times_{\mathbb C}\mathbb C[M_0]/(M_0)^2$. This is smoothable for suitable $J$, independently of $\tau$:
- $R\times_{\mathbb C}\mathbb C[x]/(x^2)$ is the flat limit of $R\sqcup\{(0,t)\}$ (ideal $(I_R+(x))\cap(y,x-t)=I_R+x(y)+(x(x-t))$, colength $\dim R+1$), so fibre product with a square-zero algebra preserves smoothability (induct on $\dim M_0$);
- for $N'=\binom{r+2}{2}-a$ generic points of $\mathbb C^r$ ($N'\ge r+1$), the degree-$\le2$ polynomials vanishing on them form an $a$-dimensional space with no member of degree $\le1$; their quadratic leading forms span some $a$-dimensional $J$, all cubics are leading forms, and the homothety limit is $\mathbb C[U]/((U)^3+J)$ (equal colength).

**(d) The dimension method is void.** Because $\mathfrak m^3=0$ in $A_3$, every linear map $\delta:U\oplus M_0\to\mathfrak m^2=S^2U\oplus M_1$ defines an automorphism $v\mapsto v+\delta(v)$. So $\dim\mathrm{Aut}A_3(\tau)\ge(r+a)\big(\binom{r+1}2+b\big)$. The locus of ideals in $\mathrm{Hilb}_N(\mathbb A^{D})$ ($D=r+a$) with quotient isomorphic to some $A_3(\tau)$ has dimension at most $\dim(\text{tensors})+DN-\dim\mathrm{Aut}\le rab+DN-(r+a)\binom{r+1}2\le DN$, using $ab\le(r+1)^2/4\le\binom{r+1}2$. The same count for $A_2$ is what proves generic $A(\tau)$ non-smoothable (ALG Prop. 4.1); for $A_3$ it can never exceed the dimension $DN$ of the smoothable component. The large inert socle behaves like the trivial summands that make square-zero modules principal (the square-zero-modules report claim 7).

Verdict: $k=3$ trades active alternatives that need special structure of $\tau$ (claim 5 needs rank-one directions) for inert ones that need none. $A_2=A(\tau)$ stays the best idealization, and its soundness is exactly $\mathrm{SA}_2$, i.e. ALG Lemma 3.3(ii) turned into a single Schubert condition.

## 5. Other encodings

### 5.1 Gorenstein trivial extension (claim 10)

Let $A=\bigoplus_{w=0}^{D}A_w$ be positively graded local and $G=A\ltimes A^*$. Give $(A_w)^*$ weight $c-w$ with $c>2D$; then $x\in A_p$, $f\in(A_w)^*$ give $xf\in(A_{w-p})^*$ of weight $c-w+p$, an algebra grading with $G_{<c-D}=A$ and $G_{\ge c-D}=A^*$.

**Proposition 5.1.** $A$ is smoothable iff $\mathcal Y^{\rm sm}_{\dim A}(G)\not\subseteq\{L:L\cap\mathrm{soc}(A)\ne0\}$.

*Proof.* If $A_t\cong\mathbb C^N\to A$, then $(A_t\ltimes A_t^*,A_t^*)\cong((\mathbb C[\varepsilon]/\varepsilon^2)^N,(\varepsilon)^N)$ is a smoothable pair converging to $(G,A^*)$, and $A^*\cap A=0$. Conversely, $L\cap A$ is an ideal of the subalgebra $A$; if it misses $\mathrm{soc}(A)$ it is $0$, the top flow (Lemma 4.2's argument) gives $(G,A^*)$ a smoothable pair, and the quotient $G/A^*\cong A$ of a smoothable pair is smoothable (quotient structure constants converge). $\square$

So "$G$ smoothable $\Rightarrow A$ smoothable" is again a socle-avoidance statement, with $\mathrm{soc}(A(\tau))=M_1$; the Gorenstein encoding $\tau\mapsto A(\tau)\ltimes A(\tau)^*$ needs two such lemmas.

### 5.2 Gorenstein bases, fibre products, rigid gluing (claim 11)

- **Gorenstein base $B_q=\mathbb C\oplus U\oplus\mathbb Cs$** ($uu'=q(u,u')s$). In the proof of Theorem 4.1, adding one point $p$ to the circuit configuration gives, in the homothety limit, $B_q$ with $q\propto(\sum\mu_ia_i)^2-\sum\mu_ia_i^2$, where $p=\sum\mu_ia_i$. The achievable $q$ depend on the circuit configuration $\{a_i\}$, which the reduction does not know, and $B_q\ltimes M$ depends on $(q,\tau)$ jointly. No uniform easy direction; not pursued. It also keeps active alternatives $K\oplus\mathbb Cs\oplus M_1$, $\dim K=a-1$.
- **Fibre product** $A(\tau)\times_EA(\tau)=E\ltimes(M\oplus M)$: easy direction by Lemma 3.1 with $N_t$ two copies of the regular module. Soundness would need "$(E,M^{\oplus2})$ a limit of $(\mathbb C^n,\text{faithful})$ $\Rightarrow M$ principal", which looks weaker than the original, since doubling adds room in the zero-sum criterion. More copies: worse.
- **Gluing with a rigid or non-smoothable piece** $R$ (e.g. $A(\tau)\times_{\mathbb C}R$): if $R$ is non-smoothable the result is expected non-smoothable for all $\tau$; if $R$ is smoothable nothing couples it to $M$. I found no mechanism.

### 5.3 The maximal-ideal form (claim 12)

For a local $A$, $(A,\mathfrak m)$ is a smoothable pair iff $A$ is smoothable (every codimension-one ideal is $\mathfrak m$), so $A$ smoothable $\Rightarrow\mathfrak m$ principal over the generators. Here the low part is $\mathbb C$, so the socle reduction is vacuous. For $A(\tau)$, $\mathfrak m$ is the square-zero module $U\oplus M_0\to M_1$ with $r+a$ symmetrized slices $(u',m)\mapsto\tau(u)m+\tau(u')m_0$. A converse "$\mathfrak m$ principal $\Rightarrow A$ smoothable" would give a sound encoding of a different (symmetrized) module problem. But the decompositions coming from a smoothing are symmetric (the rank-one pieces are $p_i\otimes p_i$ for the points $p_i$), and turning an arbitrary zero-sum decomposition into a symmetric one is the whole difficulty. OPEN.

## 6. Prior-art notes

- Read: Cartwright–Erman–Velasco–Viray 0803.0341, Lemma 4.2, Lemma 4.3, Corollary 4.4 (statements and proofs), and the statements of Propositions 4.12–4.13 as quoted by the earlier report. Earlier reports of this programme (the idealization report and the square-zero-modules report) read in full; their results are used as cited (Theorem 2.1 / zero-sum criterion; Lemma 2.1 dilation; Corollary 2.3(i); Lemma 3.1 algebra invariance; Theorem 3.2 nested direction; Lemma 3.3 torus lemma; Prop. 4.1 dimension count).
- Jelisiejew–Šivic 2106.13137: only as cited in the square-zero-modules report (Lemma 4.21); not reread.
- arXiv API searches (titles/abstracts): smoothable with idealization (found 1712.06392 "Smoothable Gorenstein points via marked schemes and double-generic initial ideals", 1005.1677 "Poincaré series and deformations of Gorenstein local algebras with low socle degree", 1807.10373 "Smoothable zero dimensional schemes and special projections of algebraic varieties"; titles only, none about idealizations of modules); smoothable with "fiber product", "trivial extension", "local components": no hits; with "connected sum": only 4-manifold topology; "nested Hilbert scheme" with smoothable: 2601.16765 "Components of the nested Hilbert scheme of few points" (title only; few points, far below our lengths). No statement relating smoothability of an idealization to principality of the module, and no complexity result on smoothability, was found.
- The locality lemma (claim 1) is folklore. CEVV prove only the "if" direction; the "only if" proof here is ours.
- Dependence: the hardness consequences rest on H (unaudited repository packages). Everything else is self-contained modulo the cited earlier reports.

## 7. Open questions, most promising first

1. **$\mathrm{SA}_2$ on the hard no-instances, first test case.** Show that $(A(\tau),K\oplus M_1)$ is not a smoothable pair when $K$ is spanned by $a$ rank-one directions of a collision-shape $\tau$ (Proposition 3.3). It passes every first-order test, so the argument must use the extension class: $A(\tau)$ as an $A$-module is the non-split extension of $A/L$ by $L$ with cocycle $\tau|_{M_0\to M_1}$, and it must be a limit of split extensions with disjoint supports. A zero-sum-type criterion for flags of commuting tuples (nested principal component) would be the natural tool; for the flag $M\subset A$ it reduces to the known nested theorem.
2. **Exclude the transposed route** (Proposition 3.2) on hard no-instances, or show $\Theta\subseteq\{\text{principal}\}$. A lower bound $\dim\Theta>\dim\{\text{principal}\}$ in some format would instead show that $A(\tau)$ is unsound for general concise $\tau$.
3. **$\mathrm{SA}_3$ for the inert ideals $J\oplus M_1$.** Even though §4.4(c,d) are warning signs, they are not proofs of smoothability. If $A_3(\tau)$ were shown non-smoothable for some non-principal $M$, then $A_3$ would have no active alternatives and no transposed route, and would be the cleaner encoding.
4. **Symmetrization (claim 12)**: for cube-zero local algebras, does principality of $\mathfrak m$ imply smoothability?
