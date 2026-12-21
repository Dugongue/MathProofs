# Prediction on paths between optimal tensor decompositions

For every fixed integer $d\ge1$ there is a logspace-uniform sequence of binary three-tensors $T_n$ with at most four ones per third slice, all mode dimensions $O(n^d)$ and known rank $r_n=O(n^d)$. For each length there is one fixed target list $D_n^*$ and an injective encoding $x\mapsto D_n(x)$ of the $n$-bit strings as ordered optimal lists for the **same tensor**. The data have bounded integer entries. Use the ordinary Euclidean topology on the factor triples, over either the real or the complex numbers.

The language asking whether $D_n(x)$ joins $D_n^*$ by a continuous path of such lists is PSPACE-complete under two parallel queries combined by parity. Every uniform deterministic partial predictor using $o(n^d)$ space on these data has bounded absolute excess over the encoded inputs at each length, with a constant depending on the program. If it never errs it answers on only finitely many encoded inputs. In particular this applies to $o(L^{1/3})$ space in the dense binary encoding of length $L$ below.

These are statements on an explicit indexed family. No upper bound for arbitrary input lists is required. Compare the distinct graph and cover construction in [Ganz, Constant-factor hardness of complex tensor border rank, §9](https://hexagonmath.org/pdf/2612.02657v1). Here the reduction uses the ordered-list retraction of [Ganz, Changing the Domain of a Mathematical Problem, Theorems 8.1 and 8.5](https://hexagonmath.org/pdf/2612.03193v1).

## From configurations to polynomial equations

Take the decider for $A$ in [Bounded prediction excess](Pairing.md). Use a deterministic one-tape simulation in $O(n^d)$ cells with the input initially written there. Clean up before halting in a unique accepting or rejecting configuration, each absorbing. Use a fixed sufficiently large tape bound with endmarkers. The successor $f$ on configuration bits is computed by constant-radius local rules using symbols that include the head and state. Extend arbitrarily by the same local table on inconsistent neighborhoods. Starting from a legal input the orbit is unchanged.

On all bit strings of this configuration width put an undirected edge between each $v$ and $f(v)$, and add loops. Reaching the accepting vertex by an undirected path is equivalent to eventual acceptance. The property of eventually reaching the accepting fixed point agrees at the ends of every edge. Test adjacency by a Boolean circuit $E$ of linear size, comparing the two strings and both possible successor directions using local checks and conjunction trees.

Use two banks $X,Y$ and scalar $t$. Compute $E(X,Y)$ by polynomial gate equations with unique intermediate values, for instance AND by product and NOT by subtraction from one. Require
$$
 (1-t)X_i(X_i-1)=0,\qquad tY_i(Y_i-1)=0,\qquad
 t(1-t)(1-E(X,Y))=0 .
$$
Use the point with $t=0$, $X$ the initial configuration and $Y=0$ as source, and the analogous accepting point as target. In projection onto the banks and $t$ the solution set is the finite union of

* endpoint spaces $t=0,X=v$ and $t=1,Y=w$ for Boolean vertices, with the other bank free,
* lines $X=v,Y=w$ for adjacent vertices, with $t$ free.

Every piece is path connected. Distinct edge lines are disjoint, and a line meets exactly its two endpoint spaces among those spaces. Loops join the two copies of each vertex. A graph component gives a closed union of pieces with closed complement in the solution set. Thus paths exist exactly for graph connectivity. Intermediate variables merely add the graph of a polynomial map, preserving the topology.

## From equations to optimal lists

Normalize these equations as in §8.2 of the cited domain paper. Each addition $u+v=w$ is tested by two multiplication and successor computations whose differences are $w(u+v-w)$ and $(w+1)(u+v-w)$. The first identity follows by expanding $(wu+1)(wv+1)-(w^2(uv+1)+1)$, and the second uses $u+1,w+1$. Their difference enforces addition, including at zero. All added gate values are uniquely determined by the original variables. The normalization has constant cost per gate.

Apply the cited construction. It gives a rank threshold $r_n$ and polynomial maps from solutions to ordered lists of this length and back, whose composite on solutions is the identity. A solution exists at every endpoint, so this is ordinary rank and border rank. Apply the section to the specified endpoints. Injectivity follows from the left inverse. A path lifts by the section and any path between the lifted endpoints projects by the retraction. This argument needs no assertion about the other components of list space. It concerns ordered factors and does not require taking a quotient.

## Space accounting

The local transition table, bank indices, conjunction tree and normalization blocks are enumerated by logarithmic counters. On both endpoints all original Boolean checks have Boolean values, computable in logarithmic space by scanning any relevant interval of leaves. At a false guard the adjacency output may be zero or one, but it is still computed. All other arithmetic uses constant-size blocks on bounded values. Hence normalized endpoint wires have bounded integer values, and any one can be recomputed in logarithmic space.

In §§8.3–8.5 of the construction, each wire and each gate uses constantly many coordinates and pairs. Indexing them needs only block counts and offsets. For the section in Theorem 8.5 the first terms have factors $g_i,f_i+\lambda_i z,c_i$. Remaining terms have factors $V-\pi V,z$ and the row of $V$-coefficients of $h_i-\lambda_i g_i$. The projection entries and multipliers are fixed local expressions in normalized wires. Thus every output coordinate is available by logarithmic-space rescanning, with a fixed finite alphabet for entries. Dense tensor and two list encodings with dimension headers take $L=O(n^{3d})$ bits.

Simulate a predictor on the resulting read-only instance by storing its input position and regenerating symbols. The extra $O(\log n)$ space preserves the smaller-space hypothesis. The predicted bits and abstentions are identical on every indexed input, so both assertions follow from [the pairing theorem](Pairing.md). The same composition applies to the sound evaluators in [the joint theorem](Joint.md) when their work, including the input simulation, fits the preinstalled caps. This transfers lower bounds for those specified explanations. It does not identify ordinary rank decision, border rank decision and path connectivity.
