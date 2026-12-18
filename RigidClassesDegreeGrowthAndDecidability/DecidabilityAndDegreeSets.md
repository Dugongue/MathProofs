# Decidability and complexity of (in)flexibility and of mapping degree sets with simply connected targets

All manifolds are closed, connected and oriented. For closed oriented $n$-manifolds $M,T$, $D(M,T)$ is the set of degrees of maps $M\to T$. A minimal Sullivan algebra is written $R=(\Lambda V,d)$, with truncations $R_{(N)}=\Lambda(V^{\le N})$, module of Kähler differentials $\Omega_R$ and universal derivation $\partial$, as in the paper Simply connected strongly inflexible manifolds (cited below as "the paper"). $D_{\mathbb Q}(X,T)$ denotes the set of degrees $\langle H(f)[\nu],[X]\rangle/\langle m_T[\nu],[T]\rangle$ of dga maps $f\colon R_T\to A_{PL}(X)$, the *rational degree set*; it contains $D(X,T)$.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Rational inflexibility (hence a certificate of strong inflexibility) is decidable. From $R_{(n)}$ the test takes time polynomial in the dense size of $R_{(n)}$. From a triangulation the test is decidable. | PROVED (decidability; polynomial in model size). PARTIAL for polynomial time in the triangulation at fixed $n$ |
| 2 | Weight-cone criterion. The existence of a positive weight, and of a weight that is non-negative on generators and detects $[\nu]$, is equivalent to linear-programming conditions on a computable maximal toral subalgebra. So the four-case classification of the paper's Section 12 is computable. Flexibility of a simply connected manifold is decided outside case (iii), and case (iii) is exactly the undecided remainder. | PROVED |
| 3 | Fixed non-simply connected target, the aspherical 9-manifold $N$. "$D(M,N)$ finite" is $\Sigma^0_2$-complete. "$D(M,N)\ne\{0\}$" and "$d\in D(M,N)$" ($d\ne0$) are $\Sigma^0_1$-complete. | PROVED (given the repository theorem) |
| 4 | For a rationally inflexible simply connected $T$ there is an algorithm that, given a triangulated $M$, outputs a finite set $S(M)\subset\mathbb Z$ with $D(M,T)\subseteq S(M)$. In particular $\max\lvert D(M,T)\rvert$ has a computable bound. | PROVED |
| 5 | There is a fixed simply connected strongly inflexible 64-manifold $T^\ast$ and a computable family of simply connected 64-manifolds $M_I$ such that $D(M_I,T^\ast)=\{0,1\}$ if the integer system $I$ is solvable and $\{0\}$ otherwise. Domination of $T^\ast$ and "$1\in D(M,T^\ast)$" are $\Sigma^0_1$-complete. The finite set $D(M,T^\ast)$ is not computable from $M$. | PROVED |
| 6 | Answer to the computability question. For rationally inflexible $T$, $D(M,T)$ is finite, uniformly c.e., and has a computable finite superset, so it is uniformly $\omega$-c.e. It is not uniformly computable in general (by 5). | PROVED |
| 7 | For flexible simply connected fixed targets, membership is undecidable. | KNOWN (repository notes HomotopyDominationAndDegreeOne, AllMappingDegreeSetsForProductsOfTwoSpheres) |
| 8 | Gap sets with a fixed target. Let $T$ be of type $\mathcal A_1,\mathcal A_2,\mathcal A_3$ and $E_n=\prod_{j=1}^{n-1}\lvert\pi^s_j\rvert$. Every set of subset sums of a finite list of nonzero multiples of $E_n$, plus any interval $\{-l,\dots,k\}$, is $D(M,T)$ for some $M$. In particular $D(M,T)=\{0,E_nb\}$ occurs for every $b\ne0$. | PROVED |
| 9 | Is every finite set containing $0$ of the form $D(M,T)$ for one fixed simply connected strongly inflexible $T$? | OPEN (item 8 is the partial answer) |

---

## 1. Deciding rational inflexibility

**Input conventions.** A *dense description* of a finitely generated simply connected minimal Sullivan algebra $R'=\Lambda(v_1,\dots,v_r)$ over $\mathbb Q$ consists of:
- the degrees $\lvert v_i\rvert\ge2$;
- each $dv_i$ written in the monomial basis.

Its size in degrees $\le n+1$ is
$$S=\sum_{k\le n+1}\dim R'^k+(\text{total bit length of the coefficients}).$$

**Theorem 1.** Let $R$ be a simply connected minimal Sullivan algebra with Poincaré duality cohomology of formal dimension $n$.
(a) Given a dense description of $R_{(n)}$, one decides in time polynomial in $S$ whether $R$ is rationally inflexible. A positive answer certifies that every simply connected closed manifold with model $R$ is strongly inflexible, with the explicit bound of the paper's Theorem 11.2.
(b) There is an algorithm which, given a finite simplicial complex $K$, decides the following. First, whether $\lvert K\rvert$ is simply connected. Here simple connectivity is promised, because triviality of $\pi_1$ is undecidable; the algorithm below needs only $H^0=\mathbb Q$ and $H^1(K;\mathbb Q)=0$, and is correct when $\lvert K\rvert$ is simply connected. Second, whether $\lvert K\rvert$ is a rational Poincaré duality space. If so, it decides whether its minimal model is rationally inflexible.

*Proof.* (a) The paper's Theorem 5.7 gives (a)$\Leftrightarrow$(d): $R$ is rationally inflexible iff $[\partial\nu]=0$ in $H^n(\Omega_R)$. By the paper's Lemma 3.9 this can be tested inside $R_{(n)}$, with the same certificates. The algorithm has three steps.
1. Compute the matrix of $d\colon R^{n-1}\to R^n$ and of $d$ on $R^n$, and find a cocycle $\nu\in R^n$ outside the image. Such a cocycle exists by Poincaré duality; this is Gaussian elimination.
2. Compute $\partial\nu$. Use $\Omega_R^k=\bigoplus_iR^{k-\lvert v_i\rvert}\dot v_i$, so $\dim\Omega^k\le r\cdot\max_{j\le k}\dim R^j\le S^2$. Compute the matrix of $d\colon\Omega^{n-1}\to\Omega^n$ from $d(r\dot v_i)=(dr)\dot v_i\pm r\,\partial(dv_i)$. Each entry is a product of an entry of $d$ on $R$ with a coefficient of $\partial(dv_i)$.
3. Decide whether $\partial\nu$ lies in the column space.

Gaussian elimination over $\mathbb Q$ with Bareiss fraction-free pivoting is polynomial in the dimension and the bit length. Every matrix has dimension $\le S^2$ and entries of bit length polynomial in $S$. The certificate claim is the paper's Theorem 6.1 together with Theorem 11.2.

