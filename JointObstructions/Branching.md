# Simultaneous minimal widths on binary trees

There is a distinction between fixing the number ring and allowing it to vary. Varying imaginary quadratic rings realize every simplicial complex on any binary tree with internal cut ranks at most three. Over any fixed number ring of class number two, even the independence complexes of square grids require unbounded ranks on trees of maximum degree three. The obstruction holds uniformly in the residue field size.

## Convention and the leaf test

Each vertex has a finite free physical module over the ring of integers $R$ of a number field $K$. A rooted tree realization assigns each edge a free module. Each vertex maps its incoming module into the product of its physical module and the outgoing modules, with incoming module $R$ at the root. Products of modules here are tensor products over $R$. Evaluation at $1$ yields a nonzero tensor $T$. The width on an edge is the rank of its module. It is bounded below by the rank over $K$ of the flattening across that edge. We ask which subsets of the designated leaf edges can attain these lower bounds simultaneously, with unrestricted widths elsewhere.

For leaf $i$ with physical module $V_i$, let $P_i$ be the contraction image of $T$ against the dual of the complementary product. Put $Q_i=KP_i\cap V_i$. These saturated modules are direct summands, since finitely generated torsion-free modules over a Dedekind domain are projective. The tensor lies in the product obtained by replacing all $V_i$ by $Q_i$, by splitting off their complements and checking coordinates.

A set is feasible exactly when there are free lattices $P_i\subseteq L_i\subseteq Q_i$ at the selected leaves such that $T$ belongs to the product replacing each selected $Q_i$ by $L_i$. Indeed a minimal-width leaf map is injective and has such a free image. Conversely route the entire product of the chosen free leaf modules and remaining physical modules through the tree by regrouping at each branch, using $V_i$ at unselected leaves. This proves the test. We use the Steinitz classification, by which a positive-rank projective module here is free exactly when its determinant ideal class is trivial.

## Universality with three channels

**Theorem 1.** For every finite simplicial complex on $n\ge1$ vertices containing all singletons, and every rooted binary tree with these leaves and a separate root, one can obtain exactly its faces as feasible sets. The root and leaves have physical dimension three, all other vertices dimension one, leaf cut ranks two and all cut ranks at most three. Width three suffices at unselected leaves and width four on all internal edges for each feasible set.

**Proof.** Index distinct odd primes $p_H$ by the minimal nonfaces $H$. Set $D=\prod_H p_H$. Choose a further odd prime $q$ so that $d=Dq\equiv1\bmod4$, and write $s=\sqrt{-d}$. Such primes exist by Dirichlet's theorem. Then $R=\mathbb Z[s]$ is the full ring of integers. Each $\mathfrak p_H=(p_H,s)$ has norm $p_H$ and square $(p_H)$. No nonempty subproduct of these ideals is principal. Its norm is squarefree, strictly between $1$ and $d$, and cannot equal $x^2+dy^2$ for integers $x,y$.

Put $I_i=\prod_{H\ni i}\mathfrak p_H$, $d_i=\prod_{H\ni i}p_H$, so $I_i^2=(d_i)$. In the first two rational coordinates use vectors $e_0,e_1$. Set

$$
V_i=R\oplus I_i\oplus I_i^{-1},\quad Q_i=R\oplus I_i\oplus0,\quad P_i=R\oplus(d_i)\oplus0.
$$

Each $V_i$ is free by Steinitz. Let $E_J$ have coordinate $e_1$ precisely at leaves in $J$ and $e_0$ elsewhere. With root basis $a,b,c$, take

$$
T=a\otimes E_\varnothing
+b\otimes\sum_i d_i E_{\{i\}}
+c\otimes\frac{s}{D}\bigotimes_i(d_i^2e_0+d_ie_1).
$$

At $\mathfrak p_H$ the third channel coefficient at $J$ has valuation

$$
-1+2|H|+2|H\setminus J|.
$$

All other primes outside the displayed ramified list give integral coefficients. At $\mathfrak p_H$ the product of the $Q_i$ demands valuation $|H\cap J|$. Replacing any single $Q_i$ by $P_i$ increases the demand by at most one, still met since $|H|\ge2$. The first two channels meet these tests and by contraction give $e_0,d_i e_1$ at leaf $i$. Thus the stated $P_i,Q_i$ really are the contraction images and saturations.

The quotient $Q_i/P_i$ has length one at each prime in $I_i$ and vanishes elsewhere. For an intermediate lattice $L_i$, the determinant class is that of $I_i$ multiplied by the primes where $L_i$ has colength one in $Q_i$, by local diagonalization. The independence just proved forces $L_i=P_i$ for a free choice. For a selected set $S$ the valuation demand at $J$ is

$$
|H\cap J|+|H\cap J\cap S|.
$$

It fails exactly when $H\subseteq J\cap S$. Taking $J=H$ detects every minimal nonface contained in $S$. This proves the claimed feasible family.

Across any subtree cut the three possible subtree vectors are the empty product of first coordinates, the sum of singleton terms on the subtree and the third channel's product on that subtree. Thus every rational rank is at most three. For the asserted simultaneous width bound, regard $T$ as integral in the modified product with $P_i$ at selected leaves and $V_i$ elsewhere. For each internal subtree use its rational contraction span intersected with its modified physical product. These saturated lattices nest inside the product of the child lattices and the vertex module, by splitting off complements as in the leaf test. At the root use $RT$. This realizes $T$ with projective internal modules. Add an inverse determinant ideal at each internal edge, inserting inclusion and projection on its two ends. The enlarged modules are free by Steinitz and have rank at most four. $\square$

