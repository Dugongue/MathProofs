# Exact isomorphism tests for diagrams of schemes

**Theorem 8.** Let $`J_C\subset k[x_1,\ldots,x_b]`$ be any finite diagram indexed by subsets of a population, increasing with inclusion and with $`J_\varnothing=0`$. In each format below there is a split affine-linear family $`T(x)`$ and a single fixed reference $`T_0`$. Observe the two public coefficient coordinates and one further coordinate per member of $`C`$.

* Rectangular tensors under arbitrary changes in all factors.
* Square symmetric or alternating systems under congruence and coefficient mixing, or under ordinary tensor equivalence. Quadratic systems under congruence and mixing.
* One homogeneous form or one exterior form of any fixed degree at least three, under arbitrary linear substitutions, observed by restriction of variables.
* Two-step Lie laws, commutative associative laws of cube zero, or their commutative local unitizations, observed by the prescribed central quotients.

The observed reduced orbit closure of the reference pulls back to **exactly** $`J_C`$. Moreover for every commutative $`k`$-algebra $`B`$ and every $`x\in B^b`$ the following three conditions are equivalent.

1. Every element of $`J_C`$ vanishes at $`x`$.
2. The observed family and reference are isomorphic by invertible transformations over $`B`$.
3. The observation lies scheme-theoretically in the indicated reduced orbit closure.

Over the universal solution ring $`k[x]/J_C`$ the isomorphism in (2) is given by polynomial matrices with polynomial inverses. In particular this is a scheme inverse image of a **single orbit** with its natural locally closed reduced structure. For the coefficient and form formats all proper observations of coefficient dimension at most two are constant up to equivalence, including directions outside the coordinate list. For the central quotient formats the corresponding quotient laws are isomorphic as well.

The continuous version with three public coordinates gives, for arbitrary surjections $`\pi_i:H\to H_i`$ as in [Theorem 3](Observations.md) and arbitrary finitely generated ideals $`I_i`$, the ideal
```math
 J(L)=\sum_{i\,\mid\,\pi_i(L)=H_i} I_i
```
at every linear subspace $`L\subseteq H`$, with the same three-way equivalence. Use at least one active factor to embed parameters, adding a zero ideal factor with an appropriate projection if needed.

### A matrix with an exact zero test

For a column $`p(x)`$ generating an ideal $`I`$, make a chain of levels $`0,\ldots,m`$ with end spaces $`k`$ and $`B_0`$, the latter of dimension the number of entries of $`p`$. The $`m-1`$ interior spaces are copies of $`k\oplus C_0\oplus B_0`$. The first arrow includes the source, the last projects to the output. Each intermediate arrow makes one elementary addition. For each monomial copy the source value times each successive variable into a fresh scratch position in $`C_0`$ by adding that multiple of the preceding position to it. Add the last value times the scalar coefficient into the designated output. Constant terms use the source directly. Add isolated elementary operations on unused scratch pairs displaying all parameter coordinates. Zero polynomials may use a single zero entry.

Let $`N(x)`$ be the direct sum of the arrows as a level-raising operator. Its entries are affine and admit the coordinate left inverse. Its $`m`$-th power has only the block $`p(x)`$. Transport each interior space to the last interior space by the remaining elementary arrows. The first arrow becomes $`(1,c(x),p(x))^{\mathsf t}`$ in block notation. An interior shear removes $`c(x)`$ without affecting the output projection. The other interior arrows are now identities. These operations have polynomial inverses over any ring. Write $`N_0`$ for this normal form with $`p=0`$.

The entries of the $`m`$-th power vanish on the entire conjugacy orbit closure of $`N_0`$. They generate $`I`$ on substitution. Conversely modulo $`I`$ the family is polynomially conjugate to $`N_0`$. All equations of the reduced orbit closure vanish on generic conjugates, as identities in the coordinate ring of the general linear group. They therefore vanish after specialization over this possibly nonreduced ring. This proves equality of ideals.

### Assembly and the actual orbit

For each nonempty $`D`$ use the preceding operator for $`J_D`$ as the first endomorphism of its factor in Theorem 2, setting all other endomorphisms zero. Use the corresponding normal zero operators for one reference. The sum of the visible ideals is $`\sum_{\varnothing\ne D\subseteq C}J_D=J_C`$, by inclusion and the factor indexed by $`C`$. Apply [Theorems 2–3](Observations.md), [Theorem 4](Congruence.md), [Theorem 5](Forms.md) or [Theorem 7](Algebras.md). This proves (1) equivalent to (3). Condition (2) implies (3) by the same generic group identity.

