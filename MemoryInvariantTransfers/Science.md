# Exact time laws for uniform average mixing on paths

The existence of a uniform time-averaged continuous-time quantum walk on every path was asked by Baptista, Coutinho, and Marques in §7 of their 2024 paper. Kang settled the universal question negatively in July 2026 with an explicit separator for $P_{11}$. The results here characterize the required joint phase moments at every size, give three infinite families of obstructions, and construct exactly uniform time laws including every odd prime-power value of $n+1$. In particular $P_{11}$ is the smallest path that fails to admit uniform average mixing. The transfer from quantum memory is to keep the placement shared by all measurements. All path intensities are distances between entries of two common vectors, and the same underlying time acts in both vectors. [Baptista–Coutinho–Marques](https://arxiv.org/html/2308.16378#S7) · [Coutinho–Guo](https://doi.org/10.1515/spma-2024-0025) · [Kang](https://arxiv.org/abs/2607.25490)

## 1. A complete moment invariant

Let $A$ be the adjacency matrix of $P_n$, with vertices $1,\ldots,n$. Set $m=n+1$, $\lambda_k=2\cos(\pi k/m)$, and $r=\lfloor(m-1)/2\rfloor$. For a real random time $T$, put


$$
C_k=\cos(\lambda_kT),\qquad S_k=\sin(\lambda_kT)\qquad(1\le k\le r).
$$


Uniform average mixing means $\mathbb E\,|(e^{iTA})_{ij}|^2=1/n$ for every $i,j$. The following moment conditions are equivalent to uniform average mixing.

**Odd $m$.** For $1\le k,l\le r$,


$$
\mathbb E C_k C_l=\frac{m\delta_{kl}-1}{2n},\qquad
\mathbb E S_k S_l=\frac{m\delta_{kl}-(-1)^{k+l}}{2n}.
\tag{1}
$$


Here $\delta_{kl}$ is the Kronecker delta. For $k\ne l$, the equivalent cosine specifications are


$$
\begin{aligned}
\mathbb E\cos((\lambda_k-\lambda_l)T)&=-\frac{1+(-1)^{k+l}}{2n},\\
\mathbb E\cos((\lambda_k+\lambda_l)T)&=-\frac{1-(-1)^{k+l}}{2n},\\
\mathbb E\cos(2\lambda_kT)&=0 \qquad(1\le k\le r).
\end{aligned}
\tag{2}
$$


**Even $m$.** Put $k_0=m/2$. For $1\le k,l\le r$,


$$
\mathbb E C_k C_l=\frac{m\delta_{kl}-1-(-1)^{k+l}}{2n},\qquad
\mathbb E S_k S_l=\frac{m\delta_{kl}}{2n},\qquad
\mathbb E C_k=-\frac{1+(-1)^{k+k_0}}{2n}.
\tag{3}
$$


In particular, for distinct $k,l$ of the same parity, $\mathbb E\cos((\lambda_k-\lambda_l)T)=-1/n$.

**Proof.** The path has normalized eigenvectors with entries $\sqrt{2/m}\sin(\pi kj/m)$, $1\le k\le m-1$. The sine addition formula, the zero boundary values at $0,m$, and finite Fourier orthogonality establish the eigenvector and normalization assertions. Define


$$
a_p(t)=\frac1m\sum_{k=1}^{m-1}e^{it\lambda_k}\cos(\pi kp/m).
$$


The product-to-sum identity gives $(e^{itA})_{ij}=a_{i-j}(t)-a_{i+j}(t)$. The function $a_p$ is unchanged by $p\mapsto-p$ and $p\mapsto p+2m$. Folding the two indices to $0,\ldots,m$ thus produces distinct indices $p,q$ of the same parity. Indeed $p=|i-j|$ is strictly less than both $i+j$ and $2m-i-j$. Conversely any two indices $0\le p<q\le m$ of the same parity occur by taking $i=(q+p)/2$, $j=(q-p)/2$. The strict gap of at least 2 ensures $1\le i,j\le m-1$.

Pairing $k$ with $m-k$ shows $a_p(t)$ is real for even $p$ and purely imaginary for odd $p$. For parity $e\in\{0,1\}$, let $I_e=\{p\in\{0,\ldots,m\}:p\equiv e\bmod2\}$. Set $z_p=a_p(T)$ for even $p$, and $z_p=a_p(T)/i$ for odd $p$. Write $s_p=1$ for $p=0,m$ and $s_p=2$ otherwise. Uniform mixing is exactly the assertion that each of these two lists of real $L^2$ vectors has squared distances


$$
\mathbb E(z_p-z_q)^2=1/n\qquad(p\ne q,\ p,q\in I_e).
\tag{4}
$$


For coefficient vectors $u,v$ on one list that each sum to zero, polarization gives


$$
\mathbb E\!\left[(\textstyle\sum_p u_pz_p)(\textstyle\sum_q v_qz_q)\right]
=-\frac12\sum_{p,q}u_pv_q\mathbb E(z_p-z_q)^2.
$$


Consequently (4) is equivalent to pairing every pair of contrasts as $\sum_pu_pv_p/(2n)$. It suffices to check one basis of contrasts in each parity.

For $k\le r$, the vectors $u^{(k)}_p=s_p\cos(\pi kp/m)$ on each parity are contrasts. Weighted trigonometric orthogonality gives


$$
\sum_{p\in I_e}s_p\cos(\pi kp/m)\cos(\pi lp/m)=\frac m2\delta_{kl}\quad(k,l\le r).
\tag{5}
$$


To obtain (5), unfold the sum to the $m$ indices modulo $2m$ of that parity and expand a product of cosines. The unfolded sum of $\exp(i\pi up/m)$ is zero unless $u$ is divisible by $m$. Here $k+l<m$ and $|k-l|<m$. If $m$ is even, the even list has one extra contrast $u^{(k_0)}$, orthogonal to the others in (5) and with weighted squared length $m$. The odd list has $\cos(\pi k_0p/m)=0$. Counting the list cardinalities gives contrast bases in both cases.

The corresponding linear forms of $z$ are $C_k$ on the even list and $S_k$ on the odd list. This follows by substituting the paired terms of $a_p(T)$, whose coefficients are $2C_k/m$ or $2i S_k/m$, into (5). For the even zero-mode contrast, the form is identically $1$, using its paired coefficient $1/m$ and squared length $m$. The required pairing of the contrasts is


$$
\frac1{2n}\sum_{p\in I_e}s_p^2\cos(\pi kp/m)\cos(\pi lp/m).
\tag{6}
$$


The identity $s_p^2=2s_p-\mathbf1_{\{0,m\}}(p)$ leaves the orthogonal term from (5) and the endpoint terms $1$ at $p=0$, $(-1)^{k+l}$ at $p=m$. In odd $m$ the endpoints belong to different parity lists, giving (1). In even $m$ both belong to the even list, giving (3) after pairing the extra contrast with the others. Its self-pairing in (6) equals $(2m-2)/(2n)=1$, as required. This proves equivalence in both directions. $\square$

## 2. Three infinite negative families

**Theorem.** There is no time law giving uniform average mixing on $P_{m-1}$ in any of the following cases.

- $m$ is a multiple of 6 and $m\ge12$.
- $m$ is odd and a multiple of 15.
- $m$ is odd and a multiple of 21.

**Proof.** For the first case, write $m=6h$, $h\ge2$, and take $j=h-1$. The elementary identity $\cos(\pi/3-\theta)+\cos(\pi/3+\theta)=\cos\theta$ gives


$$
\lambda_j-\lambda_{h+1}=\lambda_{3h-1}.
$$


The two indices on the left are both positive, distinct, at most $r=3h-1$, and of the same parity. Equation (3) would give expectation $-1/n$ for the cosine of the left side times $T$. The right-side index has parity opposite $k_0=3h$, so (3) would give $0$ for the same expectation.

At $m=15$, the eigenvalues satisfy $\lambda_4+\lambda_3=\lambda_5+\lambda_1$. To check this, use $\cos(\pi/15)-\cos(4\pi/15)=\sin(\pi/10)=\cos(2\pi/5)$, and $\cos(\pi/5)-1/2=\cos(2\pi/5)$ from the fifth roots of unity. At $m=21$, they satisfy $\lambda_7+\lambda_6=\lambda_9+\lambda_3$, since $1/2+\cos(2\pi/7)=\cos(3\pi/7)+\cos(\pi/7)$ from the seventh roots of unity. In each identity the indices on the left have opposite parity and those on the right have the same parity. For any odd multiple of either $m$, multiply the indices by the odd factor to retain the identity and the parities. Equation (2) would then force two different expectations of the same cosine. $\square$

The $m=12$ case gives a short independent explanation for Kang's result. The larger families follow from the common contrast pairing in (6) with no computation at individual sizes.

## 3. Exact positive time laws from dense phases

**Theorem.** If the positive path eigenvalues $\lambda_1,\ldots,\lambda_r$ are linearly independent over $\mathbb Q$, there is a finitely supported probability law on nonnegative times giving uniform average mixing. In particular, this holds when $m=n+1$ is an odd prime, twice an odd prime, or a power of 2. These include $P_2,P_3,P_4,P_5$. The single-vertex case is immediate.

**Proof.** With independent frequencies the phase flow $t\mapsto(e^{i\lambda_1 t},\ldots,e^{i\lambda_r t})$ is dense in the torus $ (S^1)^r$ by Kronecker's theorem. Equivalently, its closed subgroup has no nontrivial annihilating character because such a character would give an integer relation among the frequencies. We first construct a torus phase law attaining (1) or (3) with a positive Haar mixture component. Then we show how the dense actual time flow produces a finite time law.

For odd $m$, let $Y_k=e^{i(-1)^k\theta_k}$, where $\theta_k$ denotes the $k$-th torus phase angle. Equations (2) require real parts $-1/n$ for $\mathbb E Y_k\overline{Y_l}$ at $k\ne l$, and $0$ for $\mathbb E Y_kY_l$ at all $k,l$. For $r=1$ take Haar. For $r\ge2$, sample a uniform permutation of the $r$-th roots of unity, and multiply all its coordinates by one independent uniform phase. The resulting pairwise conjugate moment is $-1/(r-1)$ when $k\ne l$, by summing the product over distinct roots. All nonconjugate pairwise moments vanish by the common uniform phase. Mix with this law with weight $(r-1)/n$, and otherwise take the torus Haar law. Finally apply the coordinate-wise sign changes converting the angles of the $Y_k$ back to $\theta_k$. This is a law with the requested moments and positive Haar weight.

For even $m\ge4$, choose $\alpha<1$ sufficiently close to $1$ and set $d=(1-1/(n\alpha))/2>0$. We construct a component of weight $\alpha$ with diagonal cosine second moments $d$, cosine pair moments $-1/(n\alpha)$ within each parity group, and cosine first moments $-1/(n\alpha)$ in the group of parity $k_0$, where $k_0=m/2$. Cross-group pair moments and other first moments will be zero. Assign all sine signs independently and fairly.

Partition $1,\ldots,r$ by parity. Add one auxiliary sign coordinate to the group of parity $k_0$. For each resulting group of size $s\ge2$, use exchangeable fair signs $\sigma_i$ invariant under global sign flip, with common pair moment


$$
\rho=-\frac1{n\alpha d}=-\frac2{n\alpha-1}.
$$


Such signs are obtained by mixing independent fair signs with the uniformly permuted, maximally balanced sign vector and its negative. The latter has pair moment $-1/(s-1)$ for even $s$ or $-1/s$ for odd $s$, because the squared sum of its signs is $0$ or $1$, respectively. At $\alpha=1$ the target is strictly above this lower endpoint whenever $s\ge2$. For $m=4$ both resulting groups have size $1$; for $m=6$ the only larger group has size $2$ and the comparison is $-1/2>-1$. For $m=4t\ge8$ the largest group size is $t$ and $m-2>2t$. For $m=4t+2\ge10$ it is $t+1$ and $m-2>2(t+1)$. The strict inequalities persist for $\alpha<1$ close enough. Singleton groups just use a fair sign.

In the group with the auxiliary sign $\sigma_0$, multiply probabilities by the nonnegative density $1+\sqrt d\,\sigma_0$, which has mean $1$. For each true coordinate put $C_k=\sqrt d\,\sigma_k$. The tilt changes its mean to $d\rho=-1/(n\alpha)$, and preserves same-group pair moments because each triple product with the auxiliary sign has expectation zero before the tilt. The other group remains centered, and independence of the groups gives zero cross-group pairs. Put $S_k=\epsilon_k\sqrt{1-d}$ for independent fair signs $\epsilon_k$, independently of all cosine signs. The pairs $(C_k,S_k)$ are unit-circle coordinates. The sine pair moments are diagonal. Mixing this phase law with weight $\alpha$ and Haar with weight $1-\alpha$ yields precisely (3): the diagonal cosine moment is $1/2-1/(2n)=(m-2)/(2n)$, and the diagonal sine moment is $1/2+1/(2n)=m/(2n)$.

To realize these moments at actual times, let $F$ be the continuous vector of moment functions in (1) or (3), and let $K$ be the convex hull of its torus image. It is compact by finite-dimensional Carathéodory's theorem. The Haar mean $h$ lies in its relative interior. Otherwise a nonconstant affine support functional on the affine span of $K$ would attain its boundary value at $h$. By full support of Haar and continuity it would attain that same value throughout the image, a contradiction. The constructed mean $\mu$, a mixture of $h$ with positive weight and a point of $K$, is therefore also in the relative interior. The convex hull of the time-flow image is dense in $K$ and contains its relative interior. For the last assertion, surround $\mu$ by a small simplex inside $K$ in its affine span, approximate its vertices by points of the dense convex hull, and retain positive barycentric coordinates of $\mu$ under a sufficiently small perturbation. In relative dimension zero the assertion is immediate. This proves an exact finite law on real times. Carathéodory gives at most one more atom than the number of listed scalar moment coordinates, which is $O(n^2)$. Replace times by their absolute values to obtain a nonnegative law, since the moment functions on the actual time flow are even.

It remains to verify independence in the listed families. Set $z=e^{i\pi/m}$. A rational linear relation $\sum_{k=1}^r c_k(z^k+z^{-k})=0$ yields a polynomial of degree at most $2r$ divisible by $\Phi_{2m}$, with coefficient zero at degree $r$. When $m$ is an odd prime, $\Phi_{2m}(z)=\sum_{j=0}^{m-1}(-z)^j$ has exactly degree $2r$ and its middle coefficient is nonzero. When $m=2p$ for an odd prime $p$, $\Phi_{4p}(z)=\sum_{j=0}^{p-1}(-z^2)^j$ has degree $2r=2p-2$ and again its coefficient at $r=p-1$ is nonzero. In both cases the relation polynomial must vanish. If $m$ is a power of 2, the degree of $\Phi_{2m}(z)=z^m+1$ exceeds $2r$. This also forces the relation polynomial to vanish, proving independence in all three cases. $\square$

These are exact existence constructions for time laws. The density step gives finite support without quantitative bounds on the magnitude of the chosen times or their sensitivity to perturbations.

## 4. Exact laws for odd prime powers with dependent frequencies

**Theorem.** If $m=n+1=q^a$ for an odd prime $q$ and $a\ge1$, then $P_n$ admits a finitely supported exact uniform-mixing law on nonnegative times. In particular $P_8$ admits such a law. Together with §§2–3 this implies that $P_{11}$ is the smallest path without a uniform-mixing time law.

**Proof.** The case $a=1$ is in §3. Assume $a\ge2$ and put $p=m/q$. Let $\omega=-\exp(i\pi/m)$, a primitive $m$-th root of unity. The sign-adjusted frequencies $b_k=(-1)^k\lambda_k$ from the odd case of §3 are $\omega^k+\omega^{-k}$. The indices $1,\ldots,r$ correspond to nonzero residues modulo $m$ identified with their negatives. For every $j=1,\ldots,(p-1)/2$, group the $q$ residues $j+up$ for $0\le u<q$, identifying each with its index in $1,\ldots,r$. These form disjoint blocks of $q$ distinct indices, since $j\ne -j\bmod p$. Each block has a zero-sum relation among its $b_k$ by the sum of the $q$-th roots of unity. The remaining indices are $p,2p,\ldots,((q-1)/2)p$, each regarded as a singleton.

The displayed block relations account for all rational relations. In fact the rational span of the $b_k$ contains $1$, by the sum of the frequencies indexed by the singleton residues, which equals $-1$. This span is closed under multiplication by the identity


$$
(\omega^j+\omega^{-j})(\omega^k+\omega^{-k})
=(\omega^{j+k}+\omega^{-j-k})+(\omega^{j-k}+\omega^{-j+k}),
$$


using $b_0=2$ and cyclic folding. The span therefore equals the field $\mathbb Q(\omega+\omega^{-1})$, because it is finite-dimensional, lies in that field, and contains its generator. The degree of this field is $\varphi(m)/2=(q-1)p/2$. Indeed $\omega$ is nonreal and is quadratic over this real field. The difference between $r$ and this degree is $(p-1)/2$, exactly the number of independent disjoint block relations.

Let $H$ be the product torus in the phase variables $Y_k=e^{ib_k t}$ defined by the requirement that the coordinates in each $q$-block have product $1$. Singleton coordinates are free. Omit one coordinate from each $q$-block to give independent torus coordinates. The frequencies on the remaining coordinates have no rational relation by the preceding dimension calculation, so the actual time flow is dense in $H$. The moment conditions needed for $Y$ are still the conjugate off-diagonal real moments $-1/n$ and the ordinary pair real moments $0$, including ordinary squares, as in §3. Haar on $H$ has zero for each of these moments. Every such character is nontrivial on $H$, since its exponent vector has at most two nonzero entries and cannot be a nonzero combination of the block relations of length $q\ge3$.

We use two phase laws and Haar on $H$. Write $B=(p+q-2)/2$ for the total number of blocks, counting singletons.

- In the first law, assign the $q$-th roots of unity in uniform random order inside each $q$-block. Use independent uniform roots for singletons, and make the choices across blocks independent. The within-block distinct-coordinate conjugate moment is $-1/(q-1)$; between blocks it is zero. The product of all $q$-th roots is $1$, since $q$ is odd.
- In the second law, give all coordinates of each block its single unit label $Z_i$. Uniformly permute the $B$ labels from a multiset of $q$-th roots and multiply them by an independent common uniform $q$-th root. This gives within-block conjugate moment $1$ and between-block conjugate moment $\rho=(v-B)/(B(B-1))$, where $v=\mathbb E|\sum_i Z_i|^2$. The moment formula follows by expanding the square and using exchangeability. We will choose $v<B$.

All ordinary pair moments in both laws vanish by invariance under common multiplication by a uniform $q$-th root. Give the second law weight $w=-1/(n\rho)=B(B-1)/(n(B-v))$, the first law weight $(q-1)(w+1/n)$, and the remaining weight to Haar, provided it is positive. The resulting within-block and between-block conjugate moments are both $-1/n$. The total weight given to the first two laws is $qw+(q-1)/n$.

For $a\ge3$, choose the multiset of $B$ labels to consist of $\lfloor B/q\rfloor$ complete cycles of $q$-th roots, plus a uniformly chosen subset of $\ell=B\bmod q$ distinct roots. Expanding the squared sum of the leftover roots gives


$$
v=\frac{\ell(q-\ell)}{q-1}\le\frac{q^2}{4(q-1)}\le \frac B4.
$$


The last inequality follows from $p\ge q^2$ and $q\ge3$. Thus $w\le 4B/(3n)$, and $4qB/3+q-1<n=qp-1$ follows from $p>2q-1$. This gives positive Haar weight.

For $a=2$, $q\ge5$, we have $B=q-1$. Take all the $q$-th roots except $1$, replacing the single occurrence of $\xi^2$ by $\xi$, where $\xi=\exp(2\pi i/q)$. The squared sum is $v=|-1+\xi-\xi^2|^2<1$. Indeed $\operatorname{Re}(\xi-\xi^2)=2\sin(3\pi/q)\sin(\pi/q)>2\sin^2(\pi/q)=|\xi-\xi^2|^2/2$. The strict inequality follows from $\sin 3x-\sin x=2\cos(2x)\sin x>0$ for $x=\pi/q$, $q\ge5$. Thus $w<B/n$, and $qB+q-1=n$ gives the desired strict slack.

Finally, $a=2,\ q=3$ is $m=9$, with one three-element block and one singleton. In the second law choose a uniform cube root for the common label of the three-element block and use its negative on the singleton. This law lies in $H$, is invariant under common multiplication by a cube root, and has between-block moment $-1$. Taking $w=1/8$ gives weight $1/2$ to the first law and $3/8$ to Haar.

In all cases the Haar component has positive weight on $H$. The relative-interior and dense-flow argument of §3 applies with $H$ in place of the full torus, producing a finite nonnegative-time law satisfying (1) exactly. Values $m=2,\ldots,11$ are covered by §3 except $m=9$, which is now covered. The value $m=12$ is ruled out by §2. $\square$
