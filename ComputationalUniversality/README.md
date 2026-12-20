# Foundations of computational universality

## From local operations to comparisons on a fixed manifold

Which experiments survive a restriction of resources? Which solutions survive a change of representation? When can every question about one system be answered using another? The answers depend on what the observer may read. We give five linked theorems for specified observation models and two translations connecting them.

| Question | Mathematical answer | Proof |
|---|---|---|
| When does hidden arithmetic become visible? | Two second differences decide activation of Boolean choice and integer multiplication in polynomial tree grammars with residue control. | [Activation](Activation.md) |
| Which permissions have to be removed? | Invariant relations give exact deletion certificates. One commutative table realizes every admissible monotone diagram for AND, OR and XOR. | [Generators](Generators.md) |
| Which parameter and budget diagrams can occur? | Exactly nested pairs of finitely generated ideals homogeneous in each cost variable, on each frozen parameter branch. Actual finite experiments generate them effectively. | [Interaction ideals, §§1–2](Ideals.md) |
| Can geometry remember the witnesses themselves? | Every effectively closed sequence space occurs as the space of path components of retractions, with a continuous section and a common weak homotopy type in each component. | [Retractions](../SphericalDegreeSets/Witness.md) |
| When does comparison survive composition? | Recursive products and alternatives preserve finite descriptions. Inclusion of enumerable capabilities is realized exactly by both many-one and Turing comparison on affine families of spheres. | [Interaction ideals, §3](Ideals.md) and [Comparison](../SphericalDegreeSets/Comparison.md) |

The common distinction is between **obtaining an operation**, **using it in a language** and **observing its consequences**. For example, a conjunction of integer equations with a Boolean choice uses existential quantification. A succinct tree which can aggregate both existential and universal choices permits arbitrary alternation. The same Boolean truth tables enter different complexity proofs. Theorems below specify exactly which comparisons and solution spaces can pass between models.

## I. Exact comparison from local experiments to geometric oracle power

Fix any two arithmetic libraries $X,Y$ of the activation chapter, and a frozen branch for each. Use the same two labels for global and within-residue differences. Allow any polynomial substitution $\phi:R_X\to R_Y$ of the parameter rings and any nonnegative integral stock change $u(s)=Ms+h$. Work with one or both labels. The following is a single test across **all** stocks, depths and changes of coefficients.

**Transfer theorem.** One can effectively assign two indices $i,j$ in the fixed geometric comparison construction such that the following are equivalent.

1. For every stock $s$, label and rational algebra specialization of $R_Y$, vanishing of all affordable target differences at $u(s)$ implies vanishing of all substituted source differences at $s$.
2. For each of finitely many actual source experiments there is a polynomial linear combination of actual target differences giving its substituted value, respecting label and transported cost.
3. The degree set on $A_i$ many-one reduces to that on $A_j$.
4. The degree set on $A_i$ Turing reduces to that on $A_j$.
5. The unique degree-one spherical class on $B_i$, given by its entire sequence of evaluations, is computable from the corresponding class on $B_j$.

The indices use separate descriptions of the two sides. They require no advance knowledge of whether transfer holds. With the coordinate ring, stock space and labels fixed and transport the identity, each library has **one index independent of its comparison partner**. Thus after identifying equal ideals this is an order embedding. The comparison on this subfamily is decidable. The ambient comparison of arbitrary enumerable capabilities is $\Pi^0_2$-complete.

**Proof.** For label $\ell$ write $I^X_{\ell,s}$ for its coefficient ideal. Use as the first set of capabilities all triples
$$
             (\ell,s,p),\qquad p\in R_Y,\qquad
             p\in R_Y\phi(I^X_{\ell,s}).
$$
Use as the second set the triples with $p\in I^Y_{\ell,u(s)}$. Encode polynomials canonically by finite rational coefficient lists in monomial order. These sets are uniformly decidable by the finite lists of [Interaction ideals](Ideals.md) and ideal membership. Enumeration alone suffices. Including all polynomial consequences makes the construction independent of the bases selected. Inclusion is equivalent to 1 by testing the universal quotient, and to 2 by testing generators at their own stocks. Apply Theorem 1 of [Comparison](../SphericalDegreeSets/Comparison.md) to indices enumerating the two sets. This gives 3–5, including a uniform single-query translator whenever inclusion holds. The ambient complexity follows from inclusion of enumerable sets, as proved there. $\square$

This statement distinguishes $axy$ from $a^2xy$ even though ordinary activation identifies them. With identical stocks and no parameter change the latter ideal lies strictly inside the former. Their associated degree problems are therefore strictly ordered even under adaptive oracle computation. In fact the readouts $a^nxy$ give an infinite strictly descending chain. All these degree sets have density one and the same images modulo every positive integer.

