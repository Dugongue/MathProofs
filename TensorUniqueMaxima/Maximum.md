# One highest certificate for a tensor stabilizer and a comparison

Write $M$ for the following polynomial-time witness condition. The relation is empty on negative instances. On a positive instance exactly one word maximizes a polynomial-time computable integer score taking **polynomially bounded values**. There may be exponentially many other words, including words tied on some of the individual criteria. In $M_{\rm tot}$ all inputs have one maximizing word and a polynomial-time test of that word gives the decision.

**Theorem 1.** For dense tensor systems over finite fields the comparison problem belongs to $M$. There is a total unique-maximum record for the factored stabilizer order, together with comparison bits to any polynomial list of targets and their exact transporter counts. This applies to ordered tensor isomorphism over products of general or special linear groups. The characteristic, the field degree, the number of spaces and the tensor orders may all vary.

Use explicit polynomial-basis fields and dense tensor tables with the named spaces and slots charged to the input size. Repetitions, dual slots and simultaneous homogeneous equations on products of determinant powers with signed binary exponents are allowed. The argument also accepts nonzero prescribed determinant values for a comparison, with homogeneous conditions on its source stabilizer. Invalid formats can be handled first. For simultaneous targets use the same homogeneous equations. We denote the ambient product by the general linear product before imposing the equations.

## 1. Inputs from the signed construction

