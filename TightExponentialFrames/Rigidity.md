# Local finiteness of tight exponential frames below redundancy two

For a measurable set $E\subset\mathbb R$ of finite positive measure, write $e_\lambda(x)=e^{2\pi i\lambda x}$. Use the unnormalized convention
$$
 \sum_{\lambda\in\Lambda}|\langle u,e_\lambda\rangle_{L^2(E)}|^2
       = A\|u\|_{L^2(E)}^2 \qquad (u\in L^2(E)).
 \tag{1}
$$
The redundancy is $A/|E|$. Frequencies may initially be listed with multiplicity. Identify two frequency lists if one is a translate of the other. No boundedness or regularity of the sets is required.

**Theorem 1.** Fix a measurable set $B$ of finite positive measure and $0<M<2|B|$. For some $\delta>0$, among *all* domains $E$ with
$$
                   |B\setminus E|<\delta
$$
and all frames (1) with $A\le M$, there are only finitely many normalized frequency lists
$$
                        [A\Lambda].
$$
Each list is simple and periodic with an integer period $N$ and $N$ representatives per period. There is no smallness condition on $E\setminus B$. There is also a choice of $\delta$ for which every such normalized list works on $B$ at some bound at most $M$.

In particular, **every tight exponential frame on the line of redundancy strictly below two is periodic**. For fixed redundancy and fixed measure there are locally only finitely many choices even before dilation. For a fixed domain and variable bound the normalization is essential. The interval $[0,1]$ admits $A^{-1}\mathbb Z$ at every real $A\ge1$ by restriction from $[0,A]$.

**Theorem 2.** The representatives of each normalized list can be translated to make their phases $e^{2\pi i\gamma_j/N}$ algebraic. More generally, for fixed distinct integer exponents $J$ with $|J|>N/2$, only finitely many $N$-tuples of unit complex numbers up to common rotation make the columns $(z_i^j)_{i=1}^N$, $j\in J$, orthogonal. Each solution with $z_1=1$ is algebraic and infinitesimally rigid.

The threshold is sharp. At two an interval has continuously many normalized translation classes. At every greater redundancy it has a nonperiodic frame. We give the details below.

