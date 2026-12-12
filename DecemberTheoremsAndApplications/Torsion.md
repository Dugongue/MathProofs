# Periods, torsion fields and reductions of abelian varieties

**Status.** Informal deductions from the statements of [OpenAI, The Mumford–Tate conjecture for abelian varieties, Theorem 1.1 and §6.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/paper.pdf). No independent certification or novelty claim is made. Over a number field, the input identifies the **connected** algebraic monodromy group at each prime with the scalar extension of the Mumford–Tate group. It also identifies the dimension of this group with the transcendence degree of the entries of the full degree-one de Rham–Betti comparison matrix over $\overline{\mathbb Q}$. Both assertions apply to products.

## Six uses of the conjecture

1. **Integral and adelic images.** [Anna Cadoret and Ben Moonen, Theorem A and Remark 2.6](https://webusers.imj-prg.fr/~anna.cadoret/IntegralAdelicMT.pdf) give a uniform bound in $\ell$ for the index in $\mathrm{MT}(A)(\mathbb Z_\ell)$ after one finite extension making the images land there. At almost all primes the image contains the commutator subgroup and all scalar units. Openness in the finite adelic group holds exactly under Hodge-maximality, meaning the Hodge morphism does not lift across a nontrivial isogeny onto the group. Bounded individual indices alone would not imply adelic openness.

2. **Growth of all torsion and of the field of a point.** [Samuel Le Fourn, Davide Lombardo and David Zywina, Theorems 1.1 and 1.6](https://arxiv.org/pdf/2208.02345) settle the Hindry–Ratazzi formula given this input. For nonzero $A/K$ decompose $A_{\mathbb C}\sim\prod_i B_i^{m_i}$ into pairwise nonisogenous simple factors and let $A_I=\prod_{i\in I}B_i^{m_i}$. The optimal exponent for total torsion, with arbitrary positive epsilon loss, is
$$
\gamma_A=\max_{I\ne\varnothing}\frac{2\dim A_I}{\dim\mathrm{MT}(A_I)}.
$$
Thus $\#A(L)_{\rm tors}\ll_{A,\epsilon}[L:K]^{\gamma_A+\epsilon}$ for finite $L/K$. For a point $P$ of exact order $n$, $[K(P):K]\gg_{A,\epsilon}n^{d-\epsilon}$ where $d$ is the minimum complex orbit dimension on nonzero vectors of $H_1(A(\mathbb C),\mathbb C)$ under the complex Mumford–Tate group. The distinction between all torsion and one point matters even for CM elliptic curves.

3. **Infinite torsion over another torsion field.** For absolutely simple $A$ and arbitrary $B$ over $K$, [Jeffrey Achter, Lian Duan and Xiyuan Wang, Theorem 4.10](https://arxiv.org/pdf/2305.19134) give an equivalence. The group $A(L(B_{\rm tors}))_{\rm tors}$ is infinite for some finite $L/K$ exactly when $\dim\mathrm{MT}(A\times B)=\dim\mathrm{MT}(B)$, equivalently when the two ranks agree. In that event for each fixed $\ell$ a finite extension suffices to obtain all $\ell$-power torsion of $A$ over the resulting torsion field of $B$. This extension may depend on $\ell$.

4. **A geometric Northcott theorem.** [Mark Kisin and Lucia Mocz, Theorem 2 and Corollary 2.4.15](https://people.math.harvard.edu/~kisin/dvifiles/northcott.pdf) give finiteness up to geometric isomorphism at bounded Faltings height within one geometric isogeny class, even as degrees of definition vary. For a $p$-divisible subgroup $H\subset A_{\overline K}[p^\infty]$, the heights of $A/H[p^n]$ tend to infinity unless $H$ descends to a finite extension. In the descent case there are only finitely many geometric isomorphism classes in the sequence.

5. **Splitting at primes.** Work over a field $K$ where monodromy is connected, enlarging the original number field if needed. Write $A\sim\prod_i A_i^{n_i}$ with distinct simple factors up to isogeny. Write $m_i^2$ for the dimension of $\operatorname{End}^0(A_i)$ over its center. [David Zywina, Theorems 1.2, 1.4, 1.5 and Corollary 1.3](https://arxiv.org/pdf/1111.0624) give a density-one set of places $v$ with
$$
A_v\sim\prod_i B_{i,v}^{m_i n_i},\qquad \dim B_{i,v}=\dim A_i/m_i,
$$
with the $B_{i,v}$ absolutely simple and pairwise nonisogenous over the residue field. For absolutely simple $A$, the density of simple reductions is one for commutative endomorphism algebra and zero otherwise. In this absolutely simple case, over any fixed finite extension of the splitting field of $\mathrm{MT}(A)$ in the author's sense, the splitting group of the Frobenius polynomial is the Weyl group at density one.

6. **Recovering groups from two reductions.** [David Zywina, Theorems 1.1, 1.6 and 1.12 and Remark 1.2](https://arxiv.org/pdf/2009.07441) also need independence of Frobenius conjugacy classes, a separate input supplied at odd residue characteristic by [Mark Kisin and Rong Zhou, Theorem 1.1](https://arxiv.org/pdf/2103.09945). Discard the places over 2. For almost every ordered pair of good primes splitting completely in the connectedness field, the two Frobenius polynomials determine the root datum with outer Galois action, the representation weights and multiplicities, the connected Sato–Tate group with its complex representation, and the centers and degrees over those centers of the geometric endomorphism algebra's simple factors. The density-zero exceptional set for the second prime can depend on the first. This does not identify a specific inner form from root data or prove equidistribution.

## A joint formula for division fields at different levels

Let $A_1,\ldots,A_r$ be abelian varieties over the same number field $K$. For each subset $S$ let $d(S)$ be the transcendence degree over $\overline{\mathbb Q}$ of all entries of their full degree-one period matrices for $i\in S$, with $d(\varnothing)=0$. For positive integers $n_i$ put
$$
S_{\ell,j}=\{i: \ell^j\mid n_i\},\qquad
D=\prod_{\ell}\ell^{\sum_{j\ge1} d(S_{\ell,j})},\qquad N=\prod_i n_i .
$$
There is a constant $C\ge1$ depending only on the fixed varieties and field such that
$$
 C^{-\omega(N)}D
 \le [K(A_1[n_1],\ldots,A_r[n_r]):K]
 \le C^{\omega(N)}D ,
$$
where $\omega$ counts distinct primes. In particular ranks of period fields determine the growth at all prime-power depths, including when different factors stop at different depths.

**Proof.** Put $G_S=\mathrm{MT}(\prod_{i\in S} A_i)$ and $G=G_{\{1,\dots,r\}}$. Product bases make the period matrix block diagonal, so $\dim G_S=d(S)$. The projection $G\to G_S$ is onto by minimality of the group containing the Hodge morphism, or by taking the image of the connected monodromy group. The induced map on Lie algebras is onto in characteristic zero.

Pass once to a finite extension where the torsion representations of the full product are independent across primes and land in the integral Mumford–Tate groups. This is possible by [Le Fourn, Lombardo and Zywina, Proposition 2.9](https://arxiv.org/pdf/2208.02345), applied after arranging connectedness. Finite base change alters any finite division field degree by a factor between the reciprocal of the extension degree and one. This fixed loss can be absorbed when $N>1$, and $N=1$ is immediate. By independence we can multiply local degrees. By Cadoret–Moonen the local image may be replaced for counting by $G(\mathbb Z_\ell)$ with a bounded factor per prime, since taking a quotient cannot increase an index.

Fix $\ell$ and put $e_i=v_\ell(n_i)$ and $S_j=\{i:e_i\ge j\}$. Use integral Betti lattices and their $\ell$-adic comparison. Outside a fixed finite set of primes the closures of the groups are smooth with connected reductive fibers and the projections on their integral Lie algebras are onto. Indeed these assertions hold generically and one can invert finitely many primes simultaneously for the finitely many subsets, clearing the denominators of linear right inverses. At depth one the projection of $G(\mathbb Z_\ell)$ to the active blocks has size comparable to $\ell^{d(S_1)}$ uniformly. For the upper bound use $\#G_{S_1}(\mathbb F_\ell)\asymp\ell^{d(S_1)}$. For the lower bound its image contains the reduction of the Galois image of the subproduct, of bounded index by Cadoret–Moonen and smooth lifting. The point-count estimate follows from Lang–Weil on the fixed smooth geometrically connected group models.

At a step from depth $j-1$ to $j\ge2$, previously stopped blocks require no new digits. Among elements trivial on the previously requested digits the new possibilities on the active blocks lie in the congruence kernel of $G_{S_j}$ from depth $j$ to $j-1$. This is its additive Lie algebra over $\mathbb F_\ell$, of size $\ell^{d(S_j)}$. All possibilities occur already from the full group's depth $j-1$ congruence subgroup by smooth lifting and surjectivity on Lie algebras. This proves the desired local count at good primes.

For each exceptional prime, take a sufficiently deep fixed congruence subgroup. In matrix logarithm coordinates this subgroup identifies with $\ell^h L$ for some fixed $h$, where $L=\operatorname{Lie}(G)(\mathbb Q_\ell)\cap\operatorname{End}(\bigoplus T_\ell A_i)$ is a lattice. Indeed exponential and logarithm are inverse charts near the identity of a characteristic-zero matrix group, and on sufficiently small integral matrix balls their series preserve congruences in both directions. The charts respect every block projection. Passing to this subgroup costs a fixed factor. Thus it suffices to count the image of the additive lattice modulo the specified block powers.

For clarity, let $L_S$ be the projection of $L$ to blocks in $S$, and $M_S$ its saturation in the ambient integral blocks. Both have rank $d(S)$. Truncating each requested depth to at least $h$ changes the predicted count by a bounded factor and imposes no extra distinction within the subgroup. Divide out $\ell^h$ and subtract $h$ from each of those depths. On every interval of $t$ consecutive digits with unchanged active set $S$, beginning after depth $b$, the previous kernel projects into $\ell^b M_S$ and contains the projection of $\ell^b L$. Therefore the number of new possibilities lies between $\ell^{t d(S)}/[M_S:L_S]$ and $\ell^{t d(S)}$. There are at most $r$ intervals. The total loss is bounded independently of the depths, as required. Multiplying proves the formula.

### Intersections and a period criterion

For two varieties $A,B$ write $a,b,c$ for the transcendence degrees of the two individual period fields and their compositum, and put $g=\gcd(m,n)$. Then
$$
 C^{-1-\omega(g)}g^{a+b-c}
 \le [K(A[m])\cap K(B[n]):K]
 \le C^{1+\omega(g)}g^{a+b-c}
$$
for a possibly larger constant. Indeed the two division fields are Galois, so the intersection degree is the product of degrees divided by the degree of the compositum. Over the independent base this ratio factors prime by prime. A prime occurring in only one level contributes exactly one. At a common prime the local degree estimates give exponent $(a+b-c)\min(v_\ell(m),v_\ell(n))$. Returning to the original field costs a fixed factor by applying base change to the three degrees separately.

Finally, when $A$ is absolutely simple, item 3 says that potential infinite torsion over the torsion field of $B$ is equivalent to $c=b$, hence to the entries of the full period matrix of $A$ being algebraic over the period field of $B$. Equivalently, for one fixed prime $\ell$ the relative degrees
$$
[K(A[\ell^k],B[\ell^k]):K(B[\ell^k])]
$$
are bounded as $k$ grows. The joint formula makes them comparable to $\ell^{k(c-b)}$, so one prime here can equally be replaced by each prime separately. No uniform finite extension trivializing every prime at once has been inferred.
