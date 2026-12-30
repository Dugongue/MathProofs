# Prescribing degrees of multisections despite solubility at every closed point

The reduced norm of a division algebra behaves differently over a number field and over a rational function field. This gives an unconditional way to prescribe the exact degrees of horizontal curves through any finite bound. The construction works for composite degrees as well as primes.

## 1. The statement

Fix integers $B,n\ge1$ and a nested list
$$
 S_1\supseteq\cdots\supseteq S_n,\qquad S_j\subseteq\{1,\ldots,B\}.
$$
Assume each $S_j$ is closed under taking multiples within this interval. Empty sets are allowed.

There exist a smooth rational cubic over $\mathbb Q$ and **one fixed rational linear space** on it such that the full schemes $X_j$ of extensions by $j$ dimensions have compatible flat surjective morphisms
$$
 f_j:X_j\longrightarrow\mathbb P^1_s\qquad(1\le j\le n)
$$
with the following properties.

1. The $X_j$ are smooth geometrically integral projective varieties of arbitrarily large dimension with ample canonical bundle. The fibres are geometrically connected and the morphisms are smooth over an open containing all real parameters. The geometric generic fibres are integral with ample canonical bundle.
2. For each $1\le d\le B$ the following statements are equivalent.
   * $d\in S_j$.
   * The generic fibre has a closed point of degree exactly $d$ over $\mathbb Q(s)$.
   * There is an integral horizontal curve over $\mathbb Q$ of degree $d$ over the parameter line.
   * There is such a curve with normalization $\mathbb P^1_{\mathbb Q}$, and the map on the normalization can be taken to be $s=u^d$.
3. Every closed point of the line lifts over its own residue field. In fact every $K$-point of the line lifts for every number field $K$. The generic fibre has index one and points over every completion of $\mathbb Q(s)$ at a nontrivial absolute value, and over every henselization at a nontrivial Krull valuation.
4. The generic index and local lifts can use the same auxiliary blocks at all levels, with nested flags. Any nonempty degree test in item 2 can likewise be witnessed by a flag through the indicated level.

In particular, taking $n=1$, $B=M$ and $S_1=\{M\}$ gives **least multisection degree exactly $M$**, for any $M\ge1$, even with all the local and closed-fibre conditions. The result does not assert absence of horizontal curves of unbounded degree.

## 2. A norm fibration for a given integer

Fix $m\ge2$. Take a central division algebra $A/\mathbb Q$ of degree $m$ with invariants $1/m$ and $-1/m$ at two distinct finite primes and zero elsewhere. This uses the Albert–Brauer–Hasse–Noether theorem and equality of period and index over number fields. In particular $A$ splits at the real place. For every number field $K$ the reduced norm satisfies
$$
 \operatorname{Nrd}((A\otimes K)^\times)=K^\times .
$$
Indeed the only sign conditions in the Hasse–Schilling–Maass theorem occur at real places where the algebra is ramified, and there are none. See I. Reiner, *Maximal Orders*, §§32–33, in particular Theorems 32.11 and 33.15.

Over the open line $s\ne0,\infty$ consider
$$
 \operatorname{Nrd}_A(x)=s,\qquad x\in A^\times .
$$
The morphism to this open is smooth with geometrically integral fibres, since after splitting it is the determinant on the general linear group. Take a smooth projective model $V_m$ over $\mathbb Q$ with a morphism to $\mathbb P^1_s$ by resolving the projective graph closure in characteristic zero, preserving this smooth open. The generic fibre over $F=\mathbb Q(s)$ is a smooth proper compactification of the displayed norm equation. It is geometrically integral since the open is geometrically integral and dense. The total space is integral and the generic fibre is regular by localization, hence smooth over the perfect field $F$.

We claim that **every** finite extension $L/F$ giving a point of the generic fibre has degree divisible by $m$. We must control points on the boundary as well as on the original norm equation.

### A. Norms on the boundary

For any field $k$ of characteristic zero and central simple algebra $C/k$, a scalar $a\in k^\times$ which is a reduced norm after extension to $k((z))$ was already a reduced norm over $k$.

