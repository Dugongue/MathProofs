# Projective points, Hilbert's tenth problem over $\mathbb Q$, and finiteness of homotopy classes

**Status.** Written informal proofs, not independently audited. Every undecidability statement below is conditional on the named hypothesis (H$_\mathbb Q$).

## Conventions

- $Y$ is a simply connected finite complex with minimal Sullivan model $(\Lambda V,\partial)$, and $d_0(Y)$ is the least $n$ with $\partial|_{V^n}\neq0$ ($d_0=\infty$ if $\partial=0$). The first relation among indecomposables of $H^*(Y;\mathbb Q)$ sits in degree $d_0+1$; see the identification of $r$ in [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md).
- $X$ ranges over finite simply connected complexes. Since $Y$ is simply connected, free and based homotopy classes $[X,Y]$ agree.
- $\mathrm{HTP}(\mathbb Q)$: finite systems of integer polynomials with a common rational zero.
- $\mathrm{PROJ}(\mathbb Q)$: finite systems of homogeneous integer polynomials with a common nontrivial rational zero.
- $\mathrm{QPROJ}(\mathbb Q)$: the same for systems of integral quadratic forms.
- $\mathrm{FIN}(Y)=\{X:[X,Y]\text{ is finite}\}$ and $\mathrm{INF}(Y)$ its complement.

**Hypothesis (H$_\mathbb Q$).** Hilbert's tenth problem over $\mathbb Q$ is undecidable. This is open. If $\mathbb Z$ is Diophantine in $\mathbb Q$ (claimed in a preprint of Bhargava and Burungale, used here only as the hypothesis (BB)), then $\mathrm{HTP}(\mathbb Q)$ is $\Sigma^0_1$-complete.

---

## 1. Theorem 1: projective points are Hilbert's tenth problem over $\mathbb Q$

**Theorem 1.** $\mathrm{HTP}(\mathbb Q)\equiv_m\mathrm{PROJ}(\mathbb Q)\equiv_m\mathrm{QPROJ}(\mathbb Q)$.

**Status.** Proved. The only input is Lagrange's four-square theorem.

The idea is to put the variety inside a sphere using the denominator $1-2z^2$, so that the projective closure has no rational point at infinity.

**Lemma 1.1 (affine to projective).** $\mathrm{HTP}(\mathbb Q)\le_m\mathrm{PROJ}(\mathbb Q)$.

*Proof.* Over $\mathbb Q$ a system is equivalent to one equation, the sum of squares, so take a single $f\in\mathbb Z[x_1,\dots,x_n]$ of degree $D\ge1$. Put $F(a,b)=b^Df(a/b)\in\mathbb Z[a,b]$. Let $V\subset\mathbb A^{n+5}$ be defined by
$$\text{(E1)}\quad F(a,1-2z^2)=0,\qquad\text{(E2)}\quad \textstyle\sum_i a_i^2+z^2+\sum_{k\le4}s_k^2=1 .$$
- If $(a,z,s)\in V(\mathbb Q)$, then $b=1-2z^2\neq0$, because $\sqrt2$ is irrational. So $x=a/b$ satisfies $b^Df(x)=0$, hence $f(x)=0$.
- Conversely, let $f(x)=0$ with $x\in\mathbb Q^n$. Choose a rational $z$ close to $1/\sqrt2$ with $0<|b|=|1-2z^2|<(2|x|+1)^{-1}$ and $z^2<3/4$. Put $a=bx$. Then $\sum a_i^2+z^2<1/4+3/4$, so $1-\sum a_i^2-z^2$ is a positive rational, and it is a sum of four rational squares (Lagrange applied to $pq$ for $p/q$). So $V(\mathbb Q)\neq\emptyset$.
- Homogenise (E1) and (E2) with a new variable $X_0$. (E2) becomes $\sum a_i^2+z^2+\sum s_k^2-X_0^2$. If $X_0=0$, (E2) forces every coordinate to be $0$. So the nontrivial rational zeros of the homogenised pair are exactly the points of $V(\mathbb Q)$, up to scaling. $\square$

