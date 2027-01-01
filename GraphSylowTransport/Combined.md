# A certificate on the action on orbits

Here we combine [Central](Central.md), [Transport](Transport.md) and [Trees](Trees.md). The resulting verifier has **no color-refinement test** at any level. It uses no bound on the number of conjugacy classes of subgroups of prime order. Its main hypothesis concerns the size of certain local permutation images. As elsewhere, the growing-degree string algorithms are external manuscript inputs. Work on graphs or explicit relation tables of fixed arity with input length $N$ and $n$ points.

## 1. A test for a given subgroup

For a given $p$-subgroup $U\le G=\operatorname{Aut}(X)$ assume its image on each of its point orbits is cyclic. Let $\Lambda(U)$ consist of the genuine automorphisms preserving the orbit partition and conjugating the cyclic permutation group on each orbit to its counterpart. Conjugations need only respect those individual groups. Thus
$$
                          N_G(U)\le\Lambda(U)\le G.
$$
Use the corresponding notion of admissible map for two objects with groups $U,U'$. All admissible comparisons, when nonempty, form a coset by composition and inversion.

Use either the orbit set or the terminal blocks of Transport, Section 4, choosing the convention in advance. Write $Z_U$ for this set and $J_U$ for the permutation image of $\Lambda(U)$ on it. Color the set by the types specified there. Take a polynomial-time list of polynomially many rooted trees on $Z_U$, equivariant as a **family under admissible comparisons**, as in Trees. A simple choice is one tree first splitting by the named types and then into points, suppressing unary nodes. More generally one can use relations on these points functorially inherited from the input. For example, counts of edges between the blocks give a colored ordered-pair table, from which connected components at any fixed threshold can be used.

The requirement at $U$ is that one such tree $T$ qualify for $J_U$ at some prime $r$ as in Trees, (1). Use $N$ for the size bound and the stabilizer $(J_U)_T$ in the definition of the local losses. The prime $r$ need have no relation to $p$.

**Proposition 1.** The requirement at $U$ is recognizable with exactly one successful transcript when true. That transcript gives generators of $\Lambda(U)$. On two successful instances we can decide existence of an admissible comparison and find one when it exists, with one successful transcript including for the empty answer.

**Proof.** The key is that we have all the operations demanded by Trees on the hidden group $J_U$.

* A specified permutation on $Z_U$ can be tested for an actual lift, and the entire kernel on $Z_U$ can be found. These are prescribed bijections in Transport, Sections 3 and 4, including the fixed lifts through all earlier mergers.
* For a coset of permutations or bijections on $Z_U$ in $\widehat\Gamma_d$, $\log^2(d+2)=O(\log(N+2))$, we can compute the entire set of admissible maps above the coset. First impose types by string transport. Apply Transport, Sections 3–4 with the given coset on the terminal set. This gives emptiness or a representative and subgroup generators on the original points. Projecting back gives the corresponding answers on $Z_U$. Extra constraints on ordered tuples of $Z_U$ such as the second tree in Trees, Section 2 are imposed on the supplied coset before this lift.

Thus the candidate table and all its intersections in Trees can be checked with these computations. In its double-tree comparison the adjusting element of the target image lifts by definition. The transported coset is therefore complete for the existence test. We obtain the full $J_U$ on the unique path. To obtain $\Lambda(U)$, lift each generator and include the kernel. This proves the first assertion.

For two successful instances use the two known image groups. Try all pairs of qualifying trees at common primes. If any admissible comparison exists it transports a qualifying tree and conjugates the corresponding tree stabilizers. Adjust its target image by a tree stabilizer element to match the chosen Sylow subgroups there. The correction lifts, so one trial succeeds with the expanded trees. Conversely accepted lifts are genuine. The loop over all trials is deterministic once the tables are known. $\square$

## 2. Unambiguous comparison with large abelian Sylow subgroups

