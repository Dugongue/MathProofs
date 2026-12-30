# Deciding affine comparisons of determinant correction problems

**Theorem.** Fix a finite prime field $k$ and bounds on the numbers of final coordinates of the source and target. Given their correction problems by matrices, it is decidable in polynomial time whether one reduces to the other by affine mixing of profiles. This holds both for a single output and for a finite disjunction of outputs. In the latter case a polynomial-size disjunction suffices whenever any disjunction works. Slot dimensions, correction dimensions and the number of slots need no fixed bound.

Here polynomial time is in the descriptions of the two **problems**. The theorem tests a method of reducing them. It does not test individual tensors for isomorphism. For the single-output method every affirmative verdict constructs a deterministic polynomial-time many-one reduction on actual tensor inputs. A disjunction gives a list of instances with an OR rule.

## 1. Problems and the allowed operations

Use the convention of [Two determinant conditions](../TensorDeterminantComparisons/TwoConditions.md) and [Four subspaces](../TensorDeterminantComparisons/FourSubspaces.md). For determinant exponents modulo a prime $p$ dividing $q-1$ take $k=\mathbf F_p$ and tensors over a fixed $\mathbf F_q$. In particular $p=2,q=3$ gives actual signs. A slot records linear combinations of determinant exponents on named roles of one simultaneous tensor comparison. Its profile is empty or $x_i+H_i$ in $E_i$, with $H_i$ the source automorphism image. Profile entries are mathematical descriptions and are not supplied to the reduction. Different slots use independent comparisons. All abstract affine profiles occur, using freely scaling lines for a basis of directions and marked lines for translations.

Fix spaces of maps $\mathcal P_i\le\operatorname{Hom}(E_i,V)$ and distinguished $L_i\in\mathcal P_i$. Write
$$
       F x=\sum_i L_i x_i,\qquad C(H)=\sum_i\mathcal P_i H_i .
$$
Here $\mathcal P_i H_i$ is the span of all evaluations. Assume positive final dimensions and $F$ onto. After rejecting empty slots, the problem asks if $Fx\in C(H)$. Use primed letters and output space $W$ for the target, with $F'$ also onto. A plain slot on a subspace uses the inclusion as distinguished map and its span for corrections.

A branch gives each target slot $j$ a sum of independent images of source profiles under linear maps $A:E_i\to E'_j$, independent images of directions only, a translation, and a free subspace. A relative occurrence contributes $L'_j A x_i$ to the final offset. Both kinds contribute $\mathcal P'_j A H_i$ to the final correction space. Write the resulting test as
$$
                  b+T x\in D(H).
$$
It must be sound on all nonempty profiles, with completeness either singly or jointly across the branches. These rules are implemented by disjoint copies, self-comparisons, free and marked lines. Retain a zero image of every otherwise unused relative slot to reject empty inputs. For at most three final coordinates see [the three-character construction](../DeterminantCharacterReductions/ThreeCharacters.md). With more coordinates one keeps named systems.

## 2. Certifying soundness by a finite table

Take one representative of every projective nonzero form $\lambda\in V^*$ and set
$$
           K_{i,\lambda}=\{v\in E_i\mid\lambda A v=0\text{ for all }A\in\mathcal P_i\}.
$$
Define $K'_{j,\gamma}$ likewise on the target. Write $K_\lambda$ for the tuple of these source subspaces. A negative input has some $\lambda$ with $H_i\subseteq K_{i,\lambda}$ for every $i$ and $\lambda Fx\ne0$. A branch accepting there would also accept with $H$ enlarged to $K_\lambda$.

**Lemma.** A branch is sound exactly when for every such $\lambda$ there is a nonzero $\gamma_\lambda\in W^*$ killing $D(K_\lambda)$ and satisfying one of
$$
\begin{array}{lll}
\text{(i)} &\gamma_\lambda T=\lambda F,&\gamma_\lambda b=0,\\
\text{(ii)}&\gamma_\lambda T=0,&\gamma_\lambda b=1 .
\end{array}                                                     \tag{1}
$$

**Proof.** Sufficiency follows by applying the indicated form. Conversely pass to the quotient by $D(K_\lambda)$. If the affine equation there has no solution, separate the constant from the linear image, giving (ii). Otherwise $\lambda F$ vanishes on the kernel of the quotient map composed with $T$, by taking differences of solutions. Hence it factors through this map. Extend the factor to the quotient. On a solution the required constant equation holds, giving (i). $\square$

Choose a table $G$ of forms and cases in (1). There are only constantly many possible tables when $k,V,W$ have bounded sizes. For the given table define the linear spaces
$$
\begin{aligned}
 \mathcal B_{ji}&=\{A:E_i\to E'_j: A K_{i,\lambda}\subseteq K'_{j,\gamma_\lambda}
                                         \text{ for all }\lambda\},\\
 U_j&=\bigcap_\lambda K'_{j,\gamma_\lambda}.
\end{aligned}
$$
Each occurrence in a branch certified by this table must lie in the corresponding $\mathcal B_{ji}$, and its free subspace in $U_j$. This uses independence of all copies. Thus the greatest possible direction for this table is
$$
 D_G(H)=\sum_j\mathcal P'_j U_j+
               \sum_{j,i}\mathcal P'_j\mathcal B_{ji} H_i .                      \tag{2}
$$
Include bases of the allowed maps as direction copies, and use the displayed free spaces. The possible offsets are exactly the affine space $\mathcal A_G$ of solutions of (1) with
$$
                T_i\in\sum_j L'_j\mathcal B_{ji},\qquad b\in W.
