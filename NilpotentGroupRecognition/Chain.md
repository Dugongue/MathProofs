# A prime-index chain for nonabelian actions

We give a third option in [Theorem 2](Hall.md). It uses prime-order quotients, so its arithmetic hypotheses involve only primes even for nonabelian Sylow subgroups of large exponent. The [abelian character argument](Frequency.md) can have a smaller variable count when the acting group is abelian.

## Statement

Work with the normalizer hypotheses and the dimension filter of Theorem 2. Fix one possible prime $q\notin\pi$ with nonempty set $\Delta_q$ of retained dimensions. Let $U_q$ be the union of $H$-orbits passing the individual divisibility filter for at least one retained dimension. Including extra orbits, up to the whole vertex set, is harmless.

**Option 3.** Choose $p\in\pi$ and its Sylow subgroup $P$ in $H$. Require

$$
                    p\nmid|\mathrm{GL}_d(q)|\qquad(d\in\Delta_q).
$$

Fix a chain $1=P_0\lhd P_1\lhd\cdots\lhd P_s=P$ with each index $p$. On the $P_{i-1}$-orbits of vertices of $U_q$, a generator of $P_i/P_{i-1}$ acts with cycles of lengths one and $p$. Let $c_i$ count the cycles of length $p$. Define

$$
             L_i=\left\lfloor c_i\,\max_{d\in\Delta_q,\ d\ge2}\frac{d}{q^d}\right\rfloor ,
$$

taking an empty maximum as zero. For each $i$ with $L_i>0$ require that the powers of $q$ modulo $p$ contain an arithmetic progression of length $2^{L_i}$ with nonzero step modulo $p$. In particular $q$ primitive modulo $p$ and $2^{L_i}<p$ suffice.

**Theorem.** With this option available separately for each prime in addition to the two options of Theorem 2, the conclusion $K=H$ still holds.

For a polynomial test take a deterministic chain. For example, descend by taking the kernel of a nonzero functional on the current group's Frattini quotient until reaching the identity, then reverse the list. Compute the quotient by generator commutators and $p$th powers with normal closure and permutation membership, as in [the graded construction](Graded.md). For a hyperplane lift its basis and include the Frattini subgroup. Choose bases by fixed generator order. One may try polynomially many deterministic chains and all eligible primes. No chain is guessed as part of the proof word. The progression test can fail immediately if the length exceeds $p-1$, and otherwise enumerates at most $p(p-1)$ possible starts and steps. All primes in question are at most $n$.

## Compatible translations

Suppose a proper table survives and let $R$ be the elementary abelian normal subgroup from [the proof](Hall.md#extracting-a-normal-complement). The only case to treat is that its characteristic $q$ uses option 3. For each active $R$-orbit $B$, write $D_B$ for its action kernel and

$$
                       W_B=D_B^\perp\le R^* .
$$

Then $B$ is a torsor for $W_B^*$, and $\dim W_B\in\Delta_q$. Retain just the distinct inclusion-maximal spaces $W$ in this family. On them consider assignments $u_W\in W^*$ that agree on all pairwise intersections. They form a nonzero $P$-module $A$ over $\mathbb F_q$, since restriction of elements of $R$ gives such assignments and the action of $R$ is faithful. The group $P$ acts by conjugation on $R$ and by the associated dual actions and permutations on this system.

These assignments give graph automorphisms. An omitted space receives its value by restriction from any maximal container. This is independent of the choice and compatible on all pairs. Any two compatible functionals extend to their sum of domains and then to $R^*$, so one element of $R$ realizes both translations. The resulting permutations preserve all colors and edges. The construction embeds $A$ in $K$ and respects the action of $P$. In particular $A^P=0$ because $C_K(P)\le H$ and $q\notin\pi$.

The stabilizer in $P$ of any occurring space $W$ acts trivially on it by the general linear group condition. Choose coordinates once per $P$-orbit of spaces and transport them by $P$. In these coordinates $P$ just permutes the entries. If a maximal space is a line, it meets every other maximal space in zero. A nonzero assignment transported on its $P$-orbit and zero elsewhere gives a fixed vector. Consequently every retained space has dimension at least two.

## Counting moving variables

Choose the first $i$ for which $A^{P_i}=0$ and put $B_0=P_{i-1}$ and $B_1=P_i$. Thus $A^{B_0}\ne0$. The $B_0$-invariance identifies variables within each $B_0$-orbit of maximal spaces. A generator $g$ of $B_1/B_0$ permutes these variables in cycles of lengths one and $p$. Over an algebraic closure of $\mathbb F_q$ there is a nonzero eigenvector for this action on $A^{B_0}$ with primitive $p$th root eigenvalue, since $g^p$ acts trivially, $p\ne q$ and the fixed subspace is zero. Extending the field preserves all these linear dimensions.

Set the variables at the fixed positions of $g$ to zero, as required for this eigenvector. For each moving cycle retain one vector variable of dimension $d$ and express successive variables as $T^j$ times that variable for $0\le j<p$. At a suitable primitive root $\zeta$ (using the inverse eigenvalue if required) this represents the eigenvector. Denote by $D$ the total number of scalar variables retained.

A moving cycle of spaces of dimension $d$ uses at least $q^d$ distinct moving cycles counted in $c_i$. Indeed pick a maximal space $W$ there and one $R$-orbit of vertices giving $W$. Its $q^d$ vertices have distinct $B_1$-orbits. An element taking one of them to another stabilizes the fibre and acts there by a translation, since its linear part is trivial. A permutation of $p$-power order cannot act there by a nonzero translation of order $q$. Each of these $B_1$-orbits projects onto the $B_1$-orbit of $W$ by the equivariant map from an active vertex to its space. Thus it splits into $p$ different $B_0$-orbits, as its image already does. Different moving cycles of spaces have disjoint preimages. All these vertices lie in $U_q$. This proves

$$
                        1\le D\le L_i .
$$

## The determinant

Write the intersection agreements in scalar coordinates after the substitution. Each row is a sum of at most two constant rows multiplied by powers of $T$, one from each endpoint. At $T=1$ the system has zero kernel since any solution gives a $B_1$-fixed assignment. Some $D$ rows therefore have determinant $f(T)$ with $f(1)\ne0$. Yet $f(\zeta)=0$. By row multilinearity $f$ has at most $2^D$ terms. Combine exponents modulo $p$, omitting zero coefficients. The result still has nonzero value at one and vanishes at all $\zeta^{q^j}$ by Frobenius.

If $k$ terms survive, take $k$ consecutive positions of the assumed progression among the powers of $q$, with start $a$ and nonzero step $b$ modulo $p$. Evaluation at the corresponding roots gives the Vandermonde system with columns

$$
                   \zeta^{ae}(1,\zeta^{be},\ldots,\zeta^{(k-1)be})^{\mathsf T}
$$

for distinct surviving exponents $e$ modulo $p$. It is nonsingular. This contradicts the existence of nonzero coefficients, and proves the theorem.

The bound is local to each step in the subgroup chain. A vertex orbit fixed at that step consumes no variable budget. The subgroup $R$, its fibres and the eigenvector enter only in the soundness proof. None is supplied to the verifier.
