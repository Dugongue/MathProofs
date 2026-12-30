# Lines, field extensions and decidability on smooth cubics

On one fixed smooth rational cubic, extending a marked plane by one dimension can encode cubic solubility, while extending it by two can encode arbitrary computably enumerable membership. A single cubic field can make every instance on a fixed soluble slice positive at once.

These are mathematical proofs with external dependencies stated below. The height inequality used for the smooth towers is conjectural. No priority claim is intended.

## 1. Actual linear extensions, without a height conjecture

Fix $s\ge1$ smooth cubic hypersurfaces $X_j$ of prescribed dimensions at least two over $\mathbb Q$, allowing the equations to vary. Write $X=\prod_j X_j$. Fix $m\ge1$. Let $B$ be the projective product of their coefficient spaces and a parameter line, and let $\mathcal X$ be the universal product over $B$. We include singular equations in this projective construction and state the arithmetic conclusions on smooth inputs. A plane here is a projective linear space of fixed, possibly large dimension.

**Geometric theorem.** Given any projective families $Y_i\to B$ for $0\le i\le m$, there exist one smooth rational Fano cubic $C/\mathbb Q$ and a closed immersion $b\mapsto L_b$ of $B$ into its scheme of planes such that the full scheme of extensions by $j$ dimensions satisfies
$$
 E_C^{(j)}(L_b)\ \simeq
 \coprod_{i=j-1}^m Y_{i,b}\times\operatorname{Gr}(j,i+1)
 \qquad(1\le j\le m+1).
$$
Here $\operatorname{Gr}(j,i+1)$ parametrizes vector subspaces of dimension $j$. The formula is relative over $B$, including arbitrary base change. There are no larger extensions. The distance construction of [RationalCubic](RationalCubic.md) is independent of the $Y_i$ and may be imposed simultaneously.

**Proof.** Embed each $Y_i$ in a relative projective space over $B$. In disjoint coordinate blocks embed
$$
 V=\coprod_{i=0}^m Y_i\times\mathbb P^i
$$
using Segre after a sufficiently high Veronese of degree $a_i\ge2$ on the first factor only. We need equations quadratic in these coordinates, preserving this exact embedding. Take bihomogeneous ideal generators of $Y_i$ and multiply to one common base degree and relative degree $2a_i$ by all complementary monomials. The resulting equations generate the original ideal sheaf on charts. Each relative monomial is a product of two degree-$a_i$ monomials. Multiply by all degree-two monomials on $\mathbb P^i$ to express the equations in Segre coordinates. Add the Segre minors and Veronese quadrics, the latter imposed on each column. On a chart where that column is nonzero the Segre minors express all other columns as its multiples, so this cuts out precisely the embedded product. Cross-block products give the disjoint union scheme-theoretically. Equalize base degrees once more. [Simultaneous, §§1–3](Simultaneous.md) therefore applies with relative Veronese degree **one** in its preliminary step. The resulting one-step scheme is $V$ with precisely its chosen linear embedding in the projectivized quotient by the marked plane.

An extension by $j$ dimensions is equivalent to a linear $(j-1)$-plane on the one-step scheme. Indeed it is a rank-$j$ subbundle of the quotient, and the equation on its preimage vanishes exactly when every coefficient of the one-step equations vanishes on the associated projective bundle. This is a polynomial identity on bundle charts, valid over rings. A connected geometric linear space lies in one block. For $j>1$ restriction to a line there gives
$$
 1=a_i d_1+d_2
$$
for the nonnegative degrees of the projections. Thus the first projection is constant on every line, hence on the linear space. For $j=1$ constancy is automatic. Over a test scheme the blocks separate open and closed parts of the base by properness and connected fibres. The first projection descends uniquely to the base since the structure sheaf of a projective bundle pushes forward universally to the structure sheaf. To see this locally, take an affine neighbourhood of a fibre image and shrink the base by properness. The remaining family is exactly a linear subbundle in the second factor, since the Segre embedding restricts to a linear embedding there. This gives the asserted Grassmannians on all tests.

### A decidable first extension and an undecidable second extension

