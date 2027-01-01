# Exact simultaneous transfer by trace-free forces, thick quadrupoles and vacuum plane waves

Consider the equation

$$
q''=\lambda A(t)q,\qquad q\in\mathbb R^d,\qquad A^t=A,\qquad \operatorname{tr} A=0 .
$$

Write $S_\lambda$ for its transfer matrix from $0$ to $T$ on $(q,q')$. This matrix is symplectic, since the Wronskian pairing of two solutions is constant. The path of transfer matrices starts at the identity and has a unique lift starting at the identity to the connected metaplectic double cover of the symplectic group. Denote the lifted endpoint by $\widehat S_\lambda$. One can simply project all statements to ordinary matrices if the sign of this lift is immaterial.

**Theorem.** Fix $d\ge2$, $T>0$, a finite nonempty list of distinct positive couplings $\lambda_1,\ldots,\lambda_m$, and an integer $r\ge0$. Prescribe arbitrary targets

$$
G_j\in\operatorname{Mp}(2d,\mathbb R)\quad(1\le j\le m)
$$

and arbitrary real symmetric trace-free matrices $M_0,\ldots,M_r$. A **single** real symmetric trace-free profile realizes

$$
\widehat S_{\lambda_j}=G_j\quad(1\le j\le m),\qquad
\int_0^T t^k A(t)\,dt=M_k\quad(0\le k\le r).
$$

Each of the following classes suffices separately.

* Smooth profiles compactly supported in $(0,T)$.
* Matrix polynomials on $[0,T]$.
* Piecewise constant profiles, with positive intervals of zero field at the ends and between the nonzero slabs. The entire list of slab locations and widths can be fixed independently of all targets and moment values. Only the matrices on the slabs vary, with zero allowed.

All assertions also hold with diagonal profiles alone if the moments are diagonal and the projected targets act separately on each coordinate pair $(q_i,q_i')$. Both lifts of each such target are allowed.

**Strength bound.** Put $R=\max_j\|\operatorname{proj}G_j\|$ in Euclidean operator norm and $M=\max_k\|M_k\|$. Each class allows

$$
\|A\|_\infty\le C(1+M+(\log R)^2).
$$

This holds with the fixed slab layout above. Conversely every realization satisfies $M+(\log R)^2\le C'(1+\|A\|_\infty)$. Constants depend only on $d,T,r$ and the list of couplings.

For $d=2$ the diagonal assertion answers the thick-lens representation question posed in the introduction of [Balandin and Orlov, *Explicit thin-lens solution for an arbitrary four by four uncoupled beam transfer matrix*](https://doi.org/10.1103/PhysRevSTAB.15.074001). They give an explicit thin-lens factorization. Here the exact factors are drifts and **positive-length** quadrupoles. With rotations of the quadrupole axes allowed, every coupled symplectic matrix is covered too, since every symmetric trace-free two-by-two matrix is a rotated diagonal one. No bound on the allowed strengths is assumed. The proof gives existence without a numerical value for the uniform slab count.

For vacuum general relativity the theorem prescribes an arbitrary transverse geodesic transfer in a sandwich plane wave, and independently either of the two quantum signs. In particular nonflat waves can have exactly free transmission of all crossing geodesics and free Klein–Gordon transmission in all nonzero null Fourier modes at every mass. Section 6 states the precise scope.

## 1. A recurrent profile with vanishing moments

Work in the product of $m$ metaplectic groups, or in the inverse images of the coordinatewise subgroups for the diagonal assertion. Call this group $\mathcal G$. It is connected also in the latter case. Indeed the subgroup downstairs is a product of copies of $\operatorname{SL}(2,\mathbb R)$, and a full rotation in one coordinate pair interchanges the sheets. To recall the topology, polar decomposition retracts the symplectic group to its orthogonal part $U(d)$, where the winding of the determinant gives the fundamental group $\mathbb Z$. This follows from the simple connectivity of $SU(d)$, also obtained inductively from its actions on unit spheres. The connected double cover corresponds to even winding. In particular the preimage of a compact set is compact, and the covering changes no local differential calculations.

Choose a trace-free diagonal matrix $D=\operatorname{diag}(c_1,\ldots,c_d)$ with nonzero entries having the following properties.

1. The numbers $\lambda_j c_i$ for all $(j,i)$ are pairwise distinct.
2. For each fixed $i\ne k$ the $4m$ exponents
$$
\pm\sqrt{\lambda_j c_i}\ \pm\sqrt{\lambda_j c_k}
$$
are distinct and nonzero, with independent signs and complex square roots.

For $d=2$ take $1,-1$. For $d>2$ the projection of the trace hyperplane onto any pair of coordinates is onto. Each forbidden coincidence for that pair either is impossible for nonzero entries or prescribes one of finitely many ratios $c_i/c_k$, by bringing together the two coefficients of each square root. The two coefficients cannot both vanish for distinct choices since the positive couplings are distinct. Thus a finite union of proper hyperplanes suffices to exclude the bad choices. Both properties persist on replacing $D$ by $-D$.

On $[0,1]$ take the sign function $f$ on $2^{r+1}$ consecutive equal slabs with signs given in order by the coefficients of

$$
\prod_{k=0}^r(1-z^{2^k}).
$$

These are all $\pm1$, starting with $+1,-1$. The zero of order $r+1$ at one shows that the signed sum of any polynomial of degree at most $r$ in the slab index is zero. Integrating each monomial over a slab then gives $\int_0^1 t^k f(t)\,dt=0$ for $k\le r$.

Take $A_0=\epsilon fD$ for sufficiently small fixed $\epsilon>0$. Every scalar monodromy is elliptic. Here is a direct verification. For $w''=\eta f w$, let $C,S$ have initial data $(1,0),(0,1)$. Iterating the integral equation

$$
w(t)=w(0)+tw'(0)+\eta\int_0^t(t-u)f(u)w(u)\,du
$$

gives the trace $C(1)+S'(1)$ as

$$
2+\eta\int_0^1 f
+\eta^2\int_{0<u<t<1} f(t)f(u)(t-u)(1-t+u)\,du\,dt
+O(\eta^3).
$$

The successive integrations converge locally uniformly in $\eta$, by the factorial bound for ordered integration. Write $F(t)=\int_0^t f$. The term with kernel $t-u$ is $-\int F^2$ by integration by parts, since $F(0)=F(1)=0$. The term with kernel $(t-u)^2$ is $-(\int F)^2$ by symmetry and expansion. Thus the quadratic coefficient is strictly negative by the nonconstancy of $F$, while the linear term vanishes. Apply this with each $\eta=\epsilon\lambda_j c_i$. The real determinant-one blocks have trace strictly between $-2$ and $2$, hence are conjugate to rotations.

Consequently the joint lifted endpoint $g$ of $A_0$ has powers with compact closure. Positive powers approach the identity along some sequence, by taking differences of exponents of nearby powers, or by periodicity.

## 2. The joint differential has full rank

The endpoint map includes the $r+1$ moment matrices as additional outputs, in the trace-free symmetric space or its diagonal part. We show surjectivity of its differential at $A_0$, even allowing only piecewise constant variations supported inside the first two slabs.

For a fixed coupling write the fundamental matrix as $\Phi(t)$, and let $Q(t)$ be its top $d$ rows. A variation $B$ of the profile gives the left-translated endpoint differential

$$
\Phi(1)^{-1}\delta\Phi(1)
=\int_0^1 \Phi(t)^{-1}
\begin{pmatrix}0&0\\ \lambda B(t)&0\end{pmatrix}
\Phi(t)\,dt.
$$

Multiplying by the standard symplectic matrix with upper right block $I$ identifies the symplectic Lie algebra with symmetric matrices. Under this identification the integrand becomes $\lambda Q(t)^t B(t) Q(t)$. The diagonal case keeps the symmetric two-by-two blocks on individual coordinate pairs. This is ordinary variation of constants.

At the base profile row $i$ of $Q$ uses just the two initial coordinates of pair $i$. Its nonzero part is a row of two independent scalar solutions, denoted $p_{ji}(t)$ at coupling $\lambda_j$. Pair the output differential against a covector, represented by symmetric matrices $W_j$ in these initial coordinates and a trace-free symmetric matrix polynomial $P(t)$ of degree at most $r$ for the moments. For the diagonal case use only the corresponding blocks and diagonal polynomial. If the pairing vanishes for all indicated variations, then on each of the two open slabs

$$
P(t)+\sum_j\lambda_j Q_j(t) W_j Q_j(t)^t
$$

is scalar. Indeed one can test every admissible constant matrix on every subinterval and the displayed expression is continuous there.

For $i\ne k$, an off-diagonal block of $W_j$ contributes a linear combination of the four products of the respective scalar solutions. On the first slab the two bases of solutions can each be changed invertibly to exponentials. Their four products have the exponents in property 2 multiplied by $\sqrt\epsilon$. All are distinct over the couplings, hence linearly independent together with any polynomial terms. For example differentiate more than $r$ times and use the Vandermonde determinant. Thus all off-diagonal blocks and off-diagonal polynomial entries vanish. This step is unnecessary in the diagonal case.

Let $w_{ji}=p_{ji} W_{j,ii} p_{ji}^t$. On either slab it is a constant plus exponentials of exponents $\pm2\sqrt{\pm\epsilon\lambda_j c_i}$, with the inner sign fixed by the slab. Taking the difference of diagonal entries $i,k$ and using property 1 forces every nonconstant exponential coefficient to be zero. Every $i$ has a partner since $d\ge2$. Hence each $w_{ji}$ is constant on each slab and has the same constant on the two by continuity.

At their common interface a product of two solutions of $w''=\kappa(t)w$ has jump in its second derivative equal to twice the jump in $\kappa$ times its value, since both solutions and their first derivatives are continuous. The same holds for $w_{ji}$. Its two second derivatives are zero, while $\kappa$ changes sign and is nonzero on both sides. Thus $w_{ji}=0$ there and throughout the first slab. Products of the two independent scalar solutions in symmetric degree two are independent there, as seen in the exponential basis. This kills every diagonal block. Finally a scalar trace-free $P$ is zero. The annihilator is trivial, proving the rank claim.

## 3. An open neighborhood of identity at one fixed duration

Select finitely many step variations whose images form a basis of the output tangent space. The finite-dimensional inverse function theorem now realizes a neighborhood of $(g,0)$ in the product of $\mathcal G$ and the moment space, by profiles on $[0,1]$ regular for all those outputs. Here regular means that the differential is onto. In particular an open neighborhood of $g$ is reachable with the moments exactly zero.

Take $n$ such that $g^{1-n}$ belongs to that neighborhood, using recurrence. Concatenate $n-1$ copies of the base with a final copy realizing $g^{1-n}$ and zero moments. The result has lifted endpoint the identity at duration $n$ and still has zero moments, since translation of a monomial of degree at most $r$ preserves that space of polynomials. Variation of the last copy still gives full rank. Right multiplication by the previous transfer is invertible, and translation on moment coordinates is triangular with ones on the diagonal.

We record the stability detail used to impose the profile classes. On a fixed finite interval the fundamental path depends continuously on the coefficient in $L^1$, by the integral equation and Gronwall's inequality. In any finite-dimensional affine family of profiles, approximating the base and variation profiles in $L^1$ gives convergence of the endpoint maps in $C^1$ on a small closed parameter ball. This follows from the differential formula and uniform bounds on the fundamental matrices and their inverses. Uniform convergence of paths gives convergence of the lifts in a common endpoint chart, by subdividing the reference path into covering charts. The moment map is linear and continuous. A square regular choice of parameters therefore still realizes the original target and nearby outputs after sufficiently small such changes. In coordinates, normalize the derivative at the center to the identity and shrink the ball so all new derivatives differ from the identity by less than $1/2$. Subtracting the output error from the parameter is then a contraction of that ball into itself for targets close to the original center value.

For the step profiles subdivide the base and variations on one common partition, then trim every slab slightly at both ends, setting all profiles to zero on the gaps. This gives the required positive drifts. For smooth profiles approximate by smooth functions compactly supported in the interior, for instance by trimming and convolution. All operations preserve the control space. We obtain in either class a fixed duration $L$ and a neighborhood of the identity attainable with zero moments, uniformly bounded amplitudes and, in the step case, a uniform finite number of slabs. The neighborhood can be taken symmetric and the realizations regular for the joint outputs including moments. The local construction also realizes all joint outputs near $(1,0)$. We can keep its profiles nonzero by closeness to the initial nonzero construction.

## 4. Compression and optimal order of strength

If a profile of duration $L$ is rescaled to $L/a$ by replacing $A(t)$ by $a^2 A(at)$, its transfer is conjugated by

$$
D_a=\operatorname{diag}(a^{-1/2}I,a^{1/2}I).
$$

Indeed the change on positions and derivatives is $\operatorname{diag}(I,aI)$, a scalar multiple of $D_a$. The same conjugation holds on lifts by uniqueness of path lifting, with either lift of $D_a$. Zero moments are preserved and the order-$k$ moment is multiplied by $a^{1-k}$. In products use the same $D_a$ in all components.

Let $U$ be the identity neighborhood from Section 3. The number of factors from $U$ needed for any element $G$ of $\mathcal G$ is at most $C_0(1+\log R)$ for its maximum projected norm $R$. Indeed any compact subset is covered by some $U^k$, since the increasing union generates the connected group. For a symplectic matrix the polar factors are orthogonal symplectic and positive symplectic. To see this, the positive matrix $G^tG$ downstairs is symplectic and conjugation by the standard symplectic matrix takes it to its inverse. The same identity for its positive powers gives symplecticity of the polar factors. The positive factor is the exponential of a symmetric Lie algebra element with norm at most $\log R$ by reciprocal pairing of the eigenvalues. Split that exponential into sufficiently short equal steps and account for the remaining factor in the compact preimage of the orthogonal subgroup. These operations preserve the coordinatewise subgroups.

Use $n$ equal pieces of duration $T/n$, with $a=nL/T\ge1$. It is enough to factor $D_a^{-1}GD_a$ into $n$ elements of $U$, since we can compress each and pad with identities. The maximum projected norm is at most $aR$. Hence it suffices that

$$
n\ge C_0(1+\log R+\log(nL/T)).
$$

Taking $n=\lceil C_1(1+\log R)\rceil$ with a sufficiently large fixed $C_1$ works, since $\log(1+\log R)\le\log R$ and the logarithm of $C_1$ grows sublinearly. This proves the strength estimate for zero moments using at most $C(1+\log R)$ slabs in the step case. For targets in a fixed compact set we can take the same $n$ for all targets by using a common upper bound on $R$. The subdivision in Section 3 was fixed, so this gives one fixed slab layout for each such compact set. The endpoint remains regular for all outputs by varying the last piece, as rescaling and translation act invertibly on the moment list.

For arbitrary moments use the first half of the time to realize just those moments. In the step class use $r+1$ short disjoint intervals around distinct interior points. Their moment columns divided by the lengths approach a Vandermonde matrix, so the moment equations are solvable with a fixed number of slabs. Smooth normalized bumps work equally well. Use the remaining half for the required residual transfer with zero moments. All the resulting targets are again regular. To obtain polynomial profiles approximate a smooth regular realization and its finitely many smooth variations uniformly on $[0,T]$ by polynomials in a fixed basis of the control space. Apply the stability argument in Section 3 to hit the exact target. The uniform norm need increase by at most one. The polynomial assertion concerns this interval only.

For the lower bound let $B=\|A\|_\infty$ and $b=\sqrt{1+B}$. In variables $(q,q'/b)$ the coefficient matrix has norm at most $b\max(1,\max_j\lambda_j)$. Hence

$$
R\le b\exp(Tb\max(1,\max_j\lambda_j)).
$$

This forces $B$ to be at least a positive constant times $(\log R)^2$ for large $R$. Also $\|M_k\|\le T^{k+1}B/(k+1)$, proving the combined lower bound.

For the matching upper bound with nonzero moments, the initial moment profile above has norm at most $CM$ by linearity of the fixed construction. If its maximum transfer norm is $R_0$, then $\log R_0\le C(1+\sqrt M)$ by the preceding estimate. Symplectic matrices and their inverses have the same norm by reciprocal pairing of singular values. Hence the residual target has norm at most $RR_0$ and the zero-moment bound on the remaining interval suffices. This argument applies also to the fixed layout constructed next.

## 5. One fixed layout for arbitrarily large targets

We now attain the same strength estimate with slab locations and widths independent of the targets. It is enough to handle zero moments, by the preceding initial interval construction with fixed locations. Work first with projected targets.

The following operations will occupy a fixed finite list of slots of positive durations, allocated before choosing the targets. In any such slot, **all orthogonal symplectic targets** in our group, with arbitrary lifts, are already available with one fixed layout, uniformly bounded strengths and zero moments by compactness and Section 4. They include independent rotations on any one coordinate pair at any one coupling. We call these the compact factors.

Every projected target is a product of compact factors and at most $md$ single-pair squeezes $\operatorname{diag}(e^h,e^{-h})$ for $0\le h\le\log R$, acting on one pair at one coupling and as the identity elsewhere. Indeed for the logarithm of the positive polar factor, the standard complex structure pairs each positive eigenspace with its negative counterpart isometrically, since the logarithm anticommutes with that structure. Choose orthonormal eigenvectors in the positive spaces, complete by their symplectic partners with signs chosen for the standard symplectic pairing, and choose orthonormal symplectic pairs on the remaining kernel. This gives an orthogonal symplectic change of basis and the required diagonal form. For separate coordinate pairs use the same argument on each pair. In particular for any projected joint transfer $H$ there are compact factors $K_1,K_2$ such that

$$
H^{-1}=K_1 H K_2 .
$$

To see this, in the decomposition just obtained invert the diagonal squeezes by conjugating by simultaneous quarter turns and absorb the outer factors on the two sides.

Fix the pair $i$ and coupling $j$ of one desired squeeze. In a slot split into $2^{r+1}$ equal cells, use a centered slab of half the cell width in every cell. Denote the common slab width by $w$. The matrix on slab $k$, counting from zero, is

$$
\sigma_k u^2 B,\qquad B_{ii}=1,\quad B_{aa}=-1
$$

for one $a\ne i$, with all other entries zero. The signs $\sigma_k$ are those of Section 1. The moment cancellation is unchanged because the integral of a monomial over a translated slab of fixed width is still a polynomial of the same degree in its index. The gaps are positive drifts. Let $H$ denote the resulting joint projected transfer.

Choose $u=2\pi n/(w\sqrt{\lambda_j})$ with $n$ a positive integer. On the selected pair and coupling each negative slab makes exactly $n$ full turns and therefore acts as the identity. Each positive slab has the matrix

$$
\begin{pmatrix}
\cosh(2\pi n)&\sinh(2\pi n)/\omega\\
\omega\sinh(2\pi n)&\cosh(2\pi n)
\end{pmatrix},
\qquad \omega=u\sqrt{\lambda_j}.
$$

It and the drifts have nonnegative entries and diagonal entries at least one. The norm $s$ of the selected two-by-two block of $H$ is therefore at least $\cosh(2\pi n)$ by its top left entry. Choose $n=O(1+h)$ so that $s^2\ge e^h$.

Let $J(\theta)$ be a rotation of the selected pair at the chosen coupling only. The product

$$
H^{-1}J(\theta)H
$$

is the identity elsewhere because $H$ acts separately on all pairs and couplings. On the chosen pair the norm is continuous in $\theta$, equals one at zero and equals $s^2$ at a quarter turn. Indeed use the determinant-one singular value decomposition of the block of $H$ and commute the rotations with the quarter turn. The remaining conjugation is by $\operatorname{diag}(s,1/s)$. Thus some angle gives norm $e^h$. Further rotations on the two sides give exactly the desired squeeze by the same singular value decomposition.

For this product use two identical slots realizing $H$, with compact factors as in $H^{-1}=K_1 H K_2$ to realize its inverse downstairs. The two slots have equal duration. Their global moments still vanish under translation. Each slot uses strengths at most $C(1+h)^2$. No size bound on the other blocks of $H$ is needed for their exact cancellation.

Allocate one such construction to every pair and coupling, including $h=0$, together with the outer compact factors and one final slot. For example all slots may have equal durations since their number is fixed. Lift the compact factors arbitrarily. The discrepancy between the actual lifted product and the desired lift lies over the identity, so the final slot can correct it by a compact factor with the required signs. This gives the same layout in all cases and proves the theorem.

## 6. Vacuum waves and two signs of free transmission

For the geometric interpretation use a smooth compactly supported profile and extend it by zero to the line. For a fixed $\lambda>0$ take

$$
g_\lambda=|dq|^2-2\,du\,dv+\lambda q^t A(u)q\,du^2
\quad\text{on }\mathbb R^{d+2}.
$$

These sandwich plane waves are flat before zero and after $T$. For background on geodesic memory of plane waves see [Harte, Mieling, Oancea and Steininger](https://arxiv.org/abs/2407.00174). We use the same transverse Jacobi equations as in the [chronology construction](../RealizationAndRigidity/Chronology.md), allowing general polarizations here.

Writing $H=\lambda q^t A q$, the nonzero Christoffel symbols up to symmetry are $\Gamma^i_{uu}=-H_i/2$, $\Gamma^v_{uu}=-H_u/2$, $\Gamma^v_{ui}=-H_i/2$ for transverse $i$. Thus the only possible Ricci component is $-\Delta_q H/2=-\lambda\operatorname{tr}A=0$ in the $uu$ position. The curvature components $R_{uiuj}=-\lambda A_{ij}$ exhibit nonflatness whenever $A$ is nonzero. The coordinate $u$ is affine along geodesics. For nonconstant $u$ take it as parameter, obtaining $q''=\lambda A q$ and, with constant squared speed $\kappa$,

$$
2v'=|q'|^2+\lambda q^t A q-\kappa=(q^t q')'-\kappa .
$$

These equations are complete, as the transverse equation is linear with global smooth coefficients. Constant-$u$ geodesics are affine lines. The transverse transfer therefore determines the full crossing data, including the change of $v$ and both end velocities for given incoming data.

In particular prescribe at any finite list of couplings the free transfer

$$
\begin{pmatrix}I&T I\\0&I\end{pmatrix}
$$

with either lift independently. The resulting nonzero profile can also have vanishing moments through any prescribed finite order. All crossing geodesics have the same outgoing data as in flat space. The choice of lift still affects waves.

In the Klein–Gordon equation $(\Box_{g_\lambda}-\mu^2)\Psi=0$ substitute $\Psi=e^{-ikv}\psi(u,q)$ with $k>0$. Since the wave operator is $\Delta_q-2\partial_u\partial_v-H\partial_v^2$, this gives

$$
i\partial_u\psi=
\left(-\frac{\Delta_q}{2k}-\frac{k\lambda}{2}q^t A(u)q+\frac{\mu^2}{2k}\right)\psi .
$$

The scalar term contributes $e^{-iT\mu^2/(2k)}$ independent of $A$. The rest is the Weyl quantization of a homogeneous quadratic Hamiltonian in $(q,p)$, $p=kq'$. Its propagator is the metaplectic lift of the Hamiltonian flow from the identity, by the quadratic propagation formula of [de Gosson, equations (79)–(80)](https://arxiv.org/pdf/1501.03137#page=33). The classical change from $(q,q')$ to $(q,p)$ conjugates the path by $\operatorname{diag}(I,kI)$, equivalently by the symplectic $D_k$ of Section 4. Thus relative to the free propagator at that same $k,\mu$, the two lifts give **exactly** the identity and minus the identity, since the nontrivial central element over the identity acts as minus identity. Negative $k$ follow by complex conjugation.

This statement concerns the transverse $L^2$ propagator for each nonzero null Fourier mode, with no assertion about a global Cauchy problem on null hyperplanes. The list $\lambda_j$ indexes rescalings of the metric profile, distinct from the Fourier variable $k$. Choosing the free sign at every listed coupling gives simultaneous mode-by-mode equality for all masses and nonzero frequencies. Choosing opposite signs at selected couplings changes that transmission while preserving the same classical endpoints. These comparisons are between the two exterior regions and do not prescribe the interior caustics.