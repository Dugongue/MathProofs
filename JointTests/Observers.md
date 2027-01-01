# All finite-witness observation rules inside one factorial extension fibre

Assume [Kennedy's construction](https://hexagonmath.org/pdf/2612.06411v1) and use the [normal retraction](../SingleTests/Retraction.md) and [two states in its residual corner](../SingleTests/Fibre.md). Write $U$ for the infinite tensor product of qubit matrix algebras.

**Theorem.** There is a fixed inclusion $P\subset Q$ of simple unital nuclear C*-algebras of density continuum with intermediate algebras $Q_S$ for all $S\subseteq\mathbb N$, increasing in $S$, $Q_\varnothing=P$, $Q_{\mathbb N}=Q$. There is a fixed factorial state $s$ on $P$ with a unique factorial extension to each $Q_S$.

Choose countably many quantum registers $U_j=U$. For each $j$ prescribe an arbitrary increasing family $\mathcal A_j$ of subsets of $\mathbb N$, containing the full set, excluding the empty set, and satisfying
$$
 S\in\mathcal A_j\ \Longrightarrow\ \text{some finite }D\subseteq S\text{ belongs to }\mathcal A_j.
$$
Put $J(S)=\{j:S\in\mathcal A_j\}$. There is one weak-star continuous affine isometric embedding of the states of $\bigotimes_j U_j$ in the extensions of $s$ with all three properties below.

* On restriction to $Q_S$ the distance between any two encoded states is **exactly** the norm distance of their joint marginals on $\bigotimes_{j\in J(S)}U_j$, even for entangled inputs.
* That entire marginal has a simultaneous homomorphic readout. At every matrix level the construction works for unital completely positive maps, with equality also of completely bounded distances.
* For every nonempty $S$ each encoded state on $Q_S$ has diffuse GNS center and is at distance two from the unique factorial extension there. This includes observers receiving no register at all.

The finite-witness condition is exact for this system. In particular every increasing rule on finitely many observers occurs, and arbitrarily many such rules coexist in the same encoding.

## The fixed algebras

The two cited arguments give $A\subset B$, a projection $p\in B$, states $t_0,t_1$ on $B$ agreeing on $A$ in a factorial state $t$, with $t_i(p)=i$. A central projection $b\in B^{**}$ is killed by every factor representation and has $t_i(b)=i$. Here $t_0$ is factorial. Tensor products retain the uniqueness of factor extensions by the retraction theorem.

Assign countably many bit positions to each observer, reserving infinitely many as unused positions. At all positions put $A$ in $P$, upgrading precisely the positions of observers in $S$ to $B$ in $Q_S$. In every algebra also include $U_*=\bigotimes_j U_j$ as a common tensor factor. Use the spatial unital products, with state $s$ given by $t$ at each position and the product trace on $U_*$. The simple nuclear and factorial product assertions and the unique factorial extensions follow as in the cited fibre proof, with unchanged coordinates allowed. The reserved positions ensure strictness of each upgrade by the two states.

On $Q$ apply $x\mapsto(t_0(x),t_1(x))$ at each bit position and retain $U_*$. This gives a unital completely positive map
$$
 E:Q\longrightarrow C(K,U_*)
$$
for the space $K$ of all bit strings. Its homomorphic section $i$ uses the projections $p$. On $Q_S$ the output depends only on bits belonging to $S$ and the functions of just these bits have their section inside $Q_S$. This follows on finite tensors and then by continuity.

## Correlated bits and recovery

For each qubit of each register draw two independent fair bits as a key. Draw independently across qubits and registers. For each finite minimal witness $D$ of its register and each key bit, put a uniform random list of bits of parity that key bit at separate positions, one per member of $D$. Conditional on the keys all lists are independent. A singleton list simply holds its key bit. Use independent fair bits at all spare positions. There are only countably many required slots, and the construction defines a probability measure $\nu$ on $K$. The same key is repeated in parity form across all its witnesses.

Any observer set containing a witness can recover the key by a continuous function. For the other registers its entire observed bit string is independent of their keys. Indeed in each parity list a proper sublist has uniform law independent of the parity. Conditional independence proves the assertion for all finite cylinders and then for the generated sigma field. In particular the hidden keys are jointly independent of the visible bits and of the recovered keys.

Let $\alpha_k$ act on each qubit by conjugation by $X^a Z^b$ for its two key bits, using the exchange and sign matrices. Choose one witness per register to define the keys on all strings, including those outside the support. This gives point-norm continuity by approximation. Put
$$
 R(x)=\int_K \alpha_k^{-1}\big(E(x)(k)\big)\,d\nu(k).
$$
For $x\in Q_S$ the integral belongs to $U_{J(S)}=\bigotimes_{j\in J(S)}U_j$, with identities elsewhere. Indeed averaging each independent hidden key sends its qubit to normalized trace times identity, as seen on matrix units. On $P$ this gives $s(x)1$.

For each $j\in J(S)$ instead choose a witness contained in $S$. Use these local keys to define $\alpha_k^S$ on the recovered registers. Then
$$
 L_S(u)=i(k\mapsto\alpha_k^S(u))\in Q_S,\qquad R L_S(u)=u .
$$
The second equality follows from agreement of the parity readings almost surely. The choices of readout may depend on $S$, while $R$ is fixed. Encoding by precomposition with $R$ now proves the distance formulas in both directions by complete contractivity. Precomposition with $L_S$ is the readout. Weak-star continuity holds pointwise on the algebra.

## Diffuse center and the converse

Fix a nonempty $S$ and a member of it. In any encoded state its reserved upgraded positions have the independent product of $(t_0+t_1)/2$, since these bits enter no key. The copies $b_i$ of $b$ at these positions are central in $Q_S^{**}$. Every factor representation kills them since its restriction to any tensor coordinate generates a factor. The expectation of the product of $1-b_i$ over the first $m$ reserved positions is $2^{-m}$ by separate normality. Hence their central join has expectation one. In the cyclic representation it acts as identity, precluding any central atom, since an atom would give a factor representation. Testing twice the join minus one gives distance two from the factorial extension.

Finally $Q_S$ is the norm closure of the union of $Q_D$ over finite $D\subseteq S$. If two encoded states differing on one register alone are distinguishable on $Q_S$, they differ on some $Q_D$. The distance formula then forces $D$ to see the register. Thus a rule lacking finite witnesses could not have the stated observation property.
