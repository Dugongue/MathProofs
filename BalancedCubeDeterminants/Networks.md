# A common degeneration and a determinant test on balanced cubes

Work over $K=\mathbf F_4$, with $\bar a=a^2$. In *One determinant on a balanced cube with a binary presentation*, one is promised a unitary presentation over $\mathbf F_2$, trivial second and third determinants on every unitary comparison to the conjugate, and actual special unitary descent whenever special unitary comparison to the conjugate holds. The question is whether the first determinant can also be one. The odd side length is divisible by three. We show an obstruction affecting all the outputs in the construction of that problem, and a polynomial-time sufficient test on the promise. Neither result settles the unrestricted reduction.

## 1. A simultaneous degeneration for the tensor and its dual

Use *Balanced special unitary comparison over the four-element field* and *A balanced embedding commuting with conjugation*. At any fixed input format, write $B(T)$ for the completed cube, allowing any payload $T$, including zero. Regard
$$
 Z(T)=(B(T),\overline{B(T)})
$$
as a vector and a covector on the tensor product of the three mode spaces. On the second entry use inverse transposes. Over $K$ this agrees with conjugating a unitary action. Over the algebraic closure take the two spaces as independent, with this algebraic action. We make no claim that conjugation is the same as inverse transpose on the general linear group.

**Proposition.** One cocharacter in the product of the three special linear groups takes every $Z(T)$ to $Z(0)$ in the limit. Thus every invariant polynomial of this algebraic group, of arbitrary degree, has the same value on all these inputs. Every polynomial relative invariant for the three general linear groups with any nonzero determinant exponent vanishes there.

**Proof.** First work before the constant unitary changes of bases in the conjugation-compatible construction. The payload in each $H_i$ lies on the totally isotropic half $U_i$. Its conjugate in the dual lies on the annihilator of $U_i$, since $\bar U_i$ has half dimension and $\bar u^t v=0$ on $U_i$. Choose any complement to $U_i$. Act on $H_i$ by $g_i(t)$ with weights $1,-1$ on the half and its complement, respectively. Act on each of its nine copies $K_{i,l}$ by $g_i(t)^{-t}$, where the superscript means inverse transpose. All other actions are identity. These special linear maps fix the background since the copy couplings are identity tensors. The dual background is fixed as well. On both payloads the weight is three. Conjugating these actions by the constant basis changes proves the assertion in the indicated coordinates. Polynomial invariants agree by evaluating the polynomial identity on the punctured line and then at zero.

At zero the same copy rule allows arbitrary $g_i\in\operatorname{GL}(H_i)$ and still fixes both entries. If $a_i=\det g_i$, the three determinants are $a_i a_{i-1}^{-9}$ in cyclic order. The exponent matrix has determinant $1-9^3\ne0$ over the integers, so no nonzero character vanishes on this torus in additive character notation. Equivalently every nontrivial determinant character is different from one at some point of the torus. A corresponding relative invariant is zero at $Z(0)$ and therefore zero everywhere on the family. $\square$

In particular the positive and negative promised examples from Section 4 of the single-cube construction can be taken with identical values of **all** these invariants. They have the same initial formats and character choices. Even after applying special linear changes independently to the entries of a list of such pairs, the list has the same common degeneration, by first undoing those changes. This argument concerns algebraic invariants of the vector and covector. It does not cover all functions invariant only on the finite unitary group, nor ranks or isomorphism tests on nonclosed orbits.

## 2. Networks with open ends

There is a direct statement about the **actual entries** of tensors obtained by contraction, without passing to scalar invariants. Use copies of the two entries of $Z(T)$, pairing vector and covector indices of the same mode. Allow arbitrary disconnected diagrams, identities and permutations. In the expansion as a sum of tensors, every nonzero term using $p$ payload vertices needs at least $3p$ open ends. Thus all outputs with fewer than three open ends are independent of $T$. More generally an output with $h$ ends is of degree at most $\lfloor h/3\rfloor$ in the two payloads viewed separately as formal inputs supported on the indicated halves.

Indeed all cocharacter weights at the ends are among $-1,0,1$. A term using $p$ payloads has weight $3p$ by equivariance of every contraction, so must vanish if $3p>h$. The three-end bound is sharp by the original tensor itself. One may take linear combinations and perform any further processing of the low-end outputs without distinguishing the two examples. In particular closing matrix outputs under composition, adjoints, invariant subspace calculations or spectral tests alone cannot recover the missing determinant on this family.


## 3. Determinants from filtered algebra actions

Suppose an explicit unital algebra $A\subseteq\operatorname{End}_K(V)$ on the first mode is carried to $\bar A$ by every unitary comparison to the conjugate. For example use
$$
 A_{12}(B)=\{x:(x\otimes I\otimes I)B=(I\otimes y\otimes I)B
                      \text{ for some }y\}.
