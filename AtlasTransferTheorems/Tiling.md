# Owned digits and common complements in finite tilings

**Atlas 404.** Let a nonempty finite set $A\subset\mathbb Z$ tile
the integers by translations with unique representations. Translate
it so that $\min A=0$ and put $A(X)=\sum_{a\in A}X^a$. If $s_1,\dots,s_m$
are positive powers of distinct primes, $m\ge1$, and each
$\Phi_{s_i}$ divides $A(X)$, then $\Phi_{s_1\cdots s_m}$ divides
$A(X)$. This is the necessity of the Coven–Meyerowitz condition (T2).

**Prior work.** Two September 2026 preprints give proofs of the
unrestricted integer statement, by
[Li, Wu, Hu, Wang, Wang and Zhu](https://arxiv.org/abs/2609.14026)
and [Prajapati](https://arxiv.org/abs/2609.22280).
[Kiss, Marshall, Matolcsi and Somlai, Remark 1.1](https://arxiv.org/pdf/2611.13593)
record both proposed solutions. We credit the prime digit reduction
to these papers, in particular the use of the coprime quotient and
characteristic $p$ to determine the direction of a partition.
We give the argument below, with a dilation proof of the local
partition and a different passage from the reduction to mixed zeros.

The main statement here is a bijection for **any number of factors**
with an arbitrary finite abelian group left over. It gives a criterion
for replacing one tile while keeping all its complements, and an
equivalence for the universal spectrum property. All arguments concern
ordinary sets with unique representations.

## A simultaneous choice of digits

Write an exact sum as $A_1\oplus\cdots\oplus A_r=G$, meaning
addition is bijective from the Cartesian product to $G$. Work in

$$
G=P\times H,\qquad
P=\prod_{p\in\mathcal P} C_{p^{a_p}},\qquad
\gcd(|P|,|H|)=1 ,
$$

where $C_n=\mathbb Z/n\mathbb Z$, the primes in $\mathcal P$ are
distinct, and $H$ is finite abelian. Write $\pi_H$ for projection.
The $p$-coordinate $x_p$ is represented between zero and $p^{a_p}-1$.
Level $k$ means its digit in position $p^{k-1}$, numbered from the
least significant digit. A set $A$ **owns** $(p,k)$ if

$$
\sum_{x\in A}\exp(2\pi\mathrm i x_p/p^k)=0.
$$

Ownership is equivalent to the same condition at any primitive
character of that level, by cyclotomic irreducibility.

Every level has exactly one owner among the factors. Indeed,
evaluation of the tiling at a nontrivial character gives zero,
so at least one factor owns the level. Each owned level contributes
a distinct cyclotomic divisor $\Phi_{p^k}$ to the polynomial counting
the $p$-coordinates of that factor with multiplicity. Their product
divides it over the integers by monic division. Evaluation at one
shows that a factor owning $t$ levels for $p$ has cardinality
divisible by $p^t$. The $p$-valuation of $\prod_i|A_i|=|G|$ is
exactly $a_p$, exhausting the budget.

Allow a separate relabeling for each factor, prime and level. The
label is any permutation of the $p$ digits, chosen as a function
of the original lower digits of that same prime coordinate in the
same factor. The identity permutations are allowed. Record one
label per level, evaluated on the element of its owner.

**Digit theorem.** For every such system of relabelings the map

$$
(x_1,\ldots,x_r)\longmapsto
\left((\text{recorded labels})_{p,k},\
       \sum_{i=1}^r\pi_H(x_i)\right)
$$

is a bijection from $\prod_i A_i$ to the product of the digit
alphabets and $H$.

In particular, prescribe all the recorded labels arbitrarily.
The surviving section of each factor projects **injectively** to
$H$, and these projected sections tile $H$ together. To see this,
the restricted addition map to $H$ is bijective by the theorem.
All sections are nonempty, so a repeated projection in one would
violate injectivity after fixing a choice in each other section.
The prescriptions may be chosen independently in different factors.

## The first digit of a factor that does not own it

Fix a prime $p$ under consideration. Write $G=C_{p^a}\times K$ with
$p\nmid |K|$. We first prove the following two-factor assertion.

**Lemma.** If $A\oplus B=G$ and $B$ owns $(p,1)$, the lowest digit
of the $A$ summand is determined by the $K$-coordinate of the sum
alone.

We use the character convention $\widehat A(\chi)=\sum_{x\in A}\chi(x)$.
The transform of convolution is the product, and inversion follows
from orthogonality of characters on each cyclic coordinate. In
particular, a collection of sets of total product cardinality $|G|$
tiles exactly when its product of transforms vanishes at every
nontrivial character.

One consequence is that each factor can be dilated independently
by a unit on $C_{p^a}$, fixing $K$. At any character such a
dilation applies a cyclotomic automorphism to that factor's value.
Choose its exponent equal to the unit modulo $p^a$ and to one
modulo $|K|$, using coprimality. The zeros are preserved. This
argument works with any number of factors.

Split $A$ into sets $A_i$ in $C_{p^{a-1}}\times K$ by sending
$(i+pu,y)$ to $(u,y)$ for $0\le i<p$, and define $B_j$ similarly.
Write $F_{ij}=1_{A_i}*1_{B_j}$. Each coefficient is zero or one,
since two representations with the same digits would contradict
uniqueness in $G$.

**Removing the upper coordinate from the products.** Each $F_{ij}$
is independent of the $C_{p^{a-1}}$ coordinate. To prove this,
choose a nontrivial character of that coordinate with value
$\alpha$ at one, and a character $\eta$ of $K$. Take $\xi^p=\alpha$.
If $\alpha$ has order $p^b$, then $\xi$ has order $p^{b+1}$ and

$$
[\mathbb Q(\xi,\eta):\mathbb Q(\alpha,\eta)]=p .
$$

Here adjoining a character means adjoining its values. The formula
follows from the cyclotomic degree formula since the order of
$\eta$ is coprime to $p$. At the lifted character $(\xi,\eta)$
one of

$$
\sum_i \xi^i\widehat {A_i}(\alpha,\eta),
\qquad
\sum_j \xi^j\widehat {B_j}(\alpha,\eta)
$$

vanishes. Linear independence of the first $p$ powers of $\xi$
annihilates all coefficients of that sum. Hence
$\widehat F_{ij}(\alpha,\eta)=0$ for all $i,j$. Inversion proves
the assertion, also immediate for $a=1$.

Let $f_{ij}(y)$ denote this common coefficient at $y\in K$.
For fixed $y$ and first output digit $s$, exactly one pair with
$i+j\equiv s\bmod p$ has $f_{ij}(y)=1$. In evaluating an output
with upper coordinate $u$ the required sum upstairs is
$u-\lfloor(i+j)/p\rfloor$. Independence of the upper coordinate
is precisely what allows us to disregard this carry here.

**Local direction.** Dilating $A$ by a unit $v$ replaces its first
digit $i$ by $vi\bmod p$. At fixed $y$, the pairs with
$f_{ij}(y)=1$ are exactly those occurring in some sum over $y$.
Dilation preserves occurrence and just permutes the row labels.
Applying the previous reasoning to the dilated tiling shows that
$vi+j\bmod p$ separates the $p$ pairs for every $v\ne0\bmod p$.
Two pairs differing in both coordinates would coincide for one
such $v$. Thus every pair of occupied cells shares a row or column.
Taking any two distinct occupied cells forces all the others onto
their common line. There is exactly one full row or one full column.

**Global direction.** Let $X_i$ indicate the points of $K$ with
row $i$ and $Y_j$ those with column $j$. These partition $K$ and
$f_{ij}=X_i+Y_j$. In the integral convolution ring on $K$,

$$
f_{ij}*f_{kl}=f_{il}*f_{kj}.
$$

Indeed the same relation for $F$ follows from commutativity.
Convolving two functions lifted from $K$ introduces the factor
$p^{a-1}$, which cancels in the integer equality before any
reduction of coefficients.

On expansion this gives $(X_i-X_k)*(Y_j-Y_l)=0$. Put
$X=\sum_i X_i$, $Y=\sum_j Y_j$. Sum over $k,l$ and reduce
modulo $p$ to obtain $X*Y=0$. Since $X+Y$ is the constant
function one, $X*X$ is constant, hence so is the $p$th convolution
power of $X$. In characteristic $p$ this power places the
coefficient $X(y)$ at $py$ by the binomial theorem. Multiplication
by $p$ permutes $K$. Thus the Boolean function $X$ is constant.
If only columns occur, the mass $|A_i|\,|B_j|$ of $F_{ij}$ is
independent of $i$ for a nonempty $B_j$. Equal digit counts in
$A$ contradict exclusive ownership. Only rows occur, proving the
lemma.

## Lowering a level in all factors together

First use the original digits as labels. Induct on $\sum_p a_p$.
The case of no levels is the given tiling. Choose $p$ as in the
lemma and let $s$ own its first level. For each $i\ne s$, group
all other factors into one set. Their sums are unique since one
can fix an element of $A_i$. Their aggregate owns $(p,1)$ because
it contains the vanishing factor in its character product.
The lemma gives a function $d_i(y)$ specifying the first digit of
the $i$th summand from the total $K$-coordinate $y$.

Fix the first digit $j$ of the owner. In $A_s$ retain just this
slice. In each other factor retain everything. In all factors
erase the first digit by $(d+pu,y')\mapsto(u,y')$. This is
injective on each retained set. In a nonowner, a collision would
give two different first digits at the same total $y$ after
fixing the other summands. Write $C_i$ for the images.

The $C_i$ tile $C_{p^{a-1}}\times K$. For any desired lower sum
$(u,y)$ put $D=j+\sum_{i\ne s}d_i(y)$. Its representations
correspond exactly to representations of

$$
(D+pu\bmod p^a,\ y)
$$

in the original tiling. The nonowner digits are forced by $y$.
The remaining digit is forced to be $j$ by reduction modulo $p$.
Using the full integer $D$ in this formula includes the carry even
when there are many summands.

The lower levels have precisely the required owners.

* For $q\ne p$ the character sums of all nonowners of $(p,1)$
  at $q$-levels are unchanged. Uniqueness of ownership in both
  tilings determines the owner even for levels originally owned
  by $s$.
* For $k\ge2$ the original owner of $(p,k)$ has zero character
  sum at level $k-1$ in every first-digit slice after erasure.
  This is the same degree-$p$ independence of powers used in the
  lemma, now at a pure $p$-character. The zero persists whether
  one keeps a slice or sums over all slices.

Apply induction for each $j$. Each lower bijection gives all
remaining labels and the $H$-sum exactly once, proving the result
for the original labels.

## Independent relabelings and adaptive sections

Apply all digit relabelings to the actual coordinates of the factors,
keeping $H$ fixed. Such a triangular digit map is bijective by
successive decoding from the least significant digit. It preserves
the first place of disagreement of any two inputs and hence the
$p$-valuation of their difference, with zero treated separately.

The transformed sets still tile. Suppose two tuples have equal
transformed sums. For each factor and each prime, the transformed
difference of its two entries is a unit multiple of the original
difference modulo $p^{a_p}$, since their valuations agree. Zero
differences require no change. Choose these units separately for
this pair of tuples. Independently dilating the original sets by
these units preserves tiling by the character argument above.
The two tuples give equal sums after those dilations, forcing them
to coincide. Cardinality now gives surjectivity.

Ownership is preserved as well. For a level $k$, the counts of
the $p$ possible next digits above each fixed lower prefix of
length $k-1$ must be equal exactly when the level is owned. Indeed
the count polynomial modulo $X^{p^k}-1$, taken with degree below
$p^k$, must be a multiple of

$$
\Phi_{p^k}(X)=\sum_{d=0}^{p-1}X^{d p^{k-1}}.
$$

The quotient has degree below $p^{k-1}$, which gives precisely
the stated equality by comparing coefficients. The relabelings
permute prefixes and permute their children separately. Applying
the original-label bijection to the transformed tiling proves the
digit theorem in full.

An **adaptive section** of a set fixes the digit at each level
owned by that set to any prescribed function of the lower digits
of the same prime coordinate. This is equivalent to fixing one
label after relabeling. In particular the digit theorem applies
simultaneously to arbitrary adaptive sections in all factors.

## Character consequences and the integer statement

For factor $i$ choose a character $\psi_i$ on $P$. For each prime
its component must be trivial or have order $p^k$ for a level
owned by $A_i$. Let $\eta$ be any character on $H$. Then

$$
\prod_i\widehat {A_i}(\psi_i,\eta)=0
$$

unless all $\psi_i$ and $\eta$ are trivial. In particular, for
two factors and $\psi\ne1$ of the permitted kind for $A$,

$$
\widehat A(\psi,\eta)\,\widehat B(1,\eta)=0 .
$$

To prove this, first consider one nontrivial component of order
$p^k$. Write $u$ for the lower prefix as an integer and $d$
for digit $k$. The character is

$$
\exp(2\pi\mathrm i c u/p^k)\,\omega^{cd},
\qquad \omega=\exp(2\pi\mathrm i/p),\quad p\nmid c.
$$

For a fixed prefix $v$, subtract the ordinary label function
$\omega^{cd}$ from the relabeled function
$\omega^{c(d+[u=v])}$. Dividing by $\omega^c-1$ gives
$[u=v]\omega^{cd}$. Thus the component is a linear combination
of zero-mean functions of one relabeled digit. Take the product
of these expansions for all nontrivial components. Each term
uses distinct recorded levels by exclusive ownership, even when
different factors use different levels of the same prime. Relabelings
for these levels can be prescribed simultaneously because each is
controlled by the original prefix. The digit bijection makes the
sum over tuples of each term times $\eta(\sum_i\pi_H(x_i))$
zero as soon as one recorded function or $\eta$ has mean zero.
Factoring the original sum over tuples proves the identity.

For an integer tile normalized as above let $L=\max A$.
The case $L=0$ has no prime-power divisors. Otherwise the indicator
$b$ of the complement obeys $\sum_{a\in A}b(t-a)=1$.
Each block of $L$ consecutive bits determines the next bit because
$0\in A$, and the preceding bit because $L\in A$. Repetition of a
block gives a positive period in both directions. Take a multiple
$N$ of that period larger than $L$ and divisible by all the given
$s_i$. The residues of $A$ and the complementary mask in one period
tile $C_N$ exactly.

Split off the full Sylow groups of the selected primes by the
Chinese remainder theorem. A character of order $s_i$ is a pure
character of its corresponding Sylow group and its level is owned
by $A$. A character of order $s_1\cdots s_m$ has exactly these
component orders. Apply the identity with that character on $A$,
trivial characters elsewhere and the trivial $\eta$. The other
factor contributes its positive cardinality. Therefore $A(X)$
vanishes at a primitive root of the desired order, proving the
asserted cyclotomic divisibility over the integers.

## Replacing tiles while preserving arbitrary complements

For any nonempty $A\subseteq P\times H$, write $D_A\subseteq P$
for the set with freely chosen digits at levels owned by $A$ and
zero digits elsewhere. Write $D'_A$ for the reverse choice, free
at the remaining levels and zero at those owned by $A$.

**Common complement criterion.** A set $A$ tiles $P\times H$ if
and only if every adaptive section of $A$ projects injectively
to $H$ and the resulting sets all have one common tiling complement
$C$ in $H$. In this case $D'_A\times C$ is a complement of $A$.

For necessity fix an actual complement $B$ and choose any one
adaptive section of $B$. Its projection works for all sections of
$A$ by the digit theorem. For sufficiency, prescribe a target
$(x,y)$. An element $(u,v)\in A$ can be used precisely when
$x-u\in D'_A$ and $y-v\in C$. The first condition specifies an
adaptive section. At an owned level the digit of $u$ must equal
the digit of $x$ minus the incoming borrow, modulo $p$. The
borrow depends only on the lower digits of $u$ since $x$ is fixed.
The common complement gives exactly one $v$ in the projected section,
and injectivity gives exactly one $(u,v)$. This proves the criterion.

**Replacement in every exterior.** Fix a tile $A$ and any one of its
adaptive sections with projection $C_A$. Whenever $A\oplus B=G$,

$$
(D_A\times C_A)\oplus B=G.
$$

Indeed $D'_B=D_A$ by exclusive ownership, and $C_A$ is a common
complement of the projected sections of $B$. The choice of $C_A$
was independent of $B$. In a tiling with many factors, group the
other factors and apply the rule successively. Any subset of the
factors can be replaced in this way, with independent section choices.
For example, different original tilings sharing a factor can use
the very same replacement for that factor.

## A transfer of the universal spectrum property

For a finite abelian group $K$ let $\mathrm{US}(K)$ mean that for
each tile $B\subseteq K$ there is a single set of characters whose
restrictions form an orthogonal basis on every tiling complement
of $B$. The quantifier over complements matters. See
[Kolountzakis and Matolcsi](https://arxiv.org/abs/math/0406127)
for failure of this property in some finite abelian groups.

**Theorem for a fixed tile.** Fix a tile $B$ of the product. Let
$\mathcal C_B$ consist of the subsets of $H$ that complement
**every** projected adaptive section of $B$. The complements of $B$
have a common spectrum if and only if the members of $\mathcal C_B$
have a common spectrum.

The digit theorem puts every projected adaptive section of every
complement $A$ in $\mathcal C_B$. Conversely every $C\in\mathcal C_B$
occurs as such a section by using $A=D'_B\times C$ from the common
complement criterion. All $C$ have one size $m$.

Suppose $\Lambda$ is a common spectrum for $\mathcal C_B$.
The levels owned by any complement
$A$ of $B$ are fixed by $B$. Form a set $L$ of characters on $P$
by choosing on each $p$-coordinate the frequency modulo one

$$
\sum_{k\,\mid\,(p,k)\text{ owned by }A}\frac{b_{p,k}}{p^k},
\qquad 0\le b_{p,k}<p .
$$

The largest differing index on a coordinate determines the order
of the difference character there, since clearing that denominator
gives a numerator prime to $p$. In particular the frequencies are
distinct. The proposed spectrum $L\times\Lambda$ has size $|A|$,
as the ordinary digit sections partition $A$ into $|L|$ parts each
projecting bijectively onto a member of $\mathcal C_B$ of size
$m=|\Lambda|$.

For two different proposed characters with equal $H$-components,
orthogonality on $A$ follows from the character consequence proved
above with trivial $\eta$. When their $H$-components differ, the
quotient of these components sums to zero on each projected
adaptive section of $A$ by the choice of $\Lambda$. The quotient
of the $P$-components is a linear combination of functions of
recorded labels by the prefix expansion above, including the
constant function if necessary. Each such function is constant
on the sections for that relabeling. Summing section by section
gives orthogonality. The spectrum therefore works for all $A$.

For the reverse implication take a common spectrum $\Omega$ of
the complements of $B$. It works on every $D'_B\times C$ above
and has size $|D'_B|m$. Express the $P$-frequencies in the same
fractional digit notation, now using all levels. Partition $\Omega$
by fixing the frequency digits at the levels **not** owned by $B$.
There are $|D'_B|$ possible classes, so one has size at least $m$.

For two members of that class each nontrivial component of the
quotient of their $P$-characters has order $p^k$ with $(p,k)$
owned by $B$. Such a quotient has nonzero sum on $D'_B$. Indeed,
the sum factors over its free digits. For a frequency $c/p^k$
with $p\nmid c$, the sum over a free digit at level $\ell$ is

$$
\sum_{d=0}^{p-1}\exp(2\pi\mathrm i c d p^{\ell-1}/p^k).
$$

It vanishes only for $\ell=k$, and this level is fixed in $D'_B$.
The trivial frequency also gives a nonzero sum. Orthogonality on
every product $D'_B\times C$ therefore forces the $H$-characters
in the class to be pairwise orthogonal on every $C$. They are
distinct and there can be at most $m$ of them. Equality gives a
common spectrum for $\mathcal C_B$.

**Group consequence.** We have

$$
\mathrm{US}(P\times H)\quad\Longleftrightarrow\quad\mathrm{US}(H).
$$

Indeed $\mathrm{US}(H)$ gives a common spectrum for $\mathcal C_B$
by taking any one projected section of $B$ as a tile of $H$.
In the other direction use $B=P\times B_0$ for an arbitrary tile
$B_0$ of $H$. All its projected sections are $B_0$, so
$\mathcal C_B$ consists of all complements of $B_0$.

Consequently all cyclic Sylow factors may be removed when testing
this group property. Taking $H$ trivial gives a common spectrum
for the complements of each tile of any finite cyclic group.