(b) Let $A(K)$ be Sullivan's cdga of compatible polynomial forms with rational coefficients on the simplices of $K$ (after ordering the vertices). By Félix–Halperin–Thomas, *Rational Homotopy Theory*, Section 10, Theorem 10.9, integration $\oint\colon A(K)\to C^*(K;\mathbb Q)$ is a quasi-isomorphism inducing an isomorphism of cohomology algebras. Also, $A(K)$ is connected to $A_{PL}(\lvert K\rvert)$ by a natural quasi-isomorphism, namely restriction along $K\to\mathrm{Sing}\lvert K\rvert$.

*Rational Poincaré duality is decidable.* Compute $H^*(K;\mathbb Q)$ and the simplicial cup product, then check the definition (paper, Definition 2.8). This is linear algebra.

*Searching for $R_{(n)}$.* Enumerate all pairs $(R',m')$, where $R'$ is a finitely generated minimal Sullivan algebra over $\mathbb Q$ with generators in degrees $2,\dots,n$, and $m'\colon R'\to A(K)$ is given by rational polynomial forms for the generators. Accept a pair if:
- (i) $m'$ commutes with $d$ on generators. This is a finite identity of polynomial forms.
- (ii) $H(m')$ is an isomorphism in degrees $\le n$ and injective in degree $n+1$.

Condition (ii) is decidable. All forms involved lie in the finite-dimensional space of forms of bounded polynomial degree. A cocycle $\varphi$ of $A(K)$ is exact iff $\oint\varphi$ is a simplicial coboundary, by Theorem 10.9 of Félix–Halperin–Thomas. So the maps on cohomology can be computed by applying $\oint$ and using simplicial linear algebra.

*The search terminates.* The minimal model $m\colon R\to A(K)$ exists because $H^0=\mathbb Q$ and $H^1=0$. Its restriction to $R_{(n)}$ is a finite object satisfying (i) and (ii), by the paper's Lemma 2.4.

*Any accepted $R'$ is isomorphic to $R_{(n)}$.* Run the degree-by-degree construction of a minimal model starting from $m'$ (Félix–Halperin–Thomas, Section 12, proof of Proposition 12.1). Because (ii) holds, all generators that need to be added have degree $\ge n+1$. The result is a minimal model $R''\supseteq R'$ of $A(K)$ with $R''_{(n)}=R'$. By uniqueness (paper, Theorem 2.6(1)) $R''\cong R$. An isomorphism of simply connected minimal algebras maps $R''_{(n)}$ onto $R_{(n)}$ (paper, Lemma 5.6, converse part).

Finally apply (a) to $R'$. ∎

**On complexity in the triangulation (PARTIAL).** For fixed $n$, the step that turns (b) into a polynomial-time algorithm is a polynomial-time computation of $R_{(n)}$ from $K$. The analogous statement for Postnikov systems is Čadek–Krčál–Matoušek–Vokřínek–Wagner, *Polynomial-time computation of homotopy groups and Postnikov systems in fixed dimension*, SIAM J. Comput. 43 (2014). Translating their effective Postnikov stages into a polynomial-time rational minimal model is not carried out here. Once $R_{(n)}$ is available, the remaining cost is polynomial by (a). For fixed $n$, $S$ is polynomial in the number of generators, because a monomial of degree $\le n+1$ has at most $(n+1)/2$ factors.

## 2. The four cases are decidable

Fix $R$ as in Theorem 1 and put $R'=R_{(n)}$. Write
- $\mathfrak g$ for the Lie algebra of degree-zero derivations of $R'$ commuting with $d$. It is finite-dimensional, since a derivation is determined by its values on generators, and computable by solving a linear system.
- $Q=R'^+/R'^+R'^+\cong V^{\le n}$ for the indecomposables, and $\ell\colon\mathfrak g\to\mathfrak{gl}(Q)$ for the induced action (the "linear part").
- $\chi\colon\mathfrak g\to\mathbb Q$ for the scalar by which $\theta$ acts on $H^n(R)=\mathbb Q[\nu]$.

Then $\chi$ and $\ell$ are Lie algebra homomorphisms, and $\chi$ vanishes on $[\mathfrak g,\mathfrak g]$.

The paper's Section 12 distinguishes four cases for a simply connected closed manifold $T$ with model $R$:
- (i) no weight detects $[\nu]$;
- (ii) a positive weight exists;
- (iii) a weight that is non-negative on some generating space detects $[\nu]$, but no positive weight exists;
- (iv) a weight detects $[\nu]$, but none that is non-negative on generators.

In case (i) $T$ is strongly inflexible (paper, Theorem 6.1). In case (ii) it is flexible and not strongly inflexible (paper, list after Corollary 12.2). In case (iv) it is inflexible (paper, Corollary 12.2).

**Lemma 2.1 (Jordan parts).** If $\theta\in\mathfrak g$, its semisimple part $\theta_s$ lies in $\mathfrak g$. Here $\theta_s$ is the semisimple part of $\theta$ on each finite-dimensional space $R'^k$.

*Proof.* By the paper's Lemma 2.14(1), applied to the finite-dimensional quotients $R'/R'^{>K}$, the generalised eigenspaces satisfy $R'_\mu R'_{\mu'}\subseteq R'_{\mu+\mu'}$ and $dR'_\mu\subseteq R'_\mu$. The operator $\theta_s$ is multiplication by $\mu$ on $R'_\mu$, so it is a derivation commuting with $d$. It is defined over $\mathbb Q$ because it is a polynomial in $\theta$ with rational coefficients. ∎

Note that $\ell(\theta_s)=\ell(\theta)_s$, because Jordan parts are compatible with induced maps on invariant subquotients. Likewise $\chi(\theta_s)=\chi(\theta)$.

**The torus $\mathfrak t$.** Let $\mathfrak h$ be a Cartan subalgebra of $\mathfrak g$. Since $\mathfrak h$ is a nilpotent Lie algebra of operators on the finite-dimensional space $R'^{\le n}$, this space splits into generalised weight spaces with weights $\lambda\colon\mathfrak h\to\overline{\mathbb Q}$ that are linear. On each weight space $x_s$ acts as $\lambda(x)$ (Jacobson, *Lie Algebras*, Chapter II, Theorem 7). Hence $x\mapsto x_s$ is linear on $\mathfrak h$, and
$$\mathfrak t:=\{x_s : x\in\mathfrak h\}$$
is an abelian subalgebra of $\mathfrak g$ (by Lemma 2.1), defined over $\mathbb Q$, and simultaneously diagonalisable over $\overline{\mathbb Q}$.