$$
Products move to the other slot in reverse order. This algebra is found by linear equations.

For $J$ the radical use standard module coordinates
$$
 A/J=\prod_j M_{d_j}(E_j),\qquad
 J^aV/J^{a+1}V=\bigoplus_j (E_j^{d_j})^{\oplus m_{aj}}
$$
over finite field extensions $E_j/K$, from $a=0$ until termination. Assume for every occurring factor
$$
 3\mid d_j,\qquad 3\mid\sum_a m_{aj}.
 \tag{1}
$$

**Theorem.** Under (1) the single-cube problem is decidable deterministically in polynomial time. Take $P$ with columns lifted bases of these layers in standard module coordinates, expanding each factor using a common field basis for its copies. The first determinant coset is precisely
$$
 \{\overline{\det P}/\det P\}=\{\det P\}.
$$

**Proof.** Use conjugate columns $\bar P$ at the target with conjugated field structure constants. Every comparison respects the radical filtration and induces a single isomorphism on the semisimple quotients. Permutations of matching blocks have determinant one in characteristic two. Each field isomorphism on corresponding centers contributes a basis determinant repeated $d_jm_{aj}$ times on a layer, hence contributes one even in different field models.

After these identifications the map of matrix factors is conjugation by $L_j\in\operatorname{GL}_{d_j}(E_j)$, the same on every layer. Indeed the images of matrix units give a basis by transferring a nonzero vector from the first diagonal image along the first column. Removing this action leaves maps commuting with matrix units, hence multiplicity matrices $M_{aj}$ over $E_j$. The combined contribution is
$$
 N_{E_j/K}(\det L_j)^{\sum_a m_{aj}}
 \prod_a N_{E_j/K}(\det M_{aj})^{d_j}=1 .
$$
Only the sum of multiplicities over layers is needed. The full determinant is the product on the layers. Returning to the original bases proves the formula since the promise supplies a comparison and $\bar z=z^2$.

Use the constructive finite-algebra decomposition cited in *Exact determinant profiles from semisimple derivation envelopes*, Section 2, from Ivanyos and Qiao, Theorem 18, in fixed characteristic. In each layer find a basis over each center in the first diagonal matrix unit image by greedy independence, transfer by the other matrix units, expand by a field basis and lift by linear solves. No common field model or actual transporter is required. $\square$

## 4. An unbounded hidden factor with arbitrary residual tensors

Let $D$ be **any** balanced cube of odd side $r$. Group corresponding modes in $D\otimes C_m$, where
$$
 C_m=\sum_{a,b,c=1}^m e_{ab}\otimes e_{bc}\otimes e_{ca},
 \qquad m\text{ an odd multiple of three}.
$$
Allow unknown unitary basis changes. The result has odd side $rm^2$ divisible by three and is balanced since the flattening rows of $C_m$ have disjoint supports of odd size and Gram matrices tensor. The test using $A_{12}$ applies on every promised input of this form, without the factorization or $m$.

For concise tensors the first projection of two-slot adjoints is identified via action on the tensor with the intersection of the two single-slot endomorphism images. On a grouped product each image is the tensor product of the corresponding images. The intersection of $U\otimes W$ and $U'\otimes W'$ equals $(U\cap U')\otimes(W\cap W')$ by adapted bases. Hence the first projection algebra is exactly the tensor product of the two first projection algebras, including multiplication.

For $C_m$ contract the third mode to fix $c,a$. Equality on $\sum_b e_{ab}\otimes e_{bc}$ forces the first operator to preserve every row $a$ and the second every column $c$. Their matrices there are transposes for every pair $a,c$ and hence constant on their respective lists. Conversely these operations work. Thus the first algebra is the full matrix algebra on $b$ acting with multiplicity $m$.

The algebra for the product is therefore $A_{12}(D)\otimes M_m(K)$. Its radical is the original radical tensored with the matrix algebra, since this ideal is nilpotent with semisimple quotient. Each matrix degree $d_j$ and each layer multiplicity $m_{aj}$ are multiplied by $m$. This proves (1) without restrictions on the residual algebra or its radical. Cyclic order gives the assertion on all three modes.

For genuine promised examples take binary balanced $D$ of odd side. The binary product has all unitary automorphism determinants trivial by the calculation in Section 3 applied with the identity comparison. Apply any unitary basis changes whose second and third determinants are one. A binary presentation exists by construction, and every comparison to the conjugate has first determinant the conjugate first basis determinant divided by the original one, and second and third determinants one. If the first determinant is also one then the original basis changes are special and may be undone. Thus both answers occur on the promise.
