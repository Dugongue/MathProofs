# Determinants on filtered spaces with separate local anchors

Fix a finite field $F=\mathbf F_q$. We give a polynomial many-one reduction to one ordinary three-tensor comparison over $F$. The main application is simultaneous determinant prescription on all roles of a bilinear map with two colored spanning lists. The automorphism action may need unboundedly many labels to specify it. Different short tuples can determine different graded actions, with no joint base bound.

We use *Two projective frames with bounded point stabilizers on the lists*, *Local words for permutation actions of bounded nilpotence class*, and *Stripping coprime actions from local determinant tests*. The new step allows grading by arbitrary linked subquotients and extracting their determinants from tests which might only read them correctly at **unknown** local tuples. The word argument below uses ordinary permutation labels. It does not realize arbitrary linear groups without such labels.

## 1. Setting and promises

The ordinary comparison carries a finite set of labels, with all matches coming from bijections. Allow colors, bounded-arity relations, and linear codes over $F$ on labels or on tuples of bounded length, with any coordinate domains specified by such relations. A comparison must carry each named code to its counterpart. More generally one can use a polynomial-size ordinary tensor system with permutation labels and a closure promise stated below. In either case one can ask for the ordinary comparison with a bounded list of point matches by adding marks.

Suppose we are given polynomially many quantities
$$
 D_i(\pi)\in F^\times
$$
on actual label comparisons. They depend only on the label action. With $g$ any source automorphism and $\pi$ any comparison, assume
$$
 D_i(\pi g)=D_i(\pi)D_i(g),
$$
where on automorphisms the same rule gives a homomorphism. For example use determinants in chosen endpoint bases on corresponding invariant subquotients. Test arbitrary simultaneous multiplicative equations with integer exponents in the $D_i$, allowing endpoint constants.

Here are the sufficient hypotheses. All bounds on lengths, number of group steps and nilpotence classes are fixed constants.

* For each prime $r\mid q-1$, some source tuple $A$ of length at most $a$ has the following property. Let $G$ be the projected group on labels of the ordinary automorphisms fixing $A$. Starting with $G$, one can pass through a bounded number of quotients by normal Sylow $p$-subgroups of bounded nilpotence class, $p\ne r$, possibly none. In the final group a Sylow $r$-subgroup is normal of bounded class. Trivial groups are allowed.
* In the general tensor setting require this $G$ to be $d$-closed for fixed $d$. Thus every permutation matching some element of $G$ on each tuple of length at most $d$, with a possibly different element per tuple, belongs to $G$. No such assumption is needed for comparisons specified by relations and codes as above.
* For each $i$ there is a source tuple $T_i$ of length at most $b$. In the presence of $A$, fixing $T_i$ determines all inputs to a given polynomial-size arithmetic branching program for $D_i$. More precisely each input scalar is a given function of the images of a bounded tuple of labels, with its values tabulated or polynomially constructible. On each nonempty ordinary comparison branch specifying the images of $A,T_i$, each input scalar has one value common to all the comparisons there. Require also $D_i(g)=1$ whenever $g\in G$ fixes $T_i$. For actual matrices of induced isomorphisms this last property follows when their entries are fixed on such self-comparison branches. The programs use constants or affine linear forms in the scalars as edge labels and output the sum of products along paths.

No group data or tuples $A,T_i$ need be supplied. The program descriptions are part of the data or given by a uniform polynomial-time construction. In particular the actual input values, which may involve unknown label matches, need not be supplied.

**Theorem.** Under these hypotheses the comparison with the multiplicative equations has a deterministic polynomial-time many-one reduction to a single ordinary explicit three-tensor comparison over $F$.

We first give the reduction. Sections 5 and 6 give conditions on the input spaces alone that provide the programs and the local determinacy required here.

## 2. Local guards and common counts

Fix a primitive element of $F^\times$, and for the moment one prime $r\mid q-1$. Write $m$ for the $r$-part of $q-1$ and $e_i$ for the exponent of $D_i$ reduced to $\mathbb Z/m$. Include a singleton label fixed by all maps if the label set is empty. Use the first three requirements of Section 7 of *Local words for permutation actions of bounded nilpotence class*. Take $M$ a power of $r$ at least the label count and divisible by $m$, as small as possible with these conditions. The width will be a sufficiently large constant.

