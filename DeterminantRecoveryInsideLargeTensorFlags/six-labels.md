# Recovering transporter characters inside large canonical flag jumps

Work over $k=\mathbb F_3$. The input is a pair of trilinear forms in given bases. The output is the entire set of determinant triples of ordinary transporters, including detection of emptiness. The determinant of a dual map has the same sign.

The weighted compression flags of *Optimal two-mode compression and ordinary decision queries* can have a single jump of full dimension. We refine their use in two ways. Inside a jump we take simple factors of an equal-slope matrix tuple, retaining their coefficient vectors in the **third** mode. We then restrict the tensor and repeat, allowing the choice of third mode to change. Only the original forms are used for isomorphism queries. Thus coincidences between factors or failure to lift a graded isomorphism require no assumption.

## Statement of the test

Start with the three full spaces as tails. Fix a positive budget $b$. As long as their restricted form is nonzero, do the following for all choices of modes $U,V,L$ among the current tails.

1. Form the labeled matrix space $B_z:U\to V^*$ for $z\in L$ by contraction. Compute the positive finite slope pieces and their simple factors as described below. A factor consists of a family $C_z:X\to Y$, linear in the original label $z$.
2. Put $e=\dim\langle C_z:z\in L\rangle$. If $e\le b$, retain the entire coefficient space in $L^*$, the annihilator of $\ker(z\mapsto C_z)$. Otherwise if $\dim X+\dim Y\le b$, retain the set of vectors
$$
z\longmapsto y^*(C_z x),\qquad x\in X,\quad y^*\in Y^*.
$$
Ignore other factors. In both cases the retained set has at most $3^b$ elements and spans the coefficient space.
3. For each mode replace its tail by the common kernel of all retained vectors on that mode. Use the old tails throughout the round. Stop with failure of the budget if nothing shrinks.

**Theorem.** When this process reaches a zero restricted form, the full determinant set is recoverable with $3^b\operatorname{poly}(N)$ ordinary three-tensor decision queries of polynomial size and $3^b\operatorname{poly}(N)$ time outside the oracle, where $N$ is input length. It suffices that the process succeeds on one input. No restriction is put on the dimensions of the original jumps, the multiplicities of the simple factors, the number of rounds, or the remaining tail dimensions.

The least successful budget can be found by trying successive integers up to the largest mode dimension. For that final bound every nonzero restriction is detected, as proved below. In particular a logarithmic successful budget gives a polynomial-time reduction. We do not assert such a bound for all inputs.

## Intrinsic simple factors at a jump

For $P\le U$ let $Y_P=\sum_z B_z P$. Take the largest maximizer of $t\dim P-\dim Y_P$ at each positive rational weight $t$. Maximizers are closed under sums and intersections by submodularity of image dimension. The largest ones are nested: comparing maximizers at two weights with their intersection at the lower weight and sum at the higher weight forces inclusion. Breakpoints are ratios of dimension differences, so there are polynomially many candidates of polynomially bounded numerator and denominator.

