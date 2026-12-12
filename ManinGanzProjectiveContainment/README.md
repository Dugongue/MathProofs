# Undecidable containment of a fixed smooth projective variety

## Abstract embeddings, dimension of images and the arithmetic of projective bundles

### 1. The result

Let $E/\mathbb Q$ be the elliptic curve $y^2=x^3-x+1$ with origin $O$ and let $P=(1,1)$. Write $[n]P$ for multiplication in its group law.

**Theorem A.** There are a fixed smooth projective geometrically integral variety $X/\mathbb Q$ and a fixed smooth projective family $\mathcal Y\to E$ with geometrically integral fibres such that the following decision problem on $n\in\mathbb N$ is computably enumerable complete.

> Does $Y_{[n]P}$ contain a closed subvariety isomorphic to $X$?

There is no marked subvariety, prescribed restriction, map on the base, polarization condition, or degree bound in this question. Existence over $\mathbb Q$ and over $\mathbb C$ give identical answers. The same is true over every characteristic-zero field using the indicated rational inputs.

In fact all of the following conditions on each input are equivalent.

1. There is a morphism $X\to Y_{[n]P}$ whose image has dimension at least two.
2. There is a generically finite morphism onto its image.
3. There is a closed immersion.
4. Over $\mathbb C$ there is a holomorphic map whose differential has rank at least two somewhere.

Every morphism in the first condition is itself a closed immersion. Every other morphism factors through the elliptic base of $X$. The maximum dimension of a morphism image jumps directly from $1$ to $\dim X$.

The family can be chosen so that **all** inputs admit an embedding after reduction over every finite ring outside a fixed finite set of primes. This includes all prime powers. Over $\mathbb C$ all inputs admit smooth embeddings, and even algebraic embeddings on a dense open subset of the source. All the targets are mutually birational. Their integral cohomology rings, Hodge structures and Chern classes are constant under natural identifications.

The assertion about finite rings is an existence assertion separately for each ring. Compatibility of the embeddings across the reductions is not required.

**Theorem B.** Fix $h\ge1$ and any computably enumerable relation $A\subseteq\mathbb N^h$. There are smooth projective families $X_s$ and $Y_t$ over $E^h$, defined over $\mathbb Q$, with the following exact incidence relation over every characteristic-zero field $k$. For $s,t\in E(k)^h$,
$$
 X_s\hookrightarrow Y_t
 \quad\Longleftrightarrow\quad
 s+t\in\{([n_1]P,\ldots,[n_h]P):n\in A\}.
 \tag{1}
$$
Here the arrow means existence of a closed immersion of abstract varieties. The image-dimension dichotomy of Theorem A holds throughout. The sources $X_s$ for distinct $s$ are geometrically nonisomorphic.

Thus either side can be fixed. Taking $h=2$, $s=([i]P,O)$ and $t=(O,[j]P)$ realizes any computably enumerable bipartite graph by containment. For a universal such graph, **one fixed family of targets has every computably enumerable subset of the distinguished list of abstract source types as its containment set**, as the individual target varies.

### Context and method