Write $C=M_r(D)$ with $D$ a division algebra of degree $h$. Then $D\otimes_k k((z))=D((z))$ is division, by the leading coefficient and the formal geometric series for inversion. Over a division algebra the reduced norm image of the invertible matrices is the reduced norm image of the division algebra itself. Indeed row additions have reduced norm one, diagonal matrices give products of reduced norms and exchanging two rows gives $(-1)^h=\operatorname{Nrd}_D(-1)$, as is seen after splitting. Gaussian elimination proves the assertion.

For $y=z^q(y_0+y_1z+\cdots)$ with $y_0\ne0$,
$$
 \operatorname{Nrd}(y)=z^{hq}\big(\operatorname{Nrd}_D(y_0)+O(z)\big)
$$
by homogeneity and polynomiality of the reduced norm. If the result is a nonzero constant, then $q=0$ and the constant is $\operatorname{Nrd}_D(y_0)$. This proves the claim, and iteration gives the same assertion for iterated Laurent series.

Now suppose the smooth compactification has an $L$-point, possibly on the boundary. Its completed local ring over $L$ is a formal power series ring $L[[z_1,\ldots,z_r]]$ in local parameters. The local ring injects into its completion, and that completion embeds into the iterated Laurent series field. Thus the generic point of the integral $L$-variety gives a point on the dense norm open over that Laurent field. By descent of constant norms just proved, $s$ belongs to $\operatorname{Nrd}((A\otimes L)^\times)$. Using a smooth model here avoids treating singular matrices on a naive boundary as witnesses for the original equation.

### B. Transfer and the order at zero

Put $d=[L: F]$ and $A_F=A\otimes F$. For $y\in(A\otimes L)^\times$ with reduced norm $s$, left multiplication on the free right $A_F$-module $A_F\otimes_F L$ gives an invertible matrix of size $d$ over $A_F$. Its reduced norm is $s^d$. Indeed after extending to an algebraic closure of $F$, the regular representation of $L$ splits into the $d$ embeddings and the matrix becomes block diagonal with one conjugate of the split matrix of $y$ per embedding. Its determinant is the product of the $d$ reduced norms.

After completion at $s=0$, the algebra becomes the division algebra $A((s))$. By the calculation in part A every reduced norm of an invertible matrix over this algebra has order at zero divisible by $m$. Applied to $s^d$ this gives $m\mid d$. No assumption of primeness or of linear disjointness of $L$ from a splitting field is needed.

## 3. Covering all closed parameters

Take the disjoint union $D_m$ of $V_m$ and its pullback by a rational automorphism of the parameter line taking $0,\infty$ to nonzero finite values, for example $s\mapsto(s-1)/(s+1)$. Each parameter is in the norm chart of at least one component. Over each number field $K$ every parameter therefore admits a lift where the auxiliary map is smooth, by the norm theorem. The previous divisibility argument applies separately to the two components, changing the rational coordinate in the second case. A field-valued point chooses one component. For $m=1$ simply take $D_1=\mathbb P^1$ mapping identically to the parameter line.

Conversely there is a generic point over $\mathbb Q(u)$ with $s=u^m$ in the first component, given by the central element $x=u\,1_A$. The degree-one case uses the identity. If desired, replace $D_m$ by
$$
 W_m=D_m\times\mathbb P^1
$$
with the last coordinate free. We use this replacement throughout the remainder of the proof. For every multiple $d=mj$, the substitution $s=u^d$, $x=u^j\,1_A$ together with last coordinate $u$ gives an image point with residue field exactly $\mathbb Q(u)$ over $F$. The last coordinate rules out loss of degree on taking the image. This works also for $m=1$ using the free coordinate alone. By properness the map extends from the generic point to the entire projective line. Thus the auxiliary family realizes exactly the multiples of $m$ as closed-point degrees, all by rational multisections.

## 4. Smooth extension schemes with a fixed mark

For each $i$ put
$$
 Y_i=\coprod_{m\in S_i} W_m ,
$$
with its indicated map to the parameter line. Add $W_{B+1}$ to the last block, even if $S_n$ is empty. Also add the constant block $\mathbb P^1_s\times Z$, using [the finite local construction](../LinesAndFieldsOnCubics/Towers.md) with two distinct odd primes greater than $B$. Its point degrees are these primes and it has points over every completion of the rationals.

