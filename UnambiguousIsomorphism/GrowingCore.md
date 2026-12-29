# Unambiguous tensor comparison with a growing defining-characteristic core

The represented augmentation ideal gives a short search for a normal subgroup even when a group has many abstract generators. In the defining-characteristic core criterion of *Unambiguous tensor isomorphism and stabilizer certificates*, Theorem 3, the two dimension bounds are constant. Here both may increase. The main change is to cut a proposed group by several linear characters at once, using the unknown true group's action on its own graded space to prove that some cut survives.

Let $k=\mathbb F_q$ be fixed, of characteristic $p$. Use explicit tensor comparison on named spaces, allowing dual and repeated slots, with a fixed bound on arity. Simultaneous prescribed products of determinant powers are permitted. Take the sum $V$ of the named spaces, with the actions on duals induced. The input length $n$ includes the dimensions in unary. Write $H$ for the source stabilizer with the homogeneous determinant conditions and $Q=O_p(H)$ for its largest normal $p$-subgroup. For a $p$-subgroup $P$ put
$$
J_P=\operatorname{span}_k\{g-I:g\in P\}\subseteq\operatorname{End}_k(V),\quad
D_P=J_P/J_P^2,\quad E_P=V/J_P V.
$$

**Theorem.** Fix polynomial-time computable nonnegative integer bounds $d,r,c$ depending on $n$. Assume on isomorphic inputs that
$$
\dim D_Q\le d,\qquad \dim E_Q\le r,\qquad
\nu_p([H:Q])\le c.
$$
There is a verifier with exactly one accepting word on such positives and none on any negative, of cost
$$
n^{O(1)}q^{O(d^2+r^2+(d+1)c)}.
$$
In particular the promised comparison belongs to PromiseUP when $d^2+r^2+(d+1)c=O(\log n)$. The verifier needs no group, flag or order as part of the input. Under the same bounds for both homogeneous groups even on negatives, the exact number of comparisons has one verified transcript, including at zero.

One may always take
$$
c=[k : \mathbb F_p]\left(\binom d2+\binom r2\right).
$$
Thus $d,r=O((\log n)^{1/3})$ suffice, and for bounded $d$ one may take $r=O(\sqrt{\log n})$. The result concerns ordinary as well as special-linear comparison. We make no claim that all tensors satisfy these promises.

## Flags and normalizers

A finite $p$-group is simultaneously unitriangular in characteristic $p$. For instance orbit counting on vectors gives a nonzero common fixed vector in every nonzero module, and induction passes to its quotient. Thus $J_P$ is a nilpotent algebra. Its span can be computed by closing generator differences under products and linear span. Positive words suffice by finiteness.

Write $F_P$ for the descending flags given on each named space $V_a$ by $J_P^iV_a$, with the same level indices and zeros after termination. Write $U(F)$ for the group preserving each named space and acting identically on every grade of the supplied flags. Then $P\le U(F_P)$. In particular
$$
H\cap U(F_Q)=Q
$$
since the left side is a normal $p$-subgroup of $H$. For any $P\le H$ with $P=H\cap U(F_P)$, one has
$$
L_P=H\cap\operatorname{Stab}(F_P)=N_H(P).
$$
A flag stabilizer normalizes its strict kernel, and a normalizer carries the intrinsic flags to themselves.

Set $E_i=J_P^iV/J_P^{i+1}V$, so $E_0=E_P$. The multiplication maps $D_P\otimes E_i\to E_{i+1}$ are well-defined surjections. The normalizer acts by conjugation on $D_P$ and in the natural way on $E_0$. These actions determine all the graded actions by the surjections. Elements of $P$ act identically on $E_0$ and, by multiplication modulo $J_P^2$, on $D_P$. For a saturated $P$, meaning $P=H\cap U(F_P)$, this gives an injection
$$
L_P/P\hookrightarrow \mathrm{GL}(D_P)\times\mathrm{GL}(E_P).
$$
Taking $P=Q$ and using the order formula for the general linear groups proves the asserted automatic bound on $c$.

For clarity, the following flag operations give the needed effective bounds.

