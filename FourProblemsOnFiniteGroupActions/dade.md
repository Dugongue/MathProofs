# Generating tuples and inertia in Dade’s projective character sums

## Abstract

For each prime and character defect we give an equivalent formulation of the universal projective block identity by finite congruences counting generating tuples. The test uses only the order, multiplication, conjugacy classes and central elements of groups with central $p$-core. It involves products of commutators with a prescribed central endpoint. A single integer polynomial separates one defect from all others. A second theorem gives an unconditional equality of alternating permutation modules away from $p$ after summing over defects. It recovers exact stabilizer counts for a family of symmetry groups, including simultaneous automorphisms and twists. These results isolate a remaining divisibility assertion. We do not prove the full conjecture.

## 1. Statement and conventions

Use the formulation of [Rossi, Conjecture 2.5.3](https://elekpub.bib.uni-wuppertal.de/ubwhsmig/download/pdf/6826134#page=28). Fix a prime $p$, a finite group $G$, a central $p$-subgroup $Z$, $z=\nu_p(|Z|)$, a linear character $\lambda$ of $Z$ and a $p$-block $B$ of $G$. Use all chains
$$
 \sigma=(Z=P_0<P_1<\cdots<P_b),\qquad
 H_\sigma=\bigcap_i N_G(P_i)
$$
of $p$-subgroups. Write $B_\sigma$ for the union of blocks of $H_\sigma$ inducing $B$. Put
$$
 \Delta_d(G,B,Z,\lambda)=
 \sum_{\sigma/G}(-1)^b
 \#\{\chi\in\operatorname{Irr}(B_\sigma\mid\lambda):
          \nu_p(|H_\sigma|/\chi(1))=d\}.
