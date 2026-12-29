# Classical projections of tensor stabilizers without supplied forms

Fix a finite field $K$ of order $q$. In a system of tensors of fixed maximum order on named spaces let $V$ be a visible role of dimension $n$, possibly a named subquotient. Put $H\le\operatorname{GL}(V)$ equal to the projection of its automorphism group. A lift may act on **all** remaining spaces. Write $L$ for the explicit input length, with dimensions at most $L$. We use the natural representations over $K$.

**Theorem.** For testing one prescribed determinant on $V$, it suffices to promise that $H$ contains any one of the following groups, in an unknown basis.

* $\operatorname{SL}(V)$ or the symplectic group of a perfect alternating form.
* The special orthogonal group of a nonsingular quadratic form in odd characteristic.
* The commutator subgroup of the orthogonal group of a quadratic form with perfect polar form in even characteristic.
* The special unitary group of a nonsingular Hermitian form for the order-two field involution, when it exists.

Under this promise the comparison reduces in deterministic polynomial time to one ordinary three-tensor comparison over $K$. The type, the form and generators are unnecessary. The proof combines the hidden-form tests of the companion note with two steps here. We force additional lifts by applying size lower bounds to the **input itself**. We then control arbitrary overgroups by a rank-one commutator.

If $q=2$ there is nothing to impose. If $n\le C\log_2(L+2)$, for any fixed $C$, mark the successive exterior products through the top degree. Their combined dimension is $2^n$, and the image of a top exterior basis vector prescribes the determinant. Hence assume $q>2$ and $n>C\log_2(L+2)$ for a sufficiently large constant depending only on the field and order bound. In particular all Witt indices below may be taken at least ten.

## 1. Forcing lifts

Use the proof of *Exact largest dimension for finite-field determinant attachments*, Sections 1–3. Its one-role extension step says that in a system of maximum arity $d\ge3$, if a role of sufficiently large dimension $m$ admits all special linear maps and the largest individual dimension is below $\binom m{\lceil m/d\rceil}$, it admits every invertible map. Indeed the proof takes a minimal subgroup over the special linear group, then extends its diagonal torus by the small-support weight argument. This produces arbitrary one-coordinate scalings while fixing every ordinary tensor. Exactness of the original image was only used to contradict that conclusion. We have room for polynomial-size auxiliary systems at $m$ a fixed positive fraction of $n$ by the choice of $C$.

Thus containment of the special linear group gives the whole general linear group. This applies also after adding any specified ordinary marks, provided the required special linear maps still lift.

In odd characteristic diagonalize the symmetric form. Some $m\ge n/2$ diagonal entries lie in the same square class. Rescale those axes to agree. Temporarily name their span and pin all remaining basis vectors pointwise. Every even permutation of the selected axes lifts since its extension by identity belongs to the special orthogonal group. By *Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic*, every permutation lifts, since $\lfloor m/2\rfloor>40d(1+\log_2 D)$ for the largest dimension $D$ of this system. A transposition extended by the identity is an isometry with determinant $-1$. Along with the special orthogonal group it gives the full orthogonal group in $H$.

For a Hermitian form write $q=s^2$, $\bar t=t^s$. Choose paired totally isotropic halves of dimension $m$ in a Witt basis. The maps
$$
 A\ \oplus\ \overline A^{-t}\ \oplus\ I
$$
belong to the special unitary group for $A\in\operatorname{SL}_m(K)$. We can enforce exactly this displayed shape with $A$ arbitrary by ordinary marks of polynomial size.
 Name the two halves, pin the remaining vectors and form the symmetric power of degree $s$ of the first half by successive symmetric multiplications. In degree $s$ the span of the pure basis powers is invariant, and its matrix is $\overline A$ since the $s$-power operation is additive. Pair this span perfectly with the second half. The dimension cost is polynomial since $s$ is fixed. The extension step now gives the displayed maps for all $A$. Their determinants run through the norm-one group, by $a\mapsto a/\bar a$ on $K^\times$. Thus $H$ contains the full unitary group.

