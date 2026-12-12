# A normal form for every companion of the explicit sixfold

*Research draft for independent review. Use the second equation of [the explicit model, §6](GeoCheck.md) and the notation of [the sixfold paper](Sixfold.md). No classification of automorphisms of an arbitrary K3 surface is assumed.*

## 1. Statement

Let $E/\mathbb Q$ be the field fixed by the kernel of the Galois action on the geometric divisor lattice of $S$. Put $F=\mathbb Q(\sqrt{13},\sqrt{17})$ and let $\chi$ be the ordered triple of characters of $13,17,221$. The fields $E$ and $F$ are disjoint by good reduction. Write
$$
 A=\operatorname{Aut}_{\overline{\mathbb Q}}(S,D,0,\infty),
 \qquad f(t)=\lambda(f)t\quad(t\in D).
$$
Here the two points are fixed individually. Write $\Gamma_L$ for the absolute Galois group of a number field $L$ in the chosen algebraic closure.

**Proposed theorem.** Every companion of $X_1$ over $\mathbb Q$ can be obtained as follows.

* Choose three quadratic characters $\psi_i$ with $\psi_i-\chi_i$ factoring through $\operatorname{Gal}(E/\mathbb Q)$. There are only finitely many such triples.
* Choose $a\in\lambda(A)$ satisfying $\gamma(a)=(-1)^{\sum_i\psi_i(\gamma)}a$. In particular $a\in E^\times$ and $a^2\in\mathbb Q^\times$.
* Descend $W_a$ by $J_\psi(\gamma)=(j^{\psi_i(\gamma)})_i$ multiplying ordinary Galois action. Denote the result by $X_{a,\psi}$. Keep the parameters satisfying the local test of §4.

Two retained parameters give the same rational isomorphism class exactly when the ordered triples coincide and the scales agree up to sign. Every companion has a rational point, has exactly four rational automorphisms and becomes isomorphic to $X_1$ over $EF$.

For each triple that occurs, the companion classes form one free transitive orbit under **the same** subgroup of $\mathbb Q^\times/\{\pm1\}$, containing the powers of two. In particular shifting $a$ to $2a$ gives a free action of $\mathbb Z$ on the entire companion set. Restriction to $E$ has finite fibres. Over $E$ the companion set of $(X_1)_E$ itself is in bijection with $\lambda(A)/\{\pm1\}$.

The theorem leaves open the computation of $\lambda(A)$ and which triples pass the local test. In particular we do not deduce that the powers of two exhaust the rational companions of this sixfold.

## 2. A centralizer of order two

We claim that for $f\in A$, commutation of $f^*$ with $j^*$ on the divisor lattice implies $f\in\{1,j\}$. By the invariant plane argument of [the sixfold paper, §3](Sixfold.md), $f$ permutes the two rays of the ruling pencils $H_2,H_3$. The classes are primitive and the pencils complete by [the explicit model, §5](GeoCheck.md). Hence $f$ induces an automorphism on the double projection base, preserving its branch curve and the origin.

At the origin the branch tangent cone has two lines $y+z=0$ and $y+2z=0$. They correspond to the two marked points on $D$, since the fixed points of $j$ on the tangent conic have $x=0$ and the map on directions is $[x:y:z]\mapsto[y:z]$. This direction map is intrinsic to the projection. The pullback of the base maximal ideal on the resolution is generated near $D$ by a local exceptional parameter, since $y,z$ have no common zero as directions there. Thus the induced base differential fixes each line individually. An invertible antidiagonal differential would act on $y/z$ by $u\mapsto c/u$, which cannot fix both $-1$ and $-2$. The base map therefore preserves each ruling, and its two derivatives at zero are equal.

Put $b=221$. The branch polynomial up to a constant in finite coordinates is
$$
 P=(1+by+y^2+z^2+223y^2z^2)
 (y^2+3yz+2z^2+by^2z+y^2z^2)
 -b^2(z^2+yz/11)^2/4 .
$$
Indeed this is the discriminant up to a scalar of the quadratic in $x$, homogenized in the base to degree $(4,4)$. It cuts the branch divisor with multiplicity one along every component by normality of the finite double cover, or by smoothness off the node.

On the two axes the polynomials are $y^2(1+by+y^2)$ and $z^2(2+(2-b^2/4)z^2)$. In the respective reciprocal coordinates the base maps are affine with the same slope. Each must preserve a pair of distinct roots. Thus either both maps are identity or they both interchange the roots. In the latter case the maps in the original coordinates are
$$
 y\longmapsto -y/(1+by),\qquad z\longmapsto -z.
$$
But $(1+by)^4 P(-y/(1+by),-z)$ has the same quadratic term as $P$ and coefficient $5b$ at $y^2z$, whereas $P$ has coefficient $4b$. The transformed section cannot be proportional to $P$. Thus the base map is identity, and the quadratic function field extension leaves only $1,j$. This proves the claim.

In particular $C_A(j)=\langle j\rangle$, and the divisor action on $A$ is faithful since $j^*\ne1$. Consequently $\Gamma_E$ acts trivially on $A$, and $\lambda(A)\subset E^\times$. The same geometric group is obtained after any algebraically closed field extension in characteristic zero. For instance the automorphism scheme is locally of finite type by the graph construction and has zero tangent spaces by vanishing of vector fields, so all geometric points already occur over the original algebraic closure.

## 3. Recovering the three characters

