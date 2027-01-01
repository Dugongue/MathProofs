# Counting normal subgroups at every index admitting a nonnilpotent group

For a finite presentation $W$, write $\nu_n(W)$ for its number of normal subgroups of index $n$ and $\nu^G(W)$ for the number with quotient isomorphic to $G$. The source group need not be finite. The index and all target groups are fixed independently of the input.

**Theorem 1.** Suppose some group of order $n$ is nonnilpotent. Then $\nu_n$ is $\#\mathsf P$-complete under polynomial-time metric reductions, using a single query. Positivity is $\mathsf{NP}$-complete. For every fixed integer $m\ge 2$, testing $\nu_n\not\equiv 0\pmod m$ is $\mathsf{Mod}_m\mathsf P$-complete under deterministic polynomial-time many-one reductions. All hardness statements hold with the promise that every quotient of order $n$ is metabelian.

The count belongs to $\#\mathsf P$ for every fixed $n$. Fix one table per isomorphism type of order $n$. Guess a table and a tuple of generator images, check the relations and surjectivity, and accept only the least tuple under the target automorphism group. Use unique binary encodings. Two surjections have equal kernels exactly when there is an isomorphism between their targets intertwining them. This gives one witness per kernel.

By the nilpotent number criterion, there are distinct primes $p,q$ with

$$
 n=p^h q^a r,\qquad h\ge 1,\quad (pq,r)=1,\quad
 j=\operatorname{ord}_p(q)\le a.
$$

