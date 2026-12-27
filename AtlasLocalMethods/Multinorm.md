# Weak approximation without a rational section

**Theorem.** Over every number field $k$ there are explicit families of finite étale algebras $A$ of degree $4m+2$, for $m=2^t$, $t\ge3$, with the following properties.

* For every nonzero polynomial $P$ over $k$ in any positive number of variables, every smooth proper model of $N_{A/k}(z)=P(y)$ has weak approximation.
* For a common choice of $P$ in one variable of any prescribed positive even degree, the map to the line has no rational section and the model is not stably rational.
* At fixed $m$ the construction gives locally isomorphic algebras with pairwise nonisomorphic norm-one tori over $k$, one for each complete mapping described below. No distinction of abstract total spaces is claimed.

These models are geometrically rational, since after splitting the algebra one solves for one coordinate on a dense open. Weak approximation gives the conclusion of Atlas 114 for them, including existence. This leaves general rationally connected varieties open.

## Square classes and local norms

Write $U=\mathbb F_2^t$, $V=U\oplus\langle a,b\rangle$. Choose independent rational prime square classes for a basis of $V$, unramified in $k$, each prime congruent to one modulo eight times the product of earlier primes, by Dirichlet. Valuations preserve independence over $k$. The multiquadratic splitting extension $L/k$ has group $G=V^*$ with cyclic decomposition groups. Over the rationals each chosen prime sees all others as squares by reciprocity, two and infinity split, and the other places are unramified. Base change preserves cyclicity.

Fix distinct nonzero $u,v\in U$. Take any permutation $\pi$ of $U$ for which $x\mapsto x+\pi(x)$ also permutes $U$, for example multiplication by a scalar other than zero and one in the field of size $m$. Put

$$
W_*=\langle u\rangle,\quad W_x=\langle a+x,b+\pi(x)\rangle,\quad
H_i=W_i^\perp,\qquad A=\prod_{i\in\{*\}\cup U} L^{H_i}.
$$

Each plane has one nonzero vector in each of the three cosets of $U$ other than $U$ itself. Distinct planes have zero intersection. The permutation character of the disjoint union $\Omega$ of the $G/H_i$ is independent of $\pi$ because its constituents are the characters in the $W_i$, with multiplicity. Hence the local algebras coincide up to isomorphism by cyclicity of the decomposition groups and the fixed counts for involutions.

At every place at least one factor splits completely. If a decomposition generator $g$ vanishes on $U$, use the quadratic factor. Otherwise the pairs $(g(x),g(\pi(x)))$ assume each value $m/4$ times, since each coordinate and their sum are balanced. Choose the value $(g(a),g(b))$. The associated plane vanishes on $g$. In particular every nonzero local scalar is a norm.

## The norm-one torus

Let $T$ be the kernel of the norm on the restriction of scalars of the multiplicative group. Its character lattice is $M=\mathbb Z[\Omega]/\mathbb Z\mathbf1$, with $\mathbf1$ the sum of all letters. Write $B(D,M)$ for the kernel of restriction from $H^2(D,M)$ to the product over cyclic subgroups of $D$.

We use the standard flasque resolution formula and Voskresenskii's exact sequence for tori, as reviewed in [Hoshi, Kanai and Yamasaki](https://arxiv.org/abs/1910.01469). For a smooth compactification, the first cohomology of its geometric Picard group is $B(G,M)$. Over the fixed field of $D$ use $B(D,M)$ instead. Indeed in a flasque resolution the permutation middle term has first cohomology zero and second cohomology detected on cyclic subgroups by Shapiro, while the flasque quotient has zero first cohomology on cyclic subgroups. Over a number field this group is the unramified Brauer group modulo constants for the torus. Its vanishing gives weak approximation on $T$ and triviality of all locally trivial torsors by the exact sequence. Its nonvanishing obstructs stable rationality.

We show $B(G,M)=0$. By the defining lattice sequence, the connecting image of $H^2(G,M)$ in $H^3(G,\mathbb Z)$ restricts to zero on every $H_i$ by Shapiro. Identify the latter cohomology group of $G$ with alternating forms $\bigwedge^2 V$ by the divisible coefficient sequence and the commutator pairing for central extensions by $\mathbb Q/\mathbb Z$. Vanishing on $H_*$ forces the form to be $u\wedge w$. Vanishing on $H_x$ then implies $w\in\langle u\rangle+W_x$ since $u\notin W_x$.