$$
The projective conjecture asks for $\Delta_d=0$ whenever a defect group of $B$ strictly contains $Z$. A further central subgroup of order prime to $p$ is harmless. Its central idempotents are integral at $p$ and supported inside every chain stabilizer. Block induction thus fixes its central character, making its extra condition either automatic or empty. This is the numerical projective assertion. The character triple conjecture in [Späth, Conjecture 1.2 and Theorem 1.3](https://ems.press/content/serial-article-files/32196#page=3) is stronger.

For central elements of group algebras use $\rho_H^G$ for deletion of the coefficients outside $H$. It takes central elements to central elements and composes along inclusions. In characteristic $p$ the central character of an induced block is obtained by precomposing the original central character with this projection. For clarity, along a chain one passes from $G$ to successive normalizers starting at the largest term. At each step the subgroup being normalized belongs to the current group, since it is contained in all earlier treated terms. In a step $R\to S=N_R(P)$ the projection of a central element differs from its Brauer image at $P$ by sums of nontrivial conjugation orbits of $P$ in $S$. They act by zero on every simple module of $S$, because its normal $p$-subgroup $P$ acts trivially. Thus the central character after projection is multiplicative by the Brauer homomorphism. The same reasoning for $S=C_R(x)$ with $x$ a $p$-element uses the Brauer map directly. These observations also justify transitivity for subsequent centralizers. See [Sambale, Section 1.3](https://sambale.be/vita/habil.pdf#page=17).

### Boundary defects

Only $d>z$ needs testing. Here are details since omitting this boundary can change a projective formulation. For $\chi\in\operatorname{Irr}(H\mid\lambda)$ with $H\ge Z$, put $n=\chi(1)$. Choose an integral lattice over a splitting discrete valuation ring of residue characteristic $p$. Specializing the elements of $Z$ to $\lambda$ gives a twisted algebra with a basis of coset representatives of $H/Z$. Its reduction is the ordinary group algebra of $H/Z$ since the central scalars reduce to one.

If $d\le z$ the scalar $n/|H/Z|$ is integral at $p$. The matrix units of the $\chi$-component lie in this integral twisted algebra. Indeed the usual matrix unit formula, obtained by matrix coefficient orthogonality, has coefficients $n/|H/Z|$ times entries of the inverse representation matrices of the representatives. This follows also by collecting the $Z$-cosets in the ordinary formula. For $d<z$ the component identity would be a nonzero idempotent divisible by the uniformizer, impossible by iteration. For $d=z$ this component is a full matrix order, since it contains the matrix units and acts integrally. Its identity reduces to a nonzero matrix block in characteristic $p$. This is a defect-zero block of $H/Z$. By central quotient block correspondence the original block has defect group $Z$ ([Sambale, Theorem 1.18](https://sambale.be/vita/habil.pdf#page=19)). For a positive-length chain $P_1$ is normal in $H_\sigma$ and therefore lies in every defect group there. This excludes the boundary.

Conversely blocks of defect $Z$ contribute nothing at $d>z$. In the singleton case this follows from the height bound $d\le \nu_p(|D|)$ for defect group $D$. For a nontrivial chain the first normalizer step projects at $P_b>Z$, where the Brauer image of the block idempotent is zero. Thus the universal assertion at $d>z$ may be imposed on **all** blocks.

## 2. A finite test with no block or character input

Here is the test. It is intentionally finite, with no efficiency claim. Take each $G$ with $Z=O_p(G)\le Z(G)$, put $m=|G|$ and choose $z<d\le\nu_p(m)$. Write $m'=m/p^{\nu_p(m)}$, $q=p^{\varphi(m')}$ with $\varphi(1)=1$. Choose
$$
 L=4(m+1)^2,\qquad E=(q-1)p^{m L}.
$$
For the positive divisors $a$ of $m$ set
$$
 R=\prod_{a<b,\ a,b\mid m}(b^2-a^2),\qquad
 W_d(T)=R\sum_{\substack{a\mid m\\ \nu_p(a)=d}}
                \prod_{\substack{b\mid m\\ b\ne a}}
                  \frac{T-b^2}{a^2-b^2}
       =\sum_i w_i T^i .
$$
The coefficients $w_i$ are integers. The empty product is one.

For $u\in Z$ count ordered tuples
$$
 (a_1,b_1,\ldots,a_{i+1},b_{i+1},x_1,\ldots,x_E)
$$
of elements of $G$ satisfying
$$
 \prod_{j=1}^{i+1}[a_j,b_j]\prod_{s=1}^E x_s=u,
 \qquad
 \langle Z,a_j,b_j,x_s: \text{all }j,s\rangle=G.
$$
Use $[a,b]=aba^{-1}b^{-1}$. For each conjugacy class $C$ record the number $n_C$ of marks $x_s$ in it by the digit
$$
 \alpha_C=\begin{cases}
 0&n_C=0,\\
 1+((n_C-1)\bmod(q-1))&n_C>0 .
 \end{cases}
$$
Write $T_i(u,\alpha)$ for the count with specified digits.

**Theorem 1.** For fixed $p$, Dade’s numerical projective conjecture for all finite groups is equivalent to the congruences
$$
 \boxed{\displaystyle
 \sum_i w_i T_i(u,\alpha)\equiv0\pmod{p^{L+\nu_p(R)}}}
 \tag{1}
$$
for every choice above. Here all central characters are tested together. The equivalence also holds restricted to orders at most a specified bound. The defect $d$ may be fixed throughout, testing just $Z$ with $\nu_p(|Z|)<d$.

The test uses several numbers of handles $i+1$ but one marked length. It does not require finding any normalizer, computing a decomposition matrix, or classifying blocks. The valuation of the interpolation denominator in (1) is part of the assertion.

### 2.1. Passing to the subgroup lattice

Work over an algebraic closure $k$ of $\mathbb F_p$ with a splitting modular system. Let $v\in Z(kG)$ be arbitrary. For $H\ge Z$ define
$$
 f(H)=|H|\sum_{\substack{\chi\in\operatorname{Irr}(H\mid\lambda)\\
                         \nu_p(|H|/\chi(1))=d}}
   [\,\omega_\chi(\rho_H^G v)\ne0\,],
$$
where $\omega_\chi$ denotes the residual central character of its block. For each $J\ge Z$ set
$$
 f^\circ(J)=\sum_{Z\le H\le J}\mu(H,J) f(H)
$$
with the subgroup lattice Möbius function. On chain stabilizers the condition on $v$ selects precisely the local blocks of the global blocks whose central character is nonzero at $v$. Thus, writing $\Delta(v)$ for the sum of their discrepancies, orbit-stabilizer gives
$$
 |G|\Delta(v)=\sum_\sigma(-1)^b f(H_\sigma)
             =\sum_{J\ge Z} f^\circ(J)
                        \sum_{\sigma: \,J\le H_\sigma}(-1)^b .
 \tag{2}
$$
This uses individual chains on the right. Lattice inversion here is over **all** subgroups containing $Z$.

If $O_p(J)>Z$, put $Q=O_p(J)$. On the poset of $J$-normalized $p$-subgroups strictly above $Z$, the operation $P\mapsto PQ$ is well-defined because $Q$ normalizes $P$. It lies above both the identity and the constant map to $Q$. Hence the order complex is contractible, by the homotopies of comparable order maps. The inner sum, including the empty continuation, is zero. Equivalently, insert or delete $PQ$ after the last chain term $P$ not containing $Q$, allowing the initial $Z$. If $O_p(G)=Z$, the inner sum for $J=G$ is one.

The same $f^\circ(J)$ is obtained by working in $J$ with the input $\rho_J^G v$. By induction on order, universal vanishing of all $\Delta(v)$ is therefore equivalent to
$$
 f^\circ(G)=0\qquad\text{whenever }O_p(G)=Z .
 \tag{3}
$$
Indeed proper terms with larger core drop out and all other proper terms vanish by the smaller instance. Conversely (3) annihilates every surviving term of (2). Central block idempotents separate individual blocks. The argument still works if $v$ has coefficients in $\mathbb F_q$ at the top, since this field contains the $m'$-th roots of unity and splits the modular characters. More explicitly, residual block characters and idempotents are defined over this field by Frobenius on simple Brauer characters. For subgroup induction one may always impose (3) over $k$ once it holds over a splitting field, by the following observation.

For arbitrary $v$ the tests at **all** $H$ are the nonvanishing of finitely many linear forms over $\mathbb F_q$ in its class coefficients. If the assertion is known for inputs from $\mathbb F_q$, expand the coefficients of $v$ in a common finite $\mathbb F_q$-basis as $v=\sum_{i=1}^s \gamma_i v_i$. Each nonzero vector of evaluations has exactly $q^{s-1}(q-1)$ nonzero scalar products with vectors in $\mathbb F_q^s$. Thus $f^\circ(G;v)$ is the sum of $f^\circ(G;\sum c_i v_i)$ over $c\in\mathbb F_q^s$ divided by that integer. This justifies the unrestricted input used in induction.

### 2.2. Extracting the defect by commutators

Lift the class coefficients of $v$ to their Teichmüller representatives $t_C$ in a valuation ring containing the $m$-th roots of unity and the unramified field with residue $\mathbb F_q$. Use the compositum of these local fields, so its ramification index is at most $m$. Write $\widetilde v_H$ for deletion outside $H$ of the lifted central element. For an ordinary irreducible character $\chi$ of $H$ its scalar $b_\chi$ on $\widetilde v_H$ is integral with residue $\omega_\chi(\rho_H^G v)\in\mathbb F_q$. Thus
$$
 b_\chi^E\equiv [\,\omega_\chi(\rho_H^G v)\ne0\,]\pmod {p^L}.
 \tag{4}
$$
For a unit, the $(q-1)$-st power differs from one by valuation at least $1/m$ with $\nu_p(p)=1$. Each further $p$-th power increases that valuation by at least $1/m$ by binomial expansion. A nonunit has valuation at least $1/m$ before powering.

Set
$$
 C_H=\sum_{a,b\in H}[a,b],\qquad
 e_\lambda=|Z|^{-1}\sum_{u\in Z}\lambda(u)^{-1}u .
$$
The scalar of $C_H$ on $\chi$ is $(|H|/\chi(1))^2$. Indeed summing the conjugates of the matrix of $b$ gives $|H|\chi(b)/\chi(1)$ times the identity, and ordinary character orthogonality finishes the sum after multiplication by the matrix of $b^{-1}$. The integer $|H|/\chi(1)$ divides $m$. For completeness it is an algebraic integer by writing the character norm divided by $\chi(1)$ as a sum of products of class-sum scalars and character values, and it is rational. The polynomial $W_d$ therefore acts on the square of this index by $R$ or zero according to its valuation.

Let $[u]$ denote the coefficient of a group element. The regular trace, divided by $|H|$, gives the identity coefficient. Consequently
$$
 [1] e_\lambda C_H W_d(C_H)\widetilde v_H^E
  =R |H|\!\!\sum_{\substack{\chi\in\operatorname{Irr}(H\mid\lambda)\\
                    \nu_p(|H|/\chi(1))=d}} b_\chi^E .
 \tag{5}
$$
In particular the factor $C_H$ outside $W_d$ removes the degree-square weight of the regular trace. This is why the tuple has $i+1$ commutators.

Put $Y=\sum_{H\ge Z}\mu(H,G) C_H W_d(C_H)\widetilde v_H^E$ in the group algebra of $G$. By (4)–(5),
$$
 [1]e_\lambda Y\equiv R f^\circ(G)\pmod{p^{L+\nu_p(R)}}.
 \tag{6}
$$
The coefficients $[u]Y$ for $u\in Z$ are exactly the Fourier combinations of these identity coefficients since $\sum_\lambda\lambda(u)^{-1}e_\lambda=u^{-1}$. Thus (3) for every $\lambda$ implies divisibility of each $[u]Y$ by $p^{L+\nu_p(R)}$. Conversely this divisibility loses at most $z$ powers of $p$ when taking $[1]e_\lambda Y$. It follows that $p^{L-z}$ divides the integer $f^\circ(G)$. The absolute value of that integer is less than $p^{L-z}$. Indeed expanding the Möbius coefficients by strict subgroup chains gives at most $(m+1)2^{m(m+1)}$ chains, each contributing at most $m^2$, and our choice of $L$ exceeds the required bound. Hence $f^\circ(G)=0$.

Expand $[u]Y$ directly. For any tuple with generated subgroup $J$ after adjoining $Z$, its Möbius coefficient is $\sum_{H\ge J}\mu(H,G)=[J=G]$. Its class monomial is $\prod_C t_C^{\alpha_C}$, since nonzero Teichmüller lifts have order dividing $q-1$ and zero must be treated separately. Therefore
$$
 [u]Y=\sum_\alpha\left(\sum_i w_i T_i(u,\alpha)\right)\prod_C t_C^{\alpha_C}.
$$
This polynomial has individual degrees at most $q-1$. The evaluation matrix on all $q$ Teichmüller representatives in one variable is Vandermonde with unit determinant since the residues are distinct. The tensor product of these matrices is invertible over the valuation ring. Divisibility of all evaluations is thus equivalent to divisibility of every integer coefficient. This proves Theorem 1.

### 2.3. Where the missing divisibility lies

Each $T_i(u,\alpha)$ is divisible by $[G:Z(G)]$ by conjugation. The stabilizer of a generating tuple centralizes its entries and $Z$, hence all of $G$. This alone falls short of (1). The target concerns cancellation **between different genera** with the interpolation factors. Replacing $W_d$ by the constant one loses the separation of positive defects. A related generating-tuple technique for numerical blockwise weights appears in [The Blockwise Alperin Weight Conjecture, Section 3](https://aixiv.online/abs/2610.00585). No divisibility result from that manuscript is assumed here.

## 3. An integral identity for stabilizers after summing over defects

The following equality holds unconditionally. For parity $\epsilon\in\{+,-\}$, define finite sets
$$
 X^\epsilon_\lambda=
 \{(\sigma,\chi):(-1)^b=\epsilon,\quad
              \chi\in\operatorname{Irr}(B_\sigma\mid\lambda)\}/G,\qquad
 Y^\epsilon=
 \{(\sigma,\phi):(-1)^b=\epsilon,\quad
              \phi\in\operatorname{IBr}(B_\sigma)\}/G .
$$
The signs denote even and odd length. Here $\operatorname{IBr}$ uses irreducible Brauer characters. Conjugation by the chain stabilizer is inner on its characters, so each representative chain contributes its full specified character set.

Allow the following joint symmetries.

* Take pairs of automorphisms of $G$ preserving $Z$ and cyclotomic Galois automorphisms on the $m$-th roots. On the roots of order prime to $p$ the Galois automorphism must be a power of Frobenius. Require that the combined action fixes $B$ and $\lambda$. The group automorphism acts by transport, and the Galois automorphism acts on character values. The Frobenius condition makes this an action on modular blocks and Brauer characters with the chosen reduction.
* Allow also multiplication of ordinary characters by restrictions of linear characters of $G$ of $p$-power order trivial on $Z$. They reduce to one, preserve all blocks, and act trivially on the Brauer sets.

Write $A$ for any subgroup of the resulting semidirect product, where the pairs act on linear characters by transport and Galois action. This definition uses the acting data, without requiring faithfulness.

**Theorem 2.** For $\mathcal R=\mathbb Z[\zeta_m,1/p]$ there is an isomorphism of $\mathcal R A$-modules
$$
 \mathcal R[X^+_\lambda]\oplus\mathcal R[Y^-]
 \ \simeq\
 \mathcal R[X^-_\lambda]\oplus\mathcal R[Y^+] .
 \tag{7}
$$
In particular the sum of $\Delta_d$ over all $d$ is independent of $\lambda$. For a prime $r\ne p$ and a subgroup $S\le A$ having a normal $r$-subgroup with cyclic quotient of order prime to $r$,
$$
 |(X^+_\lambda)^S|-|(X^-_\lambda)^S|
       = |(Y^+)^S|-|(Y^-)^S| .
 \tag{8}
$$
If $A$ itself has this structure, (8) holds with “fixed by $S$” replaced by “having stabilizer exactly $S$” for every $S\le A$. Equivalently the two sides of (7) then have isomorphic underlying disjoint unions as $A$-sets. The stabilizers here are stabilizers of conjugacy classes of pairs under the specified symmetries.

### 3.1. Column coordinates

First allow all central characters over $Z$ on the ordinary side. For $H=H_\sigma$ replace the basis $\chi$ by generalized decomposition coordinates with indices
$$
 (x,\phi),\qquad x\in H\text{ a }p\text{-element},\quad
 \phi\in\operatorname{IBr}(C_H(x)),
$$
up to $H$-conjugacy, where the block of $\phi$ induces $B$ through $H$. In the entire module use $G$-orbits of triples $(\sigma,x,\phi)$. The matrix sends $\chi$ to its coefficients in
$$
 \chi(xy)=\sum_\phi d^x_{\chi\phi}\phi(y)
 \quad(y\in C_H(x)\text{ of order prime to }p).
$$
The entries lie in $\mathbb Z[\zeta_{|x|}]$ by decomposing the restriction into eigenspaces of $x$ and using ordinary decomposition numbers on these spaces. The matrix is square and blockwise, and the Gram matrix of its columns is a direct sum of Cartan matrices of the centralizer blocks. These are the generalized decomposition and orthogonality theorems in [Sambale, Theorems 1.9–1.10](https://sambale.be/vita/habil.pdf#page=18). Cartan elementary divisors are powers of $p$ by Brauer’s elementary divisor theorem, also discussed in [Section 1.8](https://sambale.be/vita/habil.pdf#page=25). Thus this change of coordinates is invertible over $\mathcal R$. Working only over the complex numbers would lose the later assertion on subgroup fixed points.

In these coordinates automorphisms act by transport. If $\gamma$ raises $p$-power roots to the $s$-th power, it permutes column vectors by
$$
 (x,\phi)\longmapsto (x^{s^{-1}},\phi^\gamma)
$$
where the inverse is taken modulo the $p$-part of the exponent. This follows from the eigenspace expression, since $\gamma(d^x_{\chi\phi})=d^{x^s}_{\chi\phi}$. These are linear actions on basis vectors. A twist by $\eta$ multiplies the column at $x$ by $\eta(x)$. Finally the operator acting on $\chi$ by its central scalar at $u\in Z$ takes the column vector at $x$ to that at $xu^{-1}$. Indeed replacing $x$ by $xu$ on the left of the decomposition formula multiplies that row entry by the central scalar. These translations preserve the selected columns by the centralizer criterion in Section 1. Taking the simultaneous $\lambda$-eigenspace for these translation operators selects precisely the prescribed ordinary fiber. It is stable under $A$.

### 3.2. A pairing preserving the whole column

For $x\notin Z$, let $P$ be the last term of $\sigma$ not containing $x$. Insert $P\langle x\rangle$ immediately after $P$, or delete it if present. This is a $p$-subgroup because $x\in H_\sigma$ normalizes $P$. Every later term contains both $P$ and $x$. The toggle is reversible and leaves the new chain normalized by $x$.

The chain stabilizer itself can change. What stays equal is
$$
 C_{H_\sigma}(x)=C_{H_{\sigma'}}(x)
$$
since anyone centralizing $x$ and normalizing $P$ already normalizes the toggled term. The same $\phi$ is admitted on both sides. Indeed the composite central-character test in each case is projection from $G$ onto this *same* centralizer followed by the central character of $\phi$. Keep $\phi$ unchanged. The operation commutes with transport, with replacing $x$ by a generating power, and with replacing $x$ by $xu$ for $u\in Z$, since all terms contain $Z$. Twist multipliers agree on the paired vectors. Consequently all columns outside $Z$ give an actual isomorphism between opposite parities compatible with all the indicated operators, also after taking the $\lambda$-eigenspace. This argument uses all chains, without imposing normality in the last term.

For $x\in Z$ the centralizer is $H_\sigma$ and the remaining columns are indexed by $Z\times Y^\epsilon$. The $\lambda$-eigenspace in each copy of $\mathcal R[Z]$ has basis $\sum_{x\in Z}\lambda(x)[x]$. The indicated pairs take this basis to itself on the transported copy because they fix $\lambda$. Twists are trivial on it. This leaves precisely $\mathcal R[Y^\epsilon]$. Exchanging the surviving summands on opposite sides proves (7).

### 3.3. Exact subgroup marks

Reduce (7) at any prime above $r\ne p$, and extend the residue field to its algebraic closure. Write $T\trianglelefteq S$ for the normal $r$-subgroup. In the fixed space of $T$ factor out all relative traces from proper subgroups of $T$. For a permutation module the quotient has as basis precisely the points fixed by $T$. Indeed each other orbit sum is a trace from its point stabilizer. All proper traces have zero coefficient at a fixed point since the index is divisible by $r$. This quotient construction respects the isomorphism and the action of $S/T$.

A generator of $S/T$ acts on these points with cycle lengths prime to $r$. Its eigenvalues lift uniquely to roots of unity of the same prime-to-$r$ orders using a fixed identification of roots. On each cycle the sum of the lifted roots equals one for a singleton and zero otherwise. The equal eigenvalue multisets therefore give equal **integer** counts of $S$-fixed points. This proves (8). Every subgroup of an $A$ of the stated form has that form by intersection with the normal $r$-subgroup. Descending subtraction on the subgroup lattice now gives exact stabilizer counts. Counting points with stabilizer $S$ and dividing by $[N_A(S):S]$ gives the number of orbits with stabilizer conjugate to $S$.

### 3.4. Consequences that do not assume a weight conjecture

For any two invariant central characters the difference of the signed projective fibers is zero in all the marks above. In particular take the second character to be trivial. Writing bars for passage modulo $Z$, one gets
$$
 \sum_d\Delta_d(G,B,Z,\lambda)=\sum_e\Delta_e(\bar G,\bar B,1,1).
$$
Indeed the trivial fiber on each chain is inflation from $H_\sigma/Z$, and chains above $Z$ correspond to chains in $\bar G$ with exactly these quotient stabilizers. Block projection is compatible since deletion outside $H_\sigma$ commutes with passage to the quotient, the whole of each $Z$-coset being retained or deleted. The same argument gives equality of the marks in (8) using the induced actions on the quotient. Consequently the ordinary alternating weight identity for the quotient block suffices for total cancellation over **each** $\lambda$ upstairs. This implication is block by block. For the universal weight formulation see [Rossi, Theorem 2.5.1](https://elekpub.bib.uni-wuppertal.de/ubwhsmig/download/pdf/6826134#page=27).

For a cyclic group of twists, or a cyclic group of Galois automorphisms fixing the prime-to-$p$ roots and $\lambda$, the action on $Y^\epsilon$ is trivial. Hence **every proper exact stabilizer** has equal even and odd counts on $X_\lambda$, including when the common signed total at full stabilizer is unknown. More generally this holds for a proper stabilizer missing some element of the kernel of the action on the two Brauer sets whenever $A$ has the structure in (8).

There is also a restriction by defect. Let $A$ consist of twists generated by a character of order $p^a$, put $N=\nu_p(|G|)$, and let the exact stabilizer have order $p^e$. If the pair over $H=H_\sigma$ is fixed by a twist then its character is fixed, since a conjugator preserving the chain belongs to $H$. Restriction of a twist of order $p^e$ to $H$ has order at least $p^{e-N+\nu_p(|H|)}$ by the subgroup index bound. Equality of the determinants of the original and twisted representations forces that restricted order to divide $\chi(1)$. Therefore
$$
 d\le N-e .
$$
For a block with defect larger than $Z$, write $\Delta_{d,e}$ for the signed count at the specified exact stabilizer. We have proved
$$
 \sum_{z<d\le N-e}\Delta_{d,e}=0\quad(e<a),\qquad
 p^{a-e}\mid\Delta_{d,e}.
$$
The divisibility is by orbit size, since the twists preserve defect. In particular when $N-e=z+1$ and $e<a$ this gives cancellation at the individual possible defect. Without specifying the stabilizer it gives $p^{\max(0,a+d-N)}\mid\Delta_d$.

The ordinary and Brauer sums in (7) reflect the two kinds of local data in the weight conjecture. Compare the alternating Brauer counts with Galois action in [Alperin’s weight conjecture, Galois automorphisms, alternating sums, and functorial equivalences, Theorem 1.4](https://arxiv.org/pdf/2512.07369#page=3). Equation (7) compares signed modules and does not assert that either Brauer sum vanishes. Generalized decomposition coordinates mix different defects. This is exactly the distinction between the unconditional result and the missing congruences (1).
