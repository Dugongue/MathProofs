# Exact local genera of simplex tensors and smooth hypersurfaces

Informal proof for review. We work over $\mathbf Q$. The genus of an object is the set of rational equivalence classes equivalent to it over every completion, including the real one. For a hypersurface we use projective linear equivalence. The question concerns isomorphism, independently of the existence of rational points.

## Theorem 1

Take any $d\ge3$ and positive integers $m_1,\ldots,m_k$. Put $M=\sum_j m_j$ and $L=\mathbf Q(\sqrt{13},\sqrt{17})$. Each of the following families has a genus of cardinality exactly

$$
\prod_{j=1}^k(m_j+1).
$$

* Symmetric order $d$ tensors of side $6M-1$ under independent determinant-one basis changes. The genus is counted in the full tensor space. Every representative up to this equivalence has a symmetric model. The tensors are concise and absolutely indecomposable with finite special-linear stabilizers.
* The same symmetric models under a single simultaneous determinant-one change.
* Smooth hypersurfaces of degree $d$ in $\mathbf P^{6M-1}$.

In each family two distinct classes become equivalent over a finite extension $F/\mathbf Q$ exactly when $F\cap L\ne\mathbf Q$. In particular every size $N\ge2$ occurs with one color, and taking all $m_j=1$ gives $2^k$ classes. The smallest hypersurface example for $d=3$ is a pair of smooth cubic fourfolds.

We first recover a finite configuration from the tensor, then keep track of the determinant and scalar factors separately. This separates the arithmetic of permutations from the arithmetic of volumes.

## 1. Intrinsic recovery

Let $n\ge6$, $r=n-1$, $V=\mathbf Q^n/\mathbf Q{\bf1}$ and $v_i$ be the coordinate images. The unique dependence up to scale is $\sum v_i=0$. For positive rational weights set

$$
T=\sum_{i=1}^n \lambda_i v_i^{\otimes d},\qquad B=\prod_{\lambda} S_{\{i\mid \lambda_i=\lambda\}}.
$$

All geometric linear algebra below is over an algebraic closure. For a combination $\sum c_i v_i\otimes v_i$ with support of size $s<n$, the rank is $s$ by independence on that support. At full support it is at least $n-2$, by factoring through an invertible diagonal matrix between maps of rank $n-1$. Thus the squares are independent. Higher powers are independent too, by contraction against a functional nonzero on every $v_i$. In particular $T$ is concise in each mode.

For $d=3$ the first slice space consists precisely of these combinations with $\sum c_i/\lambda_i=0$. Its nonzero rank-two elements are supported on pairs, and every pair occurs. Their column and row spaces are the corresponding planes $\langle v_i,v_j\rangle$ in the other two modes. The nonzero intersections of distinct such planes recover exactly the lines $\langle v_i\rangle$, since every four vectors are independent. A stabilizer must induce the same pair permutation in both modes, hence the same permutation on the lines. Cycling the modes gives a common permutation throughout.

For $d\ge4$ flatten any two modes against the rest. By independence the image on the pair is the span of the squares. Its rank-one lines are exactly the individual squares by the rank estimate. This again forces common permutations.

A linear map permuting the lines is a scalar times the induced permutation $\bar P$ on $V$, by the unique dependence. The common permutation must preserve the weights up to a common ratio, which must be one since the weights form a finite positive list. Consequently the independent linear stabilizer is exactly

$$
(a_1\bar P,\ldots,a_d\bar P),\qquad P\in B,\quad \prod_i a_i=1.
$$

The projective stabilizer of the associated form on $V^*$ is $B$ by polarization, allowing a scalar on the form. A nontrivial direct sum would allow a one-parameter subgroup rescaling one summand in two modes by reciprocal factors and fixing the other. This contradicts the description of the identity component. This argument holds geometrically.

For the tensor assertions take $n=6M$ so $r$ is odd. Write $P_d=B\cap A_n$ for odd $d$ and $P_d=B$ for even $d$. Since $\det\bar P=\operatorname{sgn}P$, the determinant equations are $a_i^r=\operatorname{sgn}P$. Their product forces even parity for odd $d$. The section $P\mapsto\operatorname{sgn}(P)\bar P$ in every mode works in both cases. The stabilizers over $\mathbf Q$ of the split model are therefore

$$
\mu_r^{d-1}\times P_d,\qquad
\mu_{\gcd(r,d)}\times P_d
$$

for independent and simultaneous special-linear actions respectively. The second formula follows by setting all scalar factors equal. These descriptions concern characteristic zero.

## 2. The permutation calculation

Write $G=\operatorname{Gal}(L/\mathbf Q)=C_2^2$. Every decomposition group is cyclic. At unramified places this follows from Frobenius, at infinity from reality, and at 13 and 17 from the mutual quadratic residuosity of 13 and 17 and Hensel's lemma. The discriminants of the two quadratic generators are 13 and 17.