Decompose $Q=\bigoplus_jQ_j$ into the isotypic components of the commutative semisimple algebra $\mathbb Q[\ell(\mathfrak t)]$. The $Q_j$ correspond to the Galois orbits of the weights of $\mathfrak t$ on $Q\otimes\overline{\mathbb Q}$. Put
$$\beta_j(\theta)=\operatorname{tr}(\ell(\theta)|_{Q_j})/\dim Q_j\qquad(\theta\in\mathfrak t),$$
a rational linear form. For $\theta\in\mathfrak t$, $\beta_j(\theta)$ is the normalised trace $\pi(\mu)$ (paper, Section 5.2) of any eigenvalue $\mu$ of $\ell(\theta)$ on $Q_j$.

**Theorem 2.** With this notation:
- (N) $R$ has a weight that is non-negative on a generating space and detects $[\nu]$ iff the cone $C=\{\theta\in\mathfrak t:\beta_j(\theta)\ge0\ \forall j\}$ is not contained in $\ker\chi$.
- (P) $R$ has a positive weight iff $\{\theta\in\mathfrak t:\beta_j(\theta)>0\ \forall j\}\ne\varnothing$.
- (A) A weight detects $[\nu]$ iff $\chi\ne0$ on $\mathfrak g$.

All three conditions are decidable from a dense description of $R_{(n)}$. Hence there is an algorithm that, given $R_{(n)}$ (or, by Theorem 1(b), a triangulation of $T$), outputs which of the cases (i)–(iv) holds. The following are therefore decided:
- flexibility of $T$, in cases (i), (ii) and (iv);
- strong inflexibility of $T$, in cases (i) and (ii).

The undecided remainder is exactly case (iii) for flexibility (the paper's Question 12.7), and cases (iii) and (iv) for strong inflexibility (the paper's Question 12.6). Case (iii) is non-empty: $T_{64}\times S^2$, where $T_{64}$ has model $\mathcal A_1$, is in it and is flexible.

*Proof.* (A) is the paper's Theorem 5.7, (b)$\Leftrightarrow$(c).

*($\Rightarrow$ in N and P).* Let $E$ be a weight with the stated property. Then $E\in\mathfrak g$, it is semisimple, and $\ell(E)$ has eigenvalues in $\mathbb Z_{\ge0}$ (resp. $\mathbb Z_{>0}$). Under (N), $\chi(E)\ne0$; under (P), $\chi(E)>0$ automatically, because $R'_0=\mathbb Q$ in degree $0$ only.

*Step 1: $E$ lies in a Cartan subalgebra.* Let $\mathfrak z=\mathfrak z_{\mathfrak g\otimes\overline{\mathbb Q}}(E)$ and let $\mathfrak c$ be a Cartan subalgebra of $\mathfrak z$. Since $E$ is central in $\mathfrak z$ and $\mathfrak c$ is self-normalising in $\mathfrak z$, $E\in\mathfrak c$. Moreover $\mathfrak c$ is a Cartan subalgebra of $\mathfrak g\otimes\overline{\mathbb Q}$: it is nilpotent, and if $[x,\mathfrak c]\subseteq\mathfrak c$ then $[x,E]\in\mathfrak c\subseteq\mathfrak z$, so $(\operatorname{ad}E)^2x=0$. As $\operatorname{ad}E$ is semisimple, $x\in\mathfrak z$, hence $x\in N_{\mathfrak z}(\mathfrak c)=\mathfrak c$.

*Step 2: move $E$ into $\mathfrak h$.* By Chevalley's conjugacy theorem (Bourbaki, *Lie Groups and Lie Algebras*, Chapter VII, §3, no. 2, Theorem 1), some $\phi$ in the group generated by $\exp\operatorname{ad}x$ ($x$ ad-nilpotent) maps $\mathfrak c$ onto $\mathfrak h\otimes\overline{\mathbb Q}$. The characteristic polynomial of $\ell(y)$ and the value $\chi(y)$ are polynomial functions of $y$ that are killed by every derivation $\operatorname{ad}x$. For instance $\tfrac{d}{ds}\operatorname{tr}\ell(y+s[x,y])^k|_{s=0}=k\operatorname{tr}(\ell(y)^{k-1}[\ell x,\ell y])=0$. Along $s\mapsto\exp(s\operatorname{ad}x)y$ they are therefore polynomials in $s$ with zero derivative, hence constant. So $\tau=\phi(E)\in\mathfrak h\otimes\overline{\mathbb Q}$ has the same spectrum of $\ell$ and the same $\chi$ as $E$. The same then holds for $\tau_s\in\mathfrak t\otimes\overline{\mathbb Q}$.

*Step 3: Galois averaging.* Let $K$ be a finite Galois field containing the coordinates of $\tau_s$ in a rational basis of $\mathfrak t$, and put $\theta=\lvert\mathrm{Gal}\rvert^{-1}\sum_\sigma\sigma(\tau_s)\in\mathfrak t$. Let $\alpha$ be a weight of $\mathfrak t$ on $Q\otimes\overline{\mathbb Q}$. Then $\alpha(\sigma\tau_s)=\sigma\bigl((\sigma^{-1}\alpha)(\tau_s)\bigr)$, and $(\sigma^{-1}\alpha)(\tau_s)$ is an eigenvalue of $\ell(\tau_s)$, so it lies in $\mathbb Z_{\ge0}$ (resp. $\mathbb Z_{>0}$) and is fixed by $\sigma$. Hence $\alpha(\theta)\ge0$ (resp. $>0$) for all $\alpha$, so $\beta_j(\theta)\ge0$ (resp. $>0$). Also $\chi(\theta)=\chi(E)$, because $\chi$ is rational and $\chi(\tau_s)=\chi(E)\in\mathbb Q$.

*($\Leftarrow$ in N and P).* Take $\theta\in\mathfrak t$ with $\beta_j(\theta)\ge0$ for all $j$ and $\chi(\theta)\ne0$ (resp. $\beta_j(\theta)>0$). The construction in the proof of the paper's Proposition 5.4 gives a weight $E$ on $R'$ acting by $M\pi(\mu)$ on the generalised $\mu$-eigenspace of $\theta$, with $M$ a common denominator. Its linear part acts on $Q_j$ by $M\beta_j(\theta)\ge0$ (resp. $>0$). On $H^n$ it acts by $M\chi(\theta)\ne0$. An $E$-stable complement of $R'^+R'^+$ is a generating space with these weights. By the paper's Lemma 5.6(3) the weight extends to $R$, and the extension keeps the generators non-negative (resp. positive), as in the last paragraph of the proof of the paper's Theorem 12.1. For (P), a weight whose generators have positive weight is positive.