The proof uses [D. Ganz, *Power-of-two witnesses for graph and tensor isomorphism*, version 1](https://hexagonmath.org/pdf/2612.11552v1), abbreviated PW below. Its Proposition 10.1 has signed mass one at the highest source score. That statement alone does not imply the theorem here. We use explicit constructions from its proof and replace **both** uses of cancellation in the structural record.

Use a fixed order on all lists, row echelon coordinates for subspaces and one encoding for each padded word. A procedure with one correct polynomial-time transcript, all others rejected, can be used inside an ordinary witness by including its entire transcript. When a subroutine has this property only on its indicated domain, reject failed checks and enforce polynomial clocks everywhere. At earlier, nonoptimal guesses we will specify which checks must always be sound.

Here are the inputs with their roles. Put $p=\operatorname{char} k$, let $n$ be the total dimension, and let $H$ be the homogeneous stabilizer. The zero-dimensional ambient case is direct.

* [PW, Sections 6–8](https://hexagonmath.org/pdf/2612.11552v1#page=16) supply finite-field arithmetic, flag sections and prime-subgroup codes. For fixed source and target flags write $U$ for the strict triangular kernel, $\pi$ for the graded map on the source flag stabilizer $B$, and $G_0=\pi(H\cap B)$. Compute $|H\cap U|$, test membership in $G_0$, and for a commutative reduced unital graded algebra $A$ count the graded maps in $rA^\times$ admitting a comparison lift. The last test uses the original frame determinants, even for distinct flags. In particular it tests existence without guessing a multiplier. Use Proposition 8.1 for one subgroup code with generators for each $p$-subgroup and for each $\ell$-subgroup with $\ell\le n$. It also selects one matrix in a right multiplication orbit of such a coded group. Trivial direct summands can be used to meet a dimension bound.
* [PW, Sections 10–12](https://hexagonmath.org/pdf/2612.11552v1#page=27) give the flags, nilpotent subgroup data, labels and short-class component tests described below. In particular there are polynomial-size intrinsic short lists covering the sporadic and alternating factors, all factors of Lie type in other characteristics and bounded exceptions. The construction uses the classification of finite simple groups. We include the tests relevant to uniqueness below.
* [PW, Sections 13–14](https://hexagonmath.org/pdf/2612.11552v1#page=33) give the remaining models, coordinates, lifts of automorphisms and the unique verification of a **specified** frame. Our [frame selection theorem](Frames.md) is the extra input for large components of Lie type in defining characteristic. It chooses one frame per embedded component and model. We use neither the signed decorations of PW Section 15 nor the signed generator test of Section 16.2.

An independent special case of this argument omits all framed components and uses only the first two inputs. It suffices that every intrinsic simple factor specified in Section 2 below has a nonempty short list. In particular, for **every solvable source stabilizer** even the short components can be omitted, without a bound on derived length, number of primes, index of an abelian subgroup, or sizes of the Sylow subgroups. Only the source needs the promise for these versions.

## 2. Intrinsic data and candidate data

For clarity, the group-theoretic target is
$$
 P_* = O_p(H),\quad G=H/P_*,\quad F=F(G),\qquad T=C_G(F)/Z(F).
$$
Here $O_\ell$ is the largest normal $\ell$-subgroup and the Fitting subgroup is the product of these commuting normal prime subgroups. We have $O_p(G)=1$. The Fitting subgroup of $T$ is trivial, since its preimage would be nilpotent by central extension and normal in $G$, hence inside $F\cap C_G(F)$. The socle of $T$ is therefore a product of nonabelian simple groups with trivial centralizer. Indeed a nontrivial normal centralizer would contain a minimal normal subgroup of $T$ centralizing itself. Let $K_*$ be the product of the derived groups of the preimages of the individual simple factors in $C_G(F)$. These are perfect, pairwise commuting, and quasisimple. Each preimage is its derived subgroup times the central kernel, and residual cross commutators into the center vanish by perfectness. In particular
$$
 C_G(F)\cap C_G(K_*)=Z(F).
$$
For solvable $H$ the socle in question is trivial.

Use the following candidates, with the verification order of PW Section 17.1.

1. A coded $p$-subgroup $P\le H$ gives the coarse flags of successive fixed spaces on quotients. Guess refinements on the coarse grades and use the resulting fine flags for $B,U,\pi$. Require $H\cap U=P$ by containment and order. Consequently $G_0$ has a well-defined action on the coarse grades by lifting. On every coarse grade verify the refinement is exactly the filtration by powers of the radical of the algebra spanned there by the proposed component product $K$, using its lifted generators. This last check is done after the components have been checked on the fine grades. It is unique for fixed coarse data and $K$. At $P_*,K_*$ these flags are invariant and the action of $G$ on fine grades is faithful, since its possible extra kernel is a normal $p$-subgroup. The refinement makes the fine grades semisimple on the components.
2. Take coded commuting $Q_\ell\le G_0$ for the nondefining primes $\ell\le n$, including trivial slots. Put $Y=\prod_\ell Q_\ell$. Use the algebra $A_0$ of PW Section 11.1, commutative reduced and unital, centralizing $Y$. Let $D$ be the part of $G_0\cap A_0^\times$ supported on primes greater than $n$. Require $A_0=k[D]$. This is verified by comparing large parts of section orders on maximal subalgebras as in PW Section 9. No generator of a large cyclic group is guessed. At the intrinsic data the small parts and large part of $F$ give these groups. Large prime groups are abelian by the matrix degree bound of PW Section 9 and are semisimple since $O_p(G)=1$.
3. Take pairwise commuting quasisimple components in $G_0$ with product $K$ centralizing $Y,A_0$ and $Z(K)\le YD$. As in PW Section 11.1, split center generators into prime parts, testing the small parts in the codes and the large parts in $A_0^\times$ and requiring the defining part trivial. Thus $K\cap YD=Z(K)$ and $K/Z(K)$ is the product of the simple quotients. The number of components is bounded by the ambient log order.
4. For a short component use the nonempty invariant list $X$ of nonidentity elements in the simple quotient with conjugacy classes of size at most the fixed polynomial cap, allowing a subset of these classes on candidates. Store the sorted set of commutators of lifts of pairs from $X$ and the list $X$ in the resulting permutation representation. PW Section 12.1 checks that this set generates the component by testing its simple conjugation image, invariance, sizes and equality after recomputing the commutators. Central lift choices disappear from commutators. There is one encoding per component and intrinsic list. The full eligible list is characteristic.
5. For a framed component take a model as in PW Section 13 (using the symplectic model for the duplicate odd orthogonal types in characteristic two), require the generator images to pass PW Proposition 14.1, and require the [canonical frame](Frames.md) for that model and image. Use the same polynomial list of model priorities as PW Section 17. For the short-list-only version simply prohibit frames. The instructions involving frame constructions below then disappear.

## 3. Labels and inner actions

Let $N\le G_0$ normalize the candidate data as in PW Section 16. Precisely, impose normalization of each $Q_\ell$ and $A_0$ and transport of the component collection, respecting kinds, short lists and model names. A normalizer need not carry a preferred frame to a preferred frame. We take these disjointly tagged labels.

* Use the embeddings of $A_0$ and the Fitting labels of PW Section 11.3. For each $Q=Q_\ell$ the latter use a characteristic subgroup $C$ with $[Q,C]\le Z(C)$ and $C_Q(C)=Z(C)$, obtained by successive centralizer enlargements. Put $R=k[C]$. Label the embeddings of $Z(R)$ and the subspaces $eZ(R)x$ tagged by their primitive central idempotents $e$, for $x\in C$. By the character argument there, their number is polynomial.
* For each short component label its individual commutator generators tagged by the component. Carry along the class list as part of the component data.
* For each framed component use **all** the frames modulo precomposition by inner automorphisms. Each label can be written as the unique actual generator tuple chosen for that inner orbit by [Frames](Frames.md). There are as many labels as outer automorphisms. Under transport conjugate the tuple and then take its representative again.

Use one ordering per record, with embedding models on the source supplied by the arithmetic in PW Section 6. Transport an algebra embedding by precomposing with inverse conjugation, retaining the codomain. Matrix subspaces, embedded subgroups used as tags and tuples are encoded in fixed coordinates. Tags that distinguish components can use their sorted label sets. All labels are intrinsic under transport, although the representatives of frame orbits must be recomputed after conjugation. They are distinct within their types. Use the action $\rho$ on these labels and put
$$
 \Lambda=\rho(KY).
$$
Compute $\Lambda$ by its generators. We do **not** assume $Y$ fixes the labels. The group $D$ does fix every label. At the intrinsic data using full short lists and preferred models, $N=G$ and
$$
 \rho^{-1}(\Lambda)=K_*F.
 \tag{1}
$$
Here is the argument of PW Section 16. Correct a label permutation in $\Lambda$ by $K_*Y$. A pointwise fixer centralizes the short components. It acts by an inner automorphism on each framed simple quotient and therefore on the component itself, since an automorphism of a perfect group trivial on the central quotient differs from the identity by a homomorphism to the center. Remove those inner actions using elements of the framed components, which fix all labels. The residual normal subgroup $\ker\rho\cap C_G(K_*)$ acts on $F$ through a nilpotent group fixing $Z(F)$ pointwise. Indeed its action fixes $D$ by the embedding labels, and on each $Q$ it acts through an $\ell$-group. Fixing the line labels and field embeddings sends each $x\in C$ to $x$ times a member of $Z(C)$ and fixes $Z(C)$ pointwise. The differences inject the induced action on $C$ into a product of copies of $Z(C)$. For elements fixing $C$ pointwise, the differences on $Q$ centralize $C$, giving the same argument since $C_Q(C)=Z(C)$. Also $Z(Q)\le Z(C)$. The kernel on $F$ is contained in $Z(F)$ by Section 2. Thus the residual subgroup is nilpotent by central extension, and lies in $F$. The converse inclusion in (1) follows from $F=YD$.

## 4. Selecting exactly one representative

Enlarge the algebra used in a graded section to
$$
 A=k[A_0,Z(Y)].
$$
This is a commutative reduced algebra. The indicated generators commute and are semisimple, so this follows by simultaneous diagonalization. Centers of the coded prime groups are available by the central series calculations in PW Section 11.2. The algebra centralizes $Y,K$ and is normalized by $N$. At the intrinsic data
$$
 A=k[Z(F)],\qquad G\cap A^\times=Z(F).
 \tag{2}
$$
Indeed the intersection is abelian and normal, hence in $F$, and it centralizes $F$. The order test in Section 2 still uses $A_0$.

Use as certificate an echelon subspace $rA$ of graded maps to the target, requiring an invertible representative $r$, equality with the proposed space and a successful flag section in $rA^\times$. To extract $r$, in each summand given by right multiplication by a primitive idempotent of $A$, take the first nonzero echelon basis vector and add these vectors. This works on every genuine translate since each nonzero multiplier in a field factor is a unit there. The invertible members of the subspace are exactly $rA^\times$. All induce the same transported labels and the same conjugations on $Y,K$ and $A_0$.

**Selection lemma.** Among the subspaces arising from a right multiplication orbit $gKYD$ of feasible graded maps at the intrinsic data, we can require exactly one subspace, with one successful transcript.

First normalize the conjugation on every component by right multiplication by that component. For a short component, require the ordered images of its distinct commutator generators to be lexicographically least under reordering by its inner permutation group. This uses the usual greedy permutation stabilizer chain on distinct entries. For a framed component require the conjugated source frame itself to be the selected representative of its inner orbit on the target. All inner actions are available and these corrections commute. This fixes conjugation on $K$, leaving freedom $Z(K)YD=YD$.

For each $Q=Q_\ell$ use the conjugation isomorphism
$$
 r_*: k[Q]\longrightarrow r k[Q]r^{-1}
$$
in the two echelon bases, a square invertible matrix. Its target space is constant throughout the orbit, since the other factors centralize $Q$ and $Q$ normalizes its own span. Right multiplication by $y\in Q$ changes the matrix by right multiplication by the matrix of conjugation by $y$ on $k[Q]$. This image is an $\ell$-group of order $|Q|/|Z(Q)|$. Certify its canonical code by containment of all generator images and equality of orders, then apply PW Proposition 8.1 to require the selected right representative. Pad by a trivial block if necessary. Every member of that right orbit arises from an allowed multiplication by $Q$.

The checks for different primes are independent because all the other prime groups centralize $k[Q]$. Two successful maps therefore differ on the right by $Z(Y)D$, contained in $A^\times$. This leaves exactly one subspace. The checks do not require representatives for the large primes. This proves the lemma. In contrast, applying separate prime tests to the same faithful matrix of the full action does not in general justify intersecting their selected sets. Passing to the individual conjugations and absorbing their common kernel into the section are both used here.

## 5. The highest source record

Guess the canonical permutation table of a group $\Pi\ge\Lambda$ on the labels. For each canonical generator $\tau$ of $\Pi$ require a subspace certificate from Section 4 with the source itself as target. Check that $r$ transports the candidate data as required for $N$, including the listed component tests, and that the induced permutation $\beta$ satisfies $\beta^{-1}\tau\in\Lambda$. The membership checks are those of PW Section 16.1. In detail, check the prime generators by sifting and $A_0$ by linear algebra. Check the short generator sets and lists by conjugation. For a framed component compare the canonical frame of the transported component with the indicated one, and compute the permutation of inner-orbit labels by the same operation. This tests equality of embedded groups as the tuples generate. Since $A^\times$ centralizes the relevant data, a successful flag section proves $\tau\in\rho(N)$ even on nonoptimal candidates. Also impose the selection lemma's checks. At the intrinsic data the choices before selection are precisely the subspaces of one $gK_*YD$ by (1). Thus each generator has one successful certificate. Membership of $\beta^{-1}\tau$ in $\Lambda$ uses the table, with no guessed correcting word.

As in PW Section 17, report
$$
 m=|P|\,|Y|\,|D|\,|K/Z(K)|\,[\Pi:\Lambda].
$$
The product between $|P|$ and the index equals $|KYD|$ since the intersection of $K$ with the nilpotent group is its center. It divides $|\rho^{-1}(\Lambda)|$ in $N$. Thus $m$ divides $|P||N|$, which divides $|H\cap B|$ and hence $|H|$. The intrinsic data attain equality by (1).

Use the following criteria in decreasing priority,
$$
 \lfloor\log_2 m\rfloor,\quad \log_p |P|,\quad
 \lfloor\log_2 |YD|\rfloor,\quad \lfloor\log_2 |K/Z(K)|\rfloor,
 \quad \sum |X|,\quad \sum w ,
$$
where framed components contribute zero list length and $w$ ranks eligible frame models in reverse order of preference, greatest for the first, zero for lists. Each range is polynomial and there are six criteria, so mixed-radix encoding has polynomial value.

A maximum has $m=|H|$, since any proper divisor loses at least a factor of two. This forces $H\le B$, $N=G_0$ and $\Pi=\rho(N)$. The group $P$ is now normal and the second criterion forces $P=P_*$. Thus the identification of $G$ with $G_0$ applies even before the refinement is forced. The normal nilpotent group $YD$ must then equal $F$ by the third criterion. The normal perfect product $K$ in $C_G(F)$ maps to a direct product of nonabelian simple groups in $T$ since its intersection with $Z(F)$ is its center. Its image is normal there. Each orbit product of these simple factors under $T$ is minimal normal in $T$, since normal subgroups of a product of nonabelian simple groups are products of factors. Thus the image lies in the socle. The fourth criterion forces the entire socle. Taking the derived group of its preimage forces $K=K_*$ and similarly determines every individual component. These comparisons of logs are strict on proper inclusions.

The refinement check now fixes the flags, the graded groups and hence the algebra $A_0$ by the span test. The last two criteria force all available full short lists and then the preferred remaining models, since all these choices are simultaneously attainable and invariant under component transport. There is one frame per model and embedded group after selection. Sorting, unique prime codes, the canonical permutation table and the selection lemma for each generator finish the uniqueness proof. No multiplicity from a witness to a field equation or a signed decoration has been used.

## 6. Comparison on the same record

For a target guess the image flags as actual subspaces, then a subspace certificate from Section 4 for a comparison. The flag section enforces the target and the original determinant equations. Thus a certificate implies equivalence even on a lower source record. For an optimal source record all transporters induce the same image flags because $H$ preserves the source flags. In these coordinates the set of graded transporters is a single right multiplication orbit $gG$.

Transport the ordered tuple of source labels by $r$. Compute its least reordering under $\Pi$ by greedy permutation minimization on distinct entries. Require the tuple to differ from that minimum by reordering in $\Lambda$. In particular we allow the whole $\Lambda$-orbit of the minimum when imposing the checks of Section 4. The transported labels use the same codomains and intrinsic conventions throughout the orbit. For framed components check the transported generator tuple using its inner-orbit representative in the target coordinates, without guessing which target frame to use. Since conjugation carries the entire set of frame labels bijectively, these are distinct entries as required. The same assertions for embeddings and line labels follow by invertibility.

At the optimum $\Pi=\rho(G)$. The least tuple is attainable and the displayed requirement cuts out exactly one right multiplication orbit under $\rho^{-1}(\Lambda)$ because the entries are distinct. By (1) and the selection lemma precisely one subspace certificate remains. There is no independent guess of the reordering. This proves the one-sided result by requiring a comparison certificate and keeping the source score. For total output append a bit for each target with a certificate exactly for bit one. After the source score maximize the sum of these bits. The optimum gives all correct bits uniquely. Every nonempty transporter set has size $|H|$. This proves Theorem 1. $\square$

The total witness version includes any deterministic polynomial-time function of the resulting data. For a bounded number of adaptive batches one can maximize the successive sums of source scores and appended bit counts in chronological order. A score includes every digit needed for uniqueness. With earlier batches fixed correctly the next true query list is fixed, so the maximum at that batch is unique. A fixed number of polynomial radices still has polynomial product. All computations are clocked on other histories. This argument does not put an arbitrary polynomial number of adaptive batches into $M_{\rm tot}$.