See [Pakianathan and Shankar, *Nilpotent Numbers*](https://www2.math.ou.edu/~shankar/papers/nil2.pdf). Fix one such choice. Put $K=\min(h,\lfloor a/j\rfloor)$ and write $[u\mid v]_p$ for the number of $v$-dimensional subspaces of $\mathbb F_p^u$.

## An exact counting formula

For a Boolean circuit with $z$ accepting input strings we construct a polynomial-size finite presentation $W$ and a known integer $d\ge h$ such that

$$
 \boxed{\displaystyle
 \nu_n(W)=\sum_{k=1}^{K}\binom{z}{k}[d-k\mid h-k]_p.}
 \tag{1}
$$

Every kernel corresponds bijectively and efficiently to an unordered set of $k$ different accepting inputs and one subspace of codimension $h-k$ in a space of dimension $d-k$. We may increase $d$ by any polynomially bounded amount. In particular, when $h=1$ the construction is parsimonious.

### Preparing the circuit

Use NAND gates and constants. Add wires for every squarefree monomial in the input bits of positive degree at most $K$. They do not change the output. Every gate value is uniquely determined by the input. Optional extra wires are fixed to zero. Let $E$ be the elementary abelian $p$-group with basis consisting of a symbol $b$, one symbol $x_i$ per wire including input wires, and $h-1$ extra symbols. Thus $d=\dim E$. For an accepting string $u$, define a functional $\chi_u$ on $E$ taking $b$ to $1$, the wire symbols to their bits, and the extra symbols to zero.

Any $k\le K+1$ distinct such functionals are linearly independent. For each of the $k$ strings, select, for each other string, an input bit distinguishing the two. Multiply those bits or their complements, chosen to give one on the selected string. This polynomial has degree at most $k-1$ and vanishes on the other strings. On binary inputs its expansion reduces to a linear combination of the recorded monomials and the constant represented by $b$. Evaluation thus separates every member of the set from all the others.

### The presentation

Let $F=\mathbb F_{q^j}$, and choose $\lambda\in F^\times$ of order $p$. Its degree over $\mathbb F_q$ is $j$. Include the additive group of $F$ by its table, with symbols $a_s$ for $s\in F$. Include the elementary abelian presentation of $E$ and impose

$$
 b a_s b^{-1}=a_{\lambda s}.
$$

The $h-1$ extra basis elements centralize every $a_s$. Adjoin a central generator $c$ with $c^{q^{a-j}r}=1$. For every word $w$ of length at most $n$ in the basis of $E$ and its inverses, impose $[a_s,w a_t w^{-1}]=1$ for all $s,t\in F$. We use $[u,v]=uvu^{-1}v^{-1}$. The degree of the size bound depends on $n$ and is constant for fixed $n$.

Write $A=a_1$. For each wire symbol $x$ impose

$$
 [x,(x A x^{-1})(b A b^{-1})^{-1}]=1.
$$

For a NAND gate with input symbols $x,y$ and output symbol $v$ impose

$$
 [v,[b,A]]\,[x,[y,A]]=[b,[b,A]].
$$

For the output and for each prescribed constant symbol $x$, impose $[x,A]=[b^\epsilon,A]$, where $\epsilon$ is the required bit, one for the output. This tests the action on $A$ while leaving the corresponding vectors of $E$ unconstrained in the abelianization.

### All quotients of the prescribed order

Let $Q$ be any quotient of order $n$. Denote images by the same letters where convenient. Every element of the image of $E$ is represented by a word of length at most $n$ by a shortest path in its Cayley graph. The conjugates of the additive table by this image therefore commute pairwise, by conjugating a pair back to the imposed relations. They generate an elementary abelian $q$-group $M$, normal in $Q$ because it is normalized by all generators.

Conjugation by $b$ on $M$ turns it into an $F$-space with $\lambda$ acting by that conjugation. Indeed, the minimal polynomial of $\lambda$ over $\mathbb F_q$ annihilates this operator on each conjugate of the additive table since $E$ is abelian. Factoring the polynomial ring by this irreducible polynomial gives the asserted scalar action. In particular $b$ fixes only zero in $M$. The image of $a_s$ is $sA$ in additive notation. The group $M$ is spanned over $F$ by the orbit of $A$.

The image of $E$ acts $F$-linearly. Its commuting operators are simultaneously diagonalizable since $X^p-1$ splits with distinct roots in $F$. Every nonzero joint eigenspace is indexed by a functional $\chi$ on $E$ with eigenvalues $\lambda^{\chi(e)}$ and $\chi(b)=1$. Each is one-dimensional, with basis the projection of $A$, because the orbit of this single vector spans $M$. The extra symbols act trivially. For a wire with eigenvalue $X$, the wire relation on this line says

$$
 (X-1)(X-\lambda)=0.
$$

Thus $X=1+(\lambda-1)\epsilon_x$ for a bit $\epsilon_x$. The NAND relation reduces to

$$
 (\lambda-1)^2(\epsilon_v+\epsilon_x\epsilon_y-1)=0.
$$

The integer in parentheses is in $\{-1,0,1\}$, giving the required gate in every characteristic. The output and constants are correct. Consequently the distinct eigenspaces give a set $S$ of accepting inputs, with $|M|=q^{jk}$ for $k=|S|$.

Let $L$ be the kernel of $E$ in $Q$. The subgroup generated by $M$ and $c$ is of order prime to $p$ and is a direct product since $c$ centralizes $b$ and $M$ has no nonzero $b$-fixed points. The image of $E$ meets this subgroup trivially. Hence

$$
 Q\cong (M\rtimes(E/L))\times\langle c\rangle,
 \qquad \dim(E/L)=h,\qquad |\langle c\rangle|=q^{a-jk}r.
$$

The order bound on $c$ forces $k\ge 1$. Also $jk\le a$. If $h<\lfloor a/j\rfloor$, any $h+1$ of these characters would be independent, impossible since they all vanish on $L$. Thus $k\le K$.

### Converse and uniqueness

Fix $k$ different accepting inputs forming $S$, where $1\le k\le K$, and put $D_S=\bigcap_{u\in S}\ker\chi_u$. Choose any codimension-$h$ subspace $L$ of $E$ inside $D_S$. Map onto

$$
 (F^S\rtimes(E/L))\times C_{q^{a-jk}r}
$$

by sending $a_s$ to the constant vector $s$, $E$ to its natural image, and $c$ to a generator of the last factor. On coordinate $u$, $e$ acts by $\lambda^{\chi_u(e)}$. The preceding equations verify all the relations. Independence lets us choose an element acting by $\lambda$ on one coordinate and trivially elsewhere. Its commutators with the $a_s$ give the whole chosen coordinate. Thus we have surjectivity.

Conversely, identifying each eigenline in $Q$ by its distinguished basis vector and the cyclic factor by $c$ gives exactly this marked quotient. Hence there is one kernel per pair $(S,L)$. There are $[d-k\mid h-k]_p$ choices of $L$ by dimension and Gaussian symmetry, proving (1). Moreover, by choosing a basis dual to the independent characters, the quotient is isomorphic to

$$
 \big(F^+\rtimes C_p\big)^k\times C_p^{h-k}\times C_{q^{a-jk}r},
$$

with each $C_p$ acting on its copy of $F^+$ by $\lambda$. The derived subgroup has order $q^{jk}$, so the terms in (1) also give individual fixed-target counts.

The witnesses can be translated in both directions in polynomial time. Use sorted strings and reduced row echelon form for the subspace. From a marked quotient table recover $L$ by linear algebra on the images of the basis of $E$, generate $M$ by conjugation and closure, and decompose it by successively splitting common eigenspaces for each basis operator. Only nonzero spaces are retained, at most $K$ at any time when $M$ is viewed over $F$. Read the input bits from their eigenvalues. In reverse use the displayed model and minimize its tuple over isomorphisms to the chosen table. All tables have bounded size.

## Recovering counts and residues

The right side of (1) is strictly increasing on nonnegative integers because the linear coefficient in the binomial basis is positive and all coefficients are nonnegative. Its values have polynomial bit length on the range from zero to the number of all input strings. The Gaussian coefficients are computable by their recurrence or product formula. Binary search therefore recovers $z$ from one count. Positivity is equivalent to satisfiability. The usual representation of a $\#\mathsf P$ count by a circuit on polynomially many witness bits uses a deterministic predicate with uniquely padded witnesses, so these reductions give the first two completeness assertions.

**Modular selector lemma.** Fix $K\ge 1$ and $m\ge 2$. From a circuit of count $z$ one can construct in deterministic polynomial time a circuit of count $X$ such that for every prime power $\ell^e$ exactly dividing $m$,

$$
 X\equiv \mathbf 1_{\ell^e\nmid z}\pmod{\ell^{e+v_\ell(K!)}},
 \qquad
 \binom{X}{k}\equiv 0\pmod m\quad(2\le k\le K).
$$

In particular, $X\not\equiv0\pmod m$ exactly when $z\not\equiv0\pmod m$.

**Proof.** Counts admit addition by disjoint tagged alternatives with zero padding, multiplication by independent conjunction, and fixed nonnegative integer constants by accepting a designated set of strings. For $0\le i<e$, the count $D_i=\binom{z}{\ell^i}$ is realized by strictly increasing lists of $\ell^i$ accepting strings. It equals the $i$-th base-$\ell$ digit of $z$ modulo $\ell$, by comparing coefficients in $(1+t)^z$ after using $(1+t)^\ell=1+t^\ell$ over $\mathbb F_\ell$. Thus

$$
 1-\prod_{i=0}^{e-1}(1-D_i^{\ell-1})
$$

is the required indicator modulo $\ell$. Expand and replace every coefficient by its least nonnegative residue modulo $\ell$ to obtain a circuit count $Y_\ell$. Put $u=e+v_\ell(K!)$. A fixed multiple of $\varphi(\ell^u)$ at least $u$ as exponent raises $Y_\ell$ to the same indicator modulo $\ell^u$, by Euler's theorem for units and divisibility for nonunits. Combine these counts by nonnegative Chinese remainder coefficients for the enlarged prime powers. This gives $X$. For $2\le k\le K$, the numerator of $\binom Xk$ contains both $X$ and $X-1$, so the extra valuation pays for $k!$. All tuple sizes, exponents and coefficients depend only on $m,K$. This proves the lemma.

Apply the lemma before preparing the circuit in (1). Pad $d$ so $[d-1\mid h-1]_p$ is a unit modulo $m$. For the part of $m$ coprime to $p$, the recurrence

$$
 [D+1\mid i]_p=p^i[D\mid i]_p+[D\mid i-1]_p
$$

on $0\le i\le h-1$ is invertible modulo that part, taking out-of-range terms as zero. Its finite orbit returns periodically to the vector at $D=h-1$. For the $p$-part, use the product
$\prod_{i=1}^{h-1}(1-p^{d-h+i})/(1-p^i)$.
When $p\mid m$, the coefficient is always a unit modulo $p$, hence also modulo every power of $p$. Consequently test (1) for nonvanishing modulo $m$ after this padding. The linear coefficient is a unit and every higher term vanishes. This proves the last assertion of Theorem 1.

## A criterion for parsimonious reductions

**Theorem 2.** Fix a finite group $G$ with Sylow $p$-subgroup $B$. Put
$$
 V=\{v\in Z(B)\mid v^p=1\},\qquad H=N_G(V).
$$
Assume $H<G$ and that
$$
 K\triangleleft G,\quad K\cap B\ne 1\quad\Longrightarrow\quad KH=G. \tag{2}
$$
Then one and the same polynomial-size finite presentation reduces accepting inputs parsimoniously to both $\nu^G$ and $\nu_{|G|}$. Every quotient of order $|G|$ is marked by a specified isomorphism from $G$. All input bits are recoverable by tests of individual marked words for kernel membership.

**Proof.** Begin with the multiplication table of $G$ as relations. For each circuit wire $x$, introduce symbols $x_v$ indexed by $v\in V$ and impose all relations making $v\mapsto x_v$ a homomorphism. Require different copies to commute elementwise and impose
$$
 h x_v h^{-1}=x_{h v h^{-1}}\qquad(h\in H).
$$
The following argument applies to every order-$|G|$ quotient $Q$ even after further relations are added. Let $K$ be the kernel on the original table. If $K\cap B\ne 1$, then $KH=G$, so the image of $H$ and the wires generate $Q$. All wires together generate a normal $p$-subgroup in this case. Consequently the largest divisor of $|Q|$ prime to $p$ divides that of $|H|$. This is impossible since $B\le H<G$. Thus $B$ embeds, and its image is Sylow in $Q$. The wire symbols centralize this image since $B$ centralizes $V$. Each has order dividing $p$, so adjoining one to the Sylow subgroup cannot enlarge it. Every wire symbol therefore belongs to the image of $V$. The original table now maps onto $Q$, hence isomorphically.

Use this identification to write a wire as an $H$-equivariant endomorphism $f$ of $V$. For every wire impose
$$
 [x_w,(x_v a x_v^{-1})(v a v^{-1})^{-1}]=1
 \qquad(v,w\in V,\ a\in G).
$$
Write $U=f(V)$ and $T=(f-I)(V)$ in vector space notation. The equations say that $U$ centralizes every conjugate of $T$. Indeed, conjugating the second entry by $v^{-1}$ gives $t a t^{-1}a^{-1}$ for $t=f(v)v^{-1}$. The first entry is unchanged and already commutes with $t$. If $U\ne 1$, its normal closure $N$ centralizes $T$ and satisfies $NH=G$ by (2). As $H$ normalizes $T$, this makes $T$ normal in $G$. A nontrivial $T$ would then violate (2) since $T\le H$. Thus $f$ is zero or the identity. Both choices satisfy all wire relations.

Choose $s,t\in V$ and $a\in G$ with $D=[s,[t,a]]\ne1$. Otherwise $V$ would centralize every conjugate of itself. Its normal closure would then centralize $V$ and lie in $H$, contrary to (2). For a NAND gate from wires $x,y$ to wire $z$ require
$$
 [z_s,[t,a]]\,[x_s,[y_t,a]]=D.
$$
For bits $\epsilon$ encoding zero and identity, the left side is $D^{\epsilon_z+\epsilon_x\epsilon_y}$. Since $D\ne1$, equality means exactly NAND. Fix constants and the true output by the corresponding choice of map. Every accepting input gives a unique surjection fixing the table, and every kernel of the required index gives exactly one such surjection by the isomorphism on that table. Membership of $x_s$ in the kernel detects a zero wire since $s\ne 1$. This proves the theorem.

### Families

* Every finite nonabelian simple group satisfies the criterion, for any prime dividing its order. Its nontrivial $V$ cannot be normal and the only normal subgroup meeting $B$ nontrivially is $G$.
* Suppose $B$ is cyclic and its subgroup $V$ of order $p$ is nonnormal. For $K$ in (2), $B\cap K$ is Sylow in $K$ with characteristic order-$p$ subgroup $V$. Conjugacy of Sylow subgroups in $K$ gives $G=K N_G(B\cap K)$, and $N_G(B\cap K)\le H$. This includes every group with a nonnormal Sylow subgroup of prime order.
* Suppose $G=A\rtimes B$, with $A$ of order prime to $p$, $B$ a $p$-group with cyclic center, and $V$ acting nontrivially on $A$. Then $H<G$ since otherwise $[V,A]\le V\cap A=1$. Any $K$ in (2) contains $V$, as the nontrivial normal subgroup $K\cap B$ of $B$ meets $Z(B)$ nontrivially by the class equation. Each coset of $K\cap A$ in $A$ is $V$-invariant and has size prime to $p$, hence contains a fixed point. Thus $A\le K C_A(V)$, proving (2).

For example the groups $C_9\rtimes C_2$ and $(C_3\times C_3)\rtimes C_2$ with inversion both satisfy Theorem 2. These give separate parsimonious constructions at index $18$. More generally every nontrivial finite abelian group of odd order with inversion works. The criterion also applies to $S_4$ at $p=3$, since there are several Sylow subgroups of order three. In all examples the conclusion concerns arbitrary source presentations. The bounded-order quotient argument alone does not prove the source finite.

### Relation to previous work

[Kuperberg and Samperton](https://arxiv.org/abs/1707.03811) treat nonabelian simple targets with strong topological restrictions on the source. [Elder, Shen and Weiß](https://arxiv.org/abs/2610.39487) establish decision hardness for nonnilpotent dihedral targets. [Samperton and Weiß](https://arxiv.org/abs/2602.02885) prove counting hardness for homomorphisms to nonabelian finite targets. The distinction relevant here is exact counting of kernels with one witness per kernel, including control of every competing quotient type of the same order.


## An arithmetic test for the parsimonious case

**Corollary 3.** Use the parameters $p,q,h,a,j,r$ of Theorem 1. Suppose for some integer $s\ge 0$ that
$$
 e=j p^s\le a,\qquad
 p^h\ \bigm|\ |\mathrm{GL}_e(\mathbb F_q)|.
$$
Then the reduction to $\nu_n$ can be made parsimonious, simultaneously with a single fixed-target kernel count.

**Proof.** There exists a subgroup $B\le\mathrm{GL}_e(\mathbb F_q)$ of order $p^h$ with cyclic center. To see this, the successive multiplicative orders of $q$ modulo $p,p^2,\ldots$ start at $j$ and at each step stay constant or multiply by $p$, by reduction of units. They are unbounded since otherwise one fixed positive power of $q$ would be $1$ modulo arbitrarily high powers of $p$. Hence some $p^u$ gives order $e$. Multiplication by an element of order $p^u$ in $\mathbb F_{q^e}^\times$ defines a linear transformation $T$ of degree $e$ over $\mathbb F_q$. Its centralizer is cyclic since commuting with $T$ implies commuting with all field multiplications, and an invertible such map is itself multiplication by a nonzero field element.

If $h\le u$, use the subgroup of order $p^h$ in $\langle T\rangle$. Otherwise extend $\langle T\rangle$ to order $p^h$ in a Sylow subgroup containing it. Each proper subgroup of a finite $p$-group can be enlarged by a factor $p$ inside its normalizer, by the normalizer condition and Cauchy's theorem. The resulting center lies in the cyclic centralizer of $T$. This proves the claim.

Apply Theorem 2 to
$$
 \big(\mathbb F_q^e\rtimes B\big)\times C_{q^{a-e}r}.
$$
The additive space times the cyclic factor has order prime to $p$ and the center of $B$ acts faithfully on the additive space. This proves the corollary.

For example, at $n=144=2^4\cdot 3^2$, one can take $p=2$, $q=3$, $e=2$ since $|\mathrm{GL}_2(\mathbb F_3)|=48$. Here a cyclic group of order $16$ cannot act faithfully in dimension two since the order of $3$ modulo $16$ is four. Allowing a noncyclic group with cyclic center matters.
