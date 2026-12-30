# All shortest lists of a symmetric slice tensor

Work over a field $k$ of characteristic zero. Fix $d\ge3$, $e=d-1$, and $0\ne W\subseteq\operatorname{Sym}^e V$ of dimension $s$, with $V$ finite dimensional. Put $Z=W^*$, let $C\in Z\otimes W$ be the identity tensor and set
$$
        T=\sum_{p=1}^d C^{(p)}\ \in (V\oplus Z)^{\otimes d},
$$
where the $Z$ slot is at $p$. The diagonal polynomial is $d$ times the form in [the Waring construction, §2](../WaringAndCurveArithmetic/Waring41.md). Use the inverse-image scheme $Y=\{[l]\in\mathbb P V:l^e\in W\}$ and the open $\mathcal B\subseteq Y^s$ of power bases of $W$.

A list is an ordered tuple of nonzero pure tensors with sum $T$, with the scheme structure given by these equations on the punctured Segre cones. For a subgroup $H\subseteq S_d$ require each term individually to be fixed by $H$. This includes ordinary lists, partially symmetric lists and weighted Waring lists. Invariance identifies projective factors in each orbit by normalization in affine charts. Write $\mathcal L_H$ for the length-$ds$ scheme.

**Theorem.** The rank is at least $ds$. Over every extension $K/k$ and for every $H$ it is $ds$ exactly when $\mathcal B(K)$ is nonempty. Moreover:

1. The ordinary length-$ds$ scheme has charts over $\mathcal B^d$ given by a fixed linear kernel and only the pair and triple equations in §2.
2. Where each term has nonzero $Z$ projection in every slot, for every $H$ there are charts that are products of $\mathcal B$ on normalization opens, a vector space and $s$ copies of the space of $d$ ordered distinct scalars with sum zero. This covers the **whole** Waring scheme.
3. At every $K$-point of $\mathcal L_H$, the pointed $Y_K$ at **each** line read from the ordinary chart is a retract on neighborhoods of the point. Hence $\mathcal L_H$ has a smooth $K$-point exactly when $W_K$ has a power basis consisting of smooth $K$-points of $Y_K$.

Here retraction means morphisms of pointed neighborhoods whose composite on the smaller scheme is the identity. The last assertion includes lists outside the open of part 2.

## 1. Pivot charts

Over a field the $Z$ parts of the first factors span $Z$ by independence of the slices. Choose $s$ such pivots. Map that slot to $V$ by the identity on $V$ and the unique correction on $Z$ killing the chosen factors. This deletes those terms. The $Z$ slices in the remaining slots are unchanged since each summand of $T$ has only one $Z$ slot. Repeating gives the bound $ds$. At equality the labels partition into sets $A_p$ of $s$ pivots apiece, one for each slot, whose projections in that slot are bases of $Z$.

On the corresponding determinant open work over local $k$-algebras, including rings with nilpotents. Factor each term locally, uniquely up to unit rescalings of product one. Let $S_p:Z\to V$ carry the projections of the pivots at $p$ to their $V$ parts. Apply the invertible shear $v+z\mapsto v-S_pz+z$ simultaneously in all slots. Each term now has a pure $Z$ factor at its own slot, so the pure $V$ part vanishes. This says exactly that $S=(S_p)$ belongs to
$$
       L=\ker\left(\bigoplus_p\operatorname{Hom}(Z,V)
            \longrightarrow V^{\otimes d},\qquad
                  S\longmapsto\sum_p S_p^{(p)}C^{(p)}\right),
$$
where $S_p^{(p)}$ acts on the $Z$ slot. Conversely these shears preserve $T$.

The component with only slot $p$ in $Z$ now reads $C^{(p)}$ from the terms in $A_p$ alone. Since the pivot vectors form a basis, the projections to $V$ of the other factors give products forming a basis of $W$. They are symmetric. Choose one linear functional $\rho$ nonzero on all those factors modulo the maximal ideal, possible over the infinite ground field. Normalize each by $\rho=1$ and contract the symmetry equations in all but one slot. This gives a common vector $l_a$ in every nonpivot slot of term $a$. The remaining pivot vectors $y_a$ for $a\in A_p$ are dual to the $l_a^e$ in that frame.

Thus before imposing the higher equations we have one power frame per slot. Term $a\in A_p$ after shearing has factor $y_a$ at $p$ and at each $q\ne p$ factor
$$
                     l_a+\sum_{b\in A_q} h_{ab}y_b .
$$
All coordinates are regular on the stated opens and independent of initial rescalings.

## 2. Equations and converse

For pairs and triples of labels in distinct slots the equations are
$$
    h_{ab}=-h_{ba},\qquad h_{ab}(l_a-l_b)=0,                    \tag{1}
$$
$$
           h_{ab}h_{ac}+h_{ba}h_{bc}+h_{ca}h_{cb}=0 .           \tag{2}
$$

Indeed choose a set $I$ of labels in distinct slots, $m=|I|\ge2$. The coefficient of their specified $y$ vectors, with remaining slots in $V$, is
$$
            \sum_{a\in I}\left(\prod_{b\in I\setminus\{a\}}h_{ab}\right)
                           l_a^{\otimes(d-m)}.                 \tag{3}