* With the maps on every grade fixed, decide comparison and find the homogeneous strict kernel in polynomial time. Choose a block lift of the grade maps, pull back the target, and use $U(F)$ for the remaining changes. Determinants are already fixed. In a splitting of the flags give primal grades their filtration degrees and dual grades the opposite degrees. The difference from identity of an element of $U(F)$ raises total degree on every tensor, also for repeated slots. Work in increasing total degree. If $aP'$ is the coset already matching the lower degrees of the source $x$ to the target $y$, then $P'$ preserves that source prefix. In the next degree the component of $gx-x$ is additive on $P'$ because $g$ acts identically on the leading degree of any difference with lower components zero. Test the corresponding component of $a^{-1}y-x$ in the prime-field span of the generator images. On success multiply $a$ by a word with the desired image and replace $P'$ by the kernel. The first step starts with elementary strict shears on the named spaces and the identity representative.
* For saturated $P$ within the dimension bounds, enumerate the at most $q^{d^2+r^2}$ pairs of invertible maps on $D_P,E_P$. Propagate by the surjections, checking well-definedness, invertibility and preservation of named spaces. Deduplicate the resulting graded tuples and retain only the realizable ones by the previous test. This gives exactly the multiplication table of $L_P/P$ and hence $|L_P|$. An extraneous initial pair never creates a false tuple because the last check requires an actual lift. The same enumeration works between two such systems for maps carrying one core to the other, by using the multiplication maps on the two sides. In the final comparison the cores are intrinsic, so every genuine comparison is included.

### Group calculations in strict triangular groups

Here are details of the polynomial group operations used above and below. In a common triangular basis order the strictly triangular entries by increasing distance from the diagonal, then by position and prime-field coordinate. On elements with earlier coordinates zero the current coordinate adds under multiplication and is invariant under conjugation by the whole unitriangular group.

Keep a normalized pivot element for each occupied leading coordinate. Cancel leading coordinates by powers of existing pivots. Insert a normalized nonidentity remainder whenever a new leading position occurs. This preserves the generated subgroup, since normalization takes a power prime to $p$. Sift powers of exponent $p$ of the pivots and their commutators as well, repeating after insertions. At completion each suffix of the pivot list generates a subgroup normalized by earlier elements, since the commutators sift using strictly later positions. Each pivot contributes index $p$ over the following suffix by the power test and the leading coordinate. This gives membership and order. For normal closure under specified ambient generators, sift conjugates as well. There are only polynomially many insertions.

For an additive homomorphism to a prime-field vector space given on generators, its kernel is the normal closure of generator commutators, generator $p$th powers and the words obtained from a basis of the linear dependencies of the images. Indeed the resulting quotient is elementary abelian with exactly the required linear relations. This proves the claimed kernel operation. All subgroups below a guessed strict kernel can use its same triangular basis.

## Searching inside an overgroup by simultaneous cuts

Suppose momentarily that $Q\le K\le H$ with $K$ a $p$-group and $[K:Q]\le p^c$. We can list subgroups of $K$ including $Q$ within
$$
n^{O(1)}q^{O((d+1)c)}
$$
operations without knowing $Q$. The size bound holds even on an arbitrary starting $p$-group given in triangular coordinates.

At a node $P\le K$ with $[K:P]=p^a$, list $P$ itself and put $b=c-a$. Stop if $b=0$. For each proper $k$-subspace $R\subset D_P$ of dimension at most $d$ and codimension $u\le b$, form the kernel of
$$
P\longrightarrow D_P/R,\qquad g\longmapsto (g-I)+J_P^2+R.
$$
Here $R$ is read after passing to $D_P$. The map is additive since the product term lies in $J_P^2$. Compute its rank $h$ over $\mathbb F_p$ and continue on the kernel only if $h\le b$, with remaining budget $b-h$. The image spans $D_P/R$ over $k$, so $h\ge u$. These tests require only linear algebra and the preceding kernel operation.

**Survival.** Suppose $Q<P$ at a node on the desired path. Since $Q$ is normal, $P$ preserves the flags $F_Q$. It acts nontrivially on the direct sum of their grades, for otherwise $P\le H\cap U(F_Q)=Q$. Thus the image $I$ of $J_P$ on that graded module is a nonzero nilpotent algebra. The image of $J_Q$ vanishes. As $I/I^2\ne0$, the image
$$
R=(J_Q+J_P^2)/J_P^2
$$
is a proper subspace of $D_P$. Its dimension is at most $d$ since $J_Q^2\subseteq J_P^2$. For this choice the kernel contains $Q$ and is proper in $P$, so $u\le h\le\log_p[P:Q]\le b$. Some child therefore keeps the true group. Induction gives its occurrence in the list.

