# Keeping joint readings modulo a normal subgroup

We give a depth bound using small lists of reference readings. A reference lets several occurrences use the *same* choice of lift. Its own group of possible values can have arbitrarily large derived length. The construction can use many references and the selection of references need not respect any symmetry.

The setting for the application is [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapter 61. We use the unaugmented recognition implication in [Recognition](Recognition.md) and the locality transfer proved in [Comparison](Comparison.md). All applications depend on the structural hypotheses stated there.

## 1. Input and statement

Write $T$ for the passing group, $J$ for the operating group and $d:T\to\bigoplus_i N_i$ for the initial output. A key $y$ is an original fresh record at a block on the physical tree, including each designated entering record. Its exact value lies in the set of left cosets of $K_y\le T$. Here $K_y$ imposes membership in the reading terminal at its component. For a set of keys $B$ put $K(B)=\bigcap_{a\in B}K_a$ with $K(\varnothing)=T$.

Use tests with bounded principal entries on one physical path, together with all its entering keys. Require one tuple giving the listed readings and initial values for each test. Include the empty list on every path, and allow singleton tests at every key. Assume these tests recognize $d(T)$ on the uncut system. In particular one may use all lists up to the fixed length of Definition 61.13 with these keys.

Let $N\trianglelefteq T$ be $J$-invariant and contained in $\ker d$. Put $Q=T/N$, let $\pi_N:T\to Q$ be the projection, and let $D$ be the derived length of $Q$. For a subgroup $K\le T$ write $\bar K=\pi_N(K)$.

Choose a family of distinct nonempty sets $B$ of fresh keys. Each set lies on a path and is placed at its latest block. We call such a set a reference. For each key $y$ select a list $\mathcal B_y$ of references on its path, no later than its birth. Write $A_y=\bigcup_{B\in\mathcal B_y}B$. The sum of the sizes of the references at a key is at most a fixed integer $a$. Discard unused references. Assume the following two conditions.

1. **Determination.** For each $y$,

$$
 N\cap K(A_y)\le K_y. \tag{1}
$$

2. **Simultaneous choice.** For every test, let $\mathcal B$ be the union of the reference lists of all its keys, including the entering keys. Repetitions count once. The following map of sets is onto.

$$
 N\longrightarrow\prod_{B\in\mathcal B} N/(N\cap K(B)),\qquad
 n\longmapsto (n(N\cap K(B)))_B. \tag{2}
$$

There is no condition on a collection of references never used together. Correlations *inside* one reference are unrestricted. A single common reference satisfies (2) automatically. The empty product is allowed.

**Theorem 1.** Under these assumptions one can keep the joint tests and use at most $D+2w_0+1$ abelian steps per new reading, including at the entering keys. The initial output group is unchanged. Under the field and room hypotheses in [Comparison](Comparison.md), for fixed $a$ the logarithm of a sufficient locality multiplier per physical block is

$$
 O_{A,a}\bigl((1+D+w\log(2+w))w^3 z\bigr).
 \tag{3}
$$

In particular for $N=T^{[c]}$, $c\ge1$, one may put $D=c$ in the upper estimates. Here $T^{[c]}$ denotes the $c$-th derived subgroup. No derived length of $N$ or of its action at a reference appears. Section 5 below gives a test for (2) by subgroups of $N$.

## 2. Simultaneous restoration

First use the chosen lists without any symmetry requirement. At each reference $B$ keep one helper value in $Q/\overline{K(B)}$. At $y$ use a single value in

$$
 Q/\overline{K(A_y\cup\{y\})}.
 \tag{4}
$$

The bar is taken **after** intersection. A joint reading can therefore retain distinctions lost by the list of individual quotient readings.

Retain each test, now asking for one representative in $Q$, using the induced output on $Q$. Add pair tests at $y$ with each of its helper values, again with the entering keys on its path. They enforce that the projections of (4) to the indicated helper alphabets equal the assigned helper values. In particular a helper at an earlier block is common to uses in separate branches. A helper never needs to enter a block as a designated address.

Every element of $T$ gives an assignment to this system. Conversely suppose an assignment is given. For each helper choose *one* exact lift $b_B K(B)$ of its value, with $b_B\in T$. In a test choose a representative of the quotient readings and lift it to $t\in T$. For each reference used in the test the two exact cosets $tK(B)$ and $b_BK(B)$ are in the same $N$-orbit. Thus some $n_B\in N$ has $tn_BK(B)=b_BK(B)$. The possible right multipliers form the left coset $n_B(N\cap K(B))$. By (2) there is one $n\in N$ for all these requirements. The representative $tn$ still gives every assigned quotient reading and every listed initial value. Its exact reference readings now agree with the fixed lifts.

Take two such adjusted representatives $u,v$ at tests containing $y$. Agreement in (4) and on the helpers gives

$$
 u^{-1}v\in
 \bigl(N K(A_y\cup\{y\})\bigr)\cap K(A_y)
 = (N\cap K(A_y)) K(A_y\cup\{y\})
 \le K_y .
$$

The equality uses the containment of the last factor in $K(A_y)$ and the last inclusion is (1). Thus there is a single exact reading at $y$ over all the original tests. This argument includes each entering key, so the path targets are consistent. The adjusted representatives prove the original tests simultaneously. Recognition gives the desired initial output.

One can weaken (1) at keys other than entrances if recognition only needs the class modulo some $L_y\ge K_y$. It suffices to have $N\cap K(A_y)\le L_y$, provided the indicated tests with consistent classes modulo $L_y$ already imply recognition. Formula (4) stays unchanged.

## 3. The conditional subgroup at a copy

For a path to $\beta$, let $E$ be the set of its entering keys and put

$$
 H_\beta=\bigcap_{e\in E}K(A_e\cup\{e\}),\qquad
 Q_\beta=\bigcap_{e\in E}\overline{K(A_e\cup\{e\})}.
$$

We claim that $Q_\beta=\overline{H_\beta}$. For the reverse inclusion lift an element of the intersection of images to $t\in T$. Its projected helper values along this path are identities. Choose exact identities at these helpers by (2) on the empty principal list. By (1) and the identity quotient readings at the entering keys the adjusted lift fixes all those keys. This proves the claim.

In particular the copy subgroup has a surjective lift inside the physical path stabilizer. A coset of $N$ need not have a well-defined action on bare addresses. We only need the lifted subgroup on a prescribed path. Its action at every earlier component used there normalizes the corresponding upper node by Lemma 58.8.

## 4. Using nonsymmetric choices

Saturate the chosen presentation by all its $J$-translates. Keep the *union* of the tests, identifying data by the following rule. An original block acquires a tag consisting of the successive chosen reference lists of its entering keys. Its parent tag is the corresponding prefix. Above that block use one variable for each pair consisting of the original key and its chosen reference list in some translate with that tag. At the birth of a helper identify it by the block tag there and its reference set. Initial positions are common to all translates. An entering key with its own chosen list determines the extra part of its child's tag.

In particular a translated test uses only one path of the new tree. Choices in different translates are never freely mixed into new tests. The tags and lists are determined by the named fresh points in their original order and the group action transports them. One may use ordered references to avoid permutations within a list, choosing these orders before taking all translates. Use the same order for all uses of a particular reference in the initial selection. In a fixed block the entering history is already fixed. Each new local name therefore adds at most $1+a$ fresh names. There is no index for a global choice of references.

Every genuine tuple still solves all tests, since identified variables give the same joint readings for it. The tests of the original choice alone give recognition by Section 2. In particular we never need to choose a system of exact lifts working simultaneously for all translates. Every tagged path comes from a translate, so Section 3 still applies at every copy. This explains why a nonequivariant choice of references does not require an extra frame for its entire orbit.

## 5. Depth and point estimates

Apply the comparison theorem with acting tuples $Q$. For a new variable write $S$ for its set of original operands, either $A_y\cup\{y\}$ or a helper $B$. From $H_\beta$ to $H_\beta\cap K(S)$ the defect is at most $1+2w_0$. Indeed, at each original operand use Lemma 38.21 from the physical upper node down to its terminal, with at most $w_0$ parent edges by Lemma 58.6. The one extra step is the kernel of membership in the upper node under its normalizer. Intersect the resulting chains level by level. Their images under $H_\beta\to Q_\beta$ retain subnormality, ending inside $Q_\beta\cap\overline{K(S)}$.

We use the following minor strengthening to get the desired endpoint exactly. At each variable replace its subgroup in $Q$ by

$$
 \pi_N\bigl(H_\beta\cap K(S)\bigr).
 \tag{5}
$$

Equivalently, include the entire path of preceding joint entrances before taking the quotient. This retains the old projected value, so recognition still follows. Every genuine tuple supplies the strengthened values. At an entering key (5) is precisely the image of the next $H_\delta$, by definition. Consequently $Q_\beta$ is still the copy subgroup by induction, and the chain just given ends exactly at (5). This step avoids any inference about defect on enlarging a subgroup. While (5) includes a long path, the entering subgroup at the current copy has already been imposed. The only additional operands are in $S$.

For completeness, if $K$ has defect at most $e\ge1$ in a group $H$ of derived length $D>0$, at most $e+D-1$ abelian steps suffice. Use $S_0=H$, $S_{i+1}$ the normal closure of $K$ in $S_i$, so $S_e=K$ by comparison with a subnormal chain. Let $U_t$ be generated by $K$ and the groups $S_i\cap H^{[j]}$ for $i<e$, $j<D$, $i+j\ge t$. The commutator of two such terms with $i<i'$ lies in $S_{i+1}\cap H^{[j]}$ by normality, also when the second is $K$. For equal $i$ and $j\le j'$ it lies in $S_i\cap H^{[j+1]}$. Thus all generator commutators fall in $U_{t+1}$, giving normality and an abelian quotient since the generators of $U_{t+1}$ are among those of $U_t$. The endpoints are $U_0=H$ and $U_{e+D-1}=K$. The trivial group needs no steps. This proves the claimed depth bound equivariantly.

The map $H_\beta\to Q_\beta$ is equivariant under the stabilizer of the tagged path. The lower endpoint (5) has preimage containing $H_\beta\cap K(S)$. Thus the point and coefficient hypotheses of [Comparison](Comparison.md) apply with at most $1+a$ original fresh operands per variable. A designated attachment uses its original bare address and the list already on its entering key. There is no additional cost for a translated choice. This proves (3) and Theorem 1. $\square$

**A subgroup test for (2).** Put $P_B=N\cap K(B)$. Order the references of the given test as $B_1,\ldots,B_r$. Then (2) holds exactly when

$$
 N=\left(\bigcap_{j<i}P_{B_j}\right)P_{B_i}
 \qquad(2\le i\le r).
$$

Indeed prescribe the identity in the earlier coordinates to get necessity. For sufficiency first meet the earlier prescriptions and then multiply on the right by an element of their common stabilizer to attain the next one. This proof needs neither normality of the $P_B$ nor independence of their components inside a reference.

For instance, if a single tuple of $a$ root records determines every $N$-reading, (1) holds at every key and (2) is automatic. More generally arbitrarily many distinct root records can be used separately when all the combinations actually queried meet the displayed subgroup test. See [A central example](Central.md) for an unbounded separation from independent shortening.

The hypotheses do not imply that such references of bounded size exist for every graph comparison. When one needs many dependent reference choices, the product test can fail. The assertion is a uniform cost for a specified way of retaining joint information.
