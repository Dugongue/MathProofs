# Deterministic completion from an irreducible subgroup

Let $V=\mathbb F_p^d$, $n=p^d>1$, and let $f$ be an explicit Boolean table on $V$. Write
$$
                K=\{g\in\mathrm{GL}(V): f(gv)=f(v)\text{ for all }v\}.
$$

**Theorem.** Given generators of any irreducible $J\le K$, recover generators and the order of $K$ deterministically in polynomial time in $n$ and the input length. Given two such inputs over the same space one can compute the entire coset of linear comparisons or report emptiness. No compatibility of the two supplied subgroups is necessary.

## 1. The enlargement problem

We will either find an element of $K$ outside $J$ or establish equality. If $J<K$, choose **in the proof** an intermediate $X\le K$ in which $J$ is maximal proper. It is irreducible. Use a maximum-length $X$-permuted system
$$
            V=W_1\oplus\cdots\oplus W_t,\quad e=d/t,\quad N=p^e,\quad n=N^t .
$$
Its local groups $L_i=X_{\{W_i\}}^{W_i}$ are linearly primitive. These need not be local groups of $K$. On this system $J$ is transitive on summands and its local images are irreducible, by transporting subspaces as in [SmallOrder](SmallOrder.md).

List **all** systems of $J$ by SmallOrder, Theorem 1. The selected one occurs. On each use elements of $J$ to identify every summand with the first, using the identity at that position. All local maps of $X$ then belong to $L=L_1$, since closing up by the two transports gives an element fixing that summand. Thus $J\le X\le L^t\rtimes S_t$. Write $A$ for the known first local image of $J$. Use the fixed sufficiently large $c_0$ of [Wide](Wide.md).

Every trial is deterministic. Test every proposed enlargement for invertibility, table preservation and nonmembership in $J$. For a whole transporter of preserving maps given by a representative and generators of its right group, test the representative and its products with those generators. By closure this checks containment and yields an actual map on failure. Coverage modulo right multiplication by a subgroup of $J$ is sufficient. Run subsidiary lists with their proved polynomial caps, skipping failed trials. This allows spurious systems and models. The required trials are within the caps. All uses of graph preservation below refer to Boolean difference tables and use only equality of table entries under linear maps.

## 2. Small local groups

Suppose $|L|\le N^{c_0}$. We will include the actual $L$ in a polynomial list of groups on the first summand. For each listed group run [Monomial, Sections 1–2](Monomial.md), allowing one group element per source position and all position permutations. The independent choices cost at most $N^{tc_0}$ and the permutations are handled by a hypergraph on $O(t\log N)$ vertices. For the correct group this covers $X$.

If $t\ge\log_2(e+1)$, Monomial, Section 4 supplies the list. A fixed nonzero vector has spanning orbit under a list of $O(\log(e+1))$ elements of $A$. Trying their images in a primitive model of $L$ and one vector image costs $N^{O(\log(e+1))}=n^{O(1)}$.

Suppose $t<\log_2(e+1)$. Here we use maximality. Enumerate all models $L_*$ for $L$ up to conjugation by [Small, Section 3](../GraphPrimePowerActions/Small.md). For each choose $U,S$ as in [Quotients](Quotients.md). The cyclic $U$ generates a field by homogeneity of restriction in a primitive linear group. The trivial subgroup generates the prime field. For the proof choose $u$ with $uLu^{-1}=L_*$ and apply that same change on every aligned summand. Denote the resulting groups by $J_*,X_*$. Put
$$
               Y=X_* U^t,\qquad M=J_* U^t .
$$
The group $U^t$ is normal in the ambient wreath product. Thus $M$ is either $Y$ or maximal proper in $Y$. Indeed any intermediate group containing $M$ is the product of its intersection with $X_*$ and $U^t$, and this intersection contains $J_*$.

Quotients lists $Y,M$ without knowing $u$. Its second assertion supplies the structure of the first local group $M_1$ required in [Maps](Maps.md), since $|B_1\times\cdots\times B_h|^h\le |T|^{h^2}$. Also
$$
                     M_1=(uAu^{-1})U
