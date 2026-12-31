# Signed reconstruction of matrix algebras, transporters and normal subgroups

Consider dense tensor systems over an explicitly presented finite field $k$ of characteristic $p$. There is one invertible map per named space. Repeated occurrences use the same map and dual occurrences use its inverse transpose. Simultaneous equations on products of integer powers of determinants are allowed, with exponents in signed binary. Charge the dimensions, slots and full tables to the input size. Denote the source stabilizer for the homogeneous equations by $H$. Write $X$ for the comparison set, empty or a left coset $g_0H$ with $g_0\in X$. We use fixed based coordinates, including for maps from a source to a target.

Our outputs are exact in the following sense. For each output string $y$ of polynomially bounded length, there is a uniform $\mathsf{GapP}$ function on $(x,y)$ equal to $1$ for the correct output and $0$ for every other string. Equivalently, the function lies in $\mathsf{FP}^{\mathsf{SPP}}$. The equivalence is proved below. A subspace is output by the unique reduced row echelon basis in the given coordinates. All malformed inputs have fixed default outputs.

**Results.** This form of reconstruction gives the entire linear span of the transporters on any specified dense tensor representation. In particular it gives the matrix algebra spanned by the stabilizer. It also gives orders of the center, normalizers and normal cores of marked stabilizers, including the case of exponentially large orbits. One can compare two marked stabilizers up to conjugation by a transporter of their underlying systems. An additional use of the finite-group structure in the source records gives orders of the Fitting subgroup, every prime core and the solvable radical. All these outputs can be queried adaptively inside signed counts.

## 1. The counting input and how it is used

