# Graph isomorphism with a transitive solvable radical on imprimitive actions

Let $X$ be an explicit finite simple graph, $G=\operatorname{Aut}X$ and $R=\operatorname{Rad}G$. Assume $R$ is transitive. We study the case where $G$ preserves a nontrivial partition. Such partitions need not be supplied. The hidden-chain results also work for explicit colored relation tables of fixed arity.

## A numerical sufficient condition

In degree $n=p^k>1$ let $P$ be a Sylow $p$-subgroup of $G$ and $F=O_p(G)$ its largest normal $p$-subgroup. Write $r=d(F)$ and $t=d(P)$ for minimum generator numbers. For any fixed $c$, it suffices that
$$
         r^2+\min\{r\log_p[P:F],\,tr^2\}\le ck .
$$
On this promise the full group is recovered by exactly one polynomial-time witness. On two promised inputs the entire comparison coset, including the empty answer, has the same guarantee. Hence GI on the promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

In particular $r^3=O(k)$ suffices, and $r^2=O(k)$ suffices when $P$ is normal. There is no rank bound on successive centers, no bound on the number of invariant chains, and no hypothesis that $F$ is transitive. In the [examples](Centers.md#3-graphs-with-large-central-rank) the first central rank can grow linearly in $k$, including in graphs with a nonsolvable quotient. These conditions leave the general imprimitive case open.

## Proofs and other sufficient conditions

* [Filtration](Filtration.md) lists subgroups of a permutation $p$-group at a cost depending on generator number and index. One matrix on the Frattini quotient determines all later maps on the lower exponent-$p$ central series. This keeps the cost of handling large sections separate from the cost of finding the subgroup.
* [Hidden chains, Theorem 3](Hidden.md) allows a sequence of normal $p$-subgroups in successively induced groups. First it rules out a false Sylow proposal. At the top it forces the radical of the induced action into the proposed image and uses the simultaneous local tests of [GraphTranslationRecovery](../GraphTranslationRecovery/Recovery.md). Each test is imposed through actual graph comparisons, including the kernel. This step needs no quotient graph with a prescribed automorphism group.
* [Centers, Corollary 4](Centers.md) derives the displayed bound and allows additional steps based on colors of central translations.
* [Mixed degrees, Theorem 5](Mixed.md) allows different primes at successive levels. It uses the indicated generator, central dimension and orbit-table conditions at all specified true prefixes. The Sylow subgroup at a step need not be transitive.
* [Coupled fibers, Theorems 6–9](Fibers.md) give a separate reduction through a partition found by an invariant rule. Bounded tuples of fibers detect exactly which quotient maps lift. A second test handles arbitrarily many levels without increasing the arity. Only this route takes [primitive affine comparison](../GraphPrimePowerActions/Bounded.md) as a separate input, with its bound on the number of permuted summands unchanged. The graph version using [exact recognition](../GraphPrimePowerActions/Recognition.md) yields ordinary UP languages.

The lifting arguments build on [GraphLocalActions](../GraphLocalActions/Verification.md) and the Sylow normalizer method of [GraphPrimePowerActions](../GraphPrimePowerActions/Sylow.md). All results here are informal mathematical proofs, with no claim of formal verification or priority.

## Witnesses and domains

Fix all constants and rules in advance. In the hidden-chain tests guess only one subgroup table in the given vertex order. At each pointwise stabilizer of an initial segment record, for each possible next point image, the lexicographically least representative in that stabilizer realizing the image, with blanks for impossible images. The entries generate by successive coset decomposition. Regenerate their group, check that the generators preserve the input and that the group is transitive, and recompute the table from this group. Stabilizer chains give the entries by successive minimization. Use unique encodings and fixed padding. In particular no choices of Sylow subgroups, partitions, bases or local lifts add accepting words.

For the promise results one successful recovery word returns generators on the given points and hence the group order. On two promised inputs accept the unique successful joint word on the computed answer side only. There is exactly one accepting word for that sign and zero for the other. With only the source promised, positive comparison has one word on isomorphic pairs and zero otherwise. Recover the source group, guess a comparison $f$ and check that it is least in $fG$. At position $i$ require $f(i)$ to be minimum among the $f(j)$ for $j$ in the orbit of $i$ under the subgroup fixing all earlier points. These minima are necessary and sufficient successively.

The hidden-chain verifiers need not recognize their promises on arbitrary inputs. In contrast, Theorem 9 gives ordinary UP for membership in its stated class and for the two predicates requiring both inputs to be members and the specified answer. Both pair predicates reject outside that common domain.