Use the geometry of [the fixed-plane construction](../FixedPlaneImages/README.md) directly with these projective inputs. Its conversion of enumerable sets to projective families is unnecessary. Make one change to its auxiliary product of curves. Use [the bounded-degree curve of the smooth extension theorem, §2](../SmoothExtensions/README.md) for degree bound $B$, with finite reduced subscheme $T_0$ containing every accessible point. Thus for the product $P_0$ of $R$ copies of this curve, all points over fields of degree at most $B$ over $\mathbb Q(s)$ lie in $T=T_0^R$. This follows by mapping the degree-at-most-$B$ effective divisors to the Jacobian, using gonality greater than $2B$ and the finiteness argument there. The distinguished point $a_0$ is rational.

We recall the features ensuring that this change preserves the geometric result. Embed the $Y_i$ in disjoint coordinate blocks over the parameter line. On the distinguished slice prescribe a matrix whose $j$-th column, in separate rows, cuts out the union of all blocks of index at least $j$. Prescribe full column rank at every other point of the finite étale scheme $T$, over the whole parameter line. As in the fixed-plane construction, the extra rows with pure powers of both parameter coordinates ensure this even at the complex zeros of the real denominator. The prescriptions agree under Galois by using a trivialization of the chosen ample line bundle on the finite scheme. Sufficiently positive powers interpolate the required values and first jets.

With $N$ the projective coordinate dimension and $r$ the matrix row count fixed before choosing $R$, take $R-rn>N+n^2+6$. The first-derivative rank-loss estimate $R-rj+1>1+N+j(n-j)$ on the distinguished slice and global generation off the prescribed slices are unchanged. The compact real perturbation and generic smoothness proof of the fixed-plane construction therefore give smooth total incidences and smooth fibres at every real parameter. The connectedness and adjunction argument there applies since the canonical bundle of $P_0$ is nef. The same quadratic presentation with the parameter line **inside** the high Veronese factor gives one marked plane and identifies the actual extension schemes and flag maps. This proves the geometric assertions.

Let $L/F$ have degree $d\le B$. An $L$-point of the generic incidence must project to $T$ and hence to $a_0$ by full rank at the other slices. There the kernel is spanned by the coordinate vectors of the vanishing columns. An extension by $j$ dimensions requires a witness in a block of index at least $j$. The block $Z$ gives none since its point degrees stay unchanged over the rational function field. The block $W_{B+1}$ gives none by §2. All remaining witnesses force $m\mid d$ for some $m\in S_i$ with $i\ge j$. Nesting and closure under multiples give $d\in S_j$.

Conversely, for $d\in S_j$ take the rational multisection in the $W_d$ block of $Y_j$ with free coordinate $u$ and $s=u^d$. The distinguished slice and the fixed coordinate flag through level $j$ give the required generic points. The embedded block coordinates recover $u$ and thus the residue field has degree exactly $d$. The normalization of the image curve is $\mathbb P^1$ by equality of its function field with $\mathbb Q(u)$. An integral horizontal curve gives a closed point of the generic fibre of the same degree and conversely by closure, proving the equivalences.

## 5. Index and local assertions

Use the common last block $W_{B+1}$ and the coordinate flag for every closed parameter. Section 3 supplies a residue-field lift smooth in that auxiliary block. Hensel lifting in the block, followed by its map into the incidence family, gives points over the corresponding henselizations and completions. Any nontrivial valuation trivial on $\mathbb Q$ is a closed-point valuation here by properness of the line and the discrete valuation property of its local rings.

The constant block $Z$ gives zero-cycles of coprime degrees on every generic incidence fibre and hence index one. It gives points over every $\mathbb Q_v(s)$ and over all completions for absolute values restricting nontrivially to $\mathbb Q$. For a Krull valuation restricting to a finite prime valuation, a simple local root of one of the monic integer polynomials defining $Z$ can be approximated by a rational integer so that Hensel's inequality holds. This inequality on constants persists at any rank, giving a point over the henselization. All these choices allow the full coordinate flag.

The least degree in this theorem concerns effective closed points. Index one uses integer linear combinations of cycles, which need not be effective.
