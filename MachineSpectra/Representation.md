# Machine spectra under restriction, change of coefficients and arbitrary state encodings

Consider a finite library of integer tensors. A preparation produces a vector in $\mathbb Z^d$, an operation is a multilinear map from a fixed finite list of vectors to one vector, and a readout is a linear functional. Ground experiments are trees of these instructions followed by one readout. Assume at least one always available zero preparation. An inventory enables the instructions whose finite resource requirements it contains. An instruction may require several resources simultaneously.

We ask for the least internal dimension of any multilinear machine giving exactly the same answers to all legal experiments. The simulating machine may use different tensors, but has the same instruction interface. We will also allow *arbitrary* deterministic local transition rules when measuring finite state count. This article concerns full behavior. Inferring one machine from incomplete observations is a different question treated in [two-state arithmetic](Arithmetic.md).

## Machine spectrum representation theorem

There is an effective finite calculation for each inventory $S$ producing positive integers
$$
 h_1(S)\mid h_2(S)\mid\cdots\mid h_{r(S)}(S)
$$
(possibly an empty list) with all the following properties.

1. The canonical states are reachable linear combinations identified if every surrounding experiment has the same answer. Restricting an already minimized machine and repeating reachability and identification gives canonically the machine of the restriction. This works along every chain of deletions, also after reducing coefficients. Restriction may require **both** discarding states and identifying more of them.
2. The least free dimension over either the integers or rationals is $r(S)$. Modulo $m\ge2$ it is
$$
 d_m(S)=\#\{i:m\nmid h_i(S)\}
       =\max_{p^a\parallel m}\#\{i:v_p(h_i(S))<a\}.
$$
One calculation works for every modulus, with no search over alternative tensors.
3. If the interface additionally allows addition of states as a binary instruction, always available and interpreted by actual addition in the given machine, the **least number of deterministic states**, with arbitrary encodings and transition rules, modulo $m$ is
$$
 N_m(S)=\prod_{i=1}^{r(S)}\frac{m}{\gcd(m,h_i(S))}.
$$
The linear calculation for this interface treats addition separately as a module operation. It need not be multilinear. Even allowing a nonlinear implementation of addition and all other instructions cannot save a single state below this count.
4. The possible joint diagrams of dimensions over all inventories and all moduli are characterized below. Every admissible diagram has an explicit realization also attaining the stated nonlinear state counts.

For example, one visible scalar preparation with value $4$ and identity readout has free dimension one modulo eight, but just two deterministic states with addition. Modulo four its free dimension drops to zero. Thus counting surviving coordinates does not by itself measure the information that must be retained.

## The finite calculation

Fix an inventory. Compute the subgroup $L$ of the integer state lattice spanned by reachable values. Start with preparations. Repeatedly adjoin outputs on all tuples of current basis vectors and take the subgroup generated, using integer lattice operations. The ascending chain stops by Noetherianity. Multilinearity proves by induction that this is exactly the desired group. Run a second closure in the dual, starting with the readouts. Pull a functional back through any one input of any instruction, filling all its other inputs from a basis of $L$. The resulting group $D$ is the span of the one-hole contexts, that is, readout experiments with one subtree missing. In the presence of addition use the linear parts of these affine contexts. Indeed taking a hole through addition transmits its coefficient unchanged. Conversely every linear context used by the algorithm is a linear combination of genuine contexts even if basis vectors are only formal combinations. This follows by expanding the fixed siblings multilinearly, omitting addition on the hole path. The same argument proves the assertion for the first closure with addition.

Form the integer pairing matrix $H$ of a basis of $D$ against a basis of $L$. Its nonzero Smith factors are the displayed $h_i$. Generator lists need not be short in bit size and no polynomial running time is asserted.

## Canonical states and simulation

For any coefficient ring in the theorem take the span of reachable states over that ring **in the actual ambient module**, and quotient it by equality of all context values. Equivalently take the image in the module of functions on contexts, using the linear parts for addition. This is a module quotient. It respects each transition since, with all other arguments fixed at reachable values, putting that transition in a hole gives another context. Extending to linear combinations of siblings follows by multilinearity of the dependence on the changed argument's coefficient and its siblings. Changing arguments one at a time suffices. Addition preserves the equivalence directly.

The resulting machine computes all experiments by induction. The same construction on any other realization gives an isomorphic quotient: send each formal linear combination of ground trees to the same combination in the other realization. Its zero test is vanishing against every context, determined by the answers on ground experiments (subtract the zero-filled experiment for affine contexts). Thus both have the same kernel. This also proves restriction compatibility: restricting to fewer instructions and minimizing recovers the quotient for exactly that smaller family of trees and contexts. The isomorphisms compose because they are identity on tree names. In particular a simulation in the retained instruction interface works on every smaller inventory. There is no assumption that an isomorphism of unrestricted minimal machines identifies every restricted state with a distinct unrestricted state.

