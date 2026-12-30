# Undecidable smoothness of shortest decompositions at known constant rank

Use ordered nonzero pure summands and the incidence scheme of their sum, with any termwise permutation symmetries on the tensor slots. A smooth list means a smooth point of this scheme over the base field. We ask whether **some** shortest list is smooth over a specified field. Testing a given list for smoothness is a different problem.

## 1. A uniform construction with a known optimum

**Theorem.** Given a smooth affine scheme $U$ of finite type over a characteristic-zero field $k$ (possibly empty), an integer $b\ge2$ and a degree $d\ge3$, one can construct a concise absolutely irreducible symmetric tensor, meaning that its diagonal form has these properties, of known rank $r$ with a specified weighted Waring list of length $r$ over $k$. The following hold for every extension $K/k$ and every group of termwise slot symmetries, including no symmetry.

* The rank remains $r$, and a smooth shortest list over $K$ exists if and only if $U(K)$ is nonempty.
* If $U(K)$ is empty, the completed local ring at **every** $K$-rational shortest list contains a split copy of $K[z]/(z^b)$. In particular there is a nilpotent of order exactly $b$ there.

The same construction works in a family over an affine line for any finite-type affine test with smooth fibres. A single monomial coefficient varies affinely and nontrivially with the parameter, the format and rank are fixed, and every fibre has a ground-field optimal list over its residue field.

**Proof.** Use the disjoint union
$$
                  X=U\ \amalg\ \operatorname{Spec}k[z]/(z^b)
$$
as the affine input in [the Waring construction, §§1–2](../WaringAndCurveArithmetic/Waring41.md). In families take the second component constant over the parameter line. Recall the specific properties proved there. For the linear space $W$ in the symmetric power of degree $d-1$, the inverse-image scheme $Y$ in projective space has an open chart isomorphic to $X$ times a torus and an affine space. The powers off the chart lie in a hyperplane $W_0$ of $W$ with a basis given by smooth rational points of $Y$. Every point of the chart supplies a power outside this hyperplane. These are scheme statements about the chart and smoothness, while only the spanning assertion concerns field points.

Take the tensor of [the list normal form](Frames42.md) with this $W$. It differs from the form in the construction only by the scalar $d$. Set $r=d\dim W$. Use the point $z=0$ with fixed auxiliary coordinates to complete the boundary basis and use distinct centered rational scalars in the fully supported list formula there with $D=0$. This gives the stated weighted Waring list. In particular it works for every subgroup. A point of $U(K)$ supplies a smooth chart point instead and hence a smooth shortest list by the same formula.

Conversely at any shortest list take a pivot frame from the normal form. At least one line belongs to the open chart since the frame spans $W$. If $U(K)$ is empty that point is on the thickened second component. By part 3 of the normal form its pointed chart is a retract on neighborhoods through the given list. Freezing the torus and affine coordinates gives a further retraction to the pointed thickening. Passing to completed local rings preserves the splitting. Smooth points have reduced completions, proving the converse and the stronger assertion.

In the family use an extra coordinate for the parameter function and pin it by a single affine equation. The free and pivot coordinates in [§5 of the construction](../WaringAndCurveArithmetic/Waring41.md) then change one entry of one basis vector of $W$, hence just one monomial coefficient. In this argument it is the equations defining $W$, before choosing the boundary basis, that determine the tensor. The known optimal list may depend on the input. For rational data and an integer input it can even be found by enumeration of rational lists at the known length, since its existence is guaranteed. This establishes the family claim.

Any affine finite-type test over a characteristic-zero field, or over an affine line over that field, can first be replaced by a finite disjoint union of affine locally closed pieces with smooth fibres preserving existence over all fields. Reduce, take dense affine opens on the components where they are smooth over the line or over their closed image point, and continue on the remainder by Noetherian induction. Use opens avoiding all other components. This also works on finite affine covers.