We recall precisely what is used. There is a common positive word $W$ of pairs of tables, one answering forward queries and one answering inverse queries. Full tables need not be bijections. Word length is one modulo $M$. On restricting to any list of queries within the width, every specified ordered subword within that length bound has count zero modulo $M$ if **any** letter of the subword fails to admit an actual ordinary comparison on the indicated queries. In particular if a bounded-query function of one letter vanishes on true comparisons, its sum over the word is zero modulo $M$. Indeed split by the query transcript, allowing adaptive choices. All these assertions hold for every solution of the cited polynomial-size group constraints, without listing full tables. A genuine comparison gives a one-letter solution.

For a source subset $S$ of size at most $a+b$ write $\mu_S(u)$ for the number of letters responding by $u$ on $S$, modulo $M$. These are the degree-one coefficients of the corresponding projected words and are available as additive variables. Use the **same** variables for all $i$.

For each $S,u,i,t$, with $t\in\mathbb Z/m$, build an ordinary guard with these two properties.

1. It succeeds if there is an actual comparison extending $u$ and having $e_i=t$.
2. If $S$ contains $A,T_i$, it succeeds only in that event.

Indeed require an ordinary comparison extending $u$. For each scalar input take the full list of possible image tuples with their assigned scalar values. Guard each choice by the ordinary comparison extending $u$ and realizing that additional match. To multiply a variable $x\in F$ by the scalar, write $x=\sum_j x_j$, with $x_j$ zero unless choice $j$ succeeds, and use $\sum_j c_j x_j$ for the product, where $c_j$ is the value on choice $j$. Evaluate the branching program by propagating and adding these products. Test that the result is one of the nonzero elements of exponent $t$ modulo $m$. These additive constraints, guarded zero requirements and disjunctions give ordinary comparisons by Section 2 of *Two projective frames with bounded point stabilizers on the lists*. If many choices are successful, any actual comparison still routes the full input of every split consistently. When all successful choices for each input have the same scalar value, the evaluation is forced.

For each $i$ use **one** variable $z_i\in\mathbb Z/m$, and for every $S$ impose
$$
 \sum_t x_{S,u,i,t}=\mu_S(u)\pmod m\quad\text{for every }u,\qquad
 z_i=\sum_{u,t}t\,x_{S,u,i,t}.
 \tag{1}
$$
Each $x_{S,u,i,t}$ must vanish unless its guard succeeds. Include the requested equations on the $z_i$ written additively modulo $m$. Every comparison satisfying those equations in this primary part provides a witness by assigning unit weight to its restrictions and actual values.

Conversely (1) ensures, for $S$ the union of $A,T_i$, that $z_i$ is the sum of the actual values $e_i$ on the responses in $W$ there, counting impossible responses as zero. At this particular $S$ each possible response admits exactly one exponent. There is no need to decide which tuples have this property.

## 3. Passing to the terminal group

Partition $W$ into subwords by the image $B$ of $A$. Impossible images contribute zero to the length modulo $M$ and to every $z_i$, by the local condition on $A,T_i$. For each possible $B$ choose a reference comparison $\pi_B$ with that image. Identify the target with the source by $\pi_B^{-1}$, reindexing both tables. The resulting subword $W_B$ satisfies the local condition of Section 2 with genuine letters the elements of $G$, losing at most $a$ queries. Indeed every ordered subword count on that branch is obtained by asking the additional same questions at $A$ throughout. Write $s_B$ for its length modulo $M$. Then
$$
 z_i=\sum_B s_B e_i(\pi_B)+
       \sum_B \sum_{u\text{ letter in }W_B} f_i(u),\qquad
 \sum_B s_B=1\bmod M .
 \tag{2}
$$
Here $f_i$ is a function of the forward responses at $T_i$ alone. Choose the value $e_i(g)$ for any element $g\in G$ giving those responses, zero if none exists. The choice is immaterial by the stabilizer hypothesis. Formula (2) follows from multiplicativity on genuine matches. There is at least one possible $B$.

We claim that the second inner sum in (2), simultaneously over $i$, survives every required passage to a complementary subgroup and then to the terminal normal Sylow $r$-subgroup. Use Section 2 of *Stripping coprime actions from local determinant tests*. For a current group $L$ and a normal Sylow $p$-subgroup $N$ of class at most $c$, write $L=Q N$ with $Q$ a complement. In each $N$-orbit $C$ there is a tuple $D_C$ of at most $1+2c$ points whose image under $g=q_0 n$ determines the entire action $q_0|_C$.

Project each pair of tables to new tables, using boundedly many queries per response, with arbitrary defaults on failure. For $q_0$ use $D_C$ on the block of the question, and for $q_0^{-1}$ use the same rule on inverse tables since projection to $Q$ is a homomorphism. For $n$ use $q_0^{-1}g$ and for $n^{-1}$ use $g^{-1}q_0$. Thus all responses are correct for genuine letters in $L$. At a preliminary step retain $Q$, at the terminal normal Sylow step retain $N$. Let $L'$ denote the retained group.