Set $P_0=A^3\rtimes\mathfrak S_3$ and let $\mu$ be the product of the three multipliers, a homomorphism invariant under permutations and equivariant for the field action. By recovery of the centers in [the sixfold paper, §4](Sixfold.md), all geometric isomorphisms $W_a\to W_{a'}$ are precisely the elements $p\in P_0$ with $\mu(p)=a'/a$. Necessity was proved there. Conversely any such product and permutation matches both centers and lifts uniquely to the blowup. Thus $\operatorname{Aut}(W_1)=\ker\mu$.

A companion $Y$ is geometrically isomorphic to $W_1$ by specializing an isomorphism and inverse from an algebraic closure of one completion to $\overline{\mathbb Q}$ over a finitely generated algebra. Choose such an identification, so its descent datum is a continuous cocycle $b_\gamma\in\ker\mu$. It has finite image by discreteness and compactness. Locally this cocycle is equivalent to $J_\chi$ by the companion hypothesis.

On $\Gamma_E$ the cocycle is an ordinary homomorphism, since this subgroup acts trivially on $P_0$. Each $b_\gamma$ for $\gamma\in\Gamma_E$ is conjugate to $J_\chi(\gamma)$ by an element of $\ker\mu$. Indeed use local comparison after extension to $E$ and Chebotarev on a finite quotient of $\Gamma_E$ carrying both homomorphisms. In particular $b$ on this subgroup factors through $\operatorname{Gal}(EF/E)$, and each nonidentity element of this four-group has precisely two nonidentity components, both conjugate in $A$ to $j$.

Each projection of this four-group to $A$ can be nontrivial on zero, two or three of its three nonidentity elements. The total count is six. The possibility $(3,3,0)$ up to permutation is excluded since it would embed a four-group in $A$ containing a conjugate of $j$, contrary to §2. Hence the counts are $(2,2,2)$. The three kernels are distinct since each nonidentity element has exactly one identity component. We may therefore choose a single $p\in P_0$ reordering the factors and conjugating the three images so that
$$
 b'_\gamma=p b_\gamma\,{}^\gamma p^{-1}=J_\chi(\gamma)
 \qquad(\gamma\in\Gamma_E).
$$
Here $p$ need not preserve the original center. It changes the model from $W_1$ to $W_a$ with $a=\mu(p)$.

For arbitrary $\gamma\in\Gamma_{\mathbb Q}$ and $\delta\in\Gamma_E$, the cocycle identity and triviality of the $\Gamma_E$ action on $P_0$ give
$$
 b'_\gamma J_\chi(\delta)(b'_\gamma)^{-1}
   = b'_{\gamma\delta\gamma^{-1}}=J_\chi(\delta).
$$
Indeed $J_\chi(\delta)$ is rational and the characters are invariant under conjugation. In $P_0$ the centralizer of this entire four-group is $\langle j\rangle^3$. Distinct characters exclude permutations, and §2 gives the coordinate centralizers. Its elements are rational. Thus $b'=J_\psi$ for an ordered triple of characters as asserted. Taking multipliers gives $\mu(b'_\gamma)=a/\gamma(a)$, which is exactly the sign condition of §1. Conversely this condition makes the indicated descent effective, by twisting the product first and descending its two stable centers.

Any rational isomorphism between two such normalized models again centralizes $J_\chi(\Gamma_E)$ by restriction. It is therefore a triple of powers of $j$, hence rational on the geometric product. The full equivariance equation forces equality of the two triples of characters, and the multiplier is a sign. Both signs occur, and the four even triples give precisely the automorphisms of any one model. The point $(\infty,\infty,\infty)$ always descends. Over $EF$ all the signs disappear and $a$ is a multiplier of an $E$-defined element of $A$, giving a comparison in one factor.

## 4. Local test and the group of scales

Fix at each place a decomposition subgroup $\Gamma_v$ and let $T_v(\psi)$ consist of the $p\in P_0$ satisfying
$$
 p J_\chi(\gamma)=J_\psi(\gamma)\,{}^\gamma p
 \qquad(\gamma\in\Gamma_v).
$$
This is a test on the marked surface factors and a permutation. The exact local condition on the scale is
$$
 a\in\mu(T_v(\psi))\qquad\text{for every }v.
$$
Indeed the multiplier is exactly the condition to match the moving center. If one acceptable scale $a_0$ exists, every $T_v(\psi)$ is a left coset of the form $p_v T_v(\chi)$ with $\mu(p_v)=a_0$, by composition. Thus all acceptable scales for this triple form $a_0 H$, where
$$
 H=\bigcap_v\mu(T_v(\chi))\ \subset\ \lambda(A).
$$
Each element of $H$ is fixed by every decomposition subgroup by taking multipliers. It belongs to $E$ and is therefore rational by Chebotarev. This also ensures that multiplication by $H$ preserves the sign condition. Both signs lie in $H$. At every place an inactive coordinate allows $h$ on that factor, so $2\in H$. This proves the common group and free action assertions.

Over $E$ itself the same four-group argument applies directly, with no further Galois action on $A$. All normalized characters are the original ones. Every $a\in\lambda(A)$ is now admissible since an element realizing it is defined over $E$ and at each completion can be applied on an inactive coordinate. Two scales still give the same class exactly up to sign. Restriction from $\mathbb Q$ to $E$ thus forgets only the choice among finitely many triples, proving the finite fibre assertion.