For (1) implying (2) work directly over the universal solution ring. Each visible operator has its polynomial conjugator. It acts on the first two inclusions by the same basis change on both copies, and descends successively on the free quotients, duals and kernels of [Theorem 1](Reflection.md), with its inverse obtained identically. In each hidden block the polynomial trivialization on the proper coefficient subspace works independently for the family and reference. Combine these isomorphisms by direct sum, leaving all markers fixed. They induce block diagonal isomorphisms on doubles, forms and laws, leaving the coefficient coordinates and any added variables or unit fixed. This proves (2), naturally under substitution. The actual orbit is open in its closure, and the universal point factors through it by this explicit isomorphism. Hence taking the inverse image of the actual orbit gives the same scheme. The continuous case uses one column for each $`I_i`$ and the same argument.

For example, a relation $`x^d=0`$ obtained this way distinguishes the class of $`t`$ in $`k[t]/(t^d)`$ from its class in $`k[t]/(t^{d+1})`$ for every $`d\ge1`$. Equivalence on geometric points alone would see the same zero set for all $`d`$.

### Integral solvability

**Corollary 9.** For the finite coordinate observations one may prescribe any decreasing family of computably enumerable sets $`A_C\subseteq\mathbb N`$ with $`A_\varnothing=\mathbb N`$. There are integral affine data $`T(t,x)`$ and a fixed integral reference such that for natural $`t`$
```math
 t\in A_C
 \quad\Longleftrightarrow\quad
 \exists x\in\mathbb Z^b\quad T(t,x)|_C\simeq T_0|_C
```
in each listed format. The equivalence holds whether the transformations are required over $`\mathbb Z`$, over $`\mathbb Q`$ or over an algebraically closed field of characteristic zero. Witness coordinates $`x`$ remain integral in all three statements.

Use [Davis–Putnam–Robinson–Matiyasevich](https://www.scholarpedia.org/article/Matiyasevich_theorem) and the four-square theorem to represent each $`A_D`$ by an integral polynomial zero test with separate integral witnesses for each $`D`$. Give that test just to the factor indexed by $`D`$. The intersection of the visible conditions is $`A_C`$. Necessity follows by extension to an algebraic closure. For sufficiency we check integral frames explicitly.

Use the displayed matrix construction, the first two slots as public, and the coordinate projections of Theorem 2. All reflection coordinates are integral. For a hidden block the omitted index $`j`$ can be chosen at least three. To trivialize the stack omitting $`j`$, the equation $`\sum N_i^*w_i=0`$ solves for the slot-$`j`$ part of $`w_j`$ since $`N_j`$ is a coordinate inclusion. All other slots of $`w_j`$ are free. This gives an integral basis change with integral inverse from the original slot-two solution. Further restriction is immediate. The visible conjugations are unimodular as well. Choose the generic marker basis with integral entries by clearing common denominators in a rational choice from the nonempty open set. The marker blocks are unchanged by the required transformations, so their coordinates need not form a unimodular basis. All induced isomorphisms, including the extension by common variables and the central quotients in their coordinate bases, are integral with integral inverses. This proves the corollary.

Conversely the integral equivalence profiles for a fixed such family are enumerable by enumerating witnesses and inverse matrices. For general unlabelled equivalence, an arbitrary isomorphism need not preserve smaller observations. The decreasing property here follows from the construction.

### Finite ideal arithmetic on one family

**Corollary 10.** Given finitely many ideals $`I_j`$ and finitely many expressions in them using sums, products and powers, one affine family in each format realizes all expressions by finite unions of reference orbit closures. One may also give each observer subset its own independent list of ideals. At each observation only the visible lists are used. Here the target unions can vary with the expression.

Use separate copies of the preceding column construction for each ideal, as many as its largest required exponent, padding by one if needed. To retain distinct copies in a single visible factor, take the quiver with a separate vertex and one loop for every copy and apply Theorem 1. An individual copy has two references, the zero normal form and the same form with column the first coordinate vector. Every nonzero column is conjugate to the latter by a change of output basis extended through the interiors. The zero form is in its closure.

Index references by the numbers of unit copies at each ideal, allowing all choices of which copies are units. Expand the expression into a sum of monomials and exclude the upward closure of their exponent vectors in the box of copy counts. Take the union for all remaining references. For each excluded exponent vector that occurs as a monomial, multiply one entry of the corresponding terminal power from each of the requisite distinct copies. Every such product vanishes on the whole included union since at least one of those copies is zero there. Their pullbacks generate the specified sum of products.

Conversely, first use independent normal column variables in every copy. If all columns outside any included set of copies are set to zero, every defining polynomial vanishes identically, by density of the nonzero columns in the selected copies. This remains true with independent generic conjugators. Each surviving monomial must therefore use a set of copies with excluded count vector. Specializing the columns and polynomial conjugators to the actual family puts it in the prescribed sum. The finite-union assertion of Theorems 1–5 and 7 carries this identity to all formats. This last result takes unions before substitution and does not assert that forming a union commutes with scheme inverse image.
