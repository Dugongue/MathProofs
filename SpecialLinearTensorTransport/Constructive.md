# Constructive comparison on a vanishing triple in odd characteristic

**Theorem.** Work over a fixed finite field $k$ of odd characteristic $p$. Give the data of [the fixed quotient lemma](Pinned.md), with a vanishing triple of subspaces for each tensor and all three quotient comparison maps prescribed. Deterministic polynomial time **without any oracle** suffices to test feasibility, count comparisons exactly, and return a witness for each attainable simultaneous determinant triple. No bound is imposed on the dimensions. Consequently the logarithmic-rank TI oracle reduction in [OneRound](OneRound.md) also provides search and exact counts, and the square-root logarithmic case in [SingleInstance](SingleInstance.md) admits an oracle-free algorithm.

Here and below a comparison means a triple of invertible linear maps respecting all the given data. Counts are of actual triples of matrices. This is a written proof.

## 1. Reducing to isometry with an augmentation

Identify corresponding quotient spaces by the prescribed maps. Keep track of basis determinants to return to the input bases. Use $V_i=W_i\oplus U_i$ with $W_i$ the prescribed subspaces, and write the tensor as leading, middle and top terms according as one, two or three arguments come from the $U_i$. The term with no such arguments vanishes.

Perform [Pinned, Section 2](Pinned.md) for source and target, including the pair of marked-vector equations on every morphism. This defines a linear category on the two objects in the sense of linear morphism spaces with bilinear composition and adjoint. Write $R$ for the source endomorphism algebra, $M$ for the space of forward morphisms, $\epsilon$ for augmentation and $J$ for the Jacobson radical of $R$. At this point no feasibility has been assumed. Comparisons modulo the top term project onto the augmentation-one unitary isomorphisms in $M$ with each fiber an affine space of shears obtained by solving the middle equation. In the source self case the kernel is the additive group $\ker\Phi_T$ of [Pinned, Section 2](Pinned.md).

## 2. Finding one comparison modulo top terms

Use [Pinned, Section 4](Pinned.md) to try to find a right generator $Q$ of $M$. Test the regular-module dimensions on $M/MJ$ and use the matrix-unit construction there. Check the resulting map for invertibility on all vertices, nonzero augmentation, and membership of its inverse in the reverse morphism space. Normalize augmentation to one. Failure implies infeasibility. Indeed an actual unitary isomorphism $u$ would give $M=uR$, so any right generator is $u$ times a unit. Conversely if the tests pass, composition with $Q^{-1}$ identifies $M$ with $R$.

Set $D=Q^*Q$. Solve
$$
                 b^*D b=1,\qquad \epsilon(b)=1