The projected word satisfies the local condition for $L'$ at any desired smaller constant width given sufficient initial width. For a test of at most $k$ projected queries on a subword of at most $k$ positions, partition by the transcripts of the bounded queries to the original positions. In a forbidden projected subword some position cannot have a genuine original lift on its transcript. Taking the union of the original queries across positions and summing over unspecified responses proves the vanishing. This costs at most a constant times $k^2$ queries.

For genuine $g$ the discarded factor has order prime to $r$, hence contributes zero to $e_i(g)$. Evaluate $f_i$ before projection using $L$ and afterwards using its restriction rule for $L'$ on the same tuple $T_i$. These tests agree on genuine letters, so their sums agree by the transcript argument, using $m\mid M$. This step needs no column-count argument and works even when projection to the retained component is not a homomorphism. Iterate through the bounded series to obtain a word $V_B$ locally supported on an $r$-subgroup $P\le G$ of bounded class, preserving all the inner sums.

## 4. Recovering one automorphism

Take $h$ at least $2,b$ and the relation arity, and at least twice the maximal tuple length indexing code coordinates. In the general tensor case also take $h\ge d$. The integer $M$ kills the exponent of $P$ since each permutation in it has $r$-power order equal to the length of its longest cycle. Choose the final width large enough for Section 4 of *Local words for permutation actions of bounded nilpotence class* with this $h$ and the given class bound, and for all evaluations on $T_i$. Applying the preceding query bounds backwards, then including $A$ and all subsets needed in (1), gives a constant initial width.

We use the following precise output of the local agreement construction there. A permutation $\tau_B$ agrees on every tuple $T$ of length at most $h$ with an element $A_T$ of $P$. That element is a product of factors $a_I$ over nonempty sets $I$ of positions in $V_B$ up to the class bound. On singletons, $a_I$ takes $T$ to the forward responses of that letter whenever realizable by $P$. For $|I|\ge2$ the factor lies in $\gamma_{|I|}(P)\subseteq [P,P]$. In particular the same $\tau_B$ is used for **every** $T$.

In the general closed-action case $\tau_B$ belongs to $G$. For relations and codes it fixes $A$ and respects the relations by local agreement. On the coordinate domain of each code average a linear projection onto the code over $P$, which is possible since $r$ differs from the characteristic. Its image is still the code, and its entries are constant on $P$-orbits of pairs of coordinates. Each such pair uses at most $h$ labels. Thus the permutation induced by $\tau_B$ commutes with the averaged projection and preserves the code. This proves $\tau_B\in G$ here as well.

Now $e_i(\tau_B)=e_i(A_{T_i})$ by the stabilizer condition. Applying the character to the factors of $A_{T_i}$ kills every nonsingleton factor. The singleton values sum to precisely the weighted test on $V_B$ by the local condition on $T_i$ (impossible responses have zero count). For empty $T_i$ the character on $G$ is trivial. Hence (2) becomes the vector identity
$$
 z=\sum_B s_B e(\pi_B)+\sum_B e(\tau_B).
$$
Subtracting any reference comparison vector and using $\sum_B s_B=1\bmod m$ proves that $z$ lies in the actual comparison coset, since all differences and automorphism values lie in its direction subgroup. The same argument applies independently for each primary part. The nonempty joint image is a coset of a finite abelian subgroup and therefore is the product of its primary projections. A single comparison satisfies the given equations.

Use disjoint names for the several primary constructions, retaining an ordinary comparison in the absence of any primary tests. The guarded subgroups and degree-one counts in the word construction use polynomial-size named systems by Section 7 of the cited local word result. For codes on tuples use the corresponding coordinate modules on tuples, with a named map having the code as image and an independent change of basis on its domain of dimension the code rank. An explicit coordinate subset can equally be named by its tuple relation. All copies in guards have bounded order and only a constant number of decoration layers. Thus (1), all group constraints and guards pack as a single ordinary explicit three-tensor comparison over $F$ by *One three-tensor carrying three arbitrary determinant characters* with zero character weights. This proves the theorem.

## 5. Filtered codes

Suppose coordinates of a code $C$ are divided into ordered colors $X_j$ preserved in ordinary comparisons. Use
$$
 C_j=\{v\in C:v|_{X_l}=0\ \text{for }l<j\},\qquad
 U_j=C_j/C_{j+1}\ \subset F^{X_j}.