Fix $p$ and suppose a Sylow $p$-subgroup $S$ is abelian with $|S[p]|>(n+2)^c$ for the absolute cutoff of Central. Suppose the requirement of Section 1 holds at $S$ and at each line in $S[p]$. In particular $S$ induces cyclic groups on its orbits. Different trees and primes may qualify in different tests.

**Theorem 2.** Full group recovery is unambiguous. There are polynomial-time unambiguous verifiers for comparison and noncomparison on the two-input promise. On arbitrary inputs any accepted group table is the full group. It suffices to impose the line requirement just at the $O(n^2)$ lines selected deterministically by Central on the true table.

**Proof.** Use the canonical proposed group $B$ and its deterministic Sylow subgroup $S$ as in Central. Require abelianness, the size test and cyclic images. Instead of the initial marker family, apply Proposition 1 just at $S$ and require $\Lambda(S)\le B$. This forces $S$ to be Sylow in $G$ and gives $N_B(S)=N_G(S)$. Compute the line list of Central, Section 2 and require Proposition 1 and $\Lambda(U)\le B$ for each listed line. There is no disjunction over which tests to execute. Each accepting auxiliary transcript is unique.

The proof of Central, Sections 3 and 4 uses just the inclusions $N_G(S)\le B$ and $N_G(U)\le B$ for the selected lines. It therefore gives $B=G$. Conversely the true table passes under the stated hypotheses. On two inputs with successful tables compare at the two selected Sylow subgroups by Proposition 1. Existence of an isomorphism implies existence of one aligning those Sylow subgroups by Sylow conjugacy, hence an admissible comparison. The reverse follows from the genuine relation checks. $\square$

For fixed rules and prime this also puts the total language of pairs with two passing tables and an isomorphism in UP, and likewise with nonisomorphism. One may allow a polynomial list of primes for an existential positive test in FewP by guessing the prime uniquely encoded. The promise at both ends then uses a common working prime.

The logic of this combination matters. A failed unambiguous test is not a deterministic negative answer. The construction only uses **required** tests and only uses deterministic subroutines to choose which lines to check once the preceding tables are supplied. Replacing a deterministic loop over available markers by an instruction to skip unsuccessful unambiguous computations would give no such verification argument.

## 3. A separation for the tree theorem itself

The disjoint triangles in Trees give a direct illustration of why it can help to work without both earlier tests. For $m=2^k$ take the $m$ triangles and $p=2$. Inside each triangle fix a transposition. A Sylow group is $C_2^m\rtimes W_k$, where $W_k$ is the full binary tree group on $m$ leaves. The orders give this immediately since $v_2(m!)=m-1$ and the binary tree has $m-1$ internal nodes.

The products of the fixed transpositions correspond to subsets of the $m$ triangles. Conjugation inside the Sylow group acts on them by $W_k$. If $u_k$ is the number of orbits of subsets then
$$
                 u_0=2,\qquad u_{k+1}=u_k(u_k+1)/2
$$
by unordered pairs of child types. Since $u_1=3$, iteration of $u_{k+1}/2\ge (u_k/2)^2$ gives $u_k-1=2^{\Omega(m)}$ nonidentity classes, hence that many classes of lines.

Moreover the line supported on one triangle has a normalizer containing $S_{m-1}$ permuting the remaining triangles. An equivariant auxiliary graph on polynomially many points retaining the original vertices would contain this action in its induced group. A successful bounded-root history of threshold $d$ would give a subgroup of polynomial index in $S_{m-1}$ in $\widehat\Gamma_d$ by intersecting the projected rooted subgroup with $S_{m-1}$. By [Lines, Section 5](../GraphSymmetryClosure/Lines.md) its order is at most $(16d)^{m-2}$, impossible compared to $(m-1)!$ when $\log d=O(\sqrt{\log N})$ and $N$ is polynomial in $m$. Thus the representative-list and full-line refinement tests both fail at this prime. The component tree in Trees has local loss zero. This is a separation of sufficient tests. The triangle graphs themselves are elementary to recognize.
