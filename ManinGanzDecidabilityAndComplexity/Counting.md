# Counting the orbits of the triangular action in every fixed degree

This appendix uses the notation and construction of [the main proof](Extension.md), especially §§1–3. We count the orbits of the **specific** triangular action $T$ of multiplier $m$ there. As in that proof the target can vary, $d$ is fixed, and all polynomial evaluations of simplicial data are in fixed degrees. Throughout we assume $\mathrm{cd}(X,A)\le d$. The promises on $Y$ are those of Theorem 1.

**Theorem 4.** Both the number of full $G$-orbits and the number of orbits of any free complement of $\operatorname{Tor}G$ belong to #P uniformly. At every fixed $d\ge3$ both problems are #P-complete under polynomial-time Turing reductions already for one fixed target for each $d$. At $d=2$ both are in FP.

We give the proof, including the bit complexity of the homotopy calculations. The loop-group induction follows the approach of [Filakovský and Vokřínek, Theorem C](https://arxiv.org/abs/1312.2337). Here we work directly on the ordinary stages and calculate binary powers and products by extending over a finite two-dimensional complex. This avoids any need for a bound on the sizes produced by many successive calls to a homotopy composition procedure.

## 1. Computing self-homotopies

Let $\mathcal M_j$ denote the Kan space of maps to $P_j$ with the prescribed boundary fixed. Every indicated basepoint in $\mathcal M_j$ is given by explicit cochains. The forgetful maps between successive spaces are Kan fibrations, possibly missing entire components. Over a map $y$ at stage $j-1$ with a specified lift, the fibre is a torsor for the simplicial abelian group of relative maps to $K_j$. Its components are $G_j$ and its fundamental group is $H^{j-1}(X,A;L_j)$.

Write $\Gamma_j(y')=\pi_1(\mathcal M_j,y')$ for a lift $y'$ of $y$. The relevant exact sequence is

$$
H^{j-1}(X,A;L_j)\longrightarrow\Gamma_j(y')
\longrightarrow\Gamma_{j-1}(y)
\xrightarrow{\ \partial\ } G_j .
$$

The first image is central. Indeed translating a loop in the total space pointwise by a loop of fibre translations gives a square interchanging the two loop compositions. Monodromy acts by translations on fibre components, since a lifted path can be translated by any constant relative $K_j$-map, so $\partial$ is a homomorphism. Consequently these fundamental groups are nilpotent of class at most $j-1$, by induction from $\mathcal M_1$. To evaluate $\partial$, lift a given loop by solving the single linear cochain equation for its last coordinate on the relative cylinder with prescribed starting value. The endpoint minus the starting value gives the class in $G_j$.

**Straight-line composition.** Suppose a finite straight-line program requests products and inverses of given loops at one basepoint. Start with a bouquet of oriented simplicial loop edges, one per input, using a simplicial set with a single vertex. For each multiplication attach a triangle with its two consecutive edges the two input edges, and its third edge fresh. For an inverse attach a triangle with first edge the input, long edge constant and second edge fresh. These are pushouts of horn inclusions even when old edges coincide. The inclusion of the starting bouquet into the resulting simplicial set $W$ is therefore a trivial cofibration. The output edges represent the requested operations in the fundamental groupoid.

To realize the entire program, extend the given map on the bouquet to $W$ into the Kan mapping space. Concretely solve for the cochains on $X\times W$ with the bouquet and $A\times W$ prescribed, in increasing Postnikov order. Every chosen lower extension admits an extension one stage higher by the lifting property of the mapping-space fibration against the trivial cofibration. The equations at each stage are linear once the earlier coordinates have been found. This is polynomial in the program and input sizes since through degree $d+1$ the product has polynomial size, and only $d$ stages are used. Binary powers require programs of length linear in bit length, by repeated squaring. The same triangle construction with several vertices realizes products and inverses of composable paths.

**Generators of the kernel.** Given generators $\gamma_1,\ldots,\gamma_s$ for $\Gamma_{j-1}$, compute the kernel of $\mathbb Z^s\to G_j$ on their obstruction values. For each generator of this lattice include the word with the prescribed powers in that order. Also include the simple iterated commutators in the generators of weights 2 through $d$, nested to the left. The latter generate the derived subgroup. In fact the weight-$i$ commutators generate the $i$th lower central quotient modulo the next term, by the commutator product identities and induction on weight. Descending from the vanishing term proves the assertion. Every element of $\ker\partial$ has an exponent vector in the lattice for any chosen representing word, and removing the corresponding product of lattice words puts it in the derived subgroup. This proves kernel generation. There are polynomially many listed words since $d$ is fixed, and all are realized by the construction above.

Lift each of these loops, adjusting its endpoint back to $y'$ by a vertical homotopy, possible since the obstruction vanishes. Such a homotopy is given by solving the linear equation for the top coordinate with stationary lower map. Append generators of the first image in the exact sequence, given by suspended relative cocycles. This constructs generators of $\Gamma_j(y')$. All recursions have fixed depth, so the number and total bit size of representatives are polynomial.

The same induction gives a polynomial relative path test returning a path when one exists. First join the projections. Lift that path from the given start. Its endpoint differs from the desired one by an element of $G_j$. The possible changes to this difference are precisely the image of $\partial$ at the lower endpoint, since any two lower paths differ by a loop. Solve for a word in the loop generators realizing the needed change, then lift that word and use a vertical homotopy. All these operations use the preceding polynomial constructions. This argument for ordinary stages does not require torsion $k$-invariants.

## 2. One branch per orbit

In the associativity proof of §2 of the main text carry out the homotopy at stage $j$ on $K_{\le j}^2\times P_j$ times the interval. This works because both the endpoint maps and their corrections through that stage are pulled back from that product. Pull the lower homotopy up at the next step, scaling as before. This choice gives compatible actions at every truncation with the same final multiplier. Denote their acting groups by $G_{\le j}$.

Suppose a canonical lower representative $y$ and generators for its stabilizer $S\le G_{<j}$ are already available. Lifting is invariant on its orbit by the triangular action and homotopy lifting. Solve the linear system for one lift $y'$ and discard the branch if this fails. Over the component of $y$ the classes of lifts are a torsor for

$$
G_j/I,\qquad I=\partial(\Gamma_{j-1}(y)).
$$

This follows by the same loop-translation argument as in the main proof. We now show that the action of $S\oplus G_j$ on this torsor is by translations.

For any parameter $u$, translating the original lift vertically by $v\in K_j$ changes the output top coordinate by $v$ up to a relative coboundary. In fact the universal difference

$$
T_j(u,y'+v)-T_j(u,y')-v
$$

of top coordinates on $K_{\le j}\times P_j\times K_j$ is closed since the lower outputs agree. It vanishes when $v=0$ and when $u=0$. Relative to the union of these faces the cohomology in degree $j$ vanishes, since the two reduced factors start in degrees 2 and $j$. Thus it has a primitive vanishing on the faces. After pullback the primitive vanishes on the marking. Transport along any lower path also commutes with vertical translation. It follows that the stabilizer action on the torsor commutes with all translations and therefore consists of translations.

Compute the offset homomorphism

$$
\eta:S\oplus G_j\longrightarrow G_j/I.
$$

For a generator of $S$, apply its image with last parameter zero to $y'$, join its projection back to $y$ by the polynomial path test, lift that path and read the final difference modulo $I$. The result is independent of the path modulo $I$. On $G_j$ the homomorphism is multiplication by $m/q_j$ followed by projection. The stabilizer of every chosen lift over $y$ in the whole group is precisely $\ker\eta$, since a stabilizing element has to stabilize the lower class. Its generators as a subgroup of $G_{\le j}$ are computable by integer normal forms, solving on a generator list and mapping the resulting relations back to $G_{\le j}$. No enumeration of $S$ is required.

Distinct full orbits over the lower orbit are now indexed exactly by

$$
(G_j/I)/\operatorname{im}\eta .
$$

This group is finite since the denominator contains the image of $(m/q_j)G_j$. Use deterministic normal forms to choose representatives, adding the corresponding vertical cocycle to $y'$. Begin at the sole stage-one orbit. At each step guess the canonical binary coordinates of one quotient element, rejecting out-of-range strings. Use fixed bit lengths per cyclic coordinate and deterministic choices in all other computations. This gives one accepting path per full orbit. The depth is fixed and all work along one path is polynomial, proving #P membership.

For free-complement orbits multiply each leaf by $|\operatorname{Tor}G|/|\ker\eta|$ using one extra bounded integer guess. The final stabilizer is finite by (1) of the main proof, and its order is computable by normal forms. Each orbit of the full group splits into exactly that many free-complement orbits. This proves the second membership claim. A branch can die late because the next obstruction can be nonzero. The construction gives no polynomial-delay assertion in general.

## 3. Lower bounds

At $d=2$ a nonempty mapping set is a free transitive $G_2$-torsor, so the full count is one and the free-complement count is $|\operatorname{Tor}G_2|$. At every fixed $d\ge3$ use the Moore space $M$ and unmarked 3-dimensional graph sources from §5 of the main proof. Its rational contractibility ensures all the required invariants are torsion. The acting group has only degrees 2 and 3 on these sources and is an elementary abelian 3-group. Here $q_3=3$, and $m$ is divisible by 9 by the formula in §2. Thus the primary translations and pure secondary translations are zero.

We verify that there is no residual parameter effect from degree 2 on the secondary classes in this specific construction. In the final associativity round the stage-three scaling $s(q_3)$ is divisible by 3. This precomposes the **entire** action by a parameter power that is zero on all maps from these sources up to homotopy. The resulting action is therefore trivial on classes. Both counts equal the ordinary number of homotopy classes. The single-query recovery of proper 3-colourings in §5 and the graph partition dichotomy there give the claimed hardness. The full-orbit lower bound uses this particular scaled action, whereas the free-complement count on finite groups is independent of the action.

## 4. Exactly when polynomial delay is possible

For the scaled action, take the list format to consist of representatives with stabilizer **generators**. Delay includes the time to the first output or the empty answer, and to termination after the last output. For $d=2,3$ this format admits polynomial delay uniformly on the promises above. For each fixed $d\ge4$ it admits polynomial delay uniformly **if and only if** $\mathrm P=\mathrm{NP}$. The same statement holds for representatives for the free-complement action.

Indeed, the algorithm of §2 first tests the primary linear system. At $d=3$ every primary solution extends, because $H^4(X,A;L_3)=0$. Thus after the initial test there are no dead branches. Enumerate canonical normal-form indices by mixed-radix counters in depth-first order, with the polynomial operations of §2 at each node. Free-complement representatives within a full orbit are obtained by applying representatives of $\operatorname{Tor}G/S$ where $S$ is its stabilizer. This is another finite abelian enumeration and each free stabilizer is trivial.

For larger fixed $d$, a polynomial delay bound decides emptiness in polynomial time. The graph reduction of the main proof uses four-dimensional pairs, already satisfying the strengthened cohomological dimension bound $\mathrm{cd}(X,A)\le d$. Conversely, given $\mathrm P=\mathrm{NP}$, at any prefix of the polynomial-length branch code of §2, test in polynomial time whether it extends to an accepting branch. Use the language of accepting extensions for the polynomially clocked verifier, so the argument is valid on promised inputs. Traversing only successful prefixes has polynomial delay, since the binary tree has polynomial depth. This proves both assertions.