*Decidability.*
- $\mathfrak g$ is computed by linear algebra.
- A Cartan subalgebra is $\mathfrak g_0(\operatorname{ad}y)$ for a regular $y$. The non-regular $y$ are the zeros of a nonzero polynomial of degree $\le m=\dim\mathfrak g$, so a regular element occurs on the grid $\{0,\dots,m\}^m$ (Schwartz–Zippel lemma). It is found by minimising $\dim\mathfrak g_0(\operatorname{ad}y)$ over the grid. This takes finitely many steps; polynomial-time algorithms are due to de Graaf, Ivanyos and Rónyai, but they are not needed here.
- Jordan parts over $\mathbb Q$ are computable, as polynomials in the operator.
- The isotypic decomposition: pick $\theta_0\in\mathfrak t$ such that every basis element of $\ell(\mathfrak t)$ lies in $\mathbb Q[\ell(\theta_0)]$; this is a linear test, and such $\theta_0$ exist off finitely many hyperplanes. Then factor the minimal polynomial of $\ell(\theta_0)$ over $\mathbb Q$; the $Q_j$ are the kernels of the irreducible factors.
- (N) and (P) are linear programs over $\mathbb Q$. Maximise and minimise $\chi$ over $C\cap[-1,1]^{\dim\mathfrak t}$, resp. maximise $s$ subject to $\beta_j\ge s$ on the box.

*Case (iii) is non-empty.* For $T_{64}\times S^2$ (model $\mathcal A_1\otimes\Lambda(e,f)$, $df=e^2$), the weight that is $0$ on $\mathcal A_1$ and $1,2$ on $e,f$ is non-negative and detects $[\nu]$. Suppose the product carried a positive weight. The inclusion $\iota\colon\mathcal A_1\to\mathcal A_1\otimes\Lambda(e,f)$ is a dga map, and the top class of $\mathcal A_1$ is infinitesimally rigid (paper, Theorem 5.7). The paper's Corollary 5.11 would then give $[\iota(\nu)]=0$. But $[\nu\otimes1]\ne0$ by the Künneth theorem. The manifold is flexible via self-maps $\mathrm{id}\times(\deg k)$. ∎

**Examples (by hand).**
- $\mathcal A_1,\dots,\mathcal A_4$: case (i), since $\chi=0$.
- $\mathbb{CP}^m$: case (ii).
- The paper's $\mathcal N$ (Theorem 12.3): $\mathfrak t=\mathbb QE$ by Theorem 12.3(3), and the $\beta$'s are $\lambda\mapsto\lambda,-\lambda,2\lambda,-3\lambda,0$. So $C=\{0\}$ and $\chi(E)=-1\ne0$: case (iv).

## 3. Undecidability for a fixed non-simply connected target

Let $N$ be the aspherical 9-manifold of the repository note OneAsphericalNineManifoldRealizesAllMappingDegreeSets, for which every c.e. $A\ni0$ equals $D(M,N)$ for some $M$.

**Lemma 3.1 (uniformity).** There is a computable map from c.e. indices $e$ with $0\in W_e$ to triangulated closed 9-manifolds $M_e$ with $D(M_e,N)=W_e$.

*Proof.* In that note's §§5–6 the source is built from three ingredients:
- an integral Diophantine representation of $\{(n,t):kn+\sum t_j\in A\}$, computable from $e$ by the effective MRDP theorem;
- finitely many fixed manifolds ($M_0$, $N$, $S^1\times S^8$), with $k=2k_0$ fixed;
- connected sums and surgeries on disjoint embedded circles representing explicitly listed relators.

Every step is an explicit finite PL operation on fixed triangulations. The only non-constructive object, $M_0$, is fixed once and for all. ∎

**Theorem 3.** Restricted to the computable family $\{M_e\}$ (and as promise problems on triangulated closed oriented 9-manifolds):
(a) "$D(M,N)$ is finite" is $\Sigma^0_2$-complete;
(b) "$D(M,N)\ne\{0\}$" (domination) is $\Sigma^0_1$-complete;
(c) for each $d\ne0$, "$d\in D(M,N)$" is $\Sigma^0_1$-complete.

*Proof.* Upper bounds: $D(M,N)$ is c.e. uniformly in $M$, by enumerating simplicial maps from subdivisions and computing degrees. So membership is $\Sigma^0_1$ and finiteness ($\exists b\,\forall s$: no element $>b$ enumerated by stage $s$) is $\Sigma^0_2$.

Hardness:
- (a) Let $A_e=\{0\}\cup\{x+1:x\in W_e\}$. An index for $A_e$ is computable from $e$, and $A_e$ is finite iff $W_e$ is. Since $\mathrm{Fin}$ is $\Sigma^0_2$-complete, so is the family $M_{A_e}$.
- (b), (c) Use $A_e=\{0\}\cup\{d: e\in K\}$, with $K$ the halting set. ∎

**Contrast.** For a simply connected rationally inflexible $T$:
- "$D(M,T)$ finite" is always true, so (a) collapses completely;
- the cardinality is computably bounded (paper, Theorem 11.2), and by Theorem 4 even a finite superset is computable;
- by Theorem 5, (b) and (c) nevertheless stay $\Sigma^0_1$-complete for a suitable fixed $T$.

The simply connected inflexible world therefore lowers the degree set from an arbitrary c.e. set to a finite set with a computable superset, but not to a computable set.

## 4. A computable finite superset of $D(M,T)$