These marks serve only to prove containments. They require no algorithm to locate the halves or the diagonal axes.

## 2. A commutator for overgroups

Let $B$ be the alternating, symmetric or Hermitian form in question, using the polar form in the quadratic cases. Write $\ell_v=B(v,-)$, taking the second argument linear, and $B(y,x)=\epsilon\overline{B(x,y)}$. The bar is the identity except in the Hermitian case, and $\epsilon=-1$ for alternating and $1$ otherwise. A singular space means totally singular for the quadratic form when one is specified and totally isotropic otherwise. We prove that either $H$ consists of similitudes of $B$, or $H$ contains $\operatorname{SL}(V)$.

On any singular plane spanned by $a,b$, the maps
$$
 I+A,\qquad A=a\ell_b-\epsilon b\ell_a
$$
belong to the relevant group. Indeed $A^2=0$, the two cross terms in the form sum to zero, and in the quadratic case $Q(Ax)=B(x,Ax)=0$. The entire additive root group obtained by replacing $a$ by $t a$ lies even in the commutator group of the isometries. Conjugating by a scaling of $a$ and the reciprocal conjugate scaling of its hyperbolic partner multiplies the parameter by that scalar, so commutation with a nonidentity scaling gives all parameters.

Suppose some element of $H$ gives a transported form $B'$ not proportional to $B$. The same root groups for the transported geometry lie in $H$. There is a singular plane $E$ for the original geometry with $B(E,-)\ne B'(E,-)$ as spaces of functionals. Otherwise the linear map comparing the two identifications with the dual would preserve each such plane. Every singular line is the intersection of two such planes. The map would fix every singular line, hence be scalar. Indeed orthogonal independent singular vectors have singular sum and so the same eigenvalue. Any two nonorthogonal ones have a common orthogonal singular line outside their span, and the singular vectors span the space by Witt decomposition. For the last fact, add to any anisotropic vector in the remaining core a vector of opposite value in a hyperbolic plane, possible also for Hermitian forms by trace surjectivity.