**Extension to resources and feedback.** At each fixed stock one can instead enumerate just the pairs $(\ell,p)$ affordable there. This gives a monotone family of capability sets, so Theorem 2 of Comparison supplies one translator for all stocks exactly when each transported inclusion holds. The same argument works for the finite recursive systems of Interaction ideals. To include a finite algebra of the [generator chapter](Generators.md), add disjoint labels for every binary bit table realized by a term at that stock. The four-row closure computes them. Inclusion now requires both arithmetic transfer and preservation of every realized bit operation. For labels restricted to AND, OR and XOR, every admissible finite monotone diagram can be specified independently of the two arithmetic ideals, by taking the two libraries side by side with common permissions. For binary stocks the permission of cost $e_k$ is available precisely when coordinate $k$ is one. The disjoint interfaces here impose no mixed operations.

The geometry in this theorem represents the **order of capabilities**. The independent enumerable columns in Comparison are added deliberately. A degree query in this construction need not have the running time or Turing degree of the original feasibility question.

## II. Preserving the original decision problem and all its solutions

There is a different transfer that preserves feasibility itself. Fix the manifold and affine family of Theorem 1 of [Retractions](../SphericalDegreeSets/Witness.md). For each finite visible arithmetic instance $F$ let $V_F$ be its integer solutions on **all named variables** in a specified order, with the discrete topology.

**Solution theorem.** Uniformly from $F$ one obtains a sphere index $e(F)$ for which
$$
 \pi_0\operatorname{Ret}(U,A_{e(F)})\cong V_F .
$$
Here $\pi_0$ has its quotient topology. The identification is computable in degree coordinates in both directions. It has a continuous lift of solutions to actual retractions. Every nonempty component has weak type $\prod_{n\ge0}\Omega^2S^3$. These statements extend to computable countable lists of finite constraints on a sequence of variables, using the subspace topology on solutions.

**Proof.** Encode a finite solution by its entries followed by zeros. Enumerate all prefixes violating the padding or long enough to decide a failed constraint. A constraint on finitely many coordinates is decidable on each sufficiently long prefix by totality of each chosen tree. Dovetail over constraints and prefixes. In the countable case drop the padding. The allowed sequences are exactly the solutions, including when no sequence survives. Use the resulting forbidden-prefix index in Theorem 1 of Retractions. There are no hidden choices of intermediate computations in the component count. For a system with no variables even the empty tuple has just one padded name. $\square$

**Consequences for complexity.** Use the finite instance $F$ as the input label for the indicated sphere. Equivalently choose an effective enumeration with a reserved binary prefix followed by the literal code of $F$, with other programs under a separate prefix. This is possible because the construction only requires a uniform enumerator. Recognition of such labels and recovery of the instance take polynomial time with ordinary explicit syntax. Invalid syntax can denote the empty solution space. On this labelled family retraction existence is exactly feasibility under the same encoding in both directions. Thus at fixed library, parameter and inventory the affine region gives decidability, the intermediate region gives decidability and NP-hardness, and the multiplication region gives computably enumerable completeness. Under the unary growth charge of Activation §5 the first two bounds sharpen to P and NP-completeness. The same construction on the address-circuit inputs of Generators uses the single empty tuple when the evaluated bit is one and no tuple otherwise. It carries over the five evaluation bounds with the same input convention. No bound on the size of a triangulation or a drawing of the sphere is implicit.

**Composition on actual maps.** Write $p_F,s_F$ for the projection and section supplied by the solution theorem. Any continuous map $f:V_F\to V_H$ lifts to
$$
                    \widehat f=s_H f p_F .
$$
For composable maps $\widehat g\,\widehat f=\widehat{gf}$ because $p_Hs_H$ is the identity. The lift of the identity is the idempotent $s_Fp_F$, acting as the identity on the selected subspace. It need not act as the identity on all retractions. Compatible assignments for several closed relations are realized together by the fixed-sphere construction in Retractions §5. Retaining internal variables preserves the fiber product of solution spaces. Projecting them away can produce every lightface analytic binary relation. Allowing alternating choices of whole retractions with stream equality then reaches every finite lightface projective level by Retractions §4.

## III. One example with three independent checks

Give a parity readout $x\bmod 2$ cost $(1,0)$ and the product readout $a^2xy$ cost $(0,1)$, with no other trees. On each frozen branch the global and local tagged ideals are
$$
             (z_1,z_2a^2),\qquad (z_2a^2).
$$
At $a=0$ the second permission does nothing on ordinary integer inputs. At $a\ne0$ it enables multiplication even without the first permission. If only the first is installed one gets Boolean choice and a Presburger upper bound. Removing the product permission therefore destroys multiplication at every ordinary parameter, while removing only parity fails at every nonzero parameter.

Replace the square by $a$. The integer phase diagram stays fixed. Part I detects the strict change of ideal at the second permission. Part II also has a direct check in this example. The instance $a^2xy=1$ at $a=-1$ has precisely the two solutions $(1,1),(-1,-1)$, whereas $axy=1$ there has $(1,-1),(-1,1)$. The two spaces have the same number of components and the same weak type in each component. Reading the two designated degrees distinguishes their solution sets. Each of the three observations answers a different well-defined question.

The results apply to the specified grammars, explicit algebras and effective presentations. Applying them to another natural system requires proving how its own operations, admissible observations and input costs implement the relevant model.