**Theorem 4.** Let $T$ be a simply connected closed $n$-manifold whose minimal model $R$ is rationally inflexible, given with $R=R_{(n)}$-data and the constant $c_T=\langle m_T[\nu],[T]\rangle$. There is an algorithm which, given a finite simplicial complex $K$ triangulating a closed oriented $n$-manifold $M$ (any fundamental group), outputs the finite set $D_{\mathbb R}(M,T)$ of real algebraic numbers
$$D_{\mathbb R}(M,T)=\Bigl\{\tfrac1{c_T}\bigl\langle H(f)[\nu],[M]\bigr\rangle: f\colon R_{(n)}\to A_{PL}(M)\otimes\mathbb R\text{ a dga map}\Bigr\}.$$
We have $D(M,T)\subseteq D_{\mathbb Q}(M,T)\subseteq S(M):=D_{\mathbb R}(M,T)\cap\mathbb Z$. In particular $\max\lvert D(M,T)\rvert\le\max\lvert D_{\mathbb R}(M,T)\rvert$, a computable function of $K$. It depends only on the real homotopy type of $A_{PL}(M)$, and not on the Betti numbers alone (the paper's Proposition 11.4).

*Proof.*

*Inclusion.* A map $g\colon M\to T$ gives the dga map $A_{PL}(g)m_T$ of degree $\deg g$ (paper, Section 2.4, the model of a map and the degree formula). Its restriction to $R_{(n)}$ has the same value on $[\nu]$, since $\nu\in R_{(n)}$.

*Change of target cdga.* Let $\rho\colon A_{PL}(M)\to A(K)$ be the restriction quasi-isomorphism of §1. For a Sullivan algebra $R'$ and a cdga quasi-isomorphism $\eta\colon B\to C$, the sets $\{H(f)u\}$ for $f\colon R'\to B$ and for $f\colon R'\to C$ correspond under $H(\eta)$. Composition gives one inclusion. Lifting up to homotopy (paper, Theorem 2.6(3), non-surjective case) and Lemma 2.5(2) give the other. The same holds after $\otimes\mathbb R$. So $D_{\mathbb R}$ can be computed with $B=A(K)\otimes\mathbb R$.

*Normal forms are computable.* Run the construction of the paper's Section 4.2 with $B=A(K)$ over $\mathbb Q$, then tensor with $\mathbb R$; the normal form, Proposition 4.3, holds over $\mathbb R$ with the same rational subspaces. The construction needs the following, all of it inside finite-dimensional spaces $A_p(K)$ of forms of polynomial degree $\le p$:
- the subspaces $E_i$, spanned by finitely many explicit products;
- $E_i\cap dB$: by integration, a form is exact iff its integral is a simplicial coboundary;
- a section $s_i$: for a basis of $E_i\cap dB$, find primitives by searching $p=0,1,2,\dots$ (a linear system for each $p$), which terminates because a primitive exists and has some polynomial degree;
- $H_i$: rational polynomial representatives of a cohomology basis, for instance Whitney forms of simplicial cocycles.

Then the variety $\mathcal V\subseteq W\otimes\mathbb R$ of the paper's Section 4.3 is cut out by explicit polynomials with rational coefficients. The function $\Phi$ of that section, composed with $\langle-,[M]\rangle/c_T$, is an explicit rational polynomial $\phi$. Here $\langle-,[M]\rangle$ is computed by integrating over the fundamental cycle of $K$.

*Reading off the values.* By the paper's Proposition 4.3 and the identity $S_u(B)=\Phi(\mathcal V)$ of its Section 4.3, $D_{\mathbb R}(M,T)=\phi(\mathcal V(\mathbb R))$. By the paper's Proposition 4.4 and the proof of Theorem 4.1, $\phi$ is constant on each connected component of $\mathcal V(\mathbb R)$. Compute a cylindrical algebraic decomposition of $W\otimes\mathbb R$ adapted to the defining polynomials (Collins 1975; Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, Chapter 11), with real algebraic sample points in every cell. Every cell is connected and either contained in $\mathcal V$ or disjoint from it. Hence $D_{\mathbb R}(M,T)$ is the finite set of values of $\phi$ at the sample points lying in $\mathcal V$. These values are exact real algebraic numbers, and their integrality is decidable. ∎

**Corollary 6.** For rationally inflexible simply connected $T$:
- $D(M,T)$ is a finite set, c.e. uniformly in $M$, contained in the computable finite set $S(M)$;
- membership of $d\notin S(M)$ is decided negatively at once;
- membership of $d\in S(M)$ is a $\Sigma^0_1$ question;
- so $D(M,T)$ is computable from $M$ together with at most $\#S(M)$ answers to $\Sigma^0_1$ questions, i.e. it is uniformly $\omega$-c.e.

By Theorem 5 this cannot be improved to uniform computability, even for one fixed $T$ and simply connected $M$.

## 5. A fixed strongly inflexible target with undecidable domination

**Setup.**
- $T=T_{64}$ is a simply connected closed 64-manifold with minimal model $\mathcal A_1$ (paper, Table of Section 7 and Theorem 7.1). Its generators $x,y,a,b,c,z$ have degrees $2,4,9,11,13,35$, and $\nu=y^{16}$.
- $Y=S^2\times S^5\times S^{57}$, with integral generators $x_Y,z_5,z_{57}$ normalised by $\langle x_Yz_5z_{57},[Y]\rangle=1$.
- $T^\ast=T\#Y$.

Facts about $T$:
- (T1) $T$ is rationally inflexible and $D_{\mathbb Q}(T,T)=\{0,1\}$ (paper, Theorem 7.1 and Proposition 11.5).
- (T2) $\pi_{63}(T)\otimes\mathbb Q=(V^{63})^\vee=0$.
- (T3) $\mathcal A_1^5=0$, since there are no monomials of degree 5. Hence $H^5(T;\mathbb Q)=0$.
- (T4) $\mathcal A_1^5=0$ and $dx=0$, so $x^3$ is a non-exact cocycle. Hence $H^6(T;\mathbb Q)\ne0$.

By the paper's Corollary 6.5, $T^\ast$ is simply connected and rationally inflexible, hence strongly inflexible (Theorem 6.1).

**Systems.** A *bilinear system* $I$ consists of integers $a^{(k)}_{ij},c_k$ ($1\le i,j\le r$, $1\le k\le s$) and the equations
$$2\sum_{i,j}a^{(k)}_{ij}u_iv_j=c_k\qquad(u,v\in\mathbb Z^r).$$

**Lemma 5.1.** Solvability of bilinear systems is $\Sigma^0_1$-complete.

*Proof.* Every Diophantine equation is equivalent, computably, to a system of equations of the forms $x=1$, $x+y=z$, $xy=z$ in integer unknowns (name subterms, and get negative constants from $x+y=z$ with $z$ named $0$). Encode each unknown $x$ by a pair $u_x,v_x$, and add a pair $u_0,v_0$. The encoding uses these equations:
- $2u_0v_0=2$;
- $2(u_xv_0-u_0v_x)=0$ for each unknown $x$;
- $2u_xv_0=2$ for $x=1$;
- $2(u_xv_0+u_yv_0-u_zv_0)=0$ for $x+y=z$;
- $2(u_xv_y-u_zv_0)=0$ for $xy=z$.

The first equation forces $u_0=v_0=\varepsilon=\pm1$, and the second then forces $u_x=v_x$. Changing the sign of every variable preserves all bilinear equations, so we may assume $\varepsilon=1$. Then the equations say exactly that $x=u_x$ solves the original system. Conversely, a solution gives one with $\varepsilon=1$. By the MRDP theorem the problem is $\Sigma^0_1$-complete. ∎

**The source.** Let $\eta\in\pi_3(S^2)\cong\mathbb Z$ be the Hopf map, and $\epsilon=\pm1$ the universal sign with $[\iota,\iota]=2\epsilon\eta$. Given $I$, let
$$K_I=\Bigl(S^2_y\vee\bigvee_iS^2_{e_i}\vee\bigvee_jS^2_{f_j}\Bigr)\cup\bigcup_ke^4_k,\qquad \alpha_k=c_k\eta_y-\epsilon\sum a^{(k)}_{ij}[\iota_{e_i},\iota_{f_j}],$$
with the 4-cells attached along $\alpha_k$. Identify $S^2_y$ with $S^2\times\mathrm{pt}\times\mathrm{pt}\subset Y^\circ\subset T^\ast$, where $Y^\circ$ is $Y$ minus the connected-sum disc.

Build a cobordism $W_I$ by attaching handles to $T^\ast\times[0,1]$ along $T^\ast\times1$, all inside $Y^\circ\times1$:
- $2r$ 2-handles along disjoint unknotted circles with the trivial framing. Any circle in an oriented manifold has trivial normal bundle. The new boundary is $M_1=T^\ast\#_{2r}(S^2\times S^{62})$, and the trace is $W_1\simeq T^\ast\vee\bigvee S^2$, where $S^2\times\mathrm{pt}$ in the $i$-th new summand is the sphere $S^2_{e_i}$ or $S^2_{f_j}$.
- For each $k$, a 4-handle along an embedded $S^3$ in the $Y$-side of $M_1$ representing $\alpha_k$. The map $S^3\to S^2_y\vee\bigvee S^2\subset M_1$ is homotopic to an embedding by general position ($2\cdot3<64$), and the embeddings can be chosen disjoint. The normal bundle is trivial because $TM_1|_{S^3}$ is trivial ($\pi_3(BSO)=\pi_2(SO)=0$) and the rank $61$ exceeds $3$.

Let $M_I$ be the other end. This is standard handle theory (e.g. Kosinski, *Differential Manifolds*, Chapters VI and VII); everything is an explicit finite construction on a fixed triangulation of $T^\ast$, so $I\mapsto M_I$ is computable. The following facts hold.
- (F0) $W_I\simeq X_I:=T^\ast\cup_{S^2_y}K_I$ relative to $T^\ast$, since attaching a handle is, up to homotopy, attaching a cell along the core's attaching map.
- (F1) Dually, $W_I=M_I\times[0,1]\cup$ handles of index $65-j\in\{63,61\}$. So $(W_I,M_I)$ is 60-connected. Consequently $M_I$ is simply connected, $H^k(W_I)\to H^k(M_I)$ is an isomorphism for $k\le59$, and $K_I\subset W_I$ deforms into $M_I$.
- (F2) $X_I$ has cells beyond $T^\ast$ only in dimensions 2 and 4, with zero cellular boundary (attaching maps in $\pi_3$ vanish in $H_3$). Hence $H^k(X_I)\cong H^k(T^\ast)$ for $k\ge5$, and $H^2(X_I)=H^2(T^\ast)\oplus\mathbb Z^{2r}$.
- (F3) $\partial W_I=M_I\sqcup-T^\ast$, so $[M_I]=[T^\ast]$ in $H_{64}(W_I)$.
- (F4) For $h\colon S^2_y\vee\bigvee S^2\to S^2$ with degrees $(t;u;v)$, we have $h_*\alpha_k=(c_kt^2-2\sum a^{(k)}_{ij}u_iv_j)\eta$. This follows from $\eta\circ(t\iota)=t^2\eta$, together with naturality and bilinearity of the Whitehead product: $h\circ[\iota_{e_i},\iota_{f_j}]=u_iv_j[\iota,\iota]$.

All handles lie in $Y^\circ$, so $M_I=T\#M'_I$, where $M'_I$ is the same surgery performed on $Y$. Its trace $W'_I$ satisfies (F0)–(F2) with $T^\ast$ replaced by $Y$.

**Theorem 5.** For every bilinear system $I$, $D(M_I,T^\ast)\subseteq\{0,1\}$, and $1\in D(M_I,T^\ast)$ iff $I$ is solvable over $\mathbb Z$. Consequently, on simply connected closed 64-manifolds the following are $\Sigma^0_1$-complete:
- "$M$ dominates $T^\ast$", i.e. $D(M,T^\ast)\ne\{0\}$;
- "$1\in D(M,T^\ast)$".

Moreover no algorithm computes the finite set $D(M,T^\ast)$ from $M$.

*Proof.*

*Step 1: $D(M_I,T^\ast)\subseteq\{0,1\}$.* Composing with the degree-one collapse $c_T\colon T^\ast\to T$ gives $D(M_I,T^\ast)\subseteq D(T\#M'_I,T)$. By (T2) and the sum inclusion (Crowley–Löh, Lemma II.2; used in the paper's proof of Proposition 11.7), the degree of a map $T\#M'_I\to T$ is $d_1+d_2$ with $d_1\in D_{\mathbb Q}(T,T)=\{0,1\}$ and $d_2\in D_{\mathbb Q}(M'_I,T)$.

For completeness, here is the argument for the sum inclusion. Let $\hat g$ be the composite with $T\to T_{\mathbb Q}$. Its restriction to the neck sphere is null because $\pi_{63}(T_{\mathbb Q})=0$, so $\hat g$ extends over the space $P=(T\#M'_I)\cup_{S^{63}}D^{64}\simeq T\vee M'_I$. The inclusion into $P$ sends $[T\#M'_I]$ to $[T]+[M'_I]$.

Now $D_{\mathbb Q}(M'_I,T)=\{0\}$. If a dga map $f\colon\mathcal A_1\to A_{PL}(M'_I)$ had $H(f)[\nu]\ne0$, then $H(f)$ would be injective, by the argument of the paper's Lemma 2.9. But $H^6(M'_I;\mathbb Q)\cong H^6(Y\cup K_I)=H^6(Y)=0$ by (F1) and (F2), while $H^6(\mathcal A_1)\ne0$ by (T4).

*Step 2: solvable $\Rightarrow$ $1\in D$.* Let $(u,v)$ solve $I$. By (F4) with $t=1$ there is $h\colon K_I\to S^2$ that is the identity on $S^2_y$ and has degrees $u_i,v_j$. Define the retraction $\varrho\colon X_I\to T^\ast$ by $\varrho=\mathrm{id}$ on $T^\ast$ and $\varrho=h$ into $S^2\times\mathrm{pt}\times\mathrm{pt}$ on $K_I$; the two definitions agree on $S^2_y$. Compose with $W_I\to X_I$ from (F0) and restrict to $M_I$. By (F3) the degree is $1$.

*Step 3: $1\in D$ $\Rightarrow$ solvable.* Let $g\colon M_I\to T^\ast$ have degree $1$, and let $G=c_Y\circ g\colon M_I\to Y$, where $c_Y$ is the degree-one collapse.
- By (F1) and (F2), modulo torsion, $G^\ast z_5=\lambda z_5$ (using $H^5(T;\mathbb Q)=0$), $G^\ast z_{57}=\mu z_{57}+\tau$ with $\tau\in H^{57}(T)$, and $G^\ast x_Y=a$. Here $a\in H^2(W_I)$, $a|_{T^\ast}=\sigma+t\,x_Y$ with $\sigma\in H^2(T)$, and $\lambda,\mu,t\in\mathbb Z$. All classes are restricted from $W_I$.
- By (F3) the degree is $1=\langle(\sigma+tx_Y)\lambda z_5(\mu z_{57}+\tau),[T^\ast]\rangle=\lambda\mu t$. Products of a positive-degree class of $T$ with one of $Y$ vanish in $T\#Y$ below the top degree. So $t=\pm1$.
- By (F1) the inclusion $K_I\subset W_I$ deforms to $j\colon K_I\to M_I$. Then $h=\mathrm{pr}_{S^2}\circ G\circ j$ pulls the generator back to $a|_{K_I}$. Its degree on $S^2_y$ is $t$, because $\sigma$ restricts to zero on $Y^\circ\supset S^2_y$. Call its other degrees $u,v$.
- Since $h$ extends over the 4-cells, $h_*\alpha_k=0$, and (F4) with $t^2=1$ shows that $(u,v)$ solves $I$.

*Consequences.* By Steps 1–3, $D(M_I,T^\ast)\ne\{0\}$ iff $1\in D(M_I,T^\ast)$ iff $I$ is solvable. Lemma 5.1 gives hardness, and enumeration of simplicial maps gives membership in $\Sigma^0_1$. If $D(M,T^\ast)$ were computable from $M$, solvability of bilinear systems would be decidable. ∎

**Remarks.**
1. The argument works for any simply connected rationally inflexible $n$-manifold $T$ ($n\ge15$) with three properties: $\pi_{n-1}(T)\otimes\mathbb Q=0$; $H^p(T;\mathbb Q)=0$ for some $p\ge5$ with $q=n-p-2\ge p+3$; and $H^k(T;\mathbb Q)\ne0$ for some $5\le k\le n-5$ with $k\notin\{p,p+2,q,q+2\}$. Chirality is not needed: $D_{\mathbb Q}(T,T)\subseteq\{-1,0,1\}$ always gives $D\subseteq\{-1,0,1\}$ and $\lambda\mu t=\pm1$.
2. For the flexible target $Y$ itself, nonzero degree corresponds only to rational solutions, and is equivalent to Hilbert's tenth problem over $\mathbb Q$ (repository note HomotopyDominationAndDegreeOne, Corollary C2). Inflexibility of the summand $T$ pins $t=\pm1$, so domination of the strongly inflexible $T^\ast$ is $\Sigma^0_1$-complete unconditionally. No input about $\mathbb Z$ being Diophantine in $\mathbb Q$ is needed.

## 6. Flexible simply connected targets (KNOWN)

For the fixed flexible targets $S^2\times S^p\times S^q$ ($p\ge5$, $q\ge p+3$), every fixed nonzero degree is $\Sigma^0_1$-complete, and the degree sets are exactly the sets $\{w_1: Q_k(w)=0\}$ (repository note HomotopyDominationAndDegreeOne, Theorem 3.1 and the file MappingDegreeSets, Corollary C1). For $(S^2)^r$, $r\ge3$, the degree sets are exactly the c.e. sets closed under multiplication by integers (repository note AllMappingDegreeSetsForProductsOfTwoSpheres). Theorem 5 is the strongly inflexible counterpart.

## 7. Realisation with a fixed simply connected target: gap sets

**Lemma 7.1 (lifting through a cohomology-injective map).** Let:
- $R'=\Lambda(v_1,\dots,v_r)$ be a Sullivan algebra with $dv_i\in\Lambda(v_{<i})$;
- $F\colon A\to B$ be a dga map with $H^{k+1}(F)$ injective and $H^k(F)$ surjective for every $k\in\{\lvert v_i\rvert\}$.

Then every dga map $f\colon R'\to B$ is homotopic to $F\circ\psi$ for some $\psi\colon R'\to A$.

*Proof.* Induction on $i$. Suppose $\psi$ is defined on $\Lambda(v_{<i})$, together with a homotopy $\mathcal H\colon\Lambda(v_{<i})\to B[t,dt]$ with $\varepsilon_0\mathcal H=F\psi$ and $\varepsilon_1\mathcal H=f$. Let $k=\lvert v_i\rvert$.
- *Choosing $\psi(v_i)$ up to a cocycle.* The element $c=\psi(dv_i)$ is a cocycle of $A$. The cocycle $\mathcal H(dv_i)$ joins $F(c)$ to $f(dv_i)=df(v_i)$, so $[F(c)]=0$ (paper, Lemma 2.5(2)). By injectivity of $H^{k+1}(F)$, $c=d\alpha$ for some $\alpha$.
- *A first homotopy.* Since $(\varepsilon_0,\varepsilon_1)$ is surjective, pick $X_0$ with $\varepsilon_0X_0=F(\alpha)$ and $\varepsilon_1X_0=f(v_i)$. Then $e=\mathcal H(dv_i)-dX_0$ is a cocycle in $\ker\varepsilon_0\cap\ker\varepsilon_1$.
- *Correcting it.* By the paper's Lemma 2.5(1) (at $t=1$), $e=dY$ with $Y\in\ker\varepsilon_1$, and $\beta=\varepsilon_0Y$ is a cocycle. Changing $Y$ by $d((1-t)b)$ changes $\beta$ by $db$. By surjectivity of $H^k(F)$ we may therefore arrange $\beta=F(\zeta)$ with $\zeta$ a cocycle.
- *Conclusion.* Put $\psi(v_i)=\alpha+\zeta$ and $\mathcal H(v_i)=X_0+Y$. Then $d\mathcal H(v_i)=\mathcal H(dv_i)$, $\varepsilon_0\mathcal H(v_i)=F\psi(v_i)$ and $\varepsilon_1\mathcal H(v_i)=f(v_i)$. ∎

**Theorem 8.** Let $T$ be a simply connected closed $n$-manifold of type $\mathcal A_1$, $\mathcal A_2$ or $\mathcal A_3$, so $n\in\{64,108,208\}$, and put $E_n=\prod_{j=1}^{n-1}\lvert\pi^s_j\rvert$.
(a) For every integer $b\ne0$ there is a simply connected closed $n$-manifold $M_b$ with $D(M_b,T)=D_{\mathbb Q}(M_b,T)=\{0,E_nb\}$.
(b) For nonzero integers $b_1,\dots,b_m$ and $k,l\ge0$, the manifold $M=\#_iM_{b_i}\#_kT\#_l\overline T$ satisfies
$$D(M,T)=\Bigl\{\sum_{i\in J}E_nb_i: J\subseteq\{1,\dots,m\}\Bigr\}+\{-l,\dots,k\}.$$

*Proof.* (a) Take $b\ge1$; for $b<0$ reverse the orientation of $M_{\lvert b\rvert}$.

*The Poincaré complex $N_b$.* Let $N_b$ and $g_b\colon N_b\to T$ (degree $b$) be as in the paper's Proposition 11.4, with $n=2q$. The map $g_b$ induces an isomorphism on rational homology, so it is a rational homotopy equivalence.

*A framed manifold of degree exactly $E_n$.* Consider the Atiyah–Hirzebruch spectral sequence $E^2_{p,s}=H_p(N_b;\pi^s_s)\Rightarrow\Omega^{fr}_{p+s}(N_b)$. Its edge map $\Omega^{fr}_n(N_b)\to H_n(N_b;\mathbb Z)$ is $(M,f)\mapsto f_*[M]$. The differential $d^r$ on $E^r_{n,0}$ lands in a subquotient of $H_{n-r}(N_b;\pi^s_{r-1})$, which is killed by $\lvert\pi^s_{r-1}\rvert$, for $2\le r\le n$. By induction on $r$, $E_n[N_b]$ is a permanent cycle, so it equals $f_*[M]$ for a stably framed $f\colon M\to N_b$.

*Surgery.* Surgery below the middle dimension (Kreck, *Surgery and duality*, Proposition 4, exactly as in the paper's Proposition 11.4) replaces $f$ by a $q$-equivalence $f'\colon M_b\to N_b$ with $f'_*[M_b]=E_n[N_b]$. Then $M_b$ is simply connected and $\deg f'=E_n$.

*Rational comparison.* Put $F=A_{PL}(g_bf')\colon A_{PL}(T)\to A_{PL}(M_b)$.
- $H(F)$ is an isomorphism in degrees $<q$, because $f'$ is a $q$-equivalence and $g_b$ is a rational equivalence.
- $H(F)$ is injective in all degrees, since $\deg(g_bf')\ne0$ and both spaces satisfy rational Poincaré duality.
- $H(F)$ is an isomorphism in degrees $>q$, by duality and equality of Betti numbers.

The generators of $\mathcal A_1$, $\mathcal A_2$, $\mathcal A_3$ have degrees $\{2,4,9,11,13,35\}$, $\{4,6,17,19,21,59\}$ and $\{8,10,33,35,37,119\}$. None of them equals $q=32,54,104$. So Lemma 7.1 applies with $R'=R_T$ (finitely generated, as these algebras are elliptic).

*The degree set.* By Lemma 7.1, any dga map $f\colon R_T\to A_{PL}(M_b)$ is homotopic to $F\psi$. By the paper's Theorem 2.6(3), $\psi\simeq m_T\varphi$ for an endomorphism $\varphi$ of $R_T$. So $H(f)[\nu]=\deg\varphi\cdot H(F)H(m_T)[\nu]$, with $\deg\varphi\in\{0,1\}$ (paper, Proposition 11.5), and $H(F)$ multiplies the fundamental class by $\deg(g_bf')=E_nb$. Hence $D_{\mathbb Q}(M_b,T)\subseteq\{0,E_nb\}$. The constant map and $g_bf'$ realise both values.

(b) The inclusion "$\supseteq$" comes from the pinch map to the wedge of the summands. For "$\subseteq$": by (T2) and the sum inclusion of §5 (iterated), every degree is a sum of rational degrees of the summands. These lie in $\{0,E_nb_i\}$ by (a), in $\{0,1\}$ for $T$, and in $\{0,-1\}$ for $\overline T$, the last two by the paper's Proposition 11.5. ∎

In particular, for one fixed strongly inflexible simply connected $T$, the mapping degree sets include sets with arbitrarily large gaps, such as $\{0,E_n\}$ and $\{0,E_n,3E_n\}+\{0,1\}$. They are not only the intervals of the paper's Proposition 11.7. This answers in part the second half of the paper's Question 12.9.

---

## Enumeration-only data

None. Every finite fact used was checked by hand: $\mathcal A_1^5=0$, $x^3$ non-exact, the generator degrees, and the values of $q$. No program was needed.

## Open questions

1. **Arbitrary finite sets.** Is every finite $A\subseteq\mathbb Z$ with $0\in A$ of the form $D(M,T)$ for one fixed simply connected strongly inflexible $T$ (for example $T^\ast$ of §5, or $T_{64}$)? The smallest test cases are $\{0,2\}$ and $\{0,1,3\}$ for $T_{64}$. A natural route combines the bits of Theorem 8 with 4-cell gadgets as in §5. The difficulty is that the cohomological constraints of such gadgets are homogeneous in the Y-side coordinates.
2. **Polynomial time in the triangulation.** For fixed $n$, compute $R_{(n)}$ from a triangulation in polynomial time.
3. **Domination for $T_{64}$ itself.** Is "$D(M,T_{64})\ne\{0\}$" undecidable? Theorem 5 uses the summand $Y$ to obtain a class with $x_Y^2=0$.
4. **Rational degree sets.** Is $D_{\mathbb Q}(M,T)$ computable from $M$ for rationally inflexible $T$? A natural guess is that it is not: it is the set of values of $\phi$ on real components containing rational points, which looks like Hilbert's tenth problem over $\mathbb Q$.
5. **Case (iii).** The paper's Question 12.7. Theorem 2 shows that it is the only obstacle to deciding flexibility of simply connected manifolds.

## Relation to earlier work

**New here.**
- The decision procedures of Theorems 1–2, including the weight-cone criterion: Galois-averaged traces on a maximal toral subalgebra.
- The computable superset of Theorem 4.
- The first undecidability result for a strongly inflexible simply connected target (Theorem 5). Its new point is that inflexibility of a summand turns the $\mathbb Q$-type problem of the flexible target into a $\mathbb Z$-type one.
- The gap sets of Theorem 8.

**Inputs.**
- The paper: Theorems 5.7, 6.1, 11.2, Propositions 4.3, 4.4, 5.4, 11.4, 11.5, Lemma 5.6.
- Crowley–Löh, *Functorial semi-norms on singular homology and (in)flexible manifolds*, Lemma II.2.
- Repository notes: HomotopyDominationAndDegreeOne (bilinear-system gadget; Facts F0–F4, which §5 re-derives by surgery on $T^\ast$) and OneAsphericalNineManifoldRealizesAllMappingDegreeSets (Theorem 3).
- Classical: Félix–Halperin–Thomas, Theorem 10.9; Kreck, *Surgery and duality*, Proposition 4; Chevalley conjugacy of Cartan subalgebras; the MRDP theorem; Collins' cylindrical algebraic decomposition.

Duan–Wang (arXiv math/0402119) asked whether existence of maps of a given nonzero degree is decidable. Theorem 5 answers this negatively even for one fixed strongly inflexible target. Čadek–Krčál–Matoušek–Vokřínek–Wagner (*Extendability of continuous maps is undecidable*, DCG 2014) encode quadratic systems into extension problems through Hopf invariants. Theorem 5 uses the same encoding, with the inhomogeneity supplied by the degree rather than by a subcomplex.

No statement of Theorems 1, 2, 4, 5 or 8 was found in the sources consulted (the paper, Crowley–Löh, Costoya–Muñoz–Viruel, and the repository notes listed).
