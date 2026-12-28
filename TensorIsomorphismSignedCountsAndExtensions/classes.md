# Few witnesses, abelian groups and counting an equivalence class

## 1. A lower bound for the groupy witness model

Use [Fortnow and Grochow, Definition 4.7 and Question 4.11](https://arxiv.org/pdf/0907.4775#page=9). Let $\mathcal A$ be the languages having abelian groupy witnesses, and $\mathcal S$ the solvable version. Then, relativizably,
$$
                 \mathrm{FewP}\subseteq\mathcal A
                    \subseteq\mathcal S\subseteq\mathrm{NP}\cap\mathrm{SPP}.
$$
The last inclusion is the [signed selection theorem](groupy.md). In the first inclusion the ambient group is an elementary abelian two-group with its standard basis and known order. A verifier with $h$ accepting witnesses becomes one with **exactly** $2^h-1$ accepting witnesses.

Let $t\ge1$ be a polynomial upper bound on the number of accepting strings of the original verifier and let their fixed padded length be $n$. Work in a binary field $F$ of degree $m$ equal to the next power of two at least $\max(1,n)$. For a deterministic construction start at $\mathbb F_2$ and repeatedly adjoin a root of $z^2+z+a$ where $a$ is the first basis vector of absolute trace one. The trace pairing is nondegenerate and the trace-zero subspace is exactly the image of $z\mapsto z^2+z$ by dimension and invariance. This gives a tower of fields with explicit binary coordinates. Naive recursive multiplication is polynomial in $m$ by the constant branching at each of the $\log_2 m$ levels.

Inject strings into $F$ by zero padding. Associate to $z$ the vector
$$
                       v(z)=(1,z,\ldots,z^{2t-1})\in F^{2t}.
$$
All subsets of size at most $t$ have distinct sums by Vandermonde independence of at most $2t$ columns. Use addition in this vector space as the ambient elementary abelian group. The desired witnesses are the nonzero sums of subsets of accepting strings.

It remains to verify a proposed nonzero sum $s$ deterministically. Index from zero. For each $1\le k\le t$ try the system
$$
       \sum_{j=0}^{k-1} c_j s_{i+j}=-s_{i+k}\qquad (0\le i<k).
$$
Skip singular systems. For the true size $k$ the matrix is a square Vandermonde matrix times its transpose on the distinct summands, hence invertible even in characteristic two. The unique answer gives the monic polynomial $Z^k+\sum c_j Z^j$ whose roots are the summands. Check splitting into distinct field roots by divisibility into $Z^{2^m}-Z$. To list the roots, split by gcd with the absolute trace polynomials $\operatorname{Tr}(b Z)$ for each basis element $b$, using modular squaring. Distinct roots are separated by nondegeneracy of the trace pairing. Verify padding, acceptance of every root and the full sum. These checks also ensure soundness on arbitrary trial vectors. Thus the verifier accepts exactly the desired subgroup with its identity removed. This proves the inclusion.

**Consequences for Question 4.11.** If $\mathrm{UP}\ne\mathrm{FewP}$ then there is such a language outside UP. A universal inclusion $\mathcal A\subseteq\mathrm{UP}$ would imply $\mathrm{FewP}=\mathrm{UP}$. NP-completeness of any language in $\mathcal S$ under polynomial-time Turing reductions would imply $\mathrm{NP}\subseteq\mathrm{SPP}$, since exact bit queries can be composed. None of these implications assumes or proves that $\mathrm P\ne\mathrm{NP}$ suffices for the requested separation.

There is also a direct oracle example with at most three accepting witnesses, even with the ambient order known. This is related to the classical [relativized bounded-ambiguity separations](https://cis.temple.edu/~beigel/papers/ukp-structures.html). At length $n$ the oracle supplies the nonzero members of a subspace of $\mathbb F_2^n$ of dimension at most two. Accept $0^n$ exactly when this list is nonempty, guessing one nonzero member. Reject other inputs. This is an abelian groupy verifier.

Diagonalize against clocked nondeterministic polynomial-time machines. Use a fresh sufficiently large length for each, with all other not yet fixed accessible lengths temporarily empty, freezing those lengths after the stage. If it accepts with the empty slice, or has other than one accepting path on some singleton nonzero slice, fix that slice. Otherwise let $P_x$ be the unique accepting path for singleton $x$. It must query $x$ or it would also accept on the empty slice. For distinct nonzero $x,y$, the path $P_x$ fails to persist on the plane with nonzero elements $x,y,x+y$ only if it queries one of $y,x+y$. For fixed $x$ this forbids at most twice the clock bound many $y$. Counting ordered pairs in both directions leaves a pair with both paths persisting. They are distinct since they have differing first positive queries in this slice. Fix the plane. This defeats every machine and gives an oracle with $\mathcal A$ outside UP, hence also with $\mathrm P\ne\mathrm{NP}$. The conclusion is relativized.

## 2. Counting the members of a class

[Fortnow and Grochow, Section 6.2](https://arxiv.org/pdf/0907.4775#page=18) ask to study the count of strings equivalent to one input. Require a polynomial bound on their lengths, or specify a length bound in unary. For any equivalence relation $R$ with exact signed decision test the weighted count
$$
                     F(x)=\sum_{y\sim_R x} w(x,y)
$$
belongs to $\mathrm{GapP}$ for every GapP weight. Multiply independent signs for the test and weight. Encode each string once. This also works on any family of candidates with a polynomial-time validity test, or an exact signed validity bit and a comparison promise on valid candidates. An invalid candidate cancels before any comparison promise is needed.

For unweighted counts there is an exact classification at the level of counting witnesses for SPP predicates. Conversely, given an SPP predicate $B(x,z)$ on fixed polynomial-length candidates, use disjoint records with key $x$, one anchor and one record per $z$. Put all records satisfying $B$ in the anchor class and leave all others singleton. Equality and the product of the two membership bits give the equivalence test by separating the equality case. The class size of the anchor is one plus the desired witness count. Invalid encodings are singletons. Thus general class-size counting covers all such witness counts up to subtracting one.

For a class of size $h$ and a unary bound $k$, the value $\binom hk$ is a gap by summing over strictly sorted tuples of equivalent strings. The same holds with products of weights on the chosen members. On the promise $h\le k$ the full sorted class is available with signed bits. Indeed a nonempty candidate population of size $u\le k$ has indicator
$$
                 \sum_{i=1}^k(-1)^{i-1}\binom ui .
$$
Use this test on prefixes and successive intervals to enumerate the population and recover its size. This does not test the size promise itself.

For a fixed prime $\ell$ and the weaker promise $\ell^{\nu_\ell(h)}\le k$, a canonical class member is obtainable in $\mathrm{FP}^{\mathrm{Mod}_{\ell}\mathrm P}$. Use an invariant universe and bound for the class, for instance one fixed record length. Take the least power $\ell^a\le k$ with $\binom{h}{\ell^a}$ nonzero modulo $\ell$. This is the exact $\ell$-part by expanding $(1+X)^h$ in characteristic $\ell$. Use prefix selection on the sorted tuples of that length with nonzero residue, and return the first member of the resulting tuple. The class membership predicates and all prefix counts are invariant. The [Sylow construction](canon.md) removes this class-size restriction for dense tensors.

## 3. Two quotients without numerical division

For a fixed tensor format and group $G$ subject to homogeneous determinant relations, let $H$ be the stabilizer inside it. The number of distinct tables in the orbit,
$$
                             [G:H],
$$
is a GapP function by summing the decision bit over all same-format tables. This gives the exact quotient on this family even when the divisor is unknown. It does not assert a general closure of GapP under division. The argument also applies to the finite additive and ring diagrams with a fixed presentation of every vertex.

For two generated solvable groups $G,H$ in the [general theorem](general.md), there is a second division-free count
$$
        \#\{K\triangleleft G:G/K\simeq H\}
                = \frac{|\operatorname{Epi}(G,H)|}{|\operatorname{Aut}(H)|}.
$$
The right identity follows since the epimorphisms with one fixed kernel are a torsor under postcomposition. To see that the left side is a gap, fix the preferred series in $G$, guess one canonical subgroup code as in [Section 3](groupy.md), check normality on generators, and use the signed isomorphism test in the quotient coordinates. Each kernel contributes exactly once. The same argument counts subgroups of $G$ isomorphic to $H$, removing the same denominator from the number of injective homomorphisms. Containment, element and incidence restrictions with signed tests are allowed on either count. Under a polynomial bound on the number of kernels, even if each kernel supports very many epimorphisms, existence and listing have the signed bounds of Section 2. This leaves unrestricted epimorphism existence outside the conclusion.

## 4. Adaptive choices and weights

A finite decision tree given implicitly by polynomial-time transitions may choose the next comparison from earlier replies, including choices of coefficient domains, field sizes and marked objects. Each path has polynomial length. At a leaf allow any gap weight, for example either quotient count, and allow an outer sum over polynomial-size labels. If every query on a truthful path meets its promise, the sum of the true leaf weights is a gap. Guess the unique padded path and multiply by the test bit for each claimed yes and its complement for each claimed no. At the first wrong edge an independent factor vanishes. The transition and label weights use the guessed public answers only. This is the signed version of transferring an adaptive finite choice procedure while retaining the multiplicity of each choice. The depth here is path length, with a fixed list of underlying signed predicates.

One can also include queries about the **binary value** of the tensor transporter size if all possible queried characteristics lie in a polynomial-time supplied polynomial-size list. Multiply the whole sum by the common factor of [the recovery proof, Section 6](recovery.md). All labels and transcripts must use the same list, size bounds and number of padded query slots. Thus zero and sign remain exact, while only the scaled sum is asserted to be a gap. A polynomial-time numerical optimization over exponentially many alternative trees is a separate problem.