All integer generators above remain spanning lists after reduction, since evaluation of each formal tree and linear context commutes with reduction. Relations among these lists can change. Evaluating the reachable list against the context list still gives **the image of the reduced matrix** $H$, since vanishing on those tests equals vanishing on all tests. This is why one takes the image after coefficient change, without assuming the old image injects after reduction.

Over the integers that image is free of rank $r$, also its rational dimension. Modulo $m$ it is isomorphic to the direct sum of ideals $(h_i)$ of $\mathbb Z/m$. On each prime power factor it requires one generator per nonzero summand: quotient by multiplication by $p$ to see this. Combine generating tuples by the Chinese remainder theorem, padding shorter tuples by zeros. The count is a maximum, equal to the displayed count by divisibility ordering. Every submodule of a free module of dimension $b$ here is generated by at most $b$ elements, as seen by lifting to a subgroup of $\mathbb Z^b$ and reducing a basis. Its quotients also obey this bound. Thus no smaller free realization exists. Conversely choose a surjection from a free module of the stated dimension to the canonical module. Lift preparations and the transition outputs on tuples of free basis elements, extend multilinearly and pull back the readouts. Use ordinary addition if present. The surjection intertwines the operations and proves attainability, without a free-module assumption on the canonical states.

In the additive interface modulo $m$, every linear combination of ground values is itself attainable by a tree, by repeated addition and zero. Any two distinct canonical states have a separating context. A deterministic implementation merging their representative trees would produce identical answers in that context. The canonical quotient attains the bound and its cardinality follows from the sizes of the ideals. In particular $\lceil\log_2 N_m\rceil$ bits suffice and are necessary in a fixed-length state encoding, without a time bound on its local transition functions. The argument applies to subtree summaries, not arbitrary algorithms allowed to revisit the entire input.

## Inverse theorem for the whole diagram

Fix a finite resource set. Prescribe finite nonnegative integers $r(S)$ and $d_{p^a}(S)$ for every inventory, prime and positive exponent. The exact conditions are:

* $r$ is nondecreasing under inclusion.
* $d_{p^a}$ is nondecreasing in inventory and exponent, bounded above by $r(S)$ and eventually equal to $r(S)$ for each prime.
* Outside finitely many primes equality holds already at exponent one for all inventories.

Composite dimensions must be the maxima above. Necessity follows by deleting instructions from realizations, reducing a realization to a smaller exponent, and the finite Smith calculation. Furthermore
$$
 \log_p N_{p^a}(S)=\sum_{j=1}^a d_{p^j}(S)
$$
in the additive interface, by summing the lengths of the cyclic summands. Composite counts multiply across prime powers.

For sufficiency take a common ambient basis indexed from one to the largest $r$. For $i\le r(S)$ put
$$
 c_{S,i}=\prod_p p^{\min\{a\ge1:d_{p^a}(S)\ge i\}-1}.
$$
The product has finite support. Include a preparation $c_{S,i}e_i$ requiring precisely $S$ as resources. Allow zero, all coordinate readouts and optionally addition for free. At inventory $T$ the enabled preparations on axis $i$ span exactly $c_{T,i}\mathbb Z e_i$ for $i\le r(T)$, since every earlier coefficient is divisible by this one and this one occurs. No other axes occur. At each inventory these coefficients are already in divisibility order. The formulas give the entire prescribed diagram. The construction is effective from finite lists of exceptional primes and breakpoints.

In particular one can prescribe independent monotone thresholds at finitely many primes on top of a single integral rank diagram, subject only to these inequalities. Width comparisons at *every* modulus reduce to finitely many breakpoints of the two lists. These are exact comparisons of state costs. They do not characterize untyped program translations between unrelated instruction sets.

## Related work

The field case uses the classical context or Hankel method. See [Kiefer, Marušić and Worrell, Minimisation of Multiplicity Tree Automata](https://lmcs.episciences.org/3224), [Learning Weighted Automata over Number Rings](https://www.computer.org/csdl/proceedings-article/lics/2025/790000a417/2aFJUOQmlEI) and [Learning Bottom-Up Tree Automata Valued in Monoidal Categories](https://link.springer.com/chapter/10.1007/978-3-032-22730-0_2). The joint question here concerns all deletions and all moduli of one integral library, the corresponding unrestricted deterministic state counts with addition, and the converse construction.
