# Comparing the four-subspace family with every plain arrangement

Use the notation of *Four subspaces and arbitrarily large intervals of determinant comparisons*, including the affine preprocessing model there. This note locates the entire family relative to all the previous plane and line balances. Write $P_j$ for $j$ simultaneous sign requirements on the same tensor over $\mathbf F_3$.

An arrangement $\mathcal A$ has one plain profile slot on each of a finite list of nonzero subspaces of $V=\mathbf F_2^3$. Acceptance means that the sum of the profiles contains zero. We can equivalently use independent raw three-tensor pairs, projecting their signs onto the respective subspaces by the three-character theorem. Repetitions collapse by summing independent profiles. A slot contained in another may be merged into it by the same rule and recovered in the reverse reduction by setting the smaller slot to zero. Assume the spaces span $V$. If $V$ itself is among them, the problem has degree $P_3$.

Let $J$ denote a plane and a transverse line. Its problem is $P_2\wedge P_1$. Let $M$ denote two different planes and a line contained in **neither** plane. This configuration is unique up to coordinates. Indeed take a basis of the dual starting with the two normals. The vector spanning the line has first two coordinates one and the third can be adjusted by adding the first normal to the third.

**Theorem.** For every nonzero four-subspace index $\mathbf h$ and every spanning arrangement of proper subspaces, the following criteria are exact in the affine model. The sufficient directions are actual polynomial many-one reductions.

1. $\mathcal A$ reduces to $C_{\mathbf h}$ exactly when a coordinate change puts all of its spaces inside the two slots of $J$, each space in one of them.
2. $C_{\mathbf h}$ reduces to $\mathcal A$ exactly when the slots of $M$ can be put inside slots of $\mathcal A$ by a single coordinate change.

In particular the choice of heights and irreducible degrees has **no effect** on where the family fits among the plain arrangements, even though it controls all reductions among the family members in the same model.

## 1. A two-plane decomposition

Return to $V=\{z\in\mathbf F_2^4:\sum_i z_i=0\}$, with $U=\ker f_0$ for the first coordinate form, and $e=(1,1,1,1)$. Fix any nontrivial four-subspace slot, with data $E,K_i,\mathcal P,L$ as in the companion note. Put
$$
 \mathcal Q_i=\{A\in\mathcal P:f_i A=0\}.
$$
Projection to any two coordinates identifies $\mathcal P$ with $K_i^\perp\oplus K_j^\perp$ by the unique completion rule. In particular for any two distinct positions
$$
 \mathcal P=\mathcal Q_i\oplus\mathcal Q_j.
$$
Use the positions zero and one. Place the plain $U$ and $ke$ slots in the corresponding plain slots of $M$, using $\ker f_1$ for the additional plane. For each four-subspace slot, write $L=L_0+L_1$ by this decomposition. Into plane $i$ add the relative comparison by $L_i$ and a sum of independent self-comparisons by a basis of $\mathcal Q_i$ for $i=0,1$. The total offset is $Lx$ and the added direction is exactly
$$
 \mathcal Q_0H+\mathcal Q_1H=\mathcal P H .
$$
Empty relative profiles are retained, including when the indicated relative map is zero. Thus $C_{\mathbf h}\le_m^p M$. This uses separate witnesses inside the two planes. The freedom in choosing these witnesses is already included in the source corrections. Composing with containment into larger slots proves the second sufficiency assertion. The first follows by using only the two plain slots of $C_{\mathbf h}$.

## 2. Why two planes alone do not suffice in the model

The offset argument in the companion note applies to any two configurations here, since the source singleton offset map is onto and the target answer space has dimension three. In a branch accepting singleton zeros it gives a common coordinate change. Undo that change on the target. Then for each source slot every relative occurrence into a target slot sends the source direction at $v$ into a correction contained in the source correction at $v$, in the sense of (3) there. The sum of the relative offset maps out of that slot equals its original offset map.

For a plain source slot the direction at $v$ is just $\langle v\rangle$. Thus it cannot feed a four-subspace slot nontrivially. Each map into a plain slot, in common coordinates, must be zero or the whole inclusion, by testing basis vectors and their sums. This proves the first necessity and shows that a target arrangement receiving $C_{\mathbf h}$ must contain $U$ and cover $e$.

For the second necessity choose any four-subspace slot of positive height. A relative occurrence into a plain target slot $W$ gives a map $A:E\to W\subset V$ satisfying $A(K_i)\subseteq\ker f_i$ for all $i$, by (1) of the companion note. Hence $A\in\mathcal P$.

* If $W$ is a line, its generator has at least two nonzero coordinates $i,j$. The map then vanishes on both $K_i$ and $K_j$, which span $E$.
* If $W$ is a plane containing $e$, its normal has the form $f_i+f_j$. The corresponding two forms of $A$ are equal. This common form vanishes on $K_i+K_j=E$, so both forms are zero. Unique completion gives $A=0$.

Consequently the only possible nonzero contributions are through planes omitting $e$. The offset $L$ does not have image in $U$ since $f_0L\ne0$. At least one further plane omitting $e$ is required. Together with the slot covering $e$, these are precisely the containments for $M$. This proves the theorem.

## 3. Placing the older ten examples

Use the numbering of *Ten candidate degrees from two-sign TI through SL-TI*.

* The tilted-line problem U1 and the two-plane problem U3 each reduce to $M$. Neither compares in either direction with a positive $C_{\mathbf h}$ in the affine model, by the two criteria. For U1 use that the second plane of $M$ contains a line outside $U$ different from $ke$.
* Every set of at least three distinct planes receives $M$. Take two of them and in a third plane choose a nonzero vector outside both. This exists since a union of two proper subspaces cannot cover a vector space. Consequently all of U4 through U10 receive **every** $C_{\mathbf h}$ by many-one reductions. None admits the reverse affine preprocessing for positive indices.
* The remaining U2 also compares in neither direction with a positive $C_{\mathbf h}$ in the model. Here is a separate argument because U2 uses an operator correction.

Write the U2 offset as $x$ and its correction at $v$ as $\langle v,u f(v)\rangle$, with $u,f$ nonzero and $f(u)=0$. A reduction of $C_{\mathbf h}$ to U2 would have to send the plain plane and line by their full inclusions in common coordinates. On every nonzero vector of the plane or line the correction would have to remain one-dimensional. Whenever $f(v)\ne0$, $u$ is independent of $v$. Hence $f$ would vanish on both summands of $V$, a contradiction.

In the reverse direction, restrict U2 to the plane $\ker f$ where the correction is plain. The plane argument forces it to coincide with the target plain plane $U$. Every map into a four-subspace slot vanishes on $U$ and hence takes one constant value on its complement. Its correction there would have to lie in
$$
 \bigcap_{v\notin U}\langle v,u\rangle=\langle u\rangle .
$$
Indeed there are two distinct such planes through $u$. This forces the constant value to be zero, since a nonzero vector generates at least a plane of correction. A map to the plain target line also vanishes on $U$, and its constant value off $U$ belongs to $ke\cap\langle u\rangle=0$. No remaining map can provide the full identity on offsets. This is the required contradiction.

Thus a single new problem $M$ bounds all of the four-subspace family from above and receives U1 and U3. Its own position among plain configurations follows directly from the common-coordinate containment criterion of *What collapses in the upper determinant interval*. These are structural distinctions in the sign processing model. A reduction exploiting specific tensor entries could identify additional degrees.
