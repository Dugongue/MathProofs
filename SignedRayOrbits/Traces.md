# Prescribed conjugates with completely normal traces

Fix an embedded number field $K$ and write $G=\operatorname{Gal}(K^{\rm ab}/K)$. Take $\sigma_1,\ldots,\sigma_k\in G$ as in [Joint approximation](Joint.md), with the separation required there. Fix nonempty open disks $U_i\subset\mathbf C$, finite abelian extensions $E_1,\ldots,E_h$ of $K$ in the given closure, a positive integer $B$, and a lower modulus.

**Theorem.** There is a narrow ray field $L_m$ above the lower modulus and containing all $E_j$ such that its identity-class value $\alpha_m$ satisfies

$$
\sigma_i(\alpha_m)\in U_i\qquad(1\le i\le k).
$$

At the same time, for every $j$ and every $1\le a\le B$, both

$$
(\operatorname{Tr}_{L_m/E_j}\alpha_m)^a
\quad\text{and its normal-basis dual over }K
$$

are completely normal in $E_j/K$. The same assertions hold with ordinary trace replaced by normalized trace. These are traces of the original value, with no preliminary linear combination of translates.

Here complete normality of $x$ means the orbit under each subgroup is a basis over that subgroup's fixed field. Its normal-basis dual is the unique $y$ satisfying $\operatorname{Tr}_{E/K}(g(x)y)=\mathbf1_{g=1}$ for all $g\in\operatorname{Gal}(E/K)$. The analytic inputs are the Fourier expansion and estimates in [Dense normal generators](Analytic.md).

## 1. A finite algebraic open condition

Fix $E/K$ with abelian group $A$. Over $\mathbf C$ the embedding coordinates of $x$ are $X=(g(x))_{g\in A}$. Regard these as independent variables. The ordinary normal-basis condition is the nonvanishing of $\det(X_{gh^{-1}})_{g,h\in A}$. For complete normality require the analogous determinant for every subgroup using only its rows and columns. Each polynomial is nonzero by evaluation on the vector supported at the identity with value one.

Duality is a rational involution on the set of normal vectors. Indeed the trace equations are a nonsingular linear system, and in unnormalized Fourier coordinates $r_\chi(X)=\sum_g\chi(g)^{-1}X_g$ the dual has coordinate $1/r_{\chi^{-1}}(X)$. This follows by multiplying opposite resolvents and grouping by the ratio of indices. Therefore both complete normality and complete normality of the dual hold on a nonempty Zariski open set. Requiring these properties of the coordinatewise $a$th power for all $1\le a\le B$ still gives a nonempty open set, since each power map is surjective over $\mathbf C$ and affine space is irreducible.

This set is stable under multiplication by a nonzero scalar. Its intersection with the hyperplane of prescribed **nonzero mean** is dense open there. Indeed normality already forces nonzero mean, so scaling gives a point in that hyperplane. This argument works also for $E=K$.

## 2. Real parameters and complex algebraic density

Choose the base level $m_*$ in the proof of [Joint approximation](Joint.md) above all the specified fields and the lower modulus. Write $A_*=G_{m_*}$ and $C_\chi$ for the coefficients there. The finite deformation family of orbit vectors has coefficients

$$
C_\chi\exp\left(\sum_{h\in A_*}t_h(1-\chi(h)^{-1})\right).
$$

The joint approximation proof produces strictly positive parameters placing all the requested coordinates inside their disks. This remains true on a nonempty real open box. On **every** such box the deformation vectors are Zariski dense over $\mathbf C$ in the hyperplane of mean $C_1\ne0$.

To see this, compose a vanishing polynomial with the deformation. The result is entire in the complexified parameters. Vanishing on the real box forces it to vanish identically by the one-variable identity theorem applied successively. Over complex parameters the linear map in the exponents surjects onto all arrays vanishing at the trivial character, by Fourier inversion. Exponentiation and $C_\chi\ne0$ thus give all nonzero choices of the nontrivial coefficients, which form a dense open subset of the hyperplane.

Normalized trace to $E_j$ acts by averaging coordinates over the corresponding cosets of $A_*$. It maps the hyperplane surjectively onto the hyperplane with that same mean downstairs, since one can repeat each entry on its coset. The inverse images of the finitely many open conditions in §1 therefore have nonempty open intersection. The real box meets this intersection by the density just proved.

## 3. Passage to actual marked values

Fix parameters in that intersection. The squarefree prime deformation from [Dense normal generators](Analytic.md) approximates the finite orbit vector uniformly over all lifts. In particular normalized averages on the larger groups converge to the specified normalized averages at the base level. All disk constraints and determinant conditions are open in the usual topology, including the rational duality conditions on the normal locus. They hold at a sufficiently close actual level. Multiplying a normalized trace by the degree scales its powers and their duals by mutually inverse nonzero scalars, so the same statements hold for ordinary traces. $\square$

**Corollary.** On one cofinal chain it is possible to track arbitrary targets on the first $j$ members of a countable separated list of automorphisms to error $1/j$, while for every fixed finite abelian $E/K$ and every fixed positive integer $a$ the two assertions about the $a$th power of the trace to $E$ hold eventually. Enumerate the finite subfields, apply the theorem to the first $j$ and $B=j$, and require divisibility by the preceding modulus and $(j!)$. The stage of validity may depend on $E$ and $a$.