$$
first in $R/J$. The augmentation selects a scalar factor on which the prescribed value works since $\epsilon(D)=1$. In an exchanged pair choose the first component to be identity and determine the second from the first equation. The other equation follows by adjoint. At a fixed factor use ordinary isometry between the forms with matrices $HD$ and $H$, where $*$ is adjoint for $H$ in that factor. These finite-field calculations, as well as the computation of $R/J$, are deterministic in polynomial time for fixed characteristic. See [the residue calculation](Residue.md) and [Ivanyos and Qiao, Section 3](https://arxiv.org/pdf/1708.03495).

Reject on failure. Otherwise lift the solution to any $b$ with these residues. It is a unit by nilpotence. With $a=b^*D b-1\in J$, replace $b$ by $b(1-a/2)$. Self-adjointness of $a$ makes the next error lie in $J^{2i}$ if $a\in J^i$. Iterate to zero, preserving augmentation. This gives the unitary map $Qb$. Solve for the shears to obtain one comparison $F$ modulo top terms. The same lifting with $D=1$ works on the source for every augmentation-one residual isometry.

## 3. Counting the relaxed group

Let $G$ be the group of source self-comparisons modulo top terms, acting by actual triangular matrices. It maps onto the augmentation-one unitary group of $R$, which in turn maps onto its counterpart $L$ in $R/J$. The first kernel is the shear group of Section 1. For the second kernel put
$$
 K_i=\{v\in 1+J^i:v^*v=1\}\qquad(i\ge1).
$$
These units automatically have augmentation one. Subtracting one gives an additive injection of $K_i/K_{i+1}$ into $J^i/J^{i+1}$ with image exactly the skew-adjoint subspace. Indeed multiplication becomes addition there, and any skew residue has a skew lift $x$ by antisymmetrization. The unitary element
$$
                 (1+x/2)(1-x/2)^{-1}
$$
has that residue after subtracting one. Consequently
$$
 |G|=|L|\;q^{\dim_k\ker\Phi_T+\sum_{i\ge1}\dim_k (J^i/J^{i+1})^-}.
$$
The superscript denotes skew elements. Use the classical group orders in [Residue](Residue.md) for $|L|$. All orders have polynomial bit length.

Choose prime-field bases at every skew layer and in the shear kernel. Lift each layer basis element using the displayed formula and solve for shears. Together with the shear basis these lifts generate the full kernel of $G\to L$ by successive removal of residues. Also take the short list of elements of $L$ from [Residue](Residue.md) and lift them as in Section 2, again solving for shears. We explain exactly how much generation is required of that list below.

## 4. Correcting the top term and prescribing determinants

Let $C$ be the additive space of pure top forms and $D_0=(k^\times)^3$. For the source set
$$
       \Delta(g)=T\circ g-T\in C,\qquad
       \delta(g)=(\det g_i)_{i=1}^3 .
$$
Because every pure top form is fixed pointwise, $\Delta$ is a group homomorphism. Its image on the kernel of $G\to L$ is known by the lifts above. Modulo that image it induces a homomorphism on $L$ into an elementary abelian $p$-group. The determinant map kills the kernel and on $L$ is a product of powers of norms of determinants by [Pinned, Section 4](Pinned.md).

Hence it suffices that the residual list generate the image under **every** homomorphism to an elementary abelian $p$-group and the joint image of all the base-field determinant norms. These are precisely the guarantees needed from [Residue](Residue.md). They imply that applying $\Delta$ to all our lifts spans $\Delta(G)$ over the prime field, and applying $\delta$ generates $\delta(G)$. The joint image is their direct product because the orders are coprime. Explicitly, for any lift $g$, the power $g^{1-q}$ retains the top displacement and kills the determinant, whereas $g^q$ kills the displacement and retains the determinant.

Write $E=T'\circ F-T\in C$. Each possible comparison modulo top terms is $Fg$ for some $g\in G$, and
$$
             T'\circ Fg-T=E+\Delta(g).
$$
Test $-E\in\Delta(G)$ by prime-field elimination. If this fails there are no comparisons. Otherwise multiply powers of the first kind using the solution coefficients to get an actual correction with determinant one. Multiply by products of powers of the second kind to realize every determinant tuple in $\delta(F)\delta(G)$, computed by enumeration in the constant-size determinant group. Here $\delta(F)$ uses the original bases.

Each attainable tuple has exactly
$$
               |G|/(|\Delta(G)|\,|\delta(G)|)
$$
comparisons since the joint map is a homomorphism. This proves the fixed quotient result.

## 5. From arbitrary entries to counts and witnesses

Use [OneRound](OneRound.md) with ordinary TI decisions at slice rank $s$. Along the source chain, all earlier pins are forced by the final quotient maps. Thus when completing a representative task we may take **any** witness from Sections 1–4 for the prescribed quotient maps. We obtain actual source automorphisms for every feasible image of each mark in the stabilizer of the preceding marks. At the terminal source task take the identity quotient maps and calculate the order of that stabilizer and witnesses for every determinant therein.

Multiply the terminal order by the orbit sizes at the successive steps to count all source automorphisms. The obtained source matrices generate the full determinant image by successive coset decomposition. Record products of them while closing their determinant tuples under multiplication to produce a representative of every image element. Obtain one actual cross comparison by completing the target task and applying Sections 1–4. If it exists, compose with the recorded representatives to get a witness for each tuple. The total count equals the source order and each attained tuple occurs equally often. Ordinary TI failure at the start gives count zero. Trying increasing bounds as in OneRound, the total deterministic cost with the oracle is $q^{O(s)}\operatorname{poly}(N)$.

Alternatively just enumerate the word pairs in [SingleInstance](SingleInstance.md), fixing its **one** chosen source word. Use Sections 1–4 in place of every feasibility query, summing counts separately for each determinant tuple and retaining one witness per nonempty tuple. The tasks are disjoint because an actual comparison determines a unique ordered target word, with covector lists treated as sets. This gives deterministic oracle-free time $q^{s^2+O(s)}\operatorname{poly}(N)$. Both bounds are for $s\ge1$, with a zero tensor handled by ordinary general linear group orders and diagonal representatives. Neither bound gives polynomial time at unrestricted rank.