For completeness, at weight $a/c$ form a space of block matrices with $Mc$ block rows and $Ma+1$ block columns, with $M=1+\dim U$ and independent entries from the matrix space in each block. For any domain subspace let $P$ be the sum of its coordinate projections. The image span is the full product of $Mc$ copies of $Y_P$. Enlarging the subspace to the product of $Ma+1$ copies of $P$ therefore only helps deficiency. The resulting objective is $M(a\dim P-c\dim Y_P)+\dim P$. Thus a maximum shrunk subspace gives the desired unique largest maximizer. Pad rectangular spaces by zero rows or columns, discarding added kernel coordinates afterward. We use [Ivanyos, Qiao and Subrahmanyam, Corollary 1.7](https://arxiv.org/pdf/1512.03531) for deterministic polynomial-time maximum shrunk subspaces and full-rank blow-ups over the fixed field.

At a jump from $P_0$ to $P_1$ at $t=a/c>0$, both spaces maximize at that weight by continuity. The induced tuple from $X=P_1/P_0$ to $Y=Y_{P_1}/Y_{P_0}$ satisfies
$$
c\dim Y=a\dim X,\qquad c\dim B(R)\ge a\dim R\quad(R\le X),
$$
where $B(R)$ denotes the span under the induced tuple. The inequality follows by testing the preimage of $R$ against $P_0$. For sufficiently small positive weights the maximizer is the common kernel, and for sufficiently large weights it is the whole domain. Hence there is at least one positive jump for every nonzero tuple.

A tight subspace is an $R$ with equality. It defines the subtuple on $(R,B(R))$. The quotient has the same inequality by the preimage argument. In particular every nonzero successive factor of a maximal tight chain has a nonzero tuple. We detail why its list up to isomorphism and order is intrinsic and computable even when there is no invertible original contraction.

Form the square matrix space of $c$ by $a$ blocks from the induced tuple, independently chosen. The inequality and the coordinate-projection argument show it has no positive deficiency. By the full-rank blow-up theorem obtain an invertible matrix $D$ with $c d$ by $a d$ blocks for polynomially bounded $d$. Let $\mathcal A$ be the algebra generated by $D^{-1}B$ for all block matrices $B$ in this enlarged space. Its invariant subspaces are **exactly**
$$
R^{\oplus ad}\qquad (R\text{ tight}).
$$
Indeed if $Z$ is invariant and $R$ is the sum of its coordinate projections, then
$$
ad\dim R\ge\dim Z=\dim DZ\ge cd\dim B(R)\ge ad\dim R.
$$
Here $DZ$ contains the entire image span, and equality forces both the product form and tightness. Conversely for tight $R$ the invertible $D$ maps that product onto $B(R)^{\oplus cd}$ by dimension, giving invariance.

A composition series is available by ordinary finite algebra methods over the fixed field: compute the algebra by linear closure, filter by radical powers and split each semisimple layer into simple modules using matrix units in the quotient, taking successive preimages. See [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). The chain corresponds precisely to a maximal tight chain. By Jordan–Hölder its module factors are unique up to permutation and isomorphism. To see why this suffices for the **labeled tuples**, a module isomorphism $F$ between two chain factors yields a target isomorphism $G=D_2 F D_1^{-1}$ using the induced invertible blow-up maps. Then $G B_1=B_2 F$ for every matching enlarged block matrix. The single-block tests force $G,F$ block diagonal: off-diagonal blocks vanish by spanning of tuple images and zero common kernel, respectively. These two properties hold on every positive tight factor by the inequality and dimension equality. Taking any one row and column now gives an invertible intertwiner pair for the two original factor tuples with every label fixed.

The same $D$ compares all chains, even chains obtained using different algorithms, since every maximal tight chain works for this $D$. Transport along a change of label basis carries tight chains to tight chains. Hence the union of the retained vector sets is intrinsic, with no need for canonical factor bases. This proves the validity of the recursion. Every successful round strictly lowers total dimension.

## Recovering maps without choosing a matching of factors

Use an initial ordinary decision to reject inequivalent tensors. Thus the two filtrations have matching dimensions and all the vector sets correspond. In dual mode spaces the decreasing tails give increasing flags of annihilators. Each successive step has an explicit spanning set of at most $3^b\operatorname{poly}(N)$ vectors **in the quotient by the preceding step**, given by the retained lists. Even a step of very large dimension is permitted. Take bases in the steps from these lists and choose lifts. The objective is the full projected transporter on the three final quotients by the tails, equivalently on their dual annihilators.

Use the original forms with linear maps and vector pins. Quotient pins are implemented by the two quotient surjections, with a common ordered list of vector images in the quotients. To pin an ordered list, use its vectors as columns of a map from a space fixed pointwise by its first basis vector and shift. Thus all earlier exact pins and one additional quotient comparison require only a constant number of tensors of order at most three. Apply [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). Dual spaces can be linked by evaluation. These are queries about actual original transporters.

Proceed in flag order. For the next vector, try the retained target list modulo the preceding step. After a successful trial find its coefficients along a basis of that step one at a time, pinning its class modulo the span of still unknown directions. Previously identified images determine the target subspace for each query. When only the last directions are unknown the candidate class includes all previously determined coefficients. There are three choices per coefficient. This finds one full projected transporter.

For generators of the source projection, use the corresponding point stabilizer chain. At each vector first fix its class modulo the preceding step and then successively refine to an exact vector, as above. Each orbit of the new class has size at most the list length or three, respectively. Process backwards starting from the identity projection. Given the deeper stabilizer, compute the current orbit by traversal and test feasible images outside it with the preceding pins retained. On success complete the projected map by the same search and adjoin it. When no extension exists outside the orbit, equality follows since the point stabilizer is already present. Each strict enlargement doubles the order at least, so the total number of completions is polynomial by the order bound for the product of the ambient general linear groups. At a partial vector the strongest class pin subsumes the previous ones. Thus the cost is linear in the largest list size up to polynomial factors.

Finally the remaining triple of tails has zero product. Apply the fixed-quotient linearization and translation theorem of the companion note *Determinant recovery at bounded three-sided slice rank* to the first projected transporter, the projected generators and the identity projection. Only its polynomial-time **fixed quotient** part is used, even for arbitrarily large quotients. It returns signs above each prescribed projection. Take one sign triple per generator together with the sign image of the identity fiber and translate the generated subgroup by one sign triple above the initial transporter. This is exactly the answer because any projected group element is a word in the projected generators. There is no enumeration of all possible quotient maps.

## Example where the previous flag cost is maximal

Take $R=k[t]/(t^n)$ and the symmetric form given by the coefficient of $t^{n-1}$ in $xyz$. Every ordered pair admits an invertible contraction, by taking the third argument one. Thus the old weighted flags jump from zero directly to full dimension at weight one for all pairs.

Even using only the third mode for the repeated restriction, budget one suffices. Suppose its current tail is $t^jR$, with $j<n$. The common kernel in the first mode is $t^{n-j}R$, and identifying the second dual with $R$ by the perfect coefficient pairing gives image $t^jR$. On the quotient and image the maps are multiplication by $z/t^j$ modulo $t^{n-j}$, including the identity. This gives a single positive slope one, with a tight chain by powers of $t$. Every simple factor reads just the coefficient of $t^j$ in $z$, so the next tail is $t^{j+1}R$. The rule allowing just one chosen label mode is also valid: make this fixed choice on both inputs, keeping the other tails unchanged, and apply the same proof. For the simultaneous rule, if all three tails are $t^jR$, the same calculation uses length $n-3j$ when positive, and otherwise the restriction is zero. Thus neither large slope jumps nor repeated isomorphic factors force a large budget.

The general case remains open. A nonzero restriction with no small visible factor in any of the three label choices stops this particular recursion.

## A faster bound for three-sided slice rank with ordinary decisions

For the larger slice rank $s$ of the two inputs, the companion note gives the bound $3^{O((1+s)^4)}\operatorname{poly}(N)$ without an oracle. With ordinary decisions the full determinant coset is recoverable in
$$
3^{O((1+s)^3)}\operatorname{poly}(N)
$$
time outside the oracle, with at most that many queries of polynomial size. In particular this gives a reduction at slice rank $O((\log N)^{1/3})$. This argument does not use the simple-factor budget.

Use the intrinsic low-rank spans of the companion note. In its block matrix search the two head sizes are at most $d+s$ where $d=2s+2s^2$. Do not enumerate the unrestricted corner $C$. Enumerate only the spaces $D,E$ of dimensions summing to at most $s$, by spanning lists of length at most $s$ on each head. For each choice also enumerate a space of dimension at most $s-\dim D-\dim E$ in the first head modulo $D$. Require the column space of the induced corner modulo $D,E$ to be contained there. This is linear in the searched vector, as are the two other containments. It realizes precisely the projected rank condition by ranging over all spanning lists. The companion proof's monotonicity argument therefore still applies. These choices cost $3^{O(s(d+s))}$ per coset, with at most $3^d$ cosets. The other preliminary searches and dimension checks fit the same claimed bound.

Once the canonical tails are found, use the basis and stabilizer procedure above on the three quotients, taking their entire sets of vectors as candidate lists. This costs only $3^d\operatorname{poly}(N)$ queries and time outside the oracle. Apply the same polynomial fixed-quotient procedure for the signs. Increasing trial bounds work as in the companion note, since a successful trial supplies actual canonical tails even if the guessed bound is small.

To distinguish the three-sided result from the two-sided parameter, take three blocks in each mode, one scalar and two $n$-dimensional spaces. Sum the three terms obtained by using the scalar in each mode against a perfect pairing of dedicated blocks in the other two. Each large block occurs in just one term. The form is concise and slice rank at most three. For any selected pair of modes the contraction by the remaining scalar has rank $n$, forcing two-sided compression cost at least $n$ by the rank bound for a matrix vanishing on a product of subspaces.

## An explicit stop for the simple-factor rule

For $K=\mathbb F_{3^n}$ take $\operatorname{Tr}_{K/k}(xyz)$. For any choice of label mode every nonzero vector in the source of the matrix space has full image span under all labels, by field division and trace nondegeneracy. The only positive jump is at one and there is no proper nonzero tight subspace. The entire tuple is one simple factor with coefficient dimension $n$. Thus all budgets below $n$ fail in the first round. This is an obstruction to the stated rule only. Field multiplication has other recognition and determinant methods.