For fixed $x$, at most three other $y$ satisfy $u\in W_x+W_y$. Indeed the two summands must be in the same nonzero coset, and each of the three permutations gives one candidate partner. The graph joining nonexceptional distinct pairs is connected since its minimum degree is at least $m-4\ge m/2$. For a joined pair the intersection of the two enlarged spaces is exactly $\langle u\rangle$. Thus the alternating form vanishes.

Consequently each class is represented by characters on $H_i$ modulo restrictions of a common global character, using $H^2(H_i,\mathbb Z)=H_i^*$ with values viewed in the order-two subgroup of $\mathbb Q/\mathbb Z$. On a cyclic group generated by $g$, Shapiro sees one character per fixed letter and zero for free orbits. All copies for a given $H_i$ are identical because $G$ is abelian. Hence cyclic triviality means the characters agree on every pairwise intersection. Subtract a global extension of the character on $H_*$. Each remaining character on $H_x$ must be $e_x u|_{H_x}$ because it vanishes on $H_x\cap H_*$. For joined pairs agreement forces equal $e_x$ since $u$ is nonzero on $H_x\cap H_y$. Connectedness makes this tuple global, as claimed.

For any rational parameter with $P\ne0$, local norms exist everywhere. The fiber is a $T$-torsor and therefore has a rational point and weak approximation. For finitely many prescribed local neighborhoods on a smooth model, pass to the common dense open with the displayed torsor family, using local density of opens on smooth varieties. Smoothness of the map there makes the local parameter images open. Approximate those parameters simultaneously in affine space and apply weak approximation in that rational fiber. This also gives rational points without any initial local prescriptions.

The tori distinguish different permutations. For a changed plane take $D=H_x$ belonging to a field factor present only on one side. It fixes letters just on that side, since $W_x$ contains no $u$ and the other planes have equal dimension. The dimensions of the coinvariants of $M/2M$ are the numbers of $D$-orbits minus one if any letter is fixed, and the orbit counts otherwise. Indeed the sum vector projects to the orbit sizes modulo two. The orbit counts agree by the common character, so the lattices differ. Here the three cosets recover the assignment $\pi$ from the planes. The number of choices is $(e^{-1/2}+o(1))(m!)^2/m^{m-1}$ by [Eberhard, Theorem 1.2](https://arxiv.org/abs/1704.02407), fixing one bijection by reindexing.

## Failure of stable rationality

Take $g,h\in G$ with $g|_U=0$, $g(a)=1$, $g(b)=0$, $h(a)=h(b)=0$, $h(u)=h(v)=1$. Put $D=\langle g,h\rangle$. No factor splits completely over $L^D$. The restrictions of $W_x$ to $D$ have basis candidates $(1,h(x)),(0,h(\pi(x)))$. Thus the images are the full space or one of two lines, both occurring by balance. The quadratic factor supplies the third line. In particular the stabilizers of letters in $D$ are trivial or one of all three order-two subgroups.

Assign an independent binary character to each of those three subgroups, identically on repeated orbits and zero on trivial stabilizers. By the same lattice sequence and Shapiro these give a three-dimensional space before quotienting by restrictions of global characters of $D$, a space of dimension two. All restrict trivially in $H^2(C,M)$ for cyclic $C$ because all fixed letters carry the same character there. Hence $B(D,M)\ne0$.

For a representative $d_v$ of the square class $v$ take

$$
P(y)=\prod_{j=1}^{b_0}((y-j)^2-d_v),\qquad b_0\ge1 .
$$

At any of these distinct irreducible polynomial primes over $k$, the residue field $k(\sqrt{d_v})$ is disjoint from each individual field factor. Indeed $v$ is in none of the $W_i$. The constant extensions at this valuation are unramified of even residue degree, so every multinorm has even valuation. The polynomial has valuation one. This excludes a rational section.

Over $L^D$ the characters $u$ and $v$ agree, making each polynomial factor a norm from the quadratic factor. Dividing by this generic solution makes the family birational to $T\times\mathbb A^1$ there. Its nonconstant unramified Brauer group precludes stable rationality after this extension and therefore over $k$.