**Lemma 1.2 (projective to quadrics).** $\mathrm{PROJ}(\mathbb Q)\le_m\mathrm{QPROJ}(\mathbb Q)$.

*Proof.*
- Raise every form to a common degree $e$ by multiplying it with all monomials of the missing degree. This does not change the nontrivial zeros, since some coordinate is nonzero.
- Apply the Veronese map $v_e$. It is an isomorphism over $\mathbb Q$ onto its image, which is cut out by the binomial quadrics $m_\alpha m_\beta-m_\gamma m_\delta$ ($\alpha+\beta=\gamma+\delta$). A rational point of the image has a rational preimage, using $x_i/x_j=m_{(e-1)e_j+e_i}/m_{ee_j}$ with $m_{ee_j}\neq0$. Forms of degree $e$ become linear forms.
- Solve the linear forms over $\mathbb Q$ and substitute a rational basis of the solution space. If that space is $0$, output the anisotropic system $\{w^2=0\}$. $\square$

**Converse.** $\mathrm{QPROJ}(\mathbb Q)\le_m\mathrm{HTP}(\mathbb Q)$: a nontrivial zero exists iff for some $i$ a zero with $w_i=1$ exists, and over $\mathbb Q$ a finite disjunction of single equations is the product equation in disjoint variables. With Lemmas 1.1 and 1.2 this proves Theorem 1. $\square$