Use only the integer definition over $\mathbb Q$ in [Profiles, §1](Profiles.md) for the encoding. Let $\mathbb N=A_0\supseteq A_1\supseteq\cdots\supseteq A_m$ be any nested computably enumerable sets. Take the universal families $P_i$ on the parameter line from [Profiles, §§2–4](Profiles.md) with $F=\mathbb Q$, pulled back to $B$. At computably selectable rational representatives $t$ of $n$, $P_i(t)$ has a rational point exactly for $n\in A_i$. Fix the smooth cubic surface
$$
 D: \quad x^3+2y^3+7(z^3+2w^3)=0.
$$
It has no point over $\mathbb Q_7$. Since $-2$ is not a cube modulo seven, a primitive integral solution would first have $7\mid x,y$ and then, after division by seven, $7\mid z,w$. Set
$$
 Y_0=\mathcal X,\qquad
 Y_i=\mathcal X\times_B\big(P_i\sqcup (B\times D)\big)\quad(i>0).
$$
The geometric theorem gives
$$
 E_C^{(j)}(L_b)(\mathbb Q)\ne\varnothing
 \quad\Longleftrightarrow\quad X(\mathbb Q)\ne\varnothing
       \ \text{and}\ n\in A_{j-1}.
$$
Indeed the Grassmannians have rational points and the disjunction over $i\ge j-1$ is exactly the stated membership. The first extension is equivalent to solubility of every input cubic at **every** rational parameter, including unselected ones. Thus [the Astra manuscript, Theorem III](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf) gives a decision by projective charts. Choose $A_1$ complete among computably enumerable sets. A decision for the second extension, even with the soluble input cubics fixed, would decide $A_1$ by selecting representatives. The cubic and plane family are fixed before the sets are specified. The universal enumeration and the joint thin-set avoidance of [Profiles](Profiles.md) work here without its height assumption.

If $r$ input cubics lack rational points, [JointFields](JointFields.md) applied to the inputs and $D$ gives a single degree-$3^{r+1}$ field, with full symmetric group and disjointness from prescribed constants in normal closure, over which **all parameters at once** have extensions of the largest size. Use the $D$ component of $Y_m$. In fact the product description gives a family of those extensions over the whole parameter line for the fixed inputs. With soluble inputs this is a single cubic field. Conversely every extension over any number field forces points on all the input cubics. For $r>0$ this rules out all degrees prime to three by [JointFields, §3](JointFields.md), using Theorems I and II of the Astra manuscript.

One may also require local extensions of the largest size at every place and index one for every extension scheme on the soluble slice. Adjoin $B\times Z$ beside $B\times D$ in every positive level, with $Z$ from [Towers, §2](Towers.md). Its two coprime point degrees and its local points suffice after choosing rational points on the input factors. It adds no rational witnesses. This argument uses only the elementary construction of $Z$.

The construction in this section controls actual nested linear spaces on $C$. Its parameter schemes can be singular or disconnected. The next version has smooth connected schemes and changes the polarization at every step.

## 2. Smooth parameter spaces and primitive polarizations

Fix a positive number $s$ of smooth projective cubic hypersurfaces of prescribed dimensions at least two, and a depth $m\ge1$. The equations of the cubics $X_1,\ldots,X_s$ may vary. Write $X=\prod_j X_j$. Fix a nested sequence of computably enumerable sets
$$
 \mathbb N=A_0\supseteq A_1\supseteq\cdots\supseteq A_m.
$$

**Theorem.** Assume the integer definition over $\mathbb Q$ and the bounded-degree truncated height inequality specified in [Profiles, §1](Profiles.md). There is one smooth Fano cubic $C$ rational over $\mathbb Q$ and a family of planes on it parametrized by the coefficient spaces and one extra parameter $t\in\mathbb P^1$. For each $n$ there are computably selectable rational representatives $t$ of $n$. Let $H_0$ be the full scheme of extensions of the marked plane by one dimension, and $H_{i+1}$ the full scheme of lines on $H_i$ with its primitive ample generator. At rational inputs we have the following conclusions.

* Each $H_i$ is isomorphic to a smooth simply connected hypersurface of general type with geometric Picard group $\mathbb Z$, index one and nonempty adelic set surviving étale Brauer–Manin descent. The last assertion persists over every number field.
* For any representative of $n$ the criterion is
$$
 H_i(\mathbb Q)\ne\varnothing
 \quad\Longleftrightarrow\quad
 X(\mathbb Q)\ne\varnothing\ \text{ and }\ n\in A_i.