**Cost.** For each $u$ there are at most $4q^{du}$ candidates. Indeed a space of dimension $v+u$ has at most $q^{uv}\prod_{j=1}^v(1-q^{-j})^{-1}$ subspaces of dimension $v$. The product in the denominator exceeds $1/4$, as follows by separating the first two terms and using $\prod_{j\ge3}(1-2^{-j})\ge 1-\sum_{j\ge3}2^{-j}$. Only $v\le d$ is allowed. Reduced row echelon forms list the spaces with polynomial work per candidate. For a node of budget $b$, count an attempted child rejected by its rank as a leaf. A bound of $2q^{(d+4)b}$ on the total nodes follows by induction since
$$
\sum_{u\ge1}4q^{du}q^{-(d+4)u}\le 4/15.
$$
The number of dimensions to examine is at most the dimension of the matrix algebra even if the numerical budgets are large. The search does not need a bound on the abstract minimum generator number of $K$.

## Forcing one flag and one comparison transcript

Guess a flag on each named space using the unique echelon descriptions and fixed padding to $\dim V+1$ levels. Compute $K=H\cap U(F)$ by the strict flag procedure. Require $F=F_K$ and the two dimension bounds on $K$. Form $L=L_K$ and its quotient table. Require $O_p(L/K)=1$. This takes polynomial time in the table length by checking for each nonidentity element whether the subgroup generated by its conjugates has $p$-power order. Thus $O_p(L)=K$.

We must have $Q\le K$. Otherwise the finite $p$-group $QK$ has $N_{QK}(K)>K$. For example the count of $K$-fixed cosets on $QK/K$ is divisible by $p$ and includes the identity coset. Yet
$$
N_{QK}(K)=(Q\cap L)K=K
$$
because $Q\cap L$ is a normal $p$-subgroup of $L$. This proves the inclusion.

Run the simultaneous cuts search inside $K$. For each listed $P$ satisfying the dimension bounds, test saturation by comparing the orders of $P$ and $H\cap U(F_P)$, since containment is automatic. For each saturated such $P$ require $|L_P|\le |L|$. On promised positives the bound on $c$ implies $[K:Q]\le p^c$, so the list contains $Q$. Its test forces $|H|\le |L|$, hence $H=L$ and $K=Q$. Conversely the intrinsic flag of $Q$ passes every check.

Repeat on the target with its homogeneous determinant conditions. On a positive the homogeneous groups are conjugate and the flags forced on both sides. Test all distinct propagated graded tuples for the desired comparison and accept exactly if at least one succeeds. None of these tuples or their lifts is guessed. Each successful tuple contributes $|Q|$ comparisons. On any negative an actual comparison is impossible, so even flags that pass the other checks cannot lead to acceptance. Under the two-sided hypotheses the two flags are forced also on negatives and the resulting count is zero. This proves the theorem.

## Growing parameters

For $m\ge5$ put $G=(\mathbb Z/p^{m^2}\mathbb Z)^m$. Take the two permutation spaces on $G$ and on its $m$ standard generators, each with coordinatewise multiplication. Include the bilinear map on the generator space times the group space sending $(e_j,e_x)$ to $e_{x+g_j}$ on basis vectors. Algebra automorphisms of each coordinate algebra permute its primitive idempotents. Hence the isomorphism equation for this extra map forces the permutation of $G$ to be a translation followed by the same coordinate permutation as on the generators. Conversely all such maps occur. Thus $H=G\rtimes S_m$ and $Q=G$ because $S_m$ has trivial $p$-core for $m\ge5$.

The regular summand realizes the group algebra, which is a truncated polynomial algebra on $m$ generators with each variable killed at power $p^{m^2}$. This follows by taking the differences of the standard generators from the identity and comparing dimensions. The generator space is trivial for $G$. Consequently $\dim D_Q=m$, $\dim E_Q=m+1$, and $\nu_p([H:Q])=\nu_p(m!)$ is unbounded. The input length has logarithm of order $m^3$. Thus these systems fit the new bounds with both dimensions increasing.