$$
It must vanish. At $m=2$ contraction with $\rho$ in all free slots and then in all but one gives (1), since $d\ge3$. Conversely (1) gives the two-slot vanishing by telescoping, and in each summand of (3) permits replacing $l_a$ by the same chosen $l_c$, $c\in I$. Thus the scalar sum $E_I$ obtained by dropping the powers is the full remaining constraint. At $m=3$ it is (2). For $m>3$ and distinct $a,b\in I$ one has
$$
            E_I=h_{ab}(E_{I\setminus\{b\}}-E_{I\setminus\{a\}}).
$$
In fact for any other center $c$ use $h_{ca}h_{cb}=h_{ab}(h_{ca}-h_{cb})$ from (2). The terms centered at $a,b$ already have the indicated form. This proves sufficiency without dividing by any $h$. Restoring the shears by adding $S_p$ gives an inverse to the chart construction, proving part 1 scheme-theoretically.

## 3. Groups of terms

At a field point join two labels by an edge if their slots differ and $h_{ab}\ne0$. By (1) a component has a common line. It has at most one label per slot since the lines in each frame are distinct. By (2) any two adjacent edges on three vertices force the third. Thus each component is complete. For a component with slot set $J$, index its labels by their slots. There are unique scalars $u_p$ for $p\in J$ with
$$
       \sum_{p\in J}u_p=0,\qquad h_{pq}=(u_q-u_p)^{-1}\quad(p\ne q).
$$
Indeed (2) divided by the three edge scalars is the additive difference identity, and the centering fixes translation. This also works for singletons and pairs.

For this component let $l$ be the common normalized vector, and write $y_p$ for the dual vector at its label in slot $p$. Restoring the shears, its term indexed by $p$ has scalar $\prod_{q\in J\setminus\{p\}}(u_q-u_p)^{-1}$ and factors
$$
  \begin{cases}
    y_q+S_q(y_q)+(u_q-u_p)l & q\in J,\\
    l & q\notin J .
  \end{cases}                                                     \tag{4}
$$
In particular every term here has $Z$ support exactly $J$.

On the open of part 2 all components use all slots. Near such a point (1) identifies all the vectors within each component because those edges are units. Edges between different components vanish identically, since the two lines are distinct modulo the maximal ideal. The centered parametrization therefore works over local rings on these opens too. All frames agree up to the prescribed permutations and their corresponding $y_p$ are identical.

Write $D_q:Z\to V$ on each basis vector of its frame by
$$
                 D_q(y_q)= S_q(y_q)+u_q l .                       \tag{5}
$$
For now every component has full support. The change from $S$ to $D$ belongs to $L$ since each component contributes $(\sum_q u_q)l^{\otimes d}=0$. Thus $D$ is free in $L$, and (4) has factors $y_q+D_q(y_q)-u_p l$. Invariance under $H$ amounts exactly to $D\in L^H$, where $H$ permutes the slots. Indeed the equal $Z$ parts fix the proportionality constants to one. This proves the asserted product charts with $L^H$ and one centered configuration per component. Every term has nonempty support by its pivot, hence full support for Waring lists. Conversely given one frame, take the same frame at all slots, $D=0$ and any distinct centered scalars per component. This gives a Waring list and proves the field rank assertion.

## 4. Retraction even at incomplete support

Consider any $K$-point satisfying the termwise symmetries. In (4) each $J$ is a union of $H$-orbits. In particular the frames of two slots in the same orbit agree up to reordering, including their dual vectors. Define $D$ by (5) using each component on its own $J$. The same cancellation proves $D\in L$, because replacing slot $q$ by $u_q l$ still contributes $u_q l^{\otimes d}$. Comparing (4) in any two slots of the same orbit inside $J$ proves $D\in L^H$.

Project to one chosen label's line by the ordinary chart. To section this projection, vary the normalized line in its component simultaneously in every slot of $J$ using a neighborhood in $Y_K$. Leave all other lines fixed, even if some happen to agree with the chosen one in other slots. Require the basis determinants to stay invertible and recompute the dual vectors. Keep all centered scalars fixed and keep $D$ fixed **as linear maps**. Define $S$ anew by (5). Centering still gives $S\in L$. Equations (1) and (2) hold with the original edge scalars, including zero between components. Formula (4) gives invariant terms over the whole neighborhood since corresponding frames within each orbit still agree and $D\in L^H$. This is a regular section through the original point by the inverse chart in §2. It works on the scheme, including nilpotents.

A retract of a scheme smooth at a rational point is smooth at the corresponding point, by lifting through square-zero extensions using the section and projecting back. Equivalently use formal smoothness on the completed local rings. Hence a smooth list supplies a frame of smooth points. Conversely a frame of smooth points gives a smooth list by §3, because the centered configuration spaces are open in vector spaces. This proves part 3.

The theorem concerns length $ds$, the universal lower bound. If no power basis exists it makes no classification of longer optimal lists.
