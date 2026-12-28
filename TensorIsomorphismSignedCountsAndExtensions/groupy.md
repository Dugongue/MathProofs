# Group-structured witnesses and canonical coset representatives

[Fortnow and Grochow, Definition 4.7 and Open Question 4.11](https://arxiv.org/pdf/0907.4775#page=9) ask about NP-completeness and unambiguity for languages with abelian groupy witnesses. Their definition requires a group only on positive inputs. The number of valid encodings need not be given. The discussion following the question points out the significance of removing an extra hypothesis that the ambient order is computable in polynomial time.

**Theorem 1.** Every language with solvable groupy witnesses belongs to $\mathrm{SPP}$. Every polynomial-time predicate of the witness count has a GapP characteristic function. This includes abelian groupy witnesses with no ambient order hypothesis. The result relativizes to the oracle used by the verifier and the group operations.

**Theorem 2.** For a solvable group with unique encodings, polynomial-time operations and a supplied ordered generating list, an element test for a subgroup or a possibly empty coset suffices in $\mathrm{FP}^{\mathrm{SPP}}$ to give the following data on the promise.

- A canonical generating list of the tested subgroup and its exact order.
- For a nonempty coset, a canonical representative and the same data for its underlying subgroup.
- The index, intersection tests and a complete invariant for equality of the tested cosets in this common ambient presentation.

The ambient generating list is fixed when comparing outputs. The output is invariant under changes of the test defining the same set. We use the functional promise convention that there is one signed sum for each output bit, correct on promised inputs, with no specified value elsewhere. Below we also allow a nonsolvable permutation quotient. This addresses the coset question of [Arvind and Kurur, Section 7](https://doi.org/10.1016/j.ic.2006.02.002) in those regimes.

Precedents include [Arvind and Vinodchandran on group-definable languages](https://doi.org/10.1016/S0304-3975(98)00218-7), [their work on solvable groups](https://doi.org/10.1016/S0304-3975(96)00100-4) and [Vinodchandran on solvable black-box group problems](https://doi.org/10.1137/S0097539703420651). We distinguish generators of the ambient group from **only a membership predicate** for the unknown set.

## 1. Exact selection in stages

A signed test is a sum of polynomial-time signs over polynomial-length strings whose value is precisely the predicate bit. A polynomial computation using such tests can be followed by guessing a transcript, multiplying by the test for a claimed yes and one minus the test for a claimed no. A transcript first going wrong at a correct-prefix query has weight zero, regardless of subsequent off-promise queries. The same rule works for an output string having a signed equality test with just one surviving value. We use constant nesting depth of test constructions and polynomially many calls within each stage.

Suppose $D(a,V)$ is correct for valid ambient data and a test $V$, and its value for the empty test should be zero. Suppose invalid ambient data are possible only when $V$ is everywhere false. Use
$$
 D(a,V)-D(a,0).
$$
Require all access to $V$ to be by evaluation, with the other data and all polynomial resource caps held fixed. Even on a malformed presentation the two sums agree when the test is empty. Thus a decomposition of the ambient group need only be promised on positive inputs.

## 2. A preferred cyclic series with no order input

Let group elements have unique $b$-bit encodings. Assume the domain is recognized, the group is solvable and the ordered list generates it. The operation $xy^{-1}$ suffices for identity, inverse and product when a group element is known. An empty generating list for the trivial group can be handled by a unique guess of its sole element.

First specify a deterministic choice in terms of abstract subgroup membership. For a list generating $D$, form a generating list for $D'$ by taking generator commutators and closing under conjugation by the generators and their inverses. Retain an entry only if it enlarges the subgroup generated so far. Process the initial list in fixed order and then a queue of retained entries in insertion order. The final subgroup is normal and the quotient is abelian, proving equality. There are at most $b$ insertions at any stage. Iterate along the derived series, which reaches the identity within $b$ strict steps.

Starting at the bottom, enlarge the current subgroup by the next layer's generators in their fixed order, skipping redundant ones. Within a layer, the old subgroup is normal in the enlarged one since both contain the next derived subgroup. Determine the relative order of each new generator by repeated removal of prime factors from its ordinary order whenever the reduced power lies in the old subgroup. Split each cyclic step into prime steps by adjoining powers in a fixed order of the prime factors. Thus a deterministic prescribed series, read in reverse, has the form
$$
D=D_0>D_1>\cdots>D_t=1,\qquad D_{i+1}\triangleleft D_i,\qquad
D_i/D_{i+1}=\langle a_iD_{i+1}\rangle,\quad |D_i/D_{i+1}|=r_i
$$
with prime $r_i$ and $t\le b$. The ordinary order has a unique certificate consisting of its factored order, the identity check at that power and nonidentity checks after dividing by each distinct prime divisor. Prime lists are sorted and primality is tested deterministically.

Guess just a candidate series as a list of $a_i,r_i$. Check encodings, primality and size bounds. Require
$$
 a_i^{r_i}\in D_{i+1},\quad a_i\notin D_{i+1},\quad
 a_i a_j a_i^{-1}\in D_{i+1}\quad(j>i).
$$
Here the test for membership in the tail is the number of ordered products of the later generators with exponents from zero to one less than the indicated primes giving the required element. Use one minus this number for nonmembership. For a true tail this is exact because the normal form is unique. The displayed conditions make the enlarged tail valid by normality, finiteness and primality. If the candidate fails, the first failing step from the bottom therefore has weight zero. Require the original generators to be in the whole candidate subgroup by the same rule. Every valid candidate then gives the full ambient group and a unique word for each element.

With any valid candidate, digits of any group element are accessible by guessing this unique word and checking its value. Section 3 gives a polynomial procedure for generated-subgroup membership with these digits. Thus one can rerun the prescribed construction above, now using the candidate for coordinates, and compare the result literally with the candidate. All tests in the construction depend only on group operations and mathematical membership. They choose the same list for every valid candidate. This leaves exactly the prescribed series with weight one. Invalid candidates already have weight zero from the independent tail tests.

**Generated subgroups in a larger domain.** When the supplied generators define only a subgroup of the universe of valid encodings, also require the guessed series terms to be outputs of a shared straight-line program from those generators. Check all instructions. For uniqueness use exactly the program of the prescribed construction, in a fixed syntactic order with unary operation types and canonical operand indices. Record only the construction words (including intermediate entries for powering and conjugation), with no instructions internal to membership tests. Replay verifies literal agreement, with a polynomial-size bound by the queue and series estimates above. This forces every candidate to lie inside the generated group, so the generator containment test gives equality. It suffices to recognize the larger domain or simply evaluate checked words from valid supplied generators for this series construction. Use the ambient identity for the subgroup generated by the empty list. The procedure gives membership of an arbitrary ambient element by the unique word count in the resulting series.

## 3. Subgroup codes and cancellation

The digits are exponents in the ordered product $a_0^{e_0}\cdots a_{t-1}^{e_{t-1}}$. Right multiplication by an element of $D_i$ preserves digits before $i$ and adds its digit at $i$. Equal prefixes through $i-1$ mean that the two elements differ on the right by an element of $D_i$.

For $S\le D$ take as pivots the positions $i$ where the image of $S\cap D_i$ in $D_i/D_{i+1}$ is nonzero. At a pivot take a representative with first nonzero digit one there. Clear later pivot digits by right multiplication in increasing order. This is unique because a first disagreement between two such representatives would give an element of $S$ with leading digit at a nonpivot. These representatives generate $S$ since any element can be stripped of each leading digit by left multiplication. The order is the product of the pivot primes.

Verify a proposed code by its digits and by stripping powers and conjugates into the later subgroup as in Section 2. The leading digits ensure proper extensions. To obtain membership for a subgroup given by generators, start with no pivots. Sift the generators by stripping on the left. Each failure supplies a remainder with leading digit at a missing pivot. Normalize to digit one by a power and insert it. Test powers and conjugates as well, inserting any nonzero remainders. Restart the scans on each insertion. All entries remain in the original subgroup, every failure occupies a new pivot, and success means the generated subgroup is exactly the subgroup presented by these pivots. Clearing to canonical form is optional for this procedure. The number of calls to ordinary digit reading is polynomial.

For a tested coset $X$, guess $v\in X$ and a strictly increasing chain of coded subgroups
$$
S_0<S_1<\cdots<S_j\le v^{-1}X.
$$
Require all digits of $v$ at pivots of $S_0$ to vanish. Each coset $vS_0$ has exactly one such representative by right clearing. Test the last inclusion on the generators and weight the chain by $(-1)^j$. If $X$ is nonempty then $S=v^{-1}X$ is independent of $v$. At $S_0<S$, appending or removing $S$ cancels the contribution for fixed $S_0,v$. Only the true pair $S_0=S$ and its cleared representative survives. This continues to hold after any filter on the initial pair. It proves Theorem 2, since inversion handles the other coset convention. The chain length is bounded by $b$. The membership and digit routines in Section 2 verify one initial series independently of the chain. In particular there is no recursive oracle use along the derived series.

For Theorem 1 put $W=\{w: V(a,w)=1\}$ and apply the subgroup test to $W\cup\{1\}$. Write $h$ for its order. The witness count on a valid input is $h-1+V(a,1)$. Each desired predicate on this expression can filter the surviving pair. Subtract its fixed value at count zero before applying the empty-test device in Section 1 and add that constant back afterwards. This also handles a trivial group. Thus all the claimed tests are total languages. NP-completeness even under deterministic polynomial-time Turing reductions would imply $\mathrm{NP}\subseteq\mathrm{SPP}$, by the exact transcript rule. No separation from NP or collapse to UP follows from this argument.

## 4. Extensions by a solvable kernel

Let $\pi:D\to Q$ be an efficiently evaluated epimorphism with a solvable kernel $N$ given by an ordered generating list. Require a polynomial-time section $s$ or a section with uniquely signed outputs as in Section 1. For every tested coset $X$ in $D$ the predicate
$$
 y\in\pi X\quad\Longleftrightarrow\quad X\cap\pi^{-1}(y)\ne\varnothing
$$
has a signed test. Apply Theorem 2 to $n\mapsto[s(y)n\in X]$ on $N$, since the intersection in these coordinates is empty or a coset of $N\cap v^{-1}X$ for any $v\in X$.

If $Q$ is an explicitly generated permutation group on polynomially many letters, a section is automatic. Sift $y$ along a point stabilizer chain, keeping straight-line words in the images of the ambient generators, and evaluate the same words upstairs. Deterministic tie choices suffice. For polynomial word size one may maintain a table of transporters for each possible image of the next base point. A sift failure adds an entry at the first missing position. Repeatedly sift the input generators and close the tables at each level under the generators at that and deeper levels and their inverses. For each edge from a represented image, add the missing endpoint if necessary or sift the difference between the new word and its endpoint representative through the deeper levels. At termination the tables and stabilizers are complete by telescoping words along the edges. There are quadratically many insertions and the stored words share earlier subexpressions.

The projected set is a permutation coset, so the chain argument applies directly. A canonical subgroup table in the natural base takes for each permitted image the lexicographically least representative on the remaining base. These choices are computed by successively minimizing images using the deeper stabilizers. Recomputing the table from its entries verifies a guessed code. Each coset has a lexicographically least representative by the same procedure. The projected test can be used in the signed chain sum by the exact transcript rule. Compare [Arvind and Kurur, Theorem 13](https://doi.org/10.1016/j.ic.2006.02.002).

Lift the preferred projected coset representative by Theorem 2 on its fibre to obtain $v$. For $X=vH$ use $h\mapsto[vh\in X]$ to test $H$. Lift each preferred generator of $\pi H$ canonically in its fibre and adjoin the kernel intersection generators. The order of $H$ is the product of the projected and kernel orders. This proves both theorems for such extensions, including the positive-input-only convention when the extra data are provided by the witness definition.

There is a useful economy for a permutation quotient. Given the permutation images of the ambient generators under a promised homomorphism with solvable kernel, no kernel list or evaluation on other elements need be supplied. Run the stabilizer table construction with lifted words. Collect the discrepancies between each generator and its table expression and those from each final Schreier edge rewrite. These elements normally generate the kernel. Indeed they vanish in the permutation group. Modulo the relations asserting their triviality, every generator has a table expression and the edge rewrites express a word as a transversal representative times a word at the next level. Induction bounds the quotient order by the product of the orbit lengths, already attained by the permutation image.

Guess a valid prime series as in Section 2, this time for a candidate subgroup containing all discrepancies and stable under ambient generator conjugations and their inverses. It contains the kernel. Within these coordinates close the discrepancies deterministically under ambient conjugation with the same insertion rule as in Section 2. This gives a prescribed list for the actual kernel regardless of any excess in the candidate. Rebuild its prescribed series and require literal agreement. Exactly one candidate survives, and the image of any given element is now unique by expressing it as a lifted canonical table representative times a kernel word. This variant requires the promised permutation images in addition to ordinary groupy witness data.

There is a different conclusion when $Q$ is an explicitly presented product of general linear groups over fields of polynomially bounded characteristic. With a section as above, the [matrix coset theorem](matrix.md) applies to the signed projected test by substitution. Hence nonemptiness is in promise SPP. For a subgroup test, the kernel part is trivial exactly when its computed order is one. The projected part admits the triviality test of [the relative counting proof](recovery.md), or directly the product of the prime selectors $A_{a,0}$ in the matrix proof. Their conjunction tests triviality upstairs. Thus Theorem 1's language inclusion extends to these presented groups, by treating $W\cup\{1\}$ as before and subtracting the value with the empty verifier. This last argument makes no claim about the bits of the order for a general matrix quotient.

Whether the NP-complete or non-UP examples asked for in Open Question 4.11 exist remains unsettled.