$$
  The cubic and the family can be fixed **before** the sets are chosen, by letting the representatives encode the sequence.
* If $r$ input factors lack rational points, all levels simultaneously have points over a degree-$3^{r+1}$ field with full symmetric normal closure disjoint from any prescribed number field. When $n\in A_i$, degree $3^r$ already suffices through level $i$. When $r>0$, no degree at most $3^{s+1}$ prime to three gives a point at any level, assuming Theorems I and II of the [Astra cubic manuscript](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf).
* The graph of rational points of $C$ under joining by lines has diameter three with polynomial height bounds for three-line chains. Independently its distances on a fixed rational normal quartic realize all computably enumerable graphs as in [Profiles](Profiles.md).

By Theorem III of the cited manuscript, existence of a rational point on $H_0$ is decidable on this family, using projective charts of the input cubics. For $A_1$ computably enumerable complete, existence of a rational line on $H_0$ in its primitive embedding is undecidable even after fixing soluble input cubics. In that case **one common cubic field** always suffices for all levels, with the indicated freedom in its normal closure. This uses the primitive embedding of $H_0$. The embedding as extension directions can be a higher Veronese, and the subsequent Plücker embeddings have no lines.

### Proof

Take $B$ to be the product of the projective coefficient spaces and the parameter line. Use the universal projective product $\mathcal X$ of cubic hypersurfaces over $B$, including singular fibres for the construction. Take the projective families $Y_i$ on the line from [Profiles, §§2–4](Profiles.md) for the memberships at levels $1,\ldots,m$, using $F=\mathbb Q$. Thus at representatives they have rational points exactly for the prescribed memberships. For the graph use the separate quadratic-label family in Profiles, §4. The joint selection and thin-set avoidance on the parameter lines in that proof are unchanged.

Use the surface $D$ of §1.

In [Towers](Towers.md) set $b=3^{s+1}$ and take
$$
 W_0=\mathcal X,\qquad
 W_i=\mathcal X\times_B\big(Y_i\sqcup (B\times D)\big)
 \quad (1\le i\le m)
$$
with the pullbacks to $B$ understood. Embed the projective closure of the resulting $H_0$ as the extension scheme via [Simultaneous](Simultaneous.md). This retains all rational parameters, and [RationalCubic](RationalCubic.md) gives the distance statement. On rational points the tower formula is a disjunction over levels at least $i$. The auxiliary surface contributes nothing over $\mathbb Q$, so nesting gives the asserted equivalence.

Apply [JointFields](JointFields.md) to the input cubics and $D$, choosing rational points on soluble factors and line sections on the others. The resulting field is within the bound $b$ and supplies points in every $W_i$. If membership holds through $i$, omit $D$ and use the rational witnesses on $Y_j$ for $1\le j\le i$. Conversely a point over any number field of degree at most $b$ forces a point on every input factor by the tower formula. In that range use the degree obstruction in [JointFields, §3](JointFields.md). The comparison bound can be enlarged to any fixed integer at the outset. This proves the theorem.

## Further results and dependencies

* [RationalCubic](RationalCubic.md) and [Simultaneous](Simultaneous.md) give the geometric construction without arithmetic conjectures. The entire extension scheme can be any projective family, including its nilpotents. The graph application uses a Diophantine definition of the integers.
* [Towers](Towers.md) identifies bounded-degree stable-map stacks and the Plücker multiplier at every stage. It uses [Ganz, Hypothesis 13.3 and Theorem 15.1](https://hexagonmath.org/2612.01836v1). [Profiles](Profiles.md) prescribes independent data over intermediate fields and proves joint thin-set avoidance. Its final section separates what survives without the height inequality.
* [JointFields](JointFields.md) produces actual points over a single field of degree $3^s$ for arbitrary $s$ factors, with symmetric group, fixed zero-cycle class, local approximation near a grid and thin-set avoidance. The construction is unconditional.
* [Nine](Nine.md) proves an unconditional degree-nine result for **adelic descent** on unordered configurations of a product, independent of $s$. Degree three suffices in particular when every surface factor is everywhere locally soluble. The exact test away from three gives a rational decision consequence using the Astra manuscript over $\mathbb Q$. Turning the degree-nine construction itself into rational points by the same arithmetic principles would require them over other number fields.