**Remarks.**
- The compact case is Theorem A of [Top30InformalProofs/18/rational-separability.md](https://github.com/Dugongue/MathProofs/blob/main/Top30InformalProofs/18/rational-separability.md), which uses the same $\sqrt2$ device and records as open whether properness of the projective closure separates the projective problem from $\mathrm{HTP}(\mathbb Q)$. Lemma 1.1 answers that question: it does not.
- **Lemma 1.1 is not new.** B. Poonen, *Existence of rational points on smooth projective varieties*, J. Eur. Math. Soc. 11 (2009), arXiv:0712.1782, proves the stronger statement, for every number field, that deciding rational points on smooth projective geometrically integral varieties suffices for arbitrary varieties. In this repository, [HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md](https://github.com/Dugongue/MathProofs/blob/main/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md), §1, already gives a many-one reduction over every global field of characteristic $\neq2$. Lemma 1.1 is an elementary alternative over $\mathbb Q$ using only Lagrange's theorem. The theorems below do not depend on its novelty.
- The same proof works over a number field $K$ with a real place, with a prime $c$, $\sqrt c\notin K$, in place of $2$ and Siegel's four-square theorem for totally positive elements in place of Lagrange. This is used in [HomogeneousBilinear.md](HomogeneousBilinear.md), Theorem 3.

---

## 2. Theorem 2: finiteness of $[X,S^{2k}]$

**Theorem 2.** Fix $k\ge1$.
1. **(Criterion.)** $[X,S^{2k}]$ is infinite iff $H^{4k-1}(X;\mathbb Q)\neq0$, or there is $\xi\in H^{2k}(X;\mathbb Q)$, $\xi\neq0$, with $\xi^2=0$ in $H^{4k}(X;\mathbb Q)$.
2. **(Below the threshold.)** On inputs with $\dim X\le4k-1$, $\mathrm{FIN}(S^{2k})$ is decidable: it is the condition $H^{2k}(X;\mathbb Q)=H^{4k-1}(X;\mathbb Q)=0$.
3. **(At the threshold.)** Restricted to $X=\bigvee_RS^{2k}\cup(4k\text{-cells})$, so that $\dim X=4k$, the problem $\mathrm{INF}(S^{2k})$ is many-one equivalent to $\mathrm{HTP}(\mathbb Q)$. Without restriction, $\mathrm{INF}(S^{2k})\le_m\mathrm{HTP}(\mathbb Q)$ as well. Equivalently, $\mathrm{FIN}(S^{2k})$ at dimension $4k$ is many-one equivalent to the complement of $\mathrm{HTP}(\mathbb Q)$.
4. Hence $\mathrm{FIN}(S^{2k})$ at dimension $4k$ is undecidable iff $\mathrm{HTP}(\mathbb Q)$ is. If $\mathrm{HTP}(\mathbb Q)$ is $\Sigma^0_1$-complete (for example under (BB)), then $\mathrm{FIN}(S^{2k})$ at dimension $4k$ is $\Pi^0_1$-complete.

**Theorem 2′ (wider hard side).** Let $Y$ be simply connected and finite. Suppose that for some $m\ge1$, $\operatorname{rank}\pi_{2m}(Y)=1$, the Whitehead square $[\iota,\iota]\in\pi_{4m-1}(Y)$ of a generator $\iota$ of $\pi_{2m}(Y)/\mathrm{tors}$ has infinite order, and $\pi_{4m}(Y)$ is finite. Then $\mathrm{HTP}(\mathbb Q)\le_m\mathrm{INF}(Y)$ on inputs $\bigvee S^{2m}\cup e^{4m}$'s of dimension $4m$. Examples: $S^{2m}$, $S^{2m}\times S^{\mathrm{odd}}$, $S^{2m}\times S^{2m'}$ with $m'>2m$.

**Status.** (1), (2), (3) and Theorem 2′ are proved. (4) is conditional on (H$_\mathbb Q$). The only quoted input is the finite-to-one theorem of Hilton–Mislin–Roitberg (*Localization of Nilpotent Groups and Spaces*, Ch. II), not reread in the source.

The extension problem and the finiteness problem for even spheres change behaviour at the same dimension, $4k=d_0(S^{2k})+1$, but with different arithmetic: extension is of the type of Hilbert's tenth problem over $\mathbb Z$, finiteness of the type of Hilbert's tenth problem over $\mathbb Q$.

### Lemma 2.1 (exact obstruction on $X_\beta$)

Let $Q_1,\dots,Q_s$ be integral quadratic forms in $R$ variables, $Q_l(w)=\sum_{i\le j}q^l_{ij}w_iw_j$. Let
$$X_\beta=\textstyle\bigvee_{i=1}^RS^{2k}_i\cup e^{4k}_1\cup\dots\cup e^{4k}_s,$$
with $e_l$ attached along $\varphi_l=\sum_{i\le j}q^l_{ij}[\iota_i,\iota_j]\in\pi_{4k-1}(\bigvee S^{2k})$. Then $[X_\beta,S^{2k}]$ is infinite iff the $Q_l$ have a common nontrivial rational zero.

*Proof.*
- A map $g_w:\bigvee S^{2k}\to S^{2k}$ is given up to homotopy by its degrees $w\in\mathbb Z^R$.
- Composition with $g_w$ is a homomorphism on $\pi_{4k-1}$, and Whitehead products are bilinear for spheres of dimension at least $2$ (Whitehead, *Elements of Homotopy Theory*, Ch. X §7; not reread in the source). So $g_w\circ\varphi_l=\sum q^l_{ij}w_iw_j[\iota,\iota]=Q_l(w)[\iota,\iota]$.
- $[\iota_{2k},\iota_{2k}]$ has Hopf invariant $\pm2$, so it has infinite order. Hence $g_w$ extends over $e_l$ iff $Q_l(w)=0$.
- For fixed $w$, the extensions over the $4k$-cells differ by elements of $\pi_{4k}(S^{2k})$, which is finite (Serre). So each $w$ carries finitely many classes.
- Homotopic maps have homotopic restrictions to the $2k$-skeleton, so distinct $w$ give distinct classes. Hence $[X_\beta,S^{2k}]$ is infinite iff infinitely many $w$ extend. The condition is homogeneous, so this happens iff some $w\neq0$ extends, iff there is a nontrivial rational zero (clear denominators). $\square$

$X_\beta$ is a finite simply connected complex of dimension $4k$, computable as a simplicial complex of size polynomial in the input by the constructions of Čadek, Krčál, Matoušek, Vokřínek and Wagner. The same encoding is used for the lower bound in [LensLiteratureClosures/ComputationalTopology.md](https://github.com/Dugongue/MathProofs/blob/main/LensLiteratureClosures/ComputationalTopology.md), Theorem 1. Lemmas 1.1, 1.2 and 2.1 give $\mathrm{HTP}(\mathbb Q)\le_m\mathrm{INF}(S^{2k})$ on dimension-$4k$ inputs. That is the lower half of (3).

**Proof of Theorem 2′.** Maps $\bigvee S^{2m}\to Y$ are tuples $\xi\in\pi_{2m}(Y)^R$. The obstruction on $e_l$ is $\sum q^l_{ij}[\xi_i,\xi_j]=Q_l(a)[\iota,\iota]+(\text{torsion})$, where $a$ is the non-torsion part. Extension choices lie in the finite group $\pi_{4m}(Y)$. Non-torsion zeros scale: replace $\xi$ by $N\xi$ with $N$ killing the torsion term. So $[X_\beta,Y]$ is infinite iff a nonzero $a$ has $Q_l(a)=0$ for all $l$. Torsion tuples $\xi$ give finitely many classes. $\square$

### Proof of the criterion (1)

Write $S=S^{2k}$, $S_\mathbb Q$ for its rationalisation and $r:S\to S_\mathbb Q$. The rational space $S_\mathbb Q$ fibres as $K(\mathbb Q,4k-1)\to S_\mathbb Q\to K(\mathbb Q,2k)$, with $k$-invariant $\iota^2$. The fibre inclusion is injective on $[X,-]$: the action of $[X,K(\mathbb Q,2k-1)]$ on $[X,K(\mathbb Q,4k-1)]$ is through $\Omega(\iota^2)$, and loops of cup products vanish, so $\Omega(\iota^2)=0$.

*Step 1: $[X,S_\mathbb Q]\neq*$ iff the condition holds.*
- Let $f:X\to S_\mathbb Q$ be essential and put $\xi=f^*\iota$. Then $\xi^2=0$, since $\iota^2=0$ in $H^*(S;\mathbb Q)$. If $\xi=0$, then $f$ lifts to the fibre $K(\mathbb Q,4k-1)$, and if moreover $H^{4k-1}(X;\mathbb Q)=0$ the lift, hence $f$, is null. So an essential $f$ forces the condition.
- If $H^{4k-1}(X;\mathbb Q)\neq0$, a nonzero class $X\to K(\mathbb Q,4k-1)$ followed by the fibre inclusion is essential, by injectivity of the fibre inclusion.
- If $\xi\neq0$ and $\xi^2=0$, then $\xi:X\to K(\mathbb Q,2k)$ lifts to $S_\mathbb Q$ because the $k$-invariant pulls back to $\xi^2=0$, and the lift is essential since $\xi\neq0$.

*Step 2: $[X,S]$ is infinite iff $[X,S_\mathbb Q]\neq*$.*
- ($\Rightarrow$) $[X,S]\to[X,S_\mathbb Q]$ is finite-to-one for finite $X$ (Hilton–Mislin–Roitberg, Ch. II; not reread in the source). So if $[X,S]$ is infinite, $[X,S_\mathbb Q]$ is not a point.
- ($\Leftarrow$, telescope argument) $S_\mathbb Q$ is the mapping telescope of $S$ under the degree maps $2,3,4,\dots$. A map from the finite complex $X$ into the telescope factors through a finite stage, so every $f:X\to S_\mathbb Q$ equals $\varphi\circ r\circ f'$ with $f':X\to S$ and $\varphi$ a rational self-equivalence. If $f$ is essential, then $r\circ f'$ is essential, and the maps $\deg_j\circ f'$, $j\ge1$, are pairwise distinct after rationalisation: $\deg_j$ acts by $j$ on $\xi=(rf')^*\iota$ and by $j^2$ on the fibre class in $H^{4k-1}(X;\mathbb Q)$, and the fibre inclusion is injective on $[X,-]$. If $\xi\neq0$ the classes $j\xi$ are distinct; if $\xi=0$ the fibre class is nonzero and the classes $j^2$ times it are distinct. So $[X,S]$ is infinite.

Steps 1 and 2 give (1). $\square$

**Part (2).** If $\dim X\le4k-1$, then $H^{4k}(X;\mathbb Q)=0$, so $\xi^2=0$ for every $\xi$. The criterion reduces to $H^{2k}(X;\mathbb Q)\oplus H^{4k-1}(X;\mathbb Q)\neq0$, which is linear algebra.

**Upper half of (3).** Compute the rational cohomology and the cup square $H^{2k}\to H^{4k}$ in a rational basis. The criterion is then "a linear condition, or an instance of $\mathrm{QPROJ}(\mathbb Q)$", and that is $\le_m\mathrm{HTP}(\mathbb Q)$ by Theorem 1. $\square$

### Checks on small cases

- $S^2$, $X=\mathbb CP^2$: the single form $x^2$ is anisotropic, so $[\mathbb CP^2,S^2]$ is finite. Correct: such maps have degree $0$ on $H^2$, factor through $S^4$, and $\pi_4(S^2)=\mathbb Z/2$.
- $X=S^2\times S^2$: the form $2x_1x_2$ is isotropic, so the set is infinite (projections).
- $X=S^2\cup_{m\eta}e^4$: the form $mx^2$; infinite iff $m=0$, that is $X=S^2\vee S^4$.

---

## 3. Theorem 3: odd rational homotopy makes finiteness decidable in every dimension

**Theorem 3.** Let $Y$ be simply connected and finite, with $\pi_*(Y)\otimes\mathbb Q$ concentrated in odd degrees. For every finite $X$, $[X,Y]$ is infinite iff $H^n(X;\mathbb Q)\neq0$ for some $n\le\dim X$ with $\pi_n(Y)\otimes\mathbb Q\neq0$. Hence $\mathrm{FIN}(Y)$ is decidable in every dimension.

**Status.** Proved, with one input on realising multiples of odd-degree classes by maps to spheres, described in the proof.

The theorem covers $S^3\vee S^3$, every wedge of odd spheres, and odd-sphere bundles with odd rational homotopy. For $S^3\vee S^3$ one has $d_0=5$, and extension into $S^3\vee S^3$ is $\Sigma^0_1$-complete at $\dim X=6$ (Theorem 2 of [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md)), while finiteness is decidable in every dimension. This refutes the natural guess that $\mathrm{FIN}(Y)$ is decidable iff $Y$ is a rational H-space. The extension threshold $d_0(Y)+1$ is not a threshold for the finiteness of the homotopy classification.

### Lemma 3.1 (rational Postnikov layers are injective)

Let $P_n$ be the rational Postnikov stages of $Y_\mathbb Q$, with $k_n:P_{n-1}\to K(\pi_n\otimes\mathbb Q,n+1)$. For every $X$, the map
$$H^n(X;\pi_n\otimes\mathbb Q)=[X,K(\pi_n\otimes\mathbb Q,n)]\longrightarrow[X,P_n]$$
is injective. In particular, a map that is trivial on $V^{<n}$ and sends $V^n\to H^n(X)$ by a nonzero $\psi$ is essential in $Y_\mathbb Q$. This holds for every simply connected $Y$.

*Proof.*
- In the principal fibration $K\to P_n\to P_{n-1}$, two elements of $[X,K]$ have the same image iff they differ by the image of $(\Omega k_n)_*:[X,\Omega P_{n-1}]\to[X,K]$. It suffices to show $\Omega k_n\simeq*$ rationally.
- The cohomology suspension $\sigma(k_n)\in H^n(\Omega P_{n-1};\mathbb Q)$ is primitive. A primitive class is determined by its values on the Hurewicz image of $\pi_n(\Omega P_{n-1})$, because the rational homology of the loop space is the universal enveloping algebra $UL$ of the rational homotopy Lie algebra $L$, and $UL^+=L+(UL^+)^2$.
- The value of $\sigma(k_n)$ on a sphere class is the dual Hurewicz image of $[\partial v]$, and this is $0$: a cdga map $\Lambda V^{<n}\to H^*(S^{n+1};\mathbb Q)$ kills $\Lambda^{\ge2}$ in degree $n+1$.
- So $\Omega k_n\simeq*$ rationally. (The class $[\partial v]$ need not be decomposable as a cohomology class; it can be a Massey product. The argument above does not use decomposability.)
- An essential image in $P_n$ gives an essential map into $Y_\mathbb Q$. $\square$

### Proof of Theorem 3

($\Leftarrow$) Let $n$ be odd with $\pi_n(Y)\otimes\mathbb Q\neq0$ and $H^n(X;\mathbb Q)\neq0$.
- Pick $\alpha\in\pi_n(Y)$ of infinite order and $\theta\in H^n(X;\mathbb Z)$ of infinite order.
- Some multiple $N\theta$ is induced by a map $g:X\to S^n$. (Lift $X\to K(\mathbb Z,n)$ through the Postnikov stages of $S^n$; every obstruction is torsion and is killed by precomposing with a scaling self-map. This scaling lemma is an input from the unpublished companion manuscript; for even spheres the analogous step appears in [LensLiteratureClosures/ComputationalTopology.md](https://github.com/Dugongue/MathProofs/blob/main/LensLiteratureClosures/ComputationalTopology.md), "Realizing multiples".)
- In minimal models, $\alpha\circ(\deg j)\circ g$ sends $V^{<n}$ to $0$, sends $V^n$ to $\langle\cdot,\alpha\rangle\,jN\theta$, which has rank one, and sends higher generators to $0$. This is consistent because $\xi^2=0$ for odd $\xi$ and $\partial$ has no linear terms.
- By Lemma 3.1 these maps are pairwise distinct, so $[X,Y]$ is infinite.

($\Rightarrow$)
- By Hilton–Mislin–Roitberg, $[X,Y]$ infinite gives $[X,Y_\mathbb Q]\neq*$.
- Suppose $H^m(X;\pi_m\otimes\mathbb Q)=0$ for all $m\le\dim X$. Then by exactness and induction $[X,P_m]=*$ for every $m$, and $[X,Y_\mathbb Q]=[X,P_{\dim X}]=*$. Oddness is not used in this direction.

*Decidability.* $\pi_n(Y)\otimes\mathbb Q$ for $n\le\dim X$ is computable from a finite simplicial $Y$ (minimal model through degree $\dim X$), and $H^*(X;\mathbb Q)$ is linear algebra. $\square$

### Checks

- $S^3\vee S^3$, $X=S^6$: $\pi_*(\Omega(S^3\vee S^3))\otimes\mathbb Q$ is the free Lie algebra on two classes of degree $2$, concentrated in even degrees, so $\pi_*(S^3\vee S^3)\otimes\mathbb Q$ is odd and $\pi_6\otimes\mathbb Q=0$. The criterion says finite; indeed $[S^6,S^3\vee S^3]=\pi_6$ is finite. With $X=S^5$ it says infinite, which is correct since $[\iota_1,\iota_2]$ has infinite order.

### The expected general statement

**Conjecture.** $\mathrm{FIN}(Y)$ is decidable iff $\pi_*(Y)\otimes\mathbb Q$ is concentrated in odd degrees. The "only if" direction holds for the targets of Theorem 2′, assuming (H$_\mathbb Q$). The obstruction to a general proof is that spurious zeros appear when the rational Whitehead square on $\pi_{2m}\otimes\mathbb Q$ has rank greater than one or is isotropic. For example $S^2\times S^4$ is hard only in degree $4$ (dimension $8$), not at its bottom degree.