Write $1$ for a fixed point and use disjoint union additively. Put

$$
U=G/\{1_G\}+2\cdot1,\qquad W=\sum_{|H|=2}G/H .
$$

Both actions are even. Each nonidentity element fixes two points of each set, so restrictions to every cyclic subgroup are isomorphic. In color $j$ of weight $j$ choose

$$
X_j(a_j)=a_j U+(m_j-a_j) W,\quad 0\le a_j\le m_j .
$$

Every such set has an odd equivariant automorphism, either a transposition of fixed points or a swap on a two-point orbit. This also corrects the parity of any local or global matching.

Use the twist with every $a_j=0$ as reference for the genus. The split simplex supplies the geometric orbit and its stabilizer. These are all possibilities with the given local data. Indeed any continuous permutation action of the absolute Galois group locally conjugate to the reference action has the same fixed-point counts in each color by Chebotarev applied in a common finite Galois extension. Every element acting trivially on the reference then acts trivially on the candidate. Thus the latter factors through $G$. In a given color write its multiplicities as $a$ regular orbits, $b_H$ orbits of type $G/H$ and $c$ fixed points. For $m=m_j$,

$$
2b_H+c=2m,\qquad 4a+2\sum_H b_H+c=6m .
$$

Hence $c=2a$ and $b_H=m-a$. This proves the count up to $B$-conjugacy. The odd automorphism shows that passage to $B\cap A_n$ does not split any of these conjugacy classes.

## 3. Rational models and exhaustiveness

Use the elementary orbit form of Galois descent. For a rational object in the geometric orbit choose a geometric transporter $g$ from the split model. Then $g^{-1}\sigma(g)$ lies in its stabilizer. Changing the transporter by right multiplication changes the cocycle by a coboundary. Equal cocycle classes imply rational equivalence, since after adjustment the ratio of the two transporters is Galois fixed. The same reasoning applies locally. Local equivalence implies geometric equivalence by the Nullstellensatz applied to the transporter equations over an algebraic closure. For the projective action use $\mathrm{PGL}$, whose rational points are projective linear changes over the base field.

Every displayed permutation action occurs. Give the split vector space the semilinear action $\rho(\sigma)\sigma$ via the section above, or via $\bar P$ for projective forms (with the dual action on variables). Finite Galois descent gives a rational vector space with this split scalar extension. Equivalently a matrix of invariant basis columns $h$ satisfies $\rho(\sigma)\sigma(h)=h$, and $g=h^{-1}$ has cocycle $\rho$. In the special-linear case $\det h$ is rational, so rescale one basis column over $\mathbf Q$ to make it one. Use the same change in every mode. This gives symmetric rational representatives with trivial scalar component.

Conversely, projection of a locally matching cocycle to the constant permutation factor gives exactly the actions in Section 2. Its scalar components are locally trivial. By Kummer theory a class in $H^1(\mathbf Q,\mu_t)$ is a rational number modulo $t$-th powers. Local triviality makes all valuations divisible by $t$ and forces positivity for even $t$, so this class is trivial. The direct product descriptions thus exclude any further classes. A local permutation matching can always be made even, so all displayed representatives do belong to the genus.

Over $F$ the permutation image is $\operatorname{Gal}(L/(L\cap F))$. It is cyclic if the intersection is nontrivial, and otherwise is all of $G$. Restricting the cocycles proves the claimed equivalence criterion.

## 4. Smooth hypersurfaces

Add one singleton of weight $(2n)^{-(d-1)}$, now with $n=6M+1$. On the hyperplane $\sum x_i=0$ take the equation $\sum\lambda_i x_i^d=0$. At a geometric singular point all $\lambda_i x_i^{d-1}$ would equal a common nonzero $c$. After embedding in $\mathbf C$ the singleton coordinate has modulus $2n|c|^{1/(d-1)}$, exceeding the sum of all other moduli. This contradicts the hyperplane equation.

A projective map preserving the smooth hypersurface preserves the defining form up to scalar, by the principal homogeneous ideal. Section 1 gives precisely $B$, with the singleton fixed. Sections 2 and 3 apply without scalar factors. This proves Theorem 1.

## 5. Independent fields give an exact distance law

Choose $2k$ distinct primes congruent to one modulo eight that are pairwise quadratic residues. Inductively take a prime congruent to one modulo eight times the product of the preceding primes, by Dirichlet's theorem and quadratic reciprocity. Group their square roots into $k$ biquadratic fields $L_j$. Their compositum $E$ has elementary abelian group of rank $2k$ by valuations and cyclic decomposition groups. At an odd ramified prime all the other generators are local squares, at two all are squares, and the remaining places are as before.