## A joint obstruction over class number two

**Theorem 2.** Suppose $R$ has class number two, every singleton is feasible, and the graph joining infeasible leaf pairs is connected with at least two vertices. Suppose a tree cut of rank $r$ separates leaves $i_1,\ldots,i_m$ from $j_1,\ldots,j_m$ with every pair $(i_a,j_a)$ infeasible but every selection of exactly one endpoint from each pair feasible. If the leaf ranks are at most $b$, then

$$
2^m\le {r^2+mb\choose r^2}.
$$

In particular neither growing coefficient heights nor large residue fields remove the obstruction.

**Proof.** No $Q_i$ can be free, since then that leaf imposes no constraint. From any feasible free $L_i$ one can enlarge to a free sublattice of $Q_i$ of colength one at a single nonprincipal prime $\mathfrak p$ and zero elsewhere. Indeed the determinant formula forces some such prime to occur in $Q_i/L_i$, and a simple quotient there gives the required kernel. Conversely every such kernel containing $P_i$ is free. Two leaves using different primes are automatically compatible, by checking membership locally. Thus infeasibility along each graph edge forces the sets of possible primes at both ends to be the same singleton. By connectivity one prime $\mathfrak p$ serves every leaf.

Localize at this prime, write $\pi$ for a uniformizer and $F$ for the residue field. A choice at $i$ is a nonzero linear functional $\ell$ in the space $A_i$ of forms on $Q_i/\pi Q_i$ vanishing on the image of $P_i$, up to scaling. Its kernel lifts to the required global lattice by inverse image modulo $\mathfrak p$. The dual lattice locally is generated by ordinary forms and $\pi^{-1}\tilde\ell$ for any lift. This follows by choosing a basis adapted to the hyperplane.

On the left side of the cut take the ordinary dual product using $Q_i$ at leaves. Enlarge it to $X$ by summing the dual products for all **single** left leaf choices, and define $Y$ similarly on the right. Every element of either enlargement has denominator at most $\pi$ and pairs integrally through $T$ with ordinary forms on the opposite side by individual feasibility. Thus $\pi T$ induces a bilinear pairing on $X/\pi X$ and $Y/\pi Y$ over $F$ of rank $h\le r$, since larger minors vanish before reduction. Ordinary forms lie in the radicals. Quotienting by the radicals identifies the two spaces with $F^h$ and its dual.

For leaf $i$ on the left, choosing $\ell\in A_i$ gives a subspace $C_i(\ell)$ in $F^h$ spanned by vectors linear in $\ell$. Indeed use $\pi^{-1}\tilde\ell$ times a basis of ordinary dual forms on the remaining left factors. Changes of lift contribute ordinary forms. Define $D_j(\ell')$ on the right likewise. A pair of choices is compatible exactly when these subspaces are orthogonal. The vanishing of the reduced pairing says precisely that all corresponding dual contractions of $T$ are integral, and no other prime imposes a condition.

For each subset $B$ of indices take a feasible choice of left endpoints in $B$ and right endpoints outside $B$. Let $U$ be the sum of their selected left subspaces. For each $a$ the condition

$$
\exists\,0\ne\ell\in A_{i_a}\quad C_{i_a}(\ell)\subseteq U
$$

holds exactly for $a\in B$. For an excluded index the selected right subspace annihilates $U$, so a positive answer would contradict infeasibility of that pair.

Write $U=\ker Z$ for an $h$ by $h$ matrix. The displayed condition is a homogeneous linear system in $\ell$ with a nonzero solution, whose coefficients are linear in the entries of $Z$. It is equivalent to vanishing of all full column minors, of degree at most $b$. At the witness matrix for each $B$, choose for every $a\notin B$ a minor nonzero there. Multiply these minors to get a polynomial $f_B$ of degree at most $mb$, with empty product one. It is nonzero on its own witness and zero on the witness for $B'$ whenever $B'\not\subseteq B$. Ordering by size gives a triangular evaluation matrix. Hence the polynomials are linearly independent in $h^2$ variables, proving the inequality. $\square$

**Grid consequence.** In a tree of maximum degree three with $N^2$ designated leaves, some edge has at least $N^2/3$ designated leaves on either side for $N\ge2$. Take a vertex with all incident components of weight at most half, found by moving toward any overweight component, and use its largest component. Color the $N$ by $N$ grid by the sides. Either at least $N/3$ rows are mixed, or there are whole rows of both colors and every column is mixed. Hence at least $N/3$ grid edges cross. Greedily choose a crossing edge and discard edges incident to its endpoints or their neighbors. Each step discards at most forty edges and gives an induced matching of size at least $N/120$. For the independence complex every choice of one endpoint per edge is feasible. Theorem 2 forces unbounded cut ranks for bounded leaf rank. In fact $r^2=\Omega_b(m)$ since $\binom{x+mb}{x}\le(e(1+mb/x))^x$ and $u\log(e(1+b/u))$ tends to zero with $u=x/m$.

The first construction stores separate constraints at independent ideal classes. In the second theorem the single residue pairing stores all cross-cut constraints together. The subspace test uses simultaneous feasibility of entire endpoint selections. Merely knowing which individual pairs are compatible would not justify that step.