$$
The condition on $T_i$ means a sum of maps, one from each indicated space. Use those maps on relative copies. All their direction effects are already in (2), and $F'$ onto realizes every translation. These maximal branches are sound by the lemma and contain the acceptances of the branches they enlarge. Ignore tables with no offset solutions.

## 3. The single-output decision

For each remaining table put $D_0=D_G(0)$. For each nonzero $\delta\in W^*$ killing $D_0$ define
$$
 J_{i,\delta}=\bigcap_{j,A\in\mathcal B_{ji}} A^{-1} K'_{j,\delta},
$$
where $j$ runs over target slots and one uses all $A$ in a basis for the indicated $j,i$. In particular
$$
               \delta D_G(H)=0\quad\Longleftrightarrow\quad
                      H_i\subseteq J_{i,\delta}\quad\text{for all }i.             \tag{3}
$$

Test feasibility for $(b,T)\in\mathcal A_G$ and $M:V\to W$ of the linear conditions
$$
 b\in D_0,\quad (T-MF)\Big(\bigoplus_i E_i\Big)\subseteq D_0,\qquad
 \delta M\mathcal P_i J_{i,\delta}=0\quad\text{for all indicated }i,\delta.       \tag{4}
$$
For necessity, the zero-direction positives are exactly $\ker F$. Thus $b\in D_0$ and $T$ factors modulo $D_0$ through $F$. Lift that factor to $M$. At directions $H_i=J_{i,\delta}$ take offsets with $Fx$ any element of $C(H)$ by surjectivity. Applying $\delta$ gives the last condition. Conversely if $Fx\in C(H)$, every form killing $D_G(H)$ kills $b+Tx$ by (3) and (4). This proves completeness. Soundness comes from the table.

In equal final dimension $r$ there is a useful simplification. For **any** sound branch accepting the all-zero singleton, the linear map modulo its fixed slack has kernel contained in $\ker F$ and hence rank at least $r$. The slack is therefore zero, $b=0$, and $T=MF$ for some invertible $M$. For any individual occurrence $A$ from $i$ to $j$,
$$
                 \mathcal P'_j A v\ \subseteq\ M\mathcal P_i v \qquad(v\in E_i).  \tag{5}
$$
Indeed vary only direction $kv$ in slot $i$ and use surjectivity to realize every possible offset. A target correction outside the right side would accept a negative. This argument applies to some branch of every complete disjunction. For a single complete branch the total directions must be equal to $M C(H)$ for every $H$, by the same surjectivity argument.

## 4. Finite disjunction and its size

Allow all maximal branches of Section 2. We test whether a positive profile can fail on all of them. For a fixed table failure for **every** $(b,T)\in\mathcal A_G$ is equivalent to existence of one form $\delta_G$ killing $D_G(H)$ and satisfying
$$
                  \delta_G(b+T x)=1\qquad ((b,T)\in\mathcal A_G).                \tag{6}
$$
Indeed the possible values $b+Tx$ form an affine space for fixed $x$. If this misses $D_G(H)$, separate the base point from the sum of its direction and $D_G(H)$. This supplies exactly (6).

Enumerate one such form per feasible table, restricting to forms killing its $D_0$. For this choice take $H_i$ equal to the intersection over tables of the $J_{i,\delta_G}$ in (3). These are the largest possible directions compatible with the choices. Increasing the directions this far preserves positivity. With no tables the intersection is $E_i$. It remains to ask for $x$ satisfying
$$
              Fx\in C(H)\qquad\text{and all equations (6)} .
$$
These are linear affine equations in $x$, since one evaluates (6) at one offset and at its translates by basis vectors of the offset direction. A solution for any form choices certifies impossibility. If none exists the collection of maximal branches is complete.

Finally, there is no need for an exponentially long output list. Write the offsets for one table as a base point plus combinations of a fixed direction basis. At any given input, acceptance asks for such a combination solving a linear equation in $W/D_G(H)$. If soluble, a solution uses at most $\dim W$ basis members, by choosing a basis of the image there. Include all combinations of this support size or smaller, with all scalar choices. This list simultaneously covers every acceptance. There are polynomially many choices for fixed $k,W$. All the spaces in (1)–(6) are obtained by linear equations or by spanning the evaluations of basis maps. The table and form enumerations cost a constant for fixed $k,V,W$. This proves the theorem. $\square$

## 5. The upper endpoint

As a quick application, consider a target with $r$ final coordinates. The plain full $r$-space reduces to it by affine mixing, even allowing disjunction, exactly when some target slot admits $B:V\to E'_j$ with
$$
             L'_j B=I,\qquad \mathcal P'_j B\subseteq k I .
$$
To see necessity take the branch through zero and compose its relative occurrences with $M^{-1}$ on the right. By (5) each resulting map followed by any member of $\mathcal P'_j$ takes each vector into its own line. A linear operator with that property is scalar, by considering sums of basis vectors. For the distinguished maps the scalars add to one, so rescale a nonzero one. Conversely this $B$ realizes the full plain problem in a single slot. The reverse arrow to the plain upper problem always follows by summing corrections directly.

This supplies an endpoint criterion and a comparison procedure for arbitrary arrays in the [earlier catalogue](../TensorDeterminantComparisons/Catalogue.md), including large slots with only three output bits. The criterion is exact for the stated profile operations. It cannot exclude reductions using other information in the input.