A further consequence dispenses with prescribing a smooth test. For a nonempty affine $X$ with a rational marked point, use $X$ itself without the disjoint union. At the fully supported lists the completed local rings can realize every pointed singularity of $X$ up to formal variables for all groups simultaneously, since the other frame entries can be chosen smooth. At **every** shortest list some pointed chart over $X$ is a retract. For instance, for $X=\operatorname{Spec} k[z]/(z^b)$ the entire scheme has nonreduced local rings at all geometric closed points and at the generic points of all geometric components. Indeed a reduced generic point would yield a nonempty reduced open and hence a smooth geometric point in characteristic zero.

## 2. A single coefficient

**Corollary.** For each $d\ge3$ and $b\ge2$ there is a pencil with rational coefficients as in §1 for which smooth shortest-list existence over
$$
                     K=\mathbb Q(E),\qquad E: \ y^2=x^3+x
$$
is computably enumerable complete on integer inputs. Every input has a smooth shortest list over every completion at a nontrivial absolute value. All negative inputs exhibit the order-$b$ splitting of §1 at every $K$-rational optimum. This holds even if an optimal rational list and its length are supplied with the input.

Indeed use the single-parameter system over the constants in [the real genus-one test](../WaringAndCurveArithmetic/Constants41.md), with the local alternatives there. The curve has a real point and its rational group has order two by [the elementary descent here](../WaringAndCurveArithmetic/Fields41.md). Apply the fibrewise replacement and §1. Membership is enumerable by the original test. The additional list can be supplied by the terminating procedure in §1. This argument does not require a Diophantine definition of the integers in the rationals.

**Version over the rationals with a further input.** Assuming the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ used in [Jaswal–Ryan, Corollary 1.4](https://hexagonmath.org/pdf/2612.03500v1#page=4), the same statement holds with $K=\mathbb Q$. Under this input the integer Diophantine representation theorem gives a rational existential system for any fixed complete computably enumerable set. Adjoin the alternative that two is a square or minus one is a sum of four squares. This fails over the rationals and holds at every completion by the real square root and the four-square property of nonarchimedean local fields. Apply the same construction. This version gives no independent proof of the arithmetic input.

## 3. Prescribing the primitive degrees of smooth optimal lists

Fix $B\ge2$ and use $F=\mathbb Q(t)$ and the fields $F_J=F(\sqrt{p_i t}:i\in J)$ from [the primitive-degree theorem](Geometry42.md). For each $2\le m\le B$ choose independently a computably enumerable family $\mathcal W_m$ of finite sets. There is **one** form over $F$ of known rank with a given shortest weighted list over $F$, for which the following hold simultaneously for all $H$.

* For every $J$, every $F_J$-rational shortest list has the order-$b$ splitting.
* Over every completion of $F_J$ at a nontrivial absolute value there is a smooth shortest list.
* The smooth locus of the ordered shortest-list scheme over $F_J$ has a primitive closed point of degree $m$ exactly when some $I\in\mathcal W_m$ is contained in $J$.

Here primitive means that the residue field extension has no proper intermediate field. Take the smooth projective variety over $F$ supplied by the cited theorem and use a disjoint union of a finite affine open cover as $U$. Existence of a smooth shortest list is now equivalent over every field extension to existence of a point on that variety. Both lack points in these respective loci over $F_J$. In a primitive extension of degree $m$ any witness on either side therefore has the full extension as residue field. Conversely the residue field of a primitive point supplies a witness on the other side. This proves the claims, with the preprint inputs of the cited theorem.

For example one can arrange that the least extension degree admitting a smooth shortest list on singleton inputs is always two or three and that deciding which is undecidable. Take the degree-two test complete computably enumerable on singletons and the degree-three test always true. All these fields on singletons are copies of $\mathbb Q(u)$ with the input entering by $t=u^2/p_i$.

Finally, [the product tests](Arithmetic42.md) together with §1 give a rational pencil in which smooth shortest-list existence realizes all enumerable positive tests on products of the genus-one torsors there. Use the affine test before inserting any singularity factor. As in §2 the rank and a shortest rational list are available on every integer input, and the arithmetic dependence is as in the product theorem.