There are two distinct starting points for this question. [Manin's Conjecture 7.2](https://arxiv.org/pdf/2007.10632#page=17) concerns systems built from a fixed nonzero bilinear map. The elliptic construction in [§7.2 of *The decidability frontier of Diophantine problems*](https://hexagonmath.org/pdf/2612.00860v1#page=85) realizes integer quadratics with line bundles and a prescribed extension problem. In our [earlier paper on projective embeddings](https://github.com/Dugongue/MathProofs/blob/8787cb54a8978caa78befbf94c3d7d341f369178/ManinGanzExtensionEnergyAndSpectrum/Complex.md), a marked projective line enforces degree one in many different rulings. If one simply forgets that marking, the target allows maps constant in as many factors as desired.

Here all equations share one projective space. A nonconstant map on a fibre must use every output coordinate. Ordered degrees of the line summands and the top intersection number then force equality at each degree. Two line bundles of equal degree differing by a point of infinite order in $\operatorname{Pic}^0$ force the fibre degree to be one. This is the step allowing the input to consist solely of two abstract varieties.

For comparison, [Poonen's automorphism problem](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf) concerns moving a given point into a given subvariety, and [Amerik](https://arxiv.org/abs/math/0209220) studies endomorphisms of projective bundles. Our source and target have different dimensions. Nothing here decides the isomorphism problem for two given smooth projective varieties. The proof is independent of the earlier project papers and of any unannounced or conditional arithmetic theorem.

## 2. What a map of split projective bundles must preserve

Use the [quotient convention](https://stacks.math.columbia.edu/tag/01OA) for projectivization. Work on a smooth projective connected curve $C$ over an algebraically closed field. Put
$$
V=\bigoplus_{j=1}^r A_j,\qquad W=\bigoplus_{i=1}^r B_i
$$
with line summands and $r\ge2$. Suppose a morphism $F: \mathbb P_C(V)\to\mathbb P_C(W)$ over $C$ has positive fibre degree $d$, meaning the pullback of the hyperplane bundle on a fibre is $\mathcal O(d)$. The projective bundle formula gives
$$
 F^*\mathcal O(1)=\mathcal O(d)\otimes\pi^*M
$$
for a line bundle $M$ of degree $m$ on $C$. Each target summand gives a degree-$d$ form whose coefficient of the monomial with exponents $\nu$ is a section of
$$
 M\otimes\bigotimes_j A_j^{\nu_j}\otimes B_i^{-1}.
 \tag{2}
$$
The forms have no common projective zero on any fibre. Every fibre map is finite and onto, since its pullback of the hyperplane class is ample and the dimensions agree.

**Lemma 1 (ordered degrees).** If $a_j=\deg A_j$ and $b_i=\deg B_i$, sorted independently in nondecreasing order, then
$$
 b_i=m+d a_i \qquad(1\le i\le r).
 \tag{3}
$$

**Proof.** Restrict to the first $i$ variables on a fibre. Forms with $b_j>m+d a_i$ vanish identically there by (2). At least $i$ forms must remain, since fewer positive-degree homogeneous forms in $i$ variables have a common projective zero by the height theorem. Thus $b_i\le m+d a_i$.

Let $\eta$ and $\xi$ be the target and source hyperplane classes. The projective bundle relation on the curve gives $\eta^r=\eta^{r-1}\pi_W^*c_1(W)$. Pull back and integrate on $\mathbb P(V)$. Since $\int\xi^r=\deg V$ and the fibre integral of $\xi^{r-1}$ is one,
$$
 d^r\deg V+r d^{r-1}m=d^{r-1}\deg W.
$$
This gives equality of the sums in the preceding inequalities. $\square$

**Lemma 2 (multiplicities).** If a line bundle $A$ occurs $q$ times in $V$, then $M\otimes A^d$ occurs at least $q$ times in $W$. In particular if the distinct line classes within each degree in $V$ have distinct $d$th powers, then the entire unordered list of target lines, with multiplicity, is
$$
 \{M\otimes A_j^d:1\le j\le r\}.
 \tag{4}
$$

**Proof.** Let $l$ be the number of summands strictly below $\deg A$. Restrict the forms to these $l$ variables and the $q$ copies of $A$. By (3) there are exactly $l$ output coordinates below $m+d\deg A$. Higher ones vanish, and at equality every monomial involving a lower variable has negative coefficient degree in (2). A surviving pure monomial on the $q$ copies requires a nonzero section of $M A^d B_i^{-1}$ of degree zero, so $B_i\simeq M A^d$. At least $l+q$ forms are needed on this subspace. This proves the claim. If the indicated powers are distinct, summing the multiplicities accounts for all $r$ outputs. $\square$

In our application the only different classes in a common degree differ by a non-torsion point. In degree one on the fibres the list criterion is also clearly sufficient. An isomorphism $W\simeq V\otimes M$ induces a projective isomorphism. Moreover every fibre-degree-one map is such an isomorphism, since the corresponding linear map of vector bundles is invertible on every fibre.

## 3. Integer rows on a power of an elliptic curve

The curve $E$ has $j=-6912/23$, so it has no complex multiplication by integrality of singular moduli. Thus its geometric endomorphisms in characteristic zero are exactly integer multiplications. Also $[2]P=(-1,1)$ and $[4]P=(3,-5)$. Nagell–Lutz excludes torsion since $25$ does not divide $23$. Write
$$
 L=\mathcal O_E(O),\qquad \xi_v=\mathcal O_E([v]-[O]).
$$
Use the usual group isomorphism $E\simeq\operatorname{Pic}^0(E)$. We will use $[a]^*L\simeq L^{a^2}$ and $[a]^*\xi_v\simeq\xi_{[a]v}$. The first follows from symmetry of $L$, the second from duality. For translation by $c$ the pullback of $L$ is $L\otimes\xi_{-c}$ and the class of $\xi_v$ is unchanged. See [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf).

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), take finite homogeneous integral quadratic rows $Q_1,\ldots,Q_q$ on $x=(x_0,\ldots,x_{N-1})$ with distinguished input coordinates $u_1,\ldots,u_h$ such that
$$
 A=\{(x_{u_1},\ldots,x_{u_h}):x\in\mathbb Z^N,\ x_0=1,\ Q_j(x)=0\ \forall j\}.
 \tag{5}
$$
Indeed express the polynomial conditions by addition and multiplication gates, multiply each term by the needed power of $x_0$ to obtain degree two, and use four squares for nonnegativity, also on the inputs. We require $N\ge2$, adding a dummy coordinate if necessary.

Put $B=E^N$, with coordinate projections $p_i$. Define $D=p_0^*L$. For each quadratic $Q$ form a line bundle $B(Q)$ by the multiplicative extension of
$$
 x_i^2\longmapsto (p_i^*L)^2,\qquad
 x_i x_j\longmapsto (p_i+p_j)^*L\otimes(p_i^*L)^{-1}\otimes(p_j^*L)^{-1}\quad(i\ne j).
$$
For $b:E\to B$ given by $b_i(z)=c_i+[x_i]z$ we have
$$
 \deg b^*B(Q)=2Q(x),\qquad
 b^*B(Q)\simeq L^{2Q(x)}\quad\text{if all }c_i=O .
 \tag{6}
$$
These identities follow term by term from the elliptic formulas. The degree is independent of the translations, which is essential because the map sought is unmarked.

## 4. The two families

Write $b_*=q+2$, $a=b_*+h+2$, and $r=a+b_*+1+h$. Thus $a$ exceeds the number of all nontrivial slots together. For $s,t\in E^h$ take
$$
\begin{aligned}
 V_s={}&\mathcal O_E^{\oplus a}\oplus L^{\oplus b_*}
 \oplus(L\otimes\xi_P)
 \oplus\bigoplus_{j=1}^h (L^{j+1}\otimes\xi_{s_j}),\\
 W_t={}&\mathcal O_B^{\oplus a}\oplus D^{\oplus 2}
 \oplus\bigoplus_{i=1}^q(D\otimes B(Q_i))
 \oplus(D\otimes p_0^*\xi_P)\\
 &\quad\oplus\bigoplus_{j=1}^h
 (D^{j+1}\otimes p_{u_j}^*\xi_P\otimes p_0^*\xi_{-t_j}),\\
 X_s={}&\mathbb P_E(V_s),\qquad Y_t=\mathbb P_B(W_t).
\end{aligned} \tag{7}
$$
Both vector bundles have rank $r$. The varying degree-zero line bundles are supplied over the full parameter spaces by the normalized Poincaré bundle on $E\times E$. All constructions are over $\mathbb Q$. These are smooth projective families with geometrically integral fibres.

### Necessity with no marking

Work first over an algebraically closed field of characteristic zero. For any morphism $F:X_s\to Y_t$, its composite to $B$ is constant on each projective fibre because there are no nonconstant maps from a projective line to an abelian variety. Using a section of the source bundle gives a base map $b:E\to B$, necessarily of the form used in (6). Factor $F$ through $\mathbb P_E(b^*W_t)$. Its fibre degree $d$ is constant by the projective bundle formula. If zero the map factors through $E$, again by using a section. Suppose now $d>0$.

Apply (4) with $V=V_s$ and $W=b^*W_t$. It applies for every $s$, since within degree one the two classes differ by $\xi_P$ of infinite order and all higher degrees have just one line each.

* The $a$ trivial summands in the target force $M\simeq\mathcal O_E$. Indeed the entire list contains fewer than $a$ slots outside the copies of $M$.
* The two copies of $b^*D$ cannot occupy degree zero since all its slots have already been filled. The only repeated positive degree is $d$. Within it only $L^d$ is repeated, since the other class is $L^d\otimes\xi_{[d]P}$. Therefore
$$
 b^*D\simeq L^d,\qquad x_0^2=d .
$$
* The pullback of $D\otimes p_0^*\xi_P$ has degree $d$ and differs from $L^d$ by $\xi_{[x_0]P}$. As $x_0\ne0$, this is the sole exceptional line in degree $d$. Thus $[x_0]P=[d]P$. Infinite order forces
$$
 x_0=d=x_0^2,\qquad x_0=d=1.
$$
In particular $c_0=O$ by $b^*D\simeq L$.
* Each of the final $h$ slots in $b^*W_t$ has degree $j+1$, so is identified individually by its degree. After cancelling $L^{j+1}$ the equality of line bundles reads
$$
 [x_{u_j}]P-t_j=s_j .
$$
All remaining gate slots have degree one, so $Q_i(x)=0$ for all $i$ by (6).

This proves the forward implication in (1) whenever a morphism has image dimension at least two. It also proves that every positive-fibre-degree morphism is a closed immersion. Indeed $p_0b$ is the identity, so $b$ is a closed immersion. The factorization through the base change is an isomorphism by the degree-one assertion following Lemma 2, and the base change embeds as a closed subvariety.

### Sufficiency and descent

For a witness in (5) use the base map $b$ with those slopes and all translations zero. Now $b^*W_t\simeq V_s$ by (6) and (1), giving the embedding. This works over any ground field of characteristic zero containing $s,t$. Each required line isomorphism exists over that field, since a line bundle that becomes trivial after scalar extension on a proper geometrically integral curve is already trivial by base change on global sections. Necessity follows after base change. Over $\mathbb C$ a holomorphic map is algebraic by the graph form of GAGA, and its maximal differential rank is the dimension of its image.

A map with one-dimensional image always exists. Project to $E$, include $E$ into one factor of $B$ with the other coordinates fixed, and use a quotient onto a trivial summand of $W_t$ to get a section. The gap between dimensions one and $r$ follows.

### Distinct abstract sources

Any isomorphism $X_s\simeq X_{s'}$ induces an automorphism of $E$ by the factorization argument applied in both directions. Its slope is $\epsilon=\pm1$ and the fibre degree is one. The trivial summands again force $M$ trivial. The repeated line $L$ in degree one must pull back to $L$, forcing zero translation. The exceptional line in the same degree then requires $[\epsilon]P=P$, hence $\epsilon=1$. Each higher line is identified by degree and gives $s_j=s'_j$. This proves the nonisomorphism assertion of Theorem B.

### A universal family of containment sets

Apply (5) to the relation $j\in W_i$, where $(W_i)$ is an effective enumeration of the computably enumerable subsets of $\mathbb N$. Set
$$
 X^{(j)}=X_{(O,[j]P)},\qquad Y^{(i)}=Y_{([i]P,O)}.
$$
Then $X^{(j)}$ is isomorphic to a closed subvariety of $Y^{(i)}$ if and only if $j\in W_i$. Thus the index set of targets containing only finitely many of these distinct abstract types is $\Sigma^0_2$-complete, and that of targets containing every type on the list is $\Pi^0_2$-complete. These are the usual finiteness and universality index sets. For the first lower bound, given $\exists b\,\forall v\,R(i,b,v)$ with recursive $R$, enumerate at stage $k$ the least $b\le k$ passing all tests through $v=k$, or $k+1$ if none. The output set is finite precisely when there is a witness. For universality, given $\forall b\,\exists v\,R(i,b,v)$ enumerate $b$ when its witness is found. The upper bounds follow from enumeration. These statements count the specified isomorphism types, without counting the number of embeddings of one type.

### An intrinsic description of all images

Every image of dimension at least two is the entire inverse image in $Y_t$ of a translate of an elliptic subgroup of $B$. Indeed the map is an isomorphism onto the projective bundle over its base graph. The image determines that graph by projection, and projection to coordinate zero parametrizes it uniquely. Thus the slope tuple is recoverable from the image alone, without choosing an embedding.

For fixed slopes satisfying (5) and (1) with $n_j=x_{u_j}$, the allowed translation vectors form a closed subgroup of $E^N$. In fact one needs $c_0=O$ and triviality of each $b^*B(Q_i)$. For one mixed monomial $x_jx_l$ the latter bundle contributes the degree-zero factor $\xi_{-[x_j]c_l-[x_l]c_j}$ in addition to its symmetric power of $L$, by the formulas of §3. For a square $x_j^2$ the factor is $\xi_{-[2x_j]c_j}$. The conditions are therefore exactly
$$
 c_0=O,\qquad \sum_j [(\partial_j Q_i)(x)]c_j=O\quad(1\le i\le q).
$$
These conditions suffice by the same line bundle comparison. In particular all translations zero always works. The integer equations control which slopes occur, and their Jacobian controls the translations of the actual subvarieties. This is a description of images on geometric points.

## 5. Finite rings, infinitesimal neighborhoods and the size of witnesses

Let $K$ be a computably enumerable complete subset of $\mathbb N$. Take $h=1$ and
$$
 A=\{n\ge0:n\text{ is not a positive square}\}\ \cup\
   \{(j+1)^2:j\in K\}.
$$
This is computably enumerable complete and meets every residue class for every positive modulus. Indeed an infinite arithmetic progression of positive step cannot eventually consist of squares, by their gaps. Fix $X=X_O$ and vary $Y_{[n]P}$. Theorems A and B agree for these inputs since $P$ has infinite order.

All elliptic and projective bundle data in (7) extend over $\mathbb Z[1/46]$, with $E$ an elliptic scheme there. For any fixed $m\in A$ the embedding at parameter $[m]P$ constructed above extends over this same base. To check uniformity in $m$, the maps $[x_i]$ are group scheme maps and the required line bundle comparisons hold on the generic elliptic fibre. A generically trivial line bundle on this regular total elliptic scheme is represented by a vertical divisor, using a trivializing rational section. Every finite fibre is integral and reduced, so such a divisor comes from the base and is principal. Thus the bundle isomorphisms exist integrally without inverting any extra primes. The base inclusion remains a section of the first projection, so this gives a closed immersion over the base.

For any finite nonzero $\mathbb Z[1/46]$-algebra $R$, the element $P$ has finite order $d_R$ in $E(R)$. Choose $m\in A$ congruent to $n$ modulo $d_R$. The two parameter points are identical over $R$, and the integral embedding at $m$ gives the required embedding at $n$ over $R$. This works simultaneously on any finite list of such rings by taking their product.

By contrast for negative inputs there is no compatible tower of embeddings over $\mathbb Z/p^j$ for any one good prime $p$. Such a tower would give a morphism over $\mathbb Z_p$ by formal existence for projective schemes. To see this using only the projective parameter space, take graphs in the relative Hilbert scheme. Their special fibre fixes the Hilbert polynomial for a fixed relative polarization. An affine open of this finite-type Hilbert scheme containing the special point contains every infinitesimal point in the tower, so completeness produces a $\mathbb Z_p$-point there. It lies in the open locus of graphs of closed immersions since the special point does. Equivalently use the open graph locus and openness of the closed immersion condition for the proper source. The generic fibre contradicts (1) over $\mathbb Q_p$. See [Brion, §2 on Hom schemes and graphs](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/autend_final.pdf).

In fact the least graph degrees of embeddings over $\mathbb Z/p^j$ tend to infinity with $j$ on any such negative input. A bounded subsequence would give finitely many graph Hilbert polynomials on the special fibre. Here this can be seen directly. Use on the source a polarization of the form $\mathcal O(l)\otimes\pi^*J$, with $l>0$ and $J$ of sufficiently large positive degree. The pullback of the target polarization under a special-fibre embedding is of the form $\mathcal O(k)\otimes\pi^*I$ with $k>0$ and $\deg I>0$ by restriction to a trivial quotient section. The graph degree is
$$
 (l+k)^r\deg V_O + r(l+k)^{r-1}(\deg J+\deg I).
$$
Both $k$ and $\deg I$ are bounded by a bound for this number, and they determine the Hilbert polynomial by the projective bundle formula and Riemann–Roch on the curve. With finitely many polynomials the relevant Hilbert schemes have finitely many points over each finite ring. Taking reductions and applying the infinite path lemma for finitely branching trees gives a compatible tower, impossible as just shown.

The same divergence holds over $\mathbb F_p$ as $p$ itself tends to infinity. A fixed bound gives the same finite list of Hilbert polynomials, now uniform over the arithmetic base. The images of the corresponding immersion loci on the base are constructible by [Chevalley's theorem](https://stacks.math.columbia.edu/tag/054K). A constructible subset of this base missing its generic point is finite. For a negative input (1) excludes even geometric generic embeddings. Conversely a positive input has bounded graph degree in every reduction by the integral construction. Thus distinguishing uniformly bounded reduction degrees from degrees tending to infinity is itself computably enumerable complete on these inputs, although every finite embedding test passes.

There is also no total computable upper bound in $n$ for the least characteristic-zero graph degree on positive instances. Choose a target polarization $\mathcal O(k_0)\otimes\pi_B^*J_B$ with $k_0>0$ fixed and $J_B$ a sufficiently high external tensor power of $L$ on all factors. Such a choice can be made relatively over the parameter family, allowing a further twist from the parameter base. For every embedding the proof of §4 gives $d=1$ and $M$ trivial. Consequently $k=k_0$ in the preceding graph-degree formula, and $\deg I$ is the fixed positive multiplier times $\sum x_i^2$. A computable upper bound would put the integer witnesses in a computable finite box, deciding $A$.

## 6. What is constant in the family

Every projective bundle in (7) is birational to the product of its base with $\mathbb P^{r-1}$ by generic triviality. More concretely, use the first coordinate embedding $E\to B$ and restrict $W_t$ to it. On a common dense open of $E$ for a given pair $s,t$, both $V_s$ and this restriction trivialize. This gives an algebraic embedding from the corresponding dense open of $X_s$ into $Y_t$, with locally closed image.

Over $\mathbb C$ the line bundles $\xi_t$ are smoothly trivial since their degrees are zero. Thus the projective bundles on each side are respectively smoothly isomorphic as parameters vary. In the one-parameter example $0\in A$, so a single known embedding into $Y_O$ supplies smooth embeddings for all inputs. One can even choose the smooth identifications along a parameter path by trivializing the degree-zero changes over the base times an interval.

The integral cohomology ring of $Y_t$ is the projective bundle ring of $B$ with its hyperplane generator and the relation determined by the Chern classes of $W_t$. These classes are independent of $t$ since all varying lines are topologically trivial. The hyperplane classes have type $(1,1)$, so the resulting identifications preserve Hodge decomposition. They preserve the tangent Chern classes by the relative Euler sequence and triviality of the tangent bundle of $B$. The same argument applies to $X_s$. Thus the numerical and topological conditions are compatible throughout, whereas the degree-zero line-bundle comparisons in §4 detect an arbitrary computably enumerable relation.

The construction gives written proofs for independent review. It uses neither a conjectural Diophantine definition over $\mathbb Q$ nor a conjectural bound on heights.
