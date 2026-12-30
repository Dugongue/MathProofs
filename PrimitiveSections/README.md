# Primitive multisections in every degree and additive tests for symmetric powers

Assume the [existential definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). The construction of [Symmetric sections](../SymmetricSections/README.md) also gives three kinds of control below the upper half of the degree interval.

* For **every** degree $2\le d\le B$, simultaneously, existence of an integral degree-$d$ multisection with full symmetric geometric monodromy can have an independently prescribed computably enumerable parameter set.
* For multisections whose normalization has a rational point, the possible covering fields through degree $B$ can be prescribed by finite lists with an explicit rule for passing to overfields.
* For ordinary sections of symmetric powers, any set of degrees which are indecomposable in their generated additive monoid supports independent tests. Additional constant blocks give an exact additive rule in every degree through $B$.

Each assertion allows arbitrarily many labels and levels. The tests for a given label and input cover must decrease under passage to higher extension levels. The cubic, the local and integral Chow comparisons between labels, the all-place points and the lifts above every closed parameter are as in [Symmetric sections, §1](../SymmetricSections/README.md). We describe the constructions separately where the input choices differ.

## 1. Which fields contribute?

Keep the notation $F=\mathbb Q(s)$, labels $a$, extension levels $j$, external parameter $t\in\mathbb P^1(\mathbb Q)$, and smooth projective generic fibres $Y_{a,j,t}$ of the actual extension schemes. At each degree $1\le d\le B$ allow finitely many covers $C_{d,h}\to\mathbb P^1_s$, possibly none, with smooth projective geometrically integral source having a rational point. Write $E_{d,h}=\mathbb Q(C_{d,h})$ as an extension of $F$. Retain the nested computably enumerable sets $A_{a,i,d,h}$ with projective witness families $V_{a,i,d,h}$.

Use [Symmetric sections, §§2–3](../SymmetricSections/README.md) verbatim with this larger degree range. The upper-half restriction first entered the field calculation in §4 there. In particular each witness block still has a free projective line, the coset selection uses bound $B$, and both common auxiliary blocks are inaccessible at all degrees considered. The existence of additional small covers changes none of the geometric estimates since the matrix sizes are chosen after the finite list of inputs.

For every finite $L/F$ of degree at most $B$, the following conditions are equivalent.

1. $Y_{a,j,t}(L)$ is nonempty.
2. $Y_{a,j,t}$ has infinitely many closed points with residue field $F$-isomorphic to $L$.
3. For some $i\ge j$ and some $(d,h)$ there is an embedding $E_{d,h}\hookrightarrow_F L$ and $V_{a,i,d,h,t}(L)\ne\varnothing$.

Indeed the auxiliary slice and the column and coset conditions give 3 from 1. Conversely, from 3 use the embedded cover field, the witness and the coordinate $j$-plane. In the free projective line put a primitive element of $L/F$. Its coordinate is retained in the incidence, so the field of the resulting closed point is exactly $L$. Translating that element by constants in $\mathbb Q$ gives infinitely many choices, with only finitely many presentations per closed point. This proves 2, which implies 1.

The qualification on the witness field in 3 matters. If $L$ properly contains $E_{d,h}$, a projective witness can acquire a point over $L$ even when it has no rational point. Each argument below either rules out this possibility or controls exactly which tested degrees it can affect.

## 2. Primitive extensions

Call a finite extension $L/F$ of degree greater than one primitive if it has no proper intermediate field other than $F$. A primitive multisection here is an integral horizontal curve with primitive function field over $F$. In particular, a degree-$d$ cover with full symmetric geometric monodromy is primitive. Its arithmetic permutation group is then also $S_d$, and the stabilizer of one letter is maximal. Equivalently, the natural action of $S_d$ has no nontrivial block system.

Use **no degree-one input**, and choose all input fields primitive of degrees between two and $B$. For a primitive test field $L$ through the bound, any embedding in condition 3 forces $L\simeq_F E_{d,h}$. The proper witness variety has a point over this field precisely when it has a rational point. A point at the generic point of the smooth cover extends by properness, and one evaluates it at a rational point of the cover. Thus the list of all primitive residue fields through the bound is exactly
$$
 \{E_{d,h}\mid t\in A_{a,j,d,h}\}.
$$
Here and below the field notation in a list denotes its $F$-isomorphism class. Nesting is what replaces the union over $i\ge j$ by the index $j$.

For a concrete simultaneous choice, use one copy of $\mathbb P^1_u$ in each degree $d=2,\ldots,B$, with map
$$
 s=u^d-u.
$$
The degree is $d$, and the $d-1$ finite critical points are simple and have distinct critical values. Indeed $u^{d-1}=1/d$ there and the value is $-(d-1)u/d$. Each finite branch loop therefore acts by a transposition. Over $\mathbb C$ these loops generate the monodromy group since the loop at infinity is the inverse of their product in a suitable ordering. The cover is connected off the branch points, so this group is transitive. A transitive group generated by transpositions is the full symmetric group, since the graph with those transpositions as edges is connected and edge swaps of a connected graph generate all permutations.

Consequently each of the following tests at degree $d$ gives precisely the same independently chosen set $A_{a,j,d}$.