In Theorem 1 use $L_j$ in color $j$. The exact genus is unchanged, since the kernel argument applies to each color separately. For two tuples $a,b$ put $D=\{j:a_j\ne b_j\}$ and $h=|D|$. Over a finite extension $F$ they agree exactly when $F$ contains a quadratic subfield of $L_j$ for every $j\in D$. Indeed each projected image must be proper in the affected colors, and that condition suffices by the even matching argument. Thus the least equivalence degree is $2^h$ and there are exactly $3^h$ inclusion-minimal equivalence fields inside a fixed algebraic closure. They are the composita of one quadratic choice in each affected color. Independence makes the choices distinct and proves minimality even among non-Galois extensions.

To merge any nonempty collection of classes replace $D$ by the set of coordinates on which the collection is nonconstant. The same proof gives both formulas. For binary colors any extension of degree $e$ merges at most $2^{\min(k,v_2(e))}$ classes into one. This is attained for each $e$. Take the indicated number of independent quadratic choices and extend their compositum to degree $e$ over the rationals by an Eisenstein polynomial of the required relative degree at a prime ideal.

## 6. A superexponential genus in one color

**Theorem 2.** Let $b\ge2$, $N=2^b-1$. For the two tensor actions of Theorem 1 in side $2N-1$, and for smooth degree $d$ hypersurfaces in $\mathbf P^{2N-1}$, there is a genus whose exact cardinality is the number of partitions of $\mathbf F_2^b\setminus\{0\}$ into punctured nonzero linear subspaces. In particular its size is $\exp(\Theta(N\log N))$ as $b$ grows.

Take $b$ primes as above and let $G=C_2^b$ be the Galois group obtained by adjoining their square roots. Identify the dual $G^*$ with $\mathbf F_2^b$. Use $2N$ labels of weight one, plus the extra singleton of Section 4 only in the hypersurface case. The reference action on the main color is the disjoint union of $G/\ker\chi$ for all nonzero $\chi\in G^*$. Each nonidentity element swaps $2^{b-1}$ pairs, so the action is even.

Its permutation character has trivial multiplicity $N$ and every nontrivial character once. As before, every local match factors through $G$ and has this character. Conversely equality of characters gives local matches since every decomposition group has order at most two. Each transitive orbit $G/H$ contributes precisely the characters of $H^\perp$, once each, by the character decomposition of the regular representation of $G/H$. Thus the nontrivial orbits give exactly the stated partition. Conversely each part determines $H$ uniquely, and if there are $s$ parts add $N-s$ fixed points to restore the trivial multiplicity. The action is even since the character fixes the number of swaps of each involution. A one-dimensional part supplies an odd equivariant swap. If there is none, $s\le N/3$ and at least two fixed points supply one. This proves the exact bijection by Sections 1–4.

For a lower bound take $t=\lfloor N/18\rfloor$ disjoint triples $\{x,y,x+y\}$ and use singleton parts elsewhere. There are $N(N-1)/6$ triples and each point lies in $(N-1)/2$. Before choice number $i+1$ for $0\le i<t$ at least

$$
N(N-1)/6-3i(N-1)/2 \ge N(N-1)/12
$$

remain. Dividing the product of these lower bounds by $t!$ gives $\exp(\Omega(N\log N))$ distinct partitions. The upper bound $N^N$ holds for all set partitions by recording the least member of the part containing each point.

## 7. Scope and background

The fixed-field count has a sharp combinatorial bound. In a color of size $u$ for $C_2^2$, subtract the fixed-point equations for any two actions of equal character. Every difference is an integral multiple of $U-W$. Between the extremal values of the regular multiplicity, a difference of $l$ requires at least $6l$ labels. Hence the number of colored sets for prescribed characters on $n$ labels is at most $\prod_j(1+\lfloor u_j/6\rfloor)\le 2^{\lfloor n/6\rfloor}$. The six-point colors attain it. This bound concerns colored sets for that group. Theorem 2 varies the group.

The diagonal tensor comparison in *Four local–global theorems for geometrically diagonal tensors*, especially the six-point relation and the independent field construction, motivates Section 5. The determinant separation in *Filtered tensor comparison with two constrained modes* motivates retaining both actions. Here the single relation among simplex vectors removes the independent rescalings of diagonal summands. This yields finite special-linear stabilizers and the same exact counts for smooth projective equations. No general finite group scheme realization is assumed.

The group-set input is a Brauer relation. For background see A. Bartel and T. Dokchitser, *Brauer relations in finite groups*, DOI 10.4171/JEMS/563. For descent and Kummer theory see J.-P. Serre, *Galois Cohomology*, Springer. We use the classical Chebotarev density theorem, Dirichlet's theorem on primes in progressions and quadratic reciprocity. No claim of priority is made.
