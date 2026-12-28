# Unique scores and isomorphism

**Main claim for review.** Graph Automorphism and Graph Isomorphism both have a verifier whose number of accepting paths is zero on a negative input and a power of two on a positive input. Thus both decision problems belong to $\mathsf{EP}\subseteq\mathsf{ListP}$. This gives an affirmative argument for the question about Graph Automorphism in [Borchert, Hemaspaandra and Rothe, Section 4](https://arxiv.org/pdf/cs/9907041#page=11). Historical priority is unverified. P versus NP remains open.

## Start with a unique maximum

The most useful intermediate condition here is $\mathcal M$. Allow any polynomial-time witness test together with a polynomial-time integer score in a polynomial-size range $0,\ldots,s$. A negative input has no witness. A positive input has exactly one highest-scoring witness. There is no restriction on the number of lower-scoring witnesses.

For [Graph Automorphism](structure.md#3-applications-to-permutations) score a nonidentity automorphism first by how long it fixes the initial vertices and then by where the first moved vertex goes. At the best pair there cannot be two automorphisms, since their quotient would fix a longer initial segment. For Graph Isomorphism, verify a canonical description of a subgroup and a coset, scoring by the bit length of the subgroup order. The full group wins uniquely. These arguments use the stabilizer observation of [Köbler, Schöning and Torán](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/gi-low.pdf#page=11) and the permutation algorithms in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002).

The [unsigned counting lemma](structure.md#2-turning-the-last-nonempty-row-into-a-power-of-two) is the link to EP. If $c_i$ witnesses have score $i$, form a new witness predicate with count
$$
 F_i=F_{i-1}+c_i(2^{t_{i-1}}-F_{i-1}),
$$
where $t_{i-1}$ is the previous witness length. The second term counts old strings **failing** the old test, paired with a new witness. When $c_i=1$ this gives exactly $2^{t_{i-1}}$. Empty later levels preserve the count. Only one recursive evaluation on a given old string is needed at each stage. The same argument permits any base $b\ge2$, even supplied in binary.

## Candidate classes

The [Complexity Zoo](https://www.complexityzoo.net/Complexity_Zoo) provides the starting points below. Inclusions use total languages on ordinary binary inputs. Symbols in calligraphic type are local notation for verifier conditions. No claim is made that a definition lacks earlier equivalents.

| Established candidate | What changes between P and NP | Why study it here |
|---|---|---|
| [UP and FewP](https://complexityzoo.net/Complexity_Zoo%3AF) | One or polynomially many accepting witnesses | First test of a method for removing ambiguity. Both fit into the affine construction. |
| [EP](https://arxiv.org/abs/cs/9907041) | Every positive witness count is a power of two | A natural target for symmetry, even when the original number of automorphisms has odd factors. |
| [ONP](https://eccc.weizmann.ac.il/report/2011/023/revision/5/download/#page=6) | One untrusted witness works simultaneously for all positive inputs of each length | An alternative way to ask when advice can safely be guessed. |
| [Limited nondeterminism, $\beta_2\mathsf P$](https://www.complexityzoo.net/Complexity_Zoo%3AB) | At most $O(\log^2 n)$ guessed bits | A way to restrict witness length independently of multiplicity, with a group example below. |
| $\mathsf{NP}\cap\mathsf{coNP}$ | Both answers have short proofs | Equality with NP would imply closure of NP under complement. |
| $\mathsf{NP}\cap\mathsf{SPP}$ | A positive witness test and a signed exact decision test | The two tests can be unrelated. Requiring a single signed test supported only on positive instances gives a more concrete target. |

The ONP upper endpoint has a precise meaning. As in [the input-oblivious proof system results](https://www.wisdom.weizmann.ac.il/~oded/PDF/opps.pdf#page=5), $\mathsf{ONP}=\mathsf{NP}$ exactly if $\mathsf{NP}\subseteq\mathsf{P/poly}$. The common witness is advice in one direction. In the other direction, supply circuits deciding all relevant existential prefix queries for an NP verifier at one input length. Walk to a purported witness and check it deterministically. Even misleading circuits cannot make a negative instance pass. This is the distinction between ordinary advice and an untrusted common witness.

For $\beta_2\mathsf P$ consider isomorphism of groups given by full multiplication tables. Greedily choose generators on the source side. Each enlargement at least doubles the generated subgroup, so a group of order $n$ needs at most $\log_2 n$ choices. Guess their images, extend through a fixed generation record, then check bijectivity and the whole table. This uses $O(\log^2 n)$ bits. The coset proof in [Section 3](structure.md) also puts this language in $\mathcal M$, using the permutation action on the table. Guessing only $O(\log n)$ bits for a polynomial-time verifier would allow exhaustive polynomial-time enumeration. For the wider context of limited guesses in algebraic isomorphism see [the quasigroup literature](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/wagner/QGroupIso_22Jul10.pdf#page=4).

Some familiar names can mislead in this comparison. SPP alone is not known to be inside NP. A promise such as zero versus one solution needs an explicit interpretation on all inputs. Also the [Zoo's GI class](https://www.complexityzoo.net/Complexity_Zoo%3AG) uses Turing reductions, whereas the isomorphism theorems here concern the decision languages. We do not assume all adaptive GI oracle computations belong to NP.

## The two chains to investigate

The first chain follows the information available at each prefix of a possible witness.
$$
 \mathsf P\subseteq\mathsf{UP}\subseteq\mathsf{FewP}
 \subseteq\mathcal A_0\subseteq\mathcal A\subseteq\mathcal M
 \subseteq\mathcal B\subseteq\mathcal E\subseteq\mathcal D
 \subseteq\mathsf{NP}\cap\mathsf{SPP}\subseteq\mathsf{NP}.
$$
We also have $\mathcal M\subseteq\mathsf{EP}\subseteq\mathsf{ListP}\subseteq\mathsf{NP}$. The second chain concerns lists of witness tests.
$$
 \mathsf{UP}=\mathcal I_1\subseteq\mathcal I_2\subseteq\cdots
 \subseteq\mathcal I_{\rm poly}\subseteq\mathcal D.
$$
Here $\mathcal M\subseteq\mathcal I_{\rm poly}$ by using one test per score. The converse is not assumed.

| Note | Definition and main consequence |
|---|---|
| [Affine witnesses](algebra.md) | In $\mathcal A$ the witness set is empty or affine over the binary field. In $\mathcal A_0$ one can also test the direction space, required to be zero on negative inputs. A coding argument embeds all of FewP in $\mathcal A_0$. |
| [Prefix prediction](circuits.md) | In $\mathcal B$ a #P count gives the right next bit when exactly one child has an accepting continuation. Requiring zero also at dead all-zero prefixes gives precisely $\mathcal M$. Allowing signed counts instead gives $\mathcal E$, equivalently a verifier whose prefix extension language is in SPP. |
| [Lists and support](counting.md) | $\mathcal I_k$ needs $k$ counts, all zero on negative inputs, with at least one equal to one on positive inputs. In $\mathcal D$ two counts both vanish on negatives and differ by one on positives. We have $\mathcal D=\mathsf{NP}$ exactly if $\mathsf{NP}\subseteq\mathsf{SPP}$, equivalently if a uniform GapP comparison can select the satisfiable formula when exactly one of a pair is satisfiable. |
| [Isomorphism and separations](structure.md) | A unique optimum suffices for EP and SPP. The tensor comparison argument cited there gives $\mathcal D$ under its stated hypotheses. Two further oracle separations distinguish optimizing a score from both testing affine sets and isolating one unspecified row. |

## How much evidence is there against collapse?

The oracle constructions can be interleaved using distinct address tags. At every stage all bits outside the fresh block are held fixed and the relevant lengths are permanently frozen. Thus for **one oracle** $O$,
$$
\begin{aligned}
 \mathsf P^O &\subsetneq\mathsf{UP}^O\subsetneq\mathsf{FewP}^O
 \subsetneq\mathcal A_0^O\subseteq\mathcal A^O
 \subsetneq\mathcal M^O\subsetneq\mathsf{EP}^O\subsetneq\mathsf{NP}^O,\\
 \mathcal M^O&\subseteq\mathcal B^O\subseteq\mathcal E^O
 \subsetneq\mathcal D^O\subsetneq\mathsf{NP}^O\cap\mathsf{SPP}^O
 \subsetneq\mathsf{NP}^O,\\
 \mathcal I_k^O&\subsetneq\mathcal I_{k+1}^O
 \quad\text{for each fixed positive }k,\qquad
 \mathcal I_{\rm poly}^O\subsetneq\mathcal D^O .
\end{aligned}
$$
For the strict step from $\mathcal M$ to EP use $\mathcal M\subseteq\mathsf{SPP}\subseteq\oplus\mathsf P$ and the EP versus parity construction. For the strict step from $\mathcal E$ to $\mathcal D$ use $\mathcal I_2\subseteq\mathcal D$ and the second separation in [Theorem 3](structure.md). These are barriers to proofs that relativize. They give no ordinary strict separation.

## The next three tests

1. **Can dead prefixes be handled without changing the live cases?** Start with $\mathcal B$. Force the count to vanish when a prefix of all zeros has no completion. The exact equivalence in [the prefix note](circuits.md#2-exactly-what-vanishing-on-dead-prefixes-buys) shows why this one change would give a unique optimum and hence powers of two. Multiplying by a count of completions can turn a forced one into a large integer.
2. **Can tensor comparison reach $\mathcal M$?** The permutation proof suggests looking for a uniquely encoded largest subgroup or coset under a polynomially bounded score. The signed tensor proof supplies the weaker supported count. The missing step is to certify that unique optimum with a polynomial-time predicate on the given representation.
3. **Can one order a polynomial list so its final nonempty row is unique?** This would move $\mathcal I_{\rm poly}$ to $\mathcal M$ if it could be done uniformly for every list, even allowing a change of verifier. The two-row oracle example already obstructs a fully relativizing solution. A more focused target is a list arising from explicit algebraic data.

Resolving a containment strictly anywhere in a genuine P-to-NP chain would separate P from NP. Proving equality at one interface alone need not settle either endpoint.