$$
since $U^t$ fixes all positions. In the original coordinates $U'=u^{-1}Uu$ is cyclic, normalized by $A$, and generates a field. Enumerate all such possibilities by [FactorSets](FactorSets.md), in time polynomial in $N+|A|$, skipping the small local test if $|A|>N^{c_0}$. For each trial use Maps to find every linear conjugator from $M_1$ to $AU'$, requiring irreducibility and equal orders. For the correct choice these include $u^{-1}$. Conjugate $L_*$ by each resulting map to obtain the desired list. The group $A$ need not be linearly primitive and no small index for $A$ in $L$ was assumed.


## 3. Large local groups

Suppose $|L|>N^{c_0}$. Use the quasisimple $D_i$ of Wide, Section 1, with
$$
                  X_0=X\cap\prod_i D_i,\qquad B=X_0',\qquad
                  [X:X_0]\le t!n^5.
$$
The $D_i$ are carried into one another by the $J$-transports. They act on repeated natural modules as in [Large](../GraphPrimePowerActions/Large.md).

**Central projections.** If $X_0$ fails to project onto each $D_i$, [Wide, Theorem C](Wide.md) covers $X$ by direct tests. Its hypotheses use the hidden overgroup $X$, the known $J$ and the chosen system. In particular $X$ need not be the full group. This case matters when the large simple action comes from a point stabilizer on positions.

**Full projections.** The simultaneous rank test of Wide, Section 1 forces $B\le J$ unless it exposes an enlargement. It suffices to supply the natural coordinates for the first summand and transport them by $J$. There are three cases.

* If $t\ge e$, try all bases on the first summand for all allowed field and multiplicity parameters, as in Wide, Section 3. There are at most $p^{e^2}\le n$ bases.
* If $t<e$ and $|J|\le n^{c_1+7}$, where $c_1$ is from [Residuals](Residuals.md), use FactorSets on the known irreducible $A$. This costs polynomial time in $n$ even if $|A|$ exceeds a fixed power of $N$. Its list includes $\operatorname{End}_{D_1}(W_1)$, a simple unital algebra normalized by $L$, hence by $A$.
* If $t<e$ and $|J|>n^{c_1+7}$, then $t!\le n$ and $J\cap X_0$ is normal of index at most $n^6$ in $J$. Apply Residuals, Lemma 2, with $u=6$. Some listed $T$ lies in $J\cap X_0$ and has commutant dimension at most $d$ on $V$. Try each listed $T$ preserving all summands setwise. The local commutant $\operatorname{End}_T(W_1)$ embeds by extension by zero into the global one, so has at most $n$ elements. For the required $T$ it contains $\operatorname{End}_{D_1}(W_1)$. List the simple unital algebras generated by pairs of its elements. The desired one occurs since every full matrix algebra over a finite field has two prime-field algebra generators, as in Large, Section 2.

In the last two cases use matrix units and a basis of the first diagonal image as in Large, Section 2. This identifies the copies of one natural module, up to choices which preserve the rank test. Only **one** algebra need be tried at a time. There is no product of $t$ lists each polynomial in $n$.

Once $B\le J$, extraction from $J$ on the selected system gives $B$ itself by Wide, Section 1. Apply the strip comparison of Wide, Section 4 in self-comparison. The group $X$ permutes the summands and normalizes $B$, so the tests cover it modulo $B\le J$. This detects a proper enlargement in the last case as well.

## 4. Iteration and comparison

Adjoin a found element and repeat with the resulting irreducible subgroup. Each strict enlargement at least doubles the order and $|\mathrm{GL}_d(p)|\le p^{d^2}$, so only polynomially many iterations are needed. Compress generators by permutation group algorithms. By the enlargement claim the final group is exactly $K$.

To compare two recovered groups use every pair of maximum systems with matched parameters. A linear comparison conjugates the groups and takes a maximum system to a maximum system. In the small local case one can list every first local conjugator by [Small, Section 4](../GraphPrimePowerActions/Small.md). Align the remaining summands by the respective group transports. Relative to a fixed first local conjugator every other component differs from it by an element of the target local group. Indeed arrange that first positions match by a target symmetry, then close up the two transports and the comparison with its inverse. The independent local lists and unrestricted position comparisons of Monomial suffice.

In the large local case use Wide, Section 4 on projecting systems and Theorem C on central systems. On a projecting system the extracted product is known since the whole group has been recovered. In all cases check returned comparisons directly. If one succeeds it and the full source group give the entire comparison coset. Otherwise the coset is empty. This proves the theorem. $\square$
