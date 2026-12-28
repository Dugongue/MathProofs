# Black-box group isomorphism beyond solvability

## Main results

**Abstract isomorphism of arbitrary permutation group sections is in $\mathrm{SPP}$**, by the argument in [the section theorem](layers.md). The input consists of generators for $K\trianglelefteq H\le S_n$ on each side and the objects being compared are the abstract groups $H/K$. There is no requirement to preserve either original permutation action. Taking $K=1$ gives the usual generator-input PERM-ISO problem. The opening remark of [Das, Section 2.6](https://www.imsc.res.in/xmlui/bitstream/handle/123456789/179/Bireswar-HBNI%20Th19.pdf?sequence=1#page=36) specifically records the question of membership in $\mathrm{SPP}$ and lowness for $\mathrm{PP}$. This is a historical reference, with no claim of priority over all subsequent work.

Lowness follows directly. In a PP gap computation guess all oracle-answer bits and multiply by independent copies of the signed bit or its complement for each answer. For every path the truthful answers have mass one, and the first error has mass zero. This preserves the entire gap and hence its sign. See also [Fenner, Fortnow and Kurtz](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

**For raw black-box generator lists, the solvable radical can be arbitrary.** Write $G=\langle g_1,\ldots,g_t\rangle$, $R=\operatorname{Rad}(G)$ and $J=G/R$. Write $\mu(T)$ for the least index of a proper subgroup in a nonabelian simple group $T$. With a unary bound $B$, [the raw theorem](radical.md) gives a single signed decision bit for
$$
 [G_1\simeq G_2]\ \prod_{i=1,2}
 [\mu(T)\le B\text{ for every simple direct factor }T\text{ of }\operatorname{Soc}(J_i)] .
$$
The empty condition holds for solvable groups. There is no input order, radical, quotient action or list of simple factors. Unique element encodings of charged length and group operations are assumed. The lists may generate proper subgroups of the ambient domains. Relative to group oracles the complexity statements are relativized. When encodings are recognizable and the group family has polynomial-time operations, reject malformed lists first.

Up to polynomial rescaling the simple-index promise is equivalent to either of the following.

* The quotient by the solvable radical has polynomial faithful permutation degree.
* Every nonabelian composition factor has polynomial minimum proper subgroup index.

Indeed the intrinsic action on minimum-index subgroups has degree at most $CbB^2$ for $b$ bounding the order logarithm. Conversely restriction of any faithful action gives the component bound. Every nonabelian composition factor is a section of the radical quotient and the point-stabilizer descent in Lemma 3 of the section theorem bounds its minimum index by the same permutation degree. This includes arbitrary alternating factors and their mixtures with all other factors meeting the bound.

## Beyond polynomial permutation degree

Now suppose either the list generates the entire recognizable group domain or the exact order of the generated subgroup is given in addition to ambient recognition. Allow every socle component above the bound to be $\operatorname{PSL}_n(q)$ for arbitrary $n\ge3$ and prime power $q$. No parameters, fields, group decompositions or quotient maps are supplied. Components within the bound can have any type. Here are the conclusions of [the combined theorem](top.md) and [the overlapping-prime theorem](overlap.md).

| Hypothesis in this enlarged family | Conclusion |
| --- | --- |
| Arbitrary solvable radical | Uniform signed recognition of the family, group and radical order bits, radical membership on group elements |
| Arbitrary radical, for comparison | Abstract isomorphism in $\mathrm{SPP}/\mathrm{poly}$, or uniform with specified field lists |
| All primes in the radical polynomially bounded | Uniform $\mathrm{SPP}$ isomorphism |
| All primes in the radical quotient polynomially bounded | Uniform $\mathrm{SPP}$ isomorphism |
| The large components lift to a product of special linear groups modulo a central subgroup, centralizing the radical | Uniform $\mathrm{SPP}$ isomorphism |
| The Hall subgroup of the radical above a common polynomial cutoff $c\ge b^2+1$ is abelian | Uniform $\mathrm{SPP}$ isomorphism, including all abelian radicals |

Each comparison row gives a separate sufficient condition, shared on the two sides. In particular the last result permits a prime larger than the cutoff to divide both the radical and the quotient, with nonsplit extensions and nontrivial action. All polynomial bounds are fixed in the problem family or explicitly charged. The order alternative concerns the generated subgroup itself. An order for a strictly larger ambient group does not suffice for that argument.

## Proof map

1. [Intrinsic domains and simultaneous comparison](layers.md) replace the action on the original points by the action on all small-index maximal subgroups of the simple socle factors. The [maximal subgroup zeta bound](https://www.ma.imperial.ac.uk/~mwl/zeta3.pdf#page=2) controls the number of actual subgroups. A rooted primitive action gives one code per subgroup. Inclusion and exclusion check completeness of the list. Fixing a top comparison and all abelian layer maps leaves only a solvable group of choices at successive extension steps.
2. [Recovering the quotient](radical.md) checks a candidate permutation tuple by a presentation. Its relator closure in the input gives a quotient **of the candidate**. Nontriviality on each socle factor forces injectivity. Canonical numbering then gives uniqueness. The Hall comparison is extended to a nonsolvable external group.
3. [Projective frames](socle.md) treat large projective linear groups. Each identification of a socle gives a tuple of automorphisms. The tuples form one free orbit, counted with total signed weight one by different normalizations at different primes. The large nondefining primes use norm fibres on field blocks.
4. [The operator argument](operators.md) removes multiplicity from lifting a short quotient presentation to the black box. At each abelian layer the generator markings force the relator displacement map to be injective. Operator rows killing that displacement recover a preferred generating list. This works even when no splitting exists.
5. [Joint matrix tests](mixed.md) handle arbitrary mixed characteristics with supplied lists of field units or length advice. At a large prime the defining projections and the nondefining projections use a single generated solvable overgroup for all subgroup digits. This retains dependencies across projections.
6. [The combined theorem](top.md) joins the two kinds of components and removes inner choices before a permutation comparison. Its central-cover case uses a subgroup of the automorphism group surjecting onto the outer group whose primes are all small.
7. [Overlapping primes](overlap.md) keep the abelian Hall extension itself. Correcting the lifts changes the relator vector by an additive image. Quotient by that image and mark the remaining class in a diagram of finite abelian groups.

## Dependencies and limits

These are research proofs building on earlier signed-counting arguments. The principal inputs, cited by mathematical title in the notes, are *Group-structured witnesses and canonical coset representatives* for generated solvable groups and permutation selectors, *Matrix cosets from tests on products of fields* for simultaneous matrix tests, *Exact signed counts for tensors over finite rings and for groups of class two* for additive diagrams, and *Isomorphism of solvable groups with unique encodings* with its prime cutoff, Hall and Lie ring lemmas. The proofs require the actual affine extension checks. Isomorphism of the successive derived quotients alone is insufficient.

A signed bit is an integer gap equal to zero or one. A signed sum of mass one on frames can have negative weights. It gives bits constant on truthful frames, with no general claim of choosing a particular frame deterministically. No division by an unknown number of choices is assumed.

**Unrestricted finite black-box group isomorphism remains open in this work.** Three issues survive. First, large simple types outside the indicated family need appropriate presentation and frame arguments. Second, for the large-component construction a guessed lift may lie outside a proper generated subgroup of unknown order. Third, with unrestricted radical primes the joint matrix proof uses advice unless a further argument such as the Hall or additive construction applies. The results do not imply a deterministic polynomial-time isomorphism algorithm. The manuscript has undergone internal review only.

A concrete boundary is the family $\operatorname{PSL}_2(p)$ for primes $p\ge 13$ congruent to one modulo four, with short matrix encodings. There are infinitely many such primes by considering odd prime divisors of one plus the square of twice a proposed finite product. Every faithful permutation action has degree at least $p$ by the presence of an element of order $p$. Simplicity gives the same lower bound on proper subgroup index. The largest prime-power divisor of $p(p-1)(p+1)/2$ is $p$, since the odd nondefining parts divide one of the neighbors and the two-part equals the two-part of $p-1$. This rules out the types of rank parameter $n\ge3$ by the order argument in the projective proof. Thus even the extended hypothesis on simple factors does not follow from a polynomial bound on encoding length. This example identifies a limit of the method, without asserting any hardness result for that family.