$$
Check the dimensions and choose bases by linear algebra at each endpoint. The determinant on $C$ in any given bases is the product of the graded determinants times a known endpoint factor. Indeed, a basis of graded lifts gives a block triangular matrix with precisely those diagonal maps. This also gives determinant tests on quotients of nested invariant codes by taking ratios.

For each $j$ suppose some $T_j$ as above forces the identity action on $U_j$ within $G$. This can happen, for example, if fixing $T_j$ fixes a set of coordinate functionals spanning its dual. Let $E,E'$ be the column frames of $U_j,U'_j$ and choose rows $J$ making $E[J]$ square and invertible. The matrix $L$ of the induced map satisfies
$$
 E'[\pi J]L=E[J],
$$
where the rows in $\pi J$ follow the source order. For fixed images of $A,T_j$ the graded map is unique by taking differences of two comparisons. Hence even if the images of individual coordinates are ambiguous, each row read from $E'[\pi J]$ is unique. Each entry is an input scalar depending on one coordinate image. The graded determinant is
$$
 \det E[J]\cdot(\det E'[\pi J])^{q-2}.
$$
Here the denominator before inversion is nonzero, and the empty determinant is one. Determinants have polynomial-size branching programs by Section 2 of *Two projective frames with bounded point stabilizers on the lists*, and a fixed positive power uses concatenation, with power zero represented by a constant. This verifies every program and local hypothesis for the graded determinants.

In particular the number of colors need not be bounded. If $G$ is abelian and each color of coordinates consists of one of its orbits, fixing one coordinate of the color fixes every coordinate there. For bounded-length tuple coordinates one can fix their constituent labels. Neither a global base nor orbit generators are required in this example. The colors here must actually be transported in the ordinary problem.

## 6. A bilinear map with two spanning lists

Write a tensor comparison as
$$
 T'(P x,Q y)=R\,T(x,y),\qquad T:X\times Y\to Z.
$$
For covariant tensors use the duals of the first two spaces and invert their determinant prescriptions. Suppose we have lists of vectors spanning $X,Y$, each divided into ordered colors. Comparisons include label bijections carrying each vector exactly to its counterpart. Repetitions and extra bounded-arity relations on labels are allowed. One may use all nonzero vectors on each of a list of lines, marking the grouping by line and line colors. Over the fixed field this expands the lists by only a constant factor.

Let $X_i$ be the span through color $i$ and $Y_j$ the analogous span, with initial subspaces zero. Require the group hypothesis in Section 1 on labels and, separately for each $i,j$, the following.

* Some tuple of at most $b_0$ labels forces identity on $X_i/X_{i-1}$ within $G$.
* Some tuple of at most $b_0$ labels forces identity on $Y_j/Y_{j-1}$ within $G$.

Then one can impose **all three determinants** by one ordinary three-tensor comparison. No condition on the stabilizer of a basis of $Z$ is needed.

Indeed, for each of the two lists and the list of all $T(x,y)$ on pairs of entries, require preservation of its code of linear relations, the kernel of the column matrix of the list. Check the space dimensions and output span dimension at both endpoints. These three code tests give exactly the ordinary projected action on the labels. Kernel preservation is equivalent to an isomorphism on the span matching the vectors. For the third list such an isomorphism extends arbitrarily across complementary subspaces, and the tensor condition then holds by bilinearity. Thus the code version of the theorem applies. If the output span is proper, its complement permits arbitrary correction of the third determinant by scaling one basis vector.

For each input choose a basis of every graded piece from its color. The unknown matrix columns are the images of these basis entries modulo the earlier span, in the chosen target frame. These are functions of individual matches and their coordinates are unique under the respective local anchoring condition. For the output span, order the pairs of colors lexicographically and filter by the span of the output vectors through each successive pair. The graded piece at $(i,j)$ is an equivariant quotient of
$$
 (X_i/X_{i-1})\otimes (Y_j/Y_{j-1})
$$
because pairing an earlier vector in either factor with any vector through the other indicated color gives only earlier output terms. The union of the two local tuples therefore forces identity on this piece, so $b=2b_0$ suffices. Again choose a basis from the indicated entries. Its images modulo earlier terms are read from bounded tuples consisting of the corresponding two input labels. Taking graded determinants by the same branching programs and multiplying with the known basis changes gives the assertion.

If the lists and colors can be attached in polynomial time to raw tensors so that all ordinary transporters extend, also on the source self-comparison, the result applies directly to the raw special-linear problem under these hypotheses. Without that transportability assumption it is a result on marked inputs. Existence of these lists or of this local control for unrestricted tensors is not established here.