Choose $c$ singular for the transported geometry in $E^{\perp_{B'}}$ but outside $E^{\perp_B}$. The former space is spanned by its transported singular vectors. In fact it has codimension two, hence still contains a hyperbolic plane for that geometry, by intersecting a large paired Witt basis's two halves with it. Such a plane allows cancellation of the value of any vector in its orthogonal complement within the space. Next take $d$ singular for the transported geometry in
$$
 E^{\perp_{B'}}\cap E^{\perp_B}\cap c^{\perp_{B'}}
$$
with $\ell'_d$ outside $B(E,-)$. This space has codimension at most five, so even its intersection with a maximal transported singular space has dimension greater than two. The two chosen vectors are independent.

Use $a,b$ a basis of $E$ and put $D=c\ell'_d-\epsilon d\ell'_c$. Then $DA=0$, $AD=(A c)\ell'_d$ has rank one, and
$$
 [I+A,I+D]=I+AD .
$$
Thus $H$ has a transvection $I+u f$ with singular $u\ne0$, $f(u)=0$ and $f\notin K\ell_u$.

We give the generation detail, since a single transvection along a polar functional would not suffice here. Put
$$
 R_u=\{v\in u^\perp\mid I+u\ell_v\in H\}.
$$
This additive group is invariant under the isometries in $H$ fixing $u$. It contains a vector outside $Ku$. Split off a hyperbolic pair starting with $u$, and write $W$ for its orthogonal complement. Our vector is $\alpha u+w$ with nonzero $w\in W$. Choose a singular $b\in W$ with $\ell_b(w)\ne0$. Choose a singular $a\in W$ independent of $b$ and orthogonal to $b,w$, by intersecting a maximal singular space with the two hyperplanes. Apply the root maps for $t a,b$ to our vector and subtract it. The differences give all $K a$ in $R_u$.

The commutator group of the isometries of $W$ is transitive on its singular lines in these dimensions. Here is one justification without any simplicity assumption. An isometry between two such lines extends by Witt's lemma on a small nondegenerate space containing them. Such a space of dimension at most four is obtained by adjoining partners to the radical of their span for the bilinear or Hermitian form. The ambient complement has room for a second orthogonal isometric copy, by the large Witt index. For the extension $h$ on the first copy, $h\oplus h^{-1}$ is a commutator of $h\oplus I$ with the swap. Thus all singular lines of $W$ lie in $R_u$, and $W\subseteq R_u$. Applying the root maps for $t u,b$ to a vector of $W$ paired nontrivially with $b$ and subtracting now gives $Ku$ as well.

We have proved $R_u=u^\perp$, giving every transvection along $Ku$. Conjugating by the same two-copy argument on $V$ gives all transvections on every singular line. In a basis of singular vectors these include all elementary matrices, proving the special linear containment.

## 3. Conclusion and stability under other conditions

In the special linear outcome Section 1 makes the entire determinant group available. Otherwise the form is carried up to scalar by every source automorphism, and one ordinary comparison, if it exists, transports it to the target. In odd orthogonal and unitary type the projection contains the full isometry group by Section 1. In even quadratic type the containing similitude group here is that of the polar form. These are precisely the alternatives of *Determinant comparison with a hidden classical form*. Only the proof chooses a reference transporter. Its tests recover the needed information by positive ordinary comparisons and allow the types to be unknown. This proves the theorem.

**Strengthening.** We may first impose further conditions by ordinary marks of polynomial size, provided every element of the commutator subgroup of the original system automorphism group still extends on the source. An example is a list of prescribed characters already realizable by ordinary marks with exactly the intended lifts. Use the enlarged length to decide the small-dimension case. In the large case the new projection $H_0$ contains $[H,H]$ and lies in $H$. We justify that the same tests still work.

* For a full linear group this follows by the extension step, since elementary transvections are commutators.
* Every required short isometry extends inside the commutator subgroup of the relevant full isometry group by the two-copy argument in Section 2. In even quadratic type we may need the derived group of that commutator subgroup. Use four disjoint isometric copies of the small space, increasing the constant threshold as necessary. The operation $h\oplus h^{-1}$ on the first two copies belongs to the first derived group. A three-cycle of copies fixing the first and moving the second belongs to that same derived group. Commuting these operations gives the identity on the first and $h$ or $h^{-1}$ on the second, as desired after relabeling and possibly replacing $h$ by its inverse.
* The only extra corrections used by the tests are an orthogonal reflection in odd characteristic and arbitrary norm-one determinants in unitary type. The alternating group on the selected axes and the special linear group on a hyperbolic half from Section 1 are perfect in these dimensions, hence still lift to the new system. Apply the same two extension arguments there. This yields all required corrections.

The upper similitude constraints persist since $H_0\le H$. Thus no joint independence of the original factors was assumed.

## 4. A bounded side of a tensor product

Suppose an input role is presented as $U\otimes W$ with the identification marked and factors distinguished on both sides. Put $a=\dim U$, $b=\dim W$. For factor actions $A,D$ the required value is
$$
 (\det A)^b(\det D)^a.
$$
For $a=O(\log L)$ split into the finitely many compatible determinant pairs. In each branch constrain $\det A$ by exterior powers, then use Section 3 to prescribe $\det D$ if the original projection on $W$ satisfies the containment promise. The top-line marks still allow every commutator. The positive disjunction over branches packs into one ordinary comparison by the guarded construction in the companion note.

Even without a promise on the large factor, only the image of $\det D$ modulo the subgroup killed by $a$ matters. In particular $q-1\mid a$ suffices to drop that factor completely. For $\gcd(a,q-1)=1$ a bounded visible factor alone affords no such economy. Indeed, to any comparison with a determinant on $W$ one may add a pointwise pinned $U$ and its named tensor product with $W$. Requiring determinant one there is exactly the original test. This last observation concerns marked products and makes no irreducibility claim.

Knowledge of the containment promise on one factor alone does not put simultaneous determinant conditions on three large factors within this theorem.
