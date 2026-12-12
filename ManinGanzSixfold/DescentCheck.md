# Classifying all companions in the three-character construction

*Research draft for independent review. This uses the untwisted geometry of [Infinitely many everywhere locally isomorphic smooth projective varieties, §§2–4](https://github.com/Dugongue/MathProofs/blob/fe1d721f30656cb310e44d90e80e78737e96fd42/ManinGanzCompanions/Companions.md), called the surface paper below. It needs neither a prescribed Picard number nor any conjectural arithmetic.*

## 1. Exact companion set

For a number field $k$ let $\mathcal S_k(X)$ be the set of $k$-isomorphism classes of varieties isomorphic to $X$ over every completion of $k$. Use the switch twist $V_a$ of the surface paper for three quadratic characters $\chi_1,\chi_2,\chi_3$ of the absolute Galois group of $k$. Allow trivial characters.

**Proposed theorem.** If each character is globally nontrivial and at every place at least one character becomes trivial, the map
$$
 \mathbb Z\longrightarrow\mathcal S_k(V_1),\qquad n\longmapsto [V_{2^n}]
$$
is a bijection. In all other cases $\mathcal S_k(V_1)$ is a singleton. In particular the triple $13,17,221$ over $\mathbb Q$ gives the first case.

This includes companions presented in arbitrary ways. In the infinite case they are all split by the same biquadratic extension, have points over $k$, and are mutually birational over $k$. These last two properties hold by the explicit representatives in the surface paper. For the extension assertion, three nonzero characters to $\mathbb Z/2$ trivial in at least one coordinate at every place must span dimension two. Indeed by Chebotarev the joint image cannot contain $(1,1,1)$. It has no identically zero coordinate, so it is exactly the even plane.

## 2. Projection of the isomorphism group

Write $P_a=\mathbb P_{W_a}(\mathcal E)$ for the untwisted projective bundle. We use the automorphism group on geometric points. Set
$$
 A=\langle \tau_1,\tau_2,\tau_3\rangle=C_2*C_2*C_2,\qquad j=\tau_1 .
$$
Let $\Lambda$ be the subgroup preserving the point zero on the second exceptional conic $D$. The action there is $t\mapsto\lambda(g)t$ with
$$
 \lambda\colon\Lambda\longrightarrow \{\pm 2^r:r\in\mathbb Z\},
 \qquad \lambda(j)=-1,\quad \lambda(\tau_3\tau_2)=2 .
$$
Define $\nu(g)$ by $|\lambda(g)|=2^{\nu(g)}$. In particular $\nu$ is onto $\mathbb Z$. The centralizer of $j$ in $\Lambda$ is $\langle j\rangle$ by free-product normal form.

The geometric argument of the surface paper gives the following quotient of $\operatorname{Aut}(P_a)$, independent of the nonzero rational parameter $a$.
$$
 B=\{(g_1,g_2,g_3)\in\Lambda^3\mid\textstyle\prod_i\lambda(g_i)=1\}
 \rtimes (\mathbb Z/2)^3 .
 \tag{1}
$$
Here an ordered action on the $i$-th pair is $(g_i,jg_i j)$. The $i$-th switch conjugates $g_i$ by $j$. First apply a permutation, then the ordered action. Every element of $B$ is rational and lifts to a rational automorphism of $P_a$ by bundle isomorphisms on the individual factors. The image is exact since every projective isomorphism descends to the base, where it preserves the coordinate span and all the pair marks. No group section of this projection is required.

There is a change of variables identifying $B$ with a subgroup of the direct product $\Lambda^3\times(\mathbb Z/2)^3$.
$$
 (g,\epsilon)\longmapsto (h,\epsilon),\qquad
 h_i=g_i j^{\epsilon_i},\qquad
 \prod_i\lambda(h_i)=(-1)^{\sum_i\epsilon_i}.
 \tag{2}
$$
Multiplicativity follows from the inner action in (1). In particular the pure switches in the descent datum have coordinates
$$
 b_0(\gamma)=\left((j^{\chi_i(\gamma)})_i,(\chi_i(\gamma))_i\right).
 \tag{3}
$$
A triple $(h_i)$ can be the first part of a conjugating element of $B$ exactly when $\sum_i\nu(h_i)=0$, since the bits can always supply the required parity.

## 3. From local classes to one integer

Let $Y$ be a companion of $V_1$. It is geometrically isomorphic to $P_1$. Indeed an isomorphism over an algebraic closure of one completion, after the switch twist is split, spreads to a finitely generated algebra over $\bar k$, together with its inverse. Specialization at a closed point supplies a geometric isomorphism over $\bar k$. Such an identification is defined over a finite extension of $k$.

The associated descent cocycle on $P_1$ projects to a continuous homomorphism $b$ to the discrete group $B$, since all projected actions are rational. Its image is finite. It is conjugate to (3) on each decomposition group by local isomorphism and the same geometric projection over the algebraic closure of the completion. Hence $b(\gamma)$ is conjugate to $b_0(\gamma)$ for each individual $\gamma$. To see this, take the finite Galois quotient through which both maps factor and realize each conjugacy class by an unramified Frobenius using the [Chebotarev density theorem](https://math.mit.edu/classes/18.785/2015fa/LectureNotes25.pdf#page=6).

In the coordinates (2), conjugacy preserves the switch bits and conjugates each $\Lambda$ component separately. The $i$-th component of $b$ therefore vanishes on $\ker\chi_i$ and, if the character is active, has a single nonidentity value conjugate to $j$ in $\Lambda$. Thus for some $h_i\in\Lambda$ we have
$$
 b(\gamma)=\left((h_i j^{\chi_i(\gamma)} h_i^{-1})_i,(\chi_i(\gamma))_i\right).
 \tag{4}
$$
These $h_i$ are individual conjugators and need not form an allowed triple in (2).

When every character is active, the simultaneous conjugacy invariant is
$$
 \delta(b)=\sum_i\nu(h_i).
$$
Indeed the individual choices are unique up to right multiplication by elements of $\langle j\rangle$, which have exponent zero. A global conjugator adds zero to the sum by (2). Conversely if two choices $h,h'$ have the same sum, the tuple $h_i'h_i^{-1}$ extends to an element of $B$ by (2) and gives a simultaneous conjugator. When one character is trivial its $h_i$ is completely free and can absorb any difference of sums. The same analysis applies on restriction to a decomposition group. Thus if all characters remain active at one place, local conjugacy forces $\delta=0$.

In the geometric identification $P_{2^n}\to P_1$ take the ordered action with first input $(\tau_3\tau_2)^{-n}$ in one pair and the identity in the other pairs, lifted rationally to the bundle. The product of the output multipliers is $2^{-n}$, as required. Transporting the descent switches through this identification gives (4) with exponent sum $-n$. This follows by conjugation in the ambient direct product of (2), where an ordered isomorphism between different bases is allowed to have multiplier product different from one. Thus every possible projected class is represented by a stated model. It remains to prove that the vertical automorphisms of the projective bundle introduce no further companions.

## 4. Vertical twists are trivial

Use the identification and global conjugator from §3, lifting the latter by §2, to regard $Y$ as a form of $P_{2^n}$ whose projected descent action is exactly the pure switches of (3). Here use $n=0$ in the singleton case. The pure switches lift linearly to $\mathcal E$ and preserve its distinguished trivial line and the complementary sum. They therefore give a descended vector bundle $\mathcal E'$ on the descended base $W'$ over $k$, with projectivization $V_{2^n}$. The difference of the two descent data defines a cocycle for the vertical automorphism group of this projectivization with its ordinary descended Galois action.

The geometric Picard group of $W'$ is torsion-free. Indeed over an algebraic closure the base is a smooth blowup of a product of K3 surfaces. One can use the blowup formula and the Picard group of a product with vanishing Picard varieties, or simple connectivity over $\mathbb C$ and the exponential sequence. A vertical automorphism of the projectivization identifies the vector bundle with its twist by a line bundle by the projective bundle formula. Taking determinants makes that line bundle torsion, hence trivial. The vertical group on geometric points is consequently
$$
 \overline{\mathcal A}^{\,\times}/\bar k^\times,\qquad
 \mathcal A=H^0(W',\operatorname{End}(\mathcal E')),\qquad
 \overline{\mathcal A}=\mathcal A\otimes_k\bar k .
$$
This uses projective bundle pushforward and the fact that the only global units on the geometric base are scalars.

Here the scalar quotient splits over $k$. Take the matrix entry on the distinguished trivial line. This is a unital algebra homomorphism $\mathcal A\to k$. To verify multiplicativity after base change, every composition from the trivial line through a different line summand and back vanishes. Otherwise a nonzero scalar composition would make the intervening line trivial. None of these other lines is trivial because the chosen classes come from nonzero orbits of lattice basis vectors and pullback is injective. The distinguished trivial summand occurs exactly once. Thus each vertical automorphism has a unique lift with this entry one, and this normalization respects products and Galois conjugation.

Finally a cocycle $a_\gamma$ of units in the geometric algebra is a coboundary. Give the algebra the semilinear vector-space action $v\mapsto a_\gamma\gamma(v)$. By vector-space Galois descent its invariant vectors form a $k$-form of the entire space. Invertibility is a nonempty open condition, so over the infinite field $k$ some invariant vector $v$ is a unit. Then $a_\gamma=v\gamma(v)^{-1}$. Applying this to the normalized lift and projecting back kills the original vertical cocycle. This proves exhaustiveness without any local-to-global theorem for Brauer classes.

Conversely the models listed in the infinite case are companions by the local single-pair construction of the surface paper. Distinct integers yield distinct global classes by §3, completing the classification.

## 5. An ordered version

The arithmetic calculation adapts to a three-factor model in which the entire geometric automorphism group is the ordered subgroup $\ker(\prod\lambda\colon\Lambda^3\to\mathbb Q^\times)$ and the descent datum directly uses $(j^{\chi_i})_i$, assuming $\sum_i\chi_i=0$. Omit the bits in (2). In comparing two triples of conjugators with equal exponent sum, the required product of multipliers may be minus one. Change one individual conjugator by right multiplication by $j$. This preserves its conjugation of $j$ and corrects the sign. The same classification holds whenever the powers-of-two representatives and their ordered geometric identifications exist as in §3. No vertical argument is then required. Extra permutations or other geometric automorphisms would require separate analysis.