The proof uses the displacement argument of [Periodicity of translation sets and spectra, §§1–5](../PeriodicConfigurations/Periodicity.md). The new step is a common interpolation estimate for varying domains, varying densities and nonorthogonal exponentials. The [general existence theorem of Nitzan, Olevskii and Ulanovskii](https://arxiv.org/abs/1410.5693) allows distinct upper and lower frame bounds.

## 1. Common windows for the frame equations

Use the Fourier transform with kernel $e^{-2\pi i x\xi}$. In (1) we may restrict all tests to any measurable subset of $E$ by zero extension. Testing a single frequency gives $|E|\le A$. Fix $M/2<b<|B|$ and assume $\delta<|B|-b$. Thus $b\le A\le M$. If this interval is empty there is nothing to prove.

Choose a compact $K\subset B$ of density points of $B$ with $|K|>b$. Put $U=K\cap E$ and $\kappa=|U|$. By reducing $\delta$ we ensure $\kappa\ge b$. The use of $U$ in (1) also yields uniform separation. Testing $e_\lambda$ on $U$ gives
$$
       |\widehat{\mathbf1_U}(\lambda-\mu)|^2\le A\kappa-\kappa^2
$$
for every other occurrence $\mu$. This excludes repetitions and small differences uniformly, since $U\subset K$ is bounded and $2\kappa^2-A\kappa\ge b(2b-M)>0$.

For $V=B\cap E$ set $q_V=\mathbf1_V*\mathbf1_{-V}$. On $K-K$ the continuous function $q_B$ is strictly positive by the density point property. Moreover $\|q_B-q_V\|_\infty\le 2\delta$. Thus $q_V$ stays positive throughout a fixed neighborhood of $K-K$ after reducing $\delta$ again.

Write $\Gamma=A\Lambda$, with sites $\gamma_i=A\lambda_i$. Testing (1) on $V$ with all real frequencies shows
$$
 f*\delta_\Gamma=1,\qquad
 f(x)=\frac{|\widehat{\mathbf1_V}(x/A)|^2}{A|V|},
 \qquad \widehat f(\xi)=q_V(A\xi)/|V|.
$$
Here $\delta_\Gamma$ is counting measure and $\int f=1$. For each $A_0\in[b,M]$ we can choose a symmetric relatively compact open set $S$ and a smaller symmetric compact set $L\subset S$ containing a neighborhood of zero such that
$$
             (K-K)/A\subset L,\qquad \widehat f>0\ \text{on }S
$$
for every $A$ sufficiently close to $A_0$. This follows by compactness and continuity of dilation. Take a finite cover of the bound interval by these neighborhoods. Work within any one of them. By local Fourier division as in §1 of the linked argument, for every Schwartz $g$ with Fourier support compact in $S$ we have
$$
                       g*\delta_\Gamma=\int g .
 \tag{3}
$$
Only the window and the right hand side have to be common. The divisors $f$ can depend on the frame.

## 2. The uniform lower estimate

Choose an even nonnegative $\rho\in C_c^\infty(S)$ at least $M$ on $L$. Since $q_U\le\kappa\le M$, this majorizes $q_U(A\,\cdot)$. The quadratic form
$$
 \int \rho(\xi)\left|\sum_i a_i e^{2\pi i\gamma_i\xi}\right|^2\,d\xi
$$
for finite sequences dominates the form with matrix
$$
                A^{-1}|\widehat{\mathbf1_U}(\lambda_i-\lambda_j)|^2.
$$
The latter has row sums $\kappa$ by (1) applied to $\mathbf1_U e_{\lambda_i}$, and diagonal entries $\kappa^2/A$. Bounding each off-diagonal product by the mean of the two squares gives the lower bound
$$
           \left(2\kappa^2/A-\kappa\right)\sum_i|a_i|^2
             \ \ge\ b(2b/M-1)\sum_i|a_i|^2 .
 \tag{4}
$$
This is where the strict threshold enters. Taking only the original orthogonality argument would lose both the redundant frames and the uniformity under changes of domain.

## 3. Finiteness for the entire family

Here is how §§2–5 of the linked argument apply to the union of all configurations in one window. By uniform separation and (3), interval counts differ from interval lengths by a bounded constant independent of the frame. Indeed integrate (3) for a fixed nonnegative Schwartz test $\psi$ of integral one with Fourier support compact in $S$ over the interval. Translating an interval by $t$ changes the count by $O(1+|t|)$. Choose the increasing indexing so $\gamma_i-i$ is uniformly bounded. Translate the sites until
$$
 F_\Gamma*\psi=0,\qquad F_\Gamma(x)=i-x\quad(\gamma_i\le x<\gamma_{i+1}).
$$
This is a bounded translation since $F_\Gamma*\psi$ was constant by (3).

Take the product closure of all these displacement sequences and their bilateral shifts. This is a compact shift-invariant family with the same bounds. Shifts preserve the normalization, since they translate sites by integers while relabelling. Equations (3), (4) and the normalization pass to the closure by rapid decay, finite testing and dominated convergence, respectively. No limiting domain is needed.

For two members let $D=F_\Gamma-F_{\Gamma'}$, $d_j=\gamma'_j-\gamma_j$. Then $D*g=0$ for all tests in (3), since the convolution is constant by differentiation and has zero convolution with $\psi$. Also
$$
             \int D(t)h(t)\,dt=\sum_j\int_{\gamma_j}^{\gamma_j+d_j}h(t)\,dt
$$
for Schwartz $h$. By (4) and the cardinal function construction in §3 of the linked argument there exist Schwartz functions $h_i$ with Fourier support in $\operatorname{supp}\rho$ taking values $\mathbf1_{i=j}$ at the sites $\gamma_j$, with uniform rapid decay of the functions and their first derivatives about $\gamma_i$. Explicitly, take translates of $\widehat\rho$ with coefficients in column $i$ of the inverse Gram matrix. Conjugating the Gram matrix by $\operatorname{diag}(e^{ijt})$ gives a smooth operator family by rapid decay and separation. Its inverse has uniformly bounded derivatives of each order by (4), giving rapid off-diagonal decay of the coefficients.

Now §4 of the linked argument applies verbatim. It uses only these uniform estimates and the common window. Multiplying $h_i$ by the $2i$-th power of a narrow-band cutoff at scale $i$ preserves its interpolation values and makes the contribution from $j<\lfloor 3i/4\rfloor$ exponentially small. For all remaining indices the integral equals $\mathbf1_{i=j}d_j+O((1+|i-j|)^{-2}d_j^2)$. Thus
$$
 R_n\le C R_{\lfloor3n/4\rfloor}^2+Ce^{-cn},
          \qquad R_n=\sup_{i\ge n}|d_i|.
$$
For $R_0$ sufficiently small this implies exponential decay by induction. The right tail of $D$ is exponentially integrable and its Fourier transform vanishes near zero, so one-sided uniqueness gives $D=0$.

Thus there is $\epsilon>0$ such that distinct sequences differ by more than $\epsilon$ somewhere in the nonnegative coordinates. Compactness gives a fixed $m$ such that closeness within $\epsilon$ on $[0,m]$ implies closeness within $\epsilon$ at $-1$. Otherwise a limiting pair agrees everywhere but differs by at least $\epsilon$ at $-1$. For any finite collection take $t$ large enough to witness all pairwise separations in $[0,t]$. By backward propagation the blocks on $[t,t+m]$ are pairwise $\epsilon$-separated in a fixed compact cube. This bounds the size of every finite collection.

The shift consequently permutes a finite set. Each $\Gamma$ has a positive integer period $N$ with $N$ sites, and there are only finitely many normalized patterns in all the windows together.

## 4. Which scales work?

Write $\Gamma=\{\gamma_1,\dots,\gamma_N\}+N\mathbb Z$, $z_i=e^{2\pi i\gamma_i/N}$ and $T=N/A$. Then $\Gamma/A$ satisfies (1) exactly when
$$
       q_E(kA/N)=0
       \quad\text{for every } k\in\mathbb Z\setminus\{0\}
                        \ \text{with}\ \sum_{i=1}^N z_i^k\ne0 .
 \tag{5}
$$
Indeed for $0\le x<1/T$ write $J_x=\{j\in\mathbb Z:x+j/T\in E\}$, finite almost everywhere. For $u$ with bounded support, Parseval on $[0,1/T)$ turns the left side of (1) into
$$
 \frac1T\sum_{i=1}^N\int_0^{1/T}
           \left|\sum_{j\in J_x}u(x+j/T)\overline{z_i}^j\right|^2 dx .
$$
Since $N/T=A$, equality for all tests is equivalent to orthogonality of the columns $(z_i^j)_i$ for $j\in J_x$ almost everywhere. Necessity follows by testing pairs of coordinates on arbitrary measurable subsets where both occur, and sufficiency extends by density. A difference $k$ occurs on a positive measure set of fibres exactly when $q_E(k/T)>0$. This proves (5).

To finish Theorem 1, discard patterns that cease to occur as $\delta$ decreases. Since the list is finite, any pattern left occurs for a sequence $E_s$ with $|B\setminus E_s|\to0$ and, after passage to a subsequence, $A_s\to A_*\in[b,M]$. For each required zero in (5),
$$
         q_B(kA_s/N)\le q_{E_s}(kA_s/N)+2|B\setminus E_s|\to0 .
$$
Continuity gives (5) on $B$ at $A_*$. Thus for fixed $B$ and $M$ the set of admissible positive bounds up to $M$ is compact.

## 5. Rigidity of the finite phase systems

The mean cardinality of $J_x$ under normalized measure on the fibre parameter interval is $T|E|=N|E|/A>N/2$. Thus there is a finite exponent set $J$ of size $m>N/2$ with orthogonal columns.

Rotate to $z_1=1$. The Laurent equations are $\sum_i z_i^k=0$ for every nonzero $k\in J-J$. Let $v_i$ be any complex logarithmic tangent vector with $v_1=0$. Differentiating and dividing by $k$ gives $\sum_i v_i z_i^k=0$. Subtract the mean from the $v_i$ to obtain $w_i$. Then
$$
             \sum_i w_i z_i^k=0\quad(k\in J-J),
$$
now including zero. Put $V_{ij}=z_i^j/\sqrt N$ for $j\in J$. At a unit-circle solution $P=VV^*$ is an orthogonal projection of constant diagonal $a=m/N>1/2$. The equations give $V^*\operatorname{diag}(w)V=0$. Multiplying on the left by $V$ and on the right by $V^*$ and taking diagonals yields
$$
                 \sum_i |P_{hi}|^2 w_i=0\qquad(1\le h\le N).
$$
The diagonal coefficient is $a^2$, strictly larger than the off-diagonal sum $a-a^2$ by $P^2=P$. Hence $w=0$, and $v_1=0$ gives $v=0$.

Each solution is isolated even in the complex Laurent system by the inverse function theorem. Compactness on the unit torus gives finiteness. For algebraicity, if one coordinate were transcendental it could be included in a transcendence basis of $\mathbb C$ over $\mathbb Q$ and assigned derivative one, extending the derivation through the remaining algebraic extension in characteristic zero. This contradicts tangent rigidity by differentiation of the Laurent equations.

This argument does not establish rational phases in the incomplete case. The complete case has the stronger [Fu–Song rationality theorem](https://arxiv.org/abs/2607.19858).

## 6. Sharpness

On $[0,1]$ the union of $\mathbb Z$ and $\mathbb Z+\theta$ for $0<\theta<1/2$ gives inequivalent lists at bound two by taking two orthonormal bases. For $A>2$, take $1/A<a<1/2$. The [Kargaev construction in Kolountzakis and Lev, Theorem 2.1 and §3](https://arxiv.org/pdf/1505.06833#page=3) supplies a nonperiodic small perturbation $\Gamma$ of the integers for which $\widehat{\delta_\Gamma}=\delta_0$ on $(-a,a)$. Test this identity against the autocorrelation of any smooth function compactly supported in $(0,1/A)$. Its Fourier transform is the squared modulus of the Fourier transform of that function. Thus $\Gamma$ gives (1) with bound one on $[0,1/A]$ by density. Dilation gives the nonperiodic list $\Gamma/A$ with bound $A$ on $[0,1]$.