We use the preprint [Power-of-two witnesses for graph and tensor isomorphism, Theorem 1.4 and Section 4](https://hexagonmath.org/pdf/2612.11552v1#page=3). Its order-statistics theorem gives a signed polynomial-time count for any polynomial-bit integer computed in polynomial time from the input and the ordered prime factorization of $|H|$. It also gives the statistic multiplied by $[X\ne\varnothing]$. In particular we use equality to a proposed order or factorization, and plain nonemptiness. This is a substantive external input for unrestricted tensors, including the finite simple group theory in its proof. Sections 2–4 below use only these conclusions. Section 5 uses more information in the construction.

Here is the precise distinction between this input and prime-local counting. Write $h=|H|$. An unsigned leading row indexed by a prime $\ell$ with multiplicity $(h/\ell^{v_\ell(h)})^2$ and score $v_\ell(h)$ is local to that prime. Attaching guesses of all the other valuations does not make it vanish for wrong guesses. Also, the product of local multiplicities need not divide the ambient order. For the full group $\mathrm{GL}_2(2)$ of order $6$, the two multiplicities are $9$ and $4$. A Chinese remainder argument for a decision alone therefore needs an additional justification before it can be filtered by a global order predicate.

For comparison, suppose signed functions supported on exactly the correct **global** label have known multiplicities $b_1,\dots,b_t,m$ there, computable from the proposed label, with $m>0$. If each prime divisor of $m$ is avoided by at least one $b_i$, the multiplicities have gcd one. The extended Euclidean algorithm supplies integer coefficients from that label, and the weighted sum gives its exact indicator. The coefficients have polynomial bit length for polynomially many polynomial-bit multiplicities by successive two-integer reductions. This argument works for any finite label space with polynomial-bit descriptions. The global support is an actual hypothesis.

The global mechanism in [Proposition 10.1 and Sections 10–17](https://hexagonmath.org/pdf/2612.11552v1#page=27) is a polynomial range of signed rows. At the highest occupied row the signed mass is one and every record reports $h$. The following stronger use of this mechanism will be helpful. Write $u_i$ for the signed mass at row $i$ and $v_i(y)$ for the mass after assigning an output label to each record and retaining just label $y$. Suppose all top records report the same label $y_*$. Then
$$
 \sum_{i=0}^s v_i(y)\prod_{j=i+1}^s(1-u_j)=[y=y_*].
$$
Higher rows are empty. Every lower summand vanishes because one factor uses the top row. The formula also works for a minimum, with the product reversed. Labels may use unique auxiliary certificates, and indeed any exact signed reconstruction as defined above. All labels must be computed with polynomial clocks even on lower rows. One can give a default label on an invalid intermediate object.

We give the closure argument explicitly. A signed count is a sum over polynomially bounded, uniquely padded strings of weights $0,1,-1$ checked in polynomial time. It permits addition, subtraction, summation over polynomial-bit labels and products of polynomially many uniformly given counts, by using independent strings and multiplying signs. A polynomial-bit coefficient $c$ is implemented by $|c|$ tags of its sign. These operations never require division of signed counts.

Suppose a polynomial-time branching computation asks adaptive questions of functions with exact signed reconstruction. Guess the answers as complete strings, using one encoding each. For a particular sequence of original nondeterministic choices and answers, multiply its output weight by
$$
 \prod_j D_{a_j}(x_j,y_j),
$$
where $D_a$ is the signed equality test for function $a$ and $x_j$ is the query determined by the preceding transcript. Sum over the transcripts. For **each original path separately**, the correct transcript has coefficient one and all incorrect transcripts have coefficient zero. The same holds after filtering by a path label, so the entire signed output distribution is preserved. Require the time bound also on spurious transcripts, truncating them if necessary. An ordinary deterministic computation is a special case. Conversely, the bits of the answer string, including its length encoding, are obtained by summing its equality test over matching answer strings. This proves the equivalence with $\mathsf{FP}^{\mathsf{SPP}}$.

Consequently these function oracles are low for $\mathsf{GapP}$, $\mathsf{SPP}$, $\mathsf{C}_{=}\mathsf P$ and $\mathsf{PP}$, by applying the same tests of a gap after removing the oracles. If a signed path total is $f_+-f_-$ with $f_\pm\in\#\mathsf P$, the ordinary count $f_++(m-1)f_-$ gives exactly its residue modulo any supplied binary $m\ge2$. This includes oracle elimination for modular acceptance counts. The construction preserves signed weights, with no assertion about preservation of individual unsigned witnesses.

## 2. Recovering invariant subspaces

Use any explicitly built direct sum $W$ of tensor words in the named spaces and their duals, including trivial summands. Its dimension and the total description size must be polynomially bounded. Denote the induced action by $\rho$. We will also use $W^*$, copies of $W$ and $\operatorname{End}(W)=W\otimes W^*$ with conjugation, always within polynomial size.

**Subspace marking.** To require $\rho(g)U=U'$ for subspaces of dimension $d$, choose basis inclusions $b:k^d\to W$ and $b':k^d\to W$. Introduce one new named space with map $a\in\mathrm{GL}_d(k)$ and impose
$$
 \rho(g)b=b'a.
$$
Use the tensor of each component of the inclusion, with the new dual slot. The map $a$ is unique whenever it exists. Reject unequal dimensions and omit zero-dimensional marks. Trivial summands can use the empty tensor word. This implements any polynomial list of marks without changing the number of underlying solutions. In particular, subgroup orders in such a marked system count the original maps.

**Invariant span theorem.** Given subspaces $U,L\le W$, one can reconstruct both
$$
 U^+=\sum_{h\in H}\rho(h)U,\qquad
 L^-=\bigcap_{h\in H}\rho(h)L .
$$
Indeed, for a proposed subspace $S$ test invariance by equality of the marked and unmarked stabilizer orders. The marked subgroup is contained in $H$, so equality suffices. For dimension $i$ sum this signed indicator over the echelon descriptions of subspaces containing $U$ of dimension $i$. The first nonempty row consists solely of $U^+$, since every invariant subspace containing $U$ contains $U^+$. The minimum formula of Section 1 selects it. For $L^-$ use the last nonempty row of invariant subspaces contained in $L$. These constructions also work in dimension zero.

**Transporter span theorem.** Reconstruct
$$
 A=\operatorname{span}_k\rho(H),\qquad
 B_X=\operatorname{span}_k\{\rho(g):g\in X\}.
$$
Use the left action $M\mapsto\rho(h)M$ on matrices, realized as $\dim W$ copies of $W$, and take the invariant span of the identity. This gives $A$, a unital algebra by group multiplication. If $X$ is empty, return the zero subspace for $B_X$. Otherwise every $g\in X$ has $\rho(g)A=B_X$. For a proposed subspace $B$ the comparison with left-action marks $A,B$ therefore succeeds for exactly one echelon description, that of $B_X$. This gives its equality test without having to produce any particular transporter.

More generally this argument reconstructs the span of all images of $U$ under $X$ by comparing the marks $U^+$ and a proposed target span. For nonempty $X$ it also detects and returns a common image of a vector whenever every transporter has that same image, by adjoining a constant coordinate $1$ and taking the affine slice of the resulting span.


## 3. Conjugacy of entire stabilizer groups

Let $H_s,H_t$ be the two homogeneous stabilizers of a comparison problem. Every $g\in X$ satisfies $gH_sg^{-1}=H_t$. Let $D$ be a common additional kernel of determinant characters on the original spaces, possibly the full ambient group. For two unital subalgebras $B_s,B_t\subseteq\operatorname{End}(W)$ define
$$
 K_i=H_i\cap D\cap\rho^{-1}(B_i^\times),\qquad
 A_i=\operatorname{span}_k\rho(K_i),\quad i=s,t.
$$
The groups $K_i$ are available as marked systems. Indeed an invertible matrix $M$ satisfies $MB_i=B_i$ exactly when $M\in B_i^\times$. The forward implication uses $1\in B_i$ and $1\in MB_i$. Thus the left-action mark $B_i$ from Section 2 implements the unit condition. This also shows that an ambient invertible matrix lying in a unital subalgebra is a unit there, since left multiplication maps the algebra injectively into itself.

**Theorem.** The constrained conjugators
$$
 X_K=\{g\in X:gK_sg^{-1}=K_t\}
$$
are precisely the comparisons in $X$ carrying the single additional subspace mark $A_s$ to $A_t$ by conjugation on $\operatorname{End}(W)$. One can reconstruct nonemptiness, the exact number of conjugators and their linear span on any specified dense representation.

**Proof.** Since $A_i\subseteq B_i$ and $A_i$ is unital,
$$
 K_i=\{h\in H_i\cap D: \rho(h)\in A_i\}.
$$
If the groups are conjugate by $g$, their spans transform accordingly. Conversely, transport of the spans carries the condition on the right for $s$ to the one for $t$, as $D$ is normal. This proves the claimed description. Apply Section 2 first to compute $A_s,A_t$ and then to the marked comparison. A nonempty comparison set has the size of its marked source stabilizer. The marking introduces only uniquely determined auxiliary maps, so the output concerns the original maps. $\square$

**Unrestricted conjugacy application.** Consider two tensor systems on the same named spaces with possibly different lists, word types and homogeneous determinant constraints. We can test whether their entire stabilizer groups are conjugate inside the product of the general linear groups. We can require the conjugator also to solve an independent comparison on those spaces, provided the respective groups are contained in its homogeneous source and target stabilizers. Those containments can themselves be checked by comparing intersection orders.

To see this, denote the groups by $K_s,K_t$ and the two determinant kernels by $D_s,D_t$. Necessarily $K_s\le D_t$ and $K_t\le D_s$ by normality. Check both by adding equations and comparing orders, and take $D=D_s\cap D_t$. Use a common representation $W$ consisting of a trivial coordinate and the direct sum of all tensor words from both systems. In $W$ let $z_i$ have trivial coordinate $1$, the tensors of system $i$ in their own coordinates, and zeros elsewhere. The algebra of endomorphisms preserving the line $kz_i$ implements fixation of all those tensors because the first coordinate forces the scalar to be one. Any additional subspace marks can be imposed by requiring preservation of the corresponding subspaces in further summands. These linear conditions define a unital subalgebra by intersection. This realizes precisely the form in the theorem, using the empty underlying systems for unconstrained conjugation. In particular, conjugacy of the stabilizers does not require that the original tensors match.

## 4. Normalizers, cores, centers and identities

Take the same system on both sides and let $X=H$. With $K=H\cap D\cap\rho^{-1}(B^\times)$ as above, the theorem gives a marked presentation of $N_H(K)$. For the normal core put
$$
 C=\bigcap_{h\in H}\rho(h)B\rho(h)^{-1}.
$$
This is the largest invariant subspace contained in $B$ under conjugation, and a unital subalgebra. Thus
$$
 \operatorname{Core}_H(K)=H\cap D\cap\rho^{-1}(C^\times).
$$
The equality follows by intersecting the conjugate descriptions of $K$. Section 2 reconstructs $C$. The two marked presentations consequently give exact orders and factorizations of these groups, the degree $[H:K]$, the number $[H:N_H(K)]$ of distinct conjugate stabilizers and the order $[H: \operatorname{Core}_H(K)]$ of the faithful permutation image on $H/K$. All quotients here are applied to reconstructed binary integers.

For $V$ the direct sum of the original named spaces, use its faithful representation. Let $E=\operatorname{span}_k K$ on $V$. Commuting with $K$ is equivalent to commuting with every member of the echelon basis of $E$. Append these endomorphisms as tensor marks to obtain $C_H(K)$. In this use a matrix on the direct sum is a list of blocks in the appropriate tensor words. This gives the order of the subgroup of $\operatorname{Aut}(K)$ induced by $N_H(K)$ as $|N_H(K)|/|C_H(K)|$. Taking $K=H$ gives $Z(H)$ itself as a marked system. A further application of Section 2 returns the span of each of these groups.

There is also a simultaneous identity test. For any fixed degree $d$, reconstruct the transporter span in the direct sum of tensor powers of a specified representation of degrees $0,\ldots,d$. Entries of the resulting matrices include every monomial of degree at most $d$ in the entries of the original matrices. Thus the nullspace of their evaluations on a basis of the span is exactly the space of coefficient vectors of all such polynomials vanishing on $X$. One may include the inverse transpose as a second summand and use independent tensor products for multiple independent choices of a transporter. The same proof works for any explicit list of tensor words of polynomial total dimension. In particular one can test any fixed finite-group word identity on all tuples in $H$, by writing its matrix entries minus the identity as polynomials in the entries and inverse entries. No bound on the order of $H$ other than polynomial bit length is used.


### Module structure of the implicit action

The same data give the radical and socle filtrations of $W$ as an $H$-module, as well as tests for complete reducibility, irreducibility over $k$ and absolute irreducibility. Here is a verification to specify the field dependence. Take $W\ne0$ and $A=\operatorname{span}_k\rho(H)$. The submodules for $A$ and $H$ coincide. Recover the Jacobson radical $J$ of $A$ by a unique certificate as in [Section 10.2 of the order-statistics preprint](https://hexagonmath.org/pdf/2612.11552v1#page=29). Guess an echelon basis for a nilpotent two-sided ideal and require that its quotient $B$ be semisimple. A nilpotent ideal is contained in the radical, and semisimplicity of the quotient forces the reverse inclusion. Powers test nilpotence by stabilization within the dimension bound.

To test the quotient solve linear equations for $e=\sum_i x_i\otimes y_i\in B\otimes_k B$ satisfying
$$
 \sum_i x_i y_i=1,\qquad
 \sum_i b x_i\otimes y_i=\sum_i x_i\otimes y_i b\quad(b\in B).
$$
Such an element converts a linear projection $f$ onto any submodule into a module projection $v\mapsto\sum_i x_i f(y_i v)$. Conversely, by the semisimple algebra structure theorem and the finite division ring theorem, a semisimple $B$ splits over the algebraic closure into a product of matrix rings, since finite fields are perfect. In each block use $\sum_i E_{i1}\otimes E_{1i}$ and add these tensors. Consistency descends by equality of linear ranks. Thus the ideal certificate uses only the Boolean result of a linear test.

The radical layers come from $J^iW$ and the ascending socle series from $\{w:J^iw=0\}$. Indeed $J$ kills all simple modules and every module killed by $J$ is semisimple, so the largest semisimple quotient and submodule are $W/JW$ and the annihilator of $J$, respectively. Iterate on submodules or quotients. Complete reducibility amounts to $JW=0$. In the completely reducible case $W$ is simple exactly when its commuting algebra is a division ring, by projection onto a proper summand and Schur's lemma. Compute that algebra by linear equations. To test whether it is a field, check commutativity, injectivity of $q$-power Frobenius for $q=|k|$ and dimension one of its fixed space. Indeed injectivity in a commutative finite algebra is equivalent to being reduced, hence to being a product of finite fields, and the fixed dimension counts the factors. Finally, absolute simplicity is equivalent to complete reducibility and commuting algebra of dimension one. The projection test persists after scalar extension by the displayed tensor, and the commuting algebra extends by linear equations. Over the algebraic closure Schur's lemma gives the converse.

## 5. Prime cores, Fitting subgroup and solvable radical

Write $O_\ell(J)$ for the largest normal $\ell$-subgroup of a finite group $J$, $F(J)$ for the largest nilpotent normal subgroup and $R(J)$ for its largest solvable normal subgroup. Thus $F(J)$ is the product of the $O_\ell(J)$, since a finite nilpotent group has characteristic Sylow subgroups and normal subgroups of coprime orders commute.

**Theorem.** One can reconstruct simultaneously $|R(H)|$, $|F(H)|$ and all nontrivial $|O_\ell(H)|$ with their prime labels. In particular solvability and nilpotence of an implicitly specified tensor stabilizer are in $\mathsf{SPP}$. These conclusions apply also to the marked groups obtained above.

We first describe a permutation group subroutine used in the proof. Its signed formulation avoids testing whether a guessed subgroup exhausts an unknown supergroup.

### Permutation group subroutine

A subgroup $J\le S_d$ has a unique polynomial-size table of transversals along the chain fixing successively the first $i$ points. At level $i$ record the possible images of point $i$ under the subgroup fixing the earlier points, with the lexicographically least representative for each image. Include the identity for the unchanged point. A putative table can be checked in deterministic polynomial time relative only to the group its entries generate.

Here are details of the check. At each level let $J_i$ be generated by the entries at that and deeper levels, with $J_{d+1}=1$. Require entries to fix earlier points. Compute the orbit of $i$ by the generators and their inverses and check equality with the listed images. Denote the representatives by $t_u$. For each generator or inverse $a$ check
$$
 t_{a(u)}^{-1}a t_u\in J_{i+1}
$$
by sifting through the deeper table, already verified from the bottom up. Sifting replaces a residual permutation $b$ at point $j$ by $t_{b(j)}^{-1}b$ at the next level, failing on a missing image or a nonidentity final residual. The displayed elements generate the stabilizer of $i$ by inserting representatives after each successive step of a word fixing $i$. Thus the table describes the actual stabilizer chain, and its order is the product of orbit sizes. To verify minimality of $t_u$, minimize its right coset modulo $J_{i+1}$ greedily by subsequent point images. At each point the image determines the unique next transversal choice, leaving just the next stabilizer as freedom. This verifies the canonical table without any noncanonical choices.

In particular, when membership in $J$ is given by a polynomial-time test, guess any valid table with all entries in $J$. The score $\lfloor\log_2|\text{table group}|\rfloor$ has a unique maximum table for $J$, because every proper subgroup has at most half its order. This proves the order and table reconstruction for graph automorphisms as well, by the maximum-score argument of [Section 2 of the same preprint](https://hexagonmath.org/pdf/2612.11552v1#page=5). Here no oracle has to treat a supplied chain as a complete chain of an unknown group. Validity of such a completeness promise would need a separate proof.

Given the complete table for $J$, we can similarly reconstruct $R(J)$. For a candidate normal solvable subgroup require table membership in $J$ and check normality by conjugating generators. To test solvability use the derived series. For generators of a group, the derived group is the normal closure of their pairwise commutators because quotienting by that closure makes all generators commute. Generate the normal closure by adjoining conjugates under the original generators and inverses until all belong, maintaining a short generating list. For clarity, each intermediate generated group can itself be obtained by exact signed reconstruction. Containment of a list in a candidate canonical table is a sifting test. The unique minimum order score among subgroups containing the list gives exactly its generated group by divisibility. Thus this calculation uses only the fixed table reconstruction subroutine and deterministic operations. Each strict adjunction doubles order at least, and replacement of a generating list by the resulting table prevents length growth. Each strict derived decrease at least halves order. Test termination at $1$, stopping also on equality. Section 1 therefore gives an exact signed solvability test. Finally, select the largest order score among the normal solvable subgroups. Their unique largest member is the radical, since products of normal solvable groups are solvable by the extension property. There are only a fixed number of nested uses of score selection.

### Information from the top source row

We specify the extra dependency on the proof of the order theorem. Set
$$
 P=O_p(H),\quad G=H/P,\quad F=F(G).
$$
Use the signed records of [Sections 10–11](https://hexagonmath.org/pdf/2612.11552v1#page=27) with the labels and the maximality argument of [Sections 16–17](https://hexagonmath.org/pdf/2612.11552v1#page=43). We use the following facts at every record of the highest occupied score.

* The record encodes $P$ with generators in the original representation, and identifies $G$ with a faithful action on successive quotients of flags. It gives $|F|$ and a normal product $K$ of commuting quasisimple groups. Thus $K$ is perfect with $K/Z(K)$ a direct product of nonabelian simple groups. Also $F$ centralizes $K$.
* The record gives the full permutation image $\Pi=\rho(G)$ on a polynomial-size set of labels, and the order of $\rho(F)$. Here $\rho$ denotes the label action only in this section. More explicitly, $F=YD$ in the notation of those sections, where $Y$ has supplied generators and the remaining factor $D$ fixes every label. Hence $\rho(F)$ is generated by the permutations of the generators of $Y$. The order or canonical table of this generated permutation group can be obtained by the subroutine above.
* There is a distinguished subset of component labels. The short components use generating matrices as labels. The framed components use identifications of their simple quotients modulo inner automorphisms. The pointwise kernel of all labels intersected with $C_G(K)$ is contained in $F$.

For the last containment, the label-kernel argument in Section 16 uses that the residual normal subgroup acts on $F$ through a nilpotent group fixing $Z(F)$ pointwise, and $C_G(K)\cap C_G(F)=Z(F)$. Thus this residual subgroup is a central extension of a nilpotent group. These are facts about the highest score, not soundness requirements imposed on every lower record.

### Radical formula

Let $\Delta$ be the pointwise stabilizer of the component labels in $\Pi$ and put $C_0=C_G(K)$. Then
$$
 \rho(C_0)=\Delta .
$$
Indeed elements centralizing all components fix their labels. Conversely a lift of an element of $\Delta$ centralizes the short components and acts on each framed simple quotient by an inner automorphism. Correct by elements of the respective framed components. Each such correction fixes all labels, since it acts by an inner automorphism on its own quotient and centralizes the other components and the Fitting factors. It then suffices to note that an automorphism of a perfect group acting trivially on its central quotient is trivial. Its discrepancy from the identity is a homomorphism to the center. This proves the equality.

A solvable normal subgroup of $G$ intersects $K$ inside $Z(K)$ by projection to the simple factors. Its commutators with $K$ therefore lie in $Z(K)$, so the same perfectness argument shows that it centralizes $K$. Thus $R(G)=R(C_0)$, since $R(C_0)$ is characteristic in the normal subgroup $C_0$. The kernel of $\rho$ on $C_0$ is contained in $F\le C_0$, hence has order $|F|/|\rho(F)|$. For a surjection with solvable kernel the radical is the preimage of the radical, by solvability of extensions. Applying this twice gives
$$
 \boxed{\displaystyle |R(H)|=|P|\,\frac{|F|}{|\rho(F)|}\,|R(\Delta)| .}
$$
A table for $\Delta$ is reconstructed within the permutation action using membership in $\Pi$ and the pointwise tests. The formula is independent of the numbering of the labels and of all other frame choices. Section 1 therefore recovers it even if many signed records occur at the best score.

### Returning from the quotient for the Fitting subgroup

The preimage of $F$ in $H$ need not be nilpotent. Instead recover the unique code for $P$ from the top row and form $C=C_H(P)$ by marking the generators of $P$ as endomorphisms. The code is intrinsic by [Proposition 8.1](https://hexagonmath.org/pdf/2612.11552v1#page=22) and the second priority in Section 17. Since $C$ is normal in $H$, its characteristic $p$-core lies in $P$, so $O_p(C)=Z(P)$. Also
$$
 F(C)=F(H)\cap C=Z(P)\times\prod_{\ell\ne p} O_\ell(H).
$$
The first equality follows from characteristicity and the maximality of the two Fitting subgroups. The second uses commutation of distinct prime cores. As $Z(P)$ is central in $C$, the preimage of any nilpotent normal subgroup of $C/Z(P)$ is nilpotent, by appending a central step to its central series. Hence
$$
 F(C/O_p(C))\cong\prod_{\ell\ne p}O_\ell(H).
$$
Apply the top-row reconstruction to this second system to get the order of its quotient Fitting subgroup. Together with $|P|$ this gives $|F(H)|$. The primary parts are exactly the orders of the prime cores. A guessed complete sorted factorization is unique and checkable by multiplication and [deterministic primality testing](https://doi.org/10.4007/annals.2004.160.781). Finally $R(H)=H$ tests solvability and $F(H)=H$ tests nilpotence. This completes the proof.


### Membership, beyond the orders

For a supplied tuple $x$ the tests $x\in R(H)$, $x\in F(H)$ and $x\in O_\ell(H)$ also lie in $\mathsf{SPP}$. First check $x\in H$. At the top source row compute the matrix of its image $\bar x$ on the graded spaces. Commutation with the given component generators tests $\bar x\in C_0$. Failure rules out membership in both $R(G)$ and $F$. On success one needs only the action of $\bar x$ on Fitting labels, since all component labels are fixed. This action is read from the top record as in [Sections 11.3 and 16](https://hexagonmath.org/pdf/2612.11552v1#page=30). Conjugate the listed tagged lines and match subspaces by their echelon bases. For field embeddings, precompose with the inverse algebra map and match by basis values using the field models in the record. The comparison is in the numbering of that record, which need not be fixed across records. With these data,
$$
 x\in R(H)\iff \rho(\bar x)\in R(\Delta),\qquad
 \bar x\in F\iff \rho(\bar x)\in \rho(F)
 \quad(\bar x\in C_0).
$$
These follow from the two preimage descriptions on $C_0$ and the inclusion of its label kernel in $F$.

Write $x=x_p x_{p'}$ for its commuting primary and prime-to-$p$ parts, computed by powers using $|H|$. Since $O_p(G)=1$, the order of $F$ is prime to $p$. We have
$$
 x\in F(H)\iff \bar x\in F\ \text{and}\ x_{p'}\in C_H(P).
$$
The forward implication uses normality of the image and commutation of the prime cores. Conversely, $\bar x\in F$ forces $x_p\in P$. The subgroup $C_H(P)\cap\pi^{-1}(F)$ for $\pi:H\to G$ is normal in $H$ and is a central extension of a subgroup of $F$ by $Z(P)$. Thus it is nilpotent and contains $x_{p'}$ under the stated conditions. Finally membership in $O_\ell(H)$ amounts to membership in $F(H)$ and having $\ell$-power order. These tests are independent of the top record, so the signed selection applies again.
