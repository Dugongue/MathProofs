# Integral tensor restriction at high geometric rank

## 1. Statements

For an integral tensor $S$ write its contractions as $\beta:X\times Y\to Z$ on free coordinate modules, and write $S(x,y,z)=z(\beta(x,y))$ for $z\in Z^*$. Define the geometric rank $g$ over $\overline{\mathbb Q}$ as the codimension of the zero fiber of $\beta$. This is the [geometric rank of Kopparty, Moshkovitz and Zuiddam](https://arxiv.org/abs/2002.09472). We give the needed dimension arguments below.

Let $T$ be any prescribed integral tensor of format $a\times b\times c$ with positive sides. An integral restriction is a tuple of integer vectors $x_i,y_j,z_k$ satisfying
$$
                  S(x_i,y_j,z_k)=T_{ijk}.
                  \tag{1}
$$
Let $d$ be the rational rank of the flattening of $T$ on the last mode.

**Theorem 1.** Suppose
$$
 g\ge ab+1,\qquad
 \text{and either}\quad d=ab\quad\text{or}\quad
 g\ge ab+bc+ca-d .
 \tag{2}
$$
Then (1) has integral solutions if and only if it has solutions modulo every positive integer. Moreover, given solutions over every $\mathbb Z_p$, integral solutions are dense in their product over all primes. In particular the integral decision problem is decidable under (2) for variable formats and arbitrary target entries.

The density assertion means that any prescribed finite set of local solutions can be matched to any prescribed finite precisions, assuming solubility at every other prime. This is stronger than simply preserving the target. For $W$ of size $2\times2\times2$ the theorem applies at $g\ge10$. We give a second criterion below for inputs of lower geometric rank.

**Theorem 2.** For the target
$$
 F_{a,b}=\sum_{i,j} e_i\otimes e_j\otimes e_{ij}
$$
and $g\ge ab+1$, it suffices to test the residue fields, and integral restrictions are dense in the product of integral local restrictions when this test passes. Equivalently, one can choose a single pair of integral maps after which every integral target of first two sides $a,b$ is obtainable by the last map. The threshold cannot be lowered in general. For each $r\ge2$ there is an input of geometric rank $r$ locally restricting to $F_{1,r}$ everywhere but failing integrally.

## 2. The open set of independent rectangles

Call a choice of $x_i,y_j$ free when the $ab$ vectors $\beta(x_i,y_j)$ are independent. For geometric statements work over an algebraic closure of a characteristic-zero field. For one vector write $r(x)=\operatorname{rank}\beta(x,-)$. The locus $r(x)=s$ has codimension at least $g-s$ in $X$. Indeed above it the zero fiber has fibers of dimension $\dim Y-s$.

Fix a nonzero matrix $\lambda$ of size $a\times b$. For $\mathbf x=(x_i)$ write
$$
 H_{\lambda,\mathbf x}(\mathbf y)=
          \sum_{i,j}\lambda_{ij}\beta(x_i,y_j).
$$
The rank of this linear map in $\mathbf y$ bounds from above the rank of $\beta(\sum_i\lambda_{ij}x_i,-)$ on any one column $j$. Choose a nonzero column. The sum ranges over $X$ by a surjective linear map. Consequently the rank-$s$ locus of $H_{\lambda,\mathbf x}$ has codimension at least $g-s$. Requiring $H_{\lambda,\mathbf x}(\mathbf y)=0$ adds $s$ in the fibers. Allowing $\lambda$ to vary projectively gives
$$
       \operatorname{codim}\{\text{nonfree rectangles}\}\ge g-ab+1.
       \tag{3}
$$
All dimension statements use finitely many rank strata. In particular under the first inequality in (2), the list of maximal minors of the rectangle matrix has no common nonconstant polynomial factor. A common irreducible factor would give a hypersurface of nonfree rectangles.

## 3. Moving a local solution to the free locus

Fix a solution of (1) over $\mathbb Z_p$. We keep all the $z_k$ and work first over $\mathbb Q_p$. If $d=ab$ independence is automatic by contraction with $z_k$. Otherwise vary the $x_i$ independently in their translates of the common space
$$
             V=\{x:S(x,y_j,z_k)=0\text{ for all }j,k\},
             \qquad\operatorname{codim}V\le bc .
$$
Here $y_j$ are still the original vectors. For each resulting $\mathbf x'$ vary the $y_j$ independently in their translates of
$$
             W(\mathbf x')=\{y:S(x'_i,y,z_k)=0\text{ for all }i,k\},
             \qquad\operatorname{codim}W(\mathbf x')\le ac .
$$
Both variations preserve all equations. Work over the nonempty open set of first variations where $\dim W(\mathbf x')$ is minimal. There the second family is a translate of a vector bundle of constant rank, with a common section at the original $\mathbf y$.

Any dependence $\lambda$ must annihilate $T$ on every last-mode coordinate. These $\lambda$ occupy a projective space of dimension $ab-d-1$. For fixed such $\lambda$ choose **one** nonzero column $j$ and stratify by
$$
 s=\operatorname{rank}\beta\left(\sum_i\lambda_{ij}x'_i,-\right).
$$
The column sum ranges onto a translate of $V$. Intersecting the rank locus with this translate can decrease its codimension by at most $bc$. Thus this stratum costs at least $g-s-bc$ in the first variations. In the second variations, even fixing every $y'_l$ except $y'_j$, the equation $H_{\lambda,\mathbf x'}(\mathbf y')=0$ costs at least $s-ac$ if consistent, since the chosen column map is restricted to a translate of $W(\mathbf x')$.

The codimension of bad choices in this bundle is therefore at least
$$
                        g-bc-ac-(ab-d-1)\ge1 .
$$
This geometric estimate gives free choices arbitrarily close to the original solution. Indeed choose a first variation arbitrarily close to the original in the open set where a maximal pivot gives coordinates for the bundle and some maximal rectangle minor is nonzero as a polynomial on the second fiber. Such a nonempty open set exists by the estimate and linear elimination, and the complement of a proper polynomial zero locus over $\mathbb Q_p$ meets every open ball. In that fiber the same assertion gives a free second variation arbitrarily close to its original section. Sufficiently close choices are integral with any prescribed initial residues.

At a free local solution the first two lists may now be varied independently in a sufficiently small neighborhood while retaining local solubility and the desired residues on the third list. Choose an invertible order-$ab$ minor. Keep all other coordinates of every $z_k$ fixed and solve on that minor by inversion over $\mathbb Q_p$. The solutions depend continuously on the first two lists and take their original values at the center.

## 4. Integral avoidance with prescribed residues

We give the elementary sieve used here. Suppose integral polynomials $f_i$ on an affine space have no common nonconstant factor over $\mathbb Q$. At a finite set of primes $E$ require a tuple of prescribed congruences modulo prime powers. Suppose at every prime outside $E$ there is some evaluation where at least one polynomial is nonzero modulo that prime. Then an integral tuple satisfying the congruences can be chosen so that no prime outside $E$ divides all its values.

Indeed if the polynomials are all constant the assertion is immediate. Otherwise choose one of positive degree $d_0$ and a direction $v$ where its top form has nonzero integer value $c_0$. Add to $E$ the primes dividing $c_0$ and the primes at most $d_0$, prescribing good residues at the newly added primes. Choose a point $u$ in these combined classes such that the line $u+t v$ avoids the common geometric zero locus. This is possible since the latter has codimension at least two, and adding the span of $v$ gives a set with proper closure, whereas an integral residue class is Zariski dense. A common geometric factor would give a rational factor by multiplying conjugates.

On this line a univariate Bézout identity after denominator clearing gives a nonzero integer in the generated ideal. Only its prime divisors can be common divisors. Keep $t$ zero modulo the prescribed prime powers, and at every remaining divisor choose $t$ avoiding the roots of the chosen polynomial, possible by its leading coefficient and degree. CRT proves the assertion.

## 5. From local to global

Given a solution over every $\mathbb Z_p$, prescribe finitely many precisions, allowing precision zero. Let $E$ include these primes, all primes at most the largest degree of the rectangle minors, and all primes dividing a chosen nonzero coefficient of one minor. By (3) the minors have no common factor. Outside $E$ a free rectangle exists modulo $p$ by the polynomial root bound. At every prime in $E$ use §3 and continuity to choose congruences on the first two lists ensuring a free local solution over $\mathbb Q_p$ with the required integral coordinates and precisions. Include at least one prime.

Apply §4 to the minors with these congruences. The resulting integral lists admit an integral local completion everywhere, since outside $E$ the rectangle map on the last mode is surjective over $\mathbb Z_p$ by a unit minor. What remains is a simultaneous system of **linear** equations on the last list. These have integral solutions with the prescribed congruences. Indeed first substitute the CRT progression in each coordinate and then use Smith normal form, since divisibility and equality to zero are detected by all the localizations in $\mathbb Z_p$. This proves the density assertion.

Solubility modulo all positive integers gives local integral solutions by compactness, using the nested closed sets of solutions modulo $p^j$. Conversely integral solutions reduce everywhere. For the decision assertion enumerate both integral witnesses and finite moduli with no solutions in parallel. Under (2) one search terminates. This is a decidability statement and carries no polynomial time bound.

For $F_{a,b}$ the last flattening is full. Independence modulo $p$ gives a unit minor, so any residue-field solution lifts to a local solution by lifting the rectangle and solving for a right inverse. Agreement with a given last map modulo $p$ is possible by solving on the same minor. Over the integers the resulting right inverse permits arbitrary last-mode combinations. This proves the positive part of Theorem 2.

## 6. A sharp obstruction from a nonprincipal ideal

Take $A=\mathbb Z[\sqrt{-5}]$ and $I=(2,1+\sqrt{-5})$. It has index two and is not principal, since $u^2+5v^2=2$ has no integral solution. At odd primes $I_p=A_p$ since 2 is a unit. At 2 the element $1+\sqrt{-5}$ generates $I_2$ by the index, since its norm 6 has 2-adic valuation one.

For $r\ge2$ set $B=A\times\mathbb Z^{r-2}$ and $J=I\times\mathbb Z^{r-2}$, omitting empty factors. In integral bases take the tensor of multiplication
$$
                         J\times B\longrightarrow J .
$$
Its geometric rank is $r$. Over $\overline{\mathbb Q}$ the algebra and the module identify with $r$ copies of the field, and the zero fiber is the product of $r$ plane crosses. A restriction to $F_{1,r}$ requires a contraction on the first mode giving a unimodular matrix, since the remaining two maps are square. This means a member of $J$ generating $J$ over $B$. It is impossible globally, yet possible over every $\mathbb Z_p$ and over $\mathbb R$. Thus even local solubility at full prime-power precision fails to suffice at the preceding geometric rank. $\square$

## 7. A second criterion for the integral W tensor

Write $W=e_{112}+e_{121}+e_{211}$. Suppose the order-four rectangle minors for $a=b=2$ have polynomial gcd one over $\mathbb Q$, and for every nonzero $y$ over $\overline{\mathbb Q}$ the map $x\mapsto\beta(x,y)$ has rank at least four. Then integral restriction to $W$ has the same local criterion, approximation and decision conclusion as Theorem 1, with no further lower bound on $g$. The modes may be permuted. The gcd condition holds automatically at $g\ge5$ by (3).

It suffices to justify local movement to a free solution. Write $x_i,y_j,z_k$ for the rows at an integral local solution. The vector $y_2$ is nonzero. If $\beta(x_2,y_2)=0$, vary $x_2$ along a direction annihilating the three pairs $(y_2,z_1),(y_2,z_2),(y_1,z_2)$ but with nonzero image under $\beta(-,y_2)$. The rank hypothesis gives such a direction by codimension. Use a sufficiently small nonzero multiple and rescale $x_2$ to restore the entry 211 to one. This preserves all zero entries and gives $\beta(x_2,y_2)\ne0$.

Next fix the current first two lists temporarily and permit two further binary changes on them near identity, as well as variation of the last list. The differential on these parameters is onto the eight output coordinates over $\mathbb Q_p$. Indeed the last variation includes all binary changes on the third mode. The three binary actions on $W$ span the seven coordinates other than 222. Diagonal variations separate the three supported entries. Replacing a second index value by the first supplies 111. Replacing a first value by the second on each mode supplies the three pairwise sums of the basis tensors at 122, 212 and 221, independent in characteristic zero. Finally varying $z_2$ freely hits 222 by the nonzero contraction.

The local implicit function theorem on eight of these scalar parameters allows arbitrary sufficiently small perturbations of the original first two lists, correcting by the indicated near-identity changes and last-list variations. Equivalently invert the differential on the eight parameters over $\mathbb Q_p$ and solve by successive approximation in a sufficiently small ball, where the remaining terms after linearization are strictly contracting. This is valid even at 2 by making the ball small enough. Choose the perturbation free by the nonzero minor polynomial. Binary changes preserve freeness, so this gives the required nearby free solution. Sections 4–5 finish the proof.

For an example below the threshold of Theorem 1 take ordinary polynomial multiplication on polynomials of degrees below five and below three respectively. Its geometric rank is three since a zero product requires a zero factor. Every nonzero $y$ gives rank five. Dependent $y_1,y_2$ have codimension two. For independent $y_1,y_2$ and any fixed projective relation among the four products, some row of the relation gives a nonzero linear combination of the $y$'s. Multiplication by that combination is injective on the five-dimensional first factor. The relation therefore costs at least five dimensions in the first list, and letting the relation vary returns at most three. This proves codimension at least two, hence the required gcd condition.