* An integral horizontal curve of degree $d$ exists with primitive covering field.
* Such a curve exists with geometric monodromy $S_d$.
* The relative symmetric power of degree $d$ has a section whose generic cycle is reduced and whose geometric monodromy on the $d$ points is $S_d$.

For the last equivalence transitivity makes the cycle a single closed point, and properness extends the generic cycle across the parameter line. Every primitive multisection in this version has the prescribed rational normalization and map. Every degree from two through $B$ is available, including composite degrees. The common local blocks continue to supply distinct-point configurations everywhere locally. This does not prescribe the monodromy of those local configurations.

## 3. Normalizations with rational points

Now allow degree one and arbitrary input covers as in §1. Test any finite extension $L/F$ through the bound whose smooth projective model $C_L$ has a rational point. The criterion becomes
$$
 Y_{a,j,t}\text{ has a closed point of type }L
 \quad\Longleftrightarrow\quad
 \exists(d,h)\quad
 t\in A_{a,j,d,h},\qquad E_{d,h}\hookrightarrow_F L .
$$
Indeed an $L$-point of the projective witness specializes at a rational point of $C_L$. Conversely a rational witness is available over all these fields. The criterion holds simultaneously for the entire indicated class of extensions, including covers outside the input list. In terms of covers, an embedding is a factorization of $C_L\to\mathbb P^1_s$ through the corresponding selected cover, since rational maps between the smooth projective curves extend everywhere. By §1 each permitted cover occurs infinitely often as a normalization over the line.

In particular use one power map $s=u^d$ for each input degree, with mask $A_{a,j,d}$. For $1\le e\le B$ the existence set for degree-$e$ multisections whose normalization has a rational point is
$$
 \bigcup_{d\mid e} A_{a,j,d},
$$
where a missing input contributes the empty set. The same set describes existence of a degree-$e$ multisection with normalization isomorphic over $\mathbb Q$ to the projective line. Necessity follows by the tower law, and sufficiency uses $s=v^e$ and $u=v^{e/d}$. Thus every divisibility-closed list of computably enumerable degree tests decreasing under passage to higher levels is realized for rational normalizations. For rational normalizations the divisibility closure here comes from the free coordinate of this construction.

## 4. Ordinary symmetric powers

Let $M\subseteq\{1,\ldots,B\}$ be a finite set of positive integers such that no element is a sum of two or more elements of $M$, with repetitions allowed. Equivalently $M$ is the minimal set of positive generators of the additive monoid it generates. For each $d\in M$ use one input cover $s=u^d$ with independent nested sets $A_{a,j,d}$. For fixed $(a,j,t)$ put
$$
 S=\{d\in M\mid t\in A_{a,j,d}\}.
$$

First use only these input degrees. Every closed point through the bound has degree a positive multiple of some element of $M$ by §1. If its degree equals that generator, the embedding is an isomorphism and specialization forces that generator into $S$. Conversely each element of $S$ occurs as a degree. Any effective cycle of degree $d\in M$ must consist of just one closed point of multiplicity one arising at its generating degree, by indecomposability. Hence the ordinary degree-$d$ symmetric section test is exactly the prescribed mask for every $d\in M$ simultaneously.

For instance $M=\{2,3\}$ works for arbitrarily large bounds. More generally, for $2\le r\le B$ take $r$ together with any collection of integers in $(B/2,B]$ lying strictly above $r$, pairwise incongruent modulo $r$ and nonzero modulo $r$. Two of the large generators already exceed the bound in sum, and no large generator is a sum of another large generator and copies of $r$, or of copies of $r$ alone.

For an exact description at **all** degrees through $B$, include further unconditional inputs at degrees $2d$ and $3d$ whenever $d\in M$ and these degrees are at most $B$. One can use the same power maps with a constant point as witness at the last level, making them available at all levels and all labels. Let
$$
 H=\left\langle S\ \cup\
  \{2d,3d\mid d\in M\}\right\rangle_{\mathbb Z_{\ge0}}
$$
be the additive monoid with zero. Then for every $1\le e\le B$,
$$
 (\operatorname{Sym}^e Y_{a,j,t})(F)\ne\varnothing
 \quad\Longleftrightarrow\quad e\in H .
$$
Here the left side denotes $F$-points of the symmetric power. Indeed an unselected witness block of generator degree $d$ can only contribute points of degrees $kd$ with $k\ge2$. Every such integer $k$ is $2b+3c$ for nonnegative integers $b,c$, so those degrees already lie in $H$. The unconditional blocks likewise contribute only degrees in $H$. Adding degrees proves necessity. Conversely each generator through the bound is realized by infinitely many closed points, so any representation of $e$ by the generators gives a reduced effective cycle by choosing pairwise distinct points. Generators exceeding $B$ cannot enter a sum through $B$.

The same exact criterion therefore holds for sections of the relative symmetric power, for sections generically in the configuration open, and for $F$-points on resolutions isomorphic over that open. Indecomposability keeps the original independent masks unchanged on $M$. In contrast to §2 the cycles at other degrees can have several closed constituents. The auxiliary inputs in this last version deliberately make doubles and triples available even when the generating degree is absent.
