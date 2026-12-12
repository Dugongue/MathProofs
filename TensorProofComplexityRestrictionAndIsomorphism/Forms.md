# Tensor transport with arbitrarily many nonabelian factors

## 1. A maximum in place of a product

Let $F=\mathbb F_q$ have characteristic $p$, and let $B$ be an invertible matrix of a bilinear form, with no symmetry assumption. For each monic irreducible $f$ and positive integer $k$, let $m_{fk}$ count the elementary divisors $f^k$ of $B^{-1}B^{\mathsf T}$. Set $K_f=F[T]/f$. Allow several supporting spaces, each with its own form. On a list of dense tensors of bounded order let the product of the isometry groups act, with each leg natural or dual. A group may occur repeatedly on a tensor.

**Theorem A.** Existence and the exact number of transporters between two lists can be determined in time polynomial in the input length and

$$
 M=\max\bigl(\{1\}\cup
 \{|\mathrm{GL}_{m_{fk}}(K_f)|:m_{fk}\ge2\}\bigr)
$$

over all supports. Running time is Las Vegas expected time, deterministic for fixed characteristic or for split eigenvalues given in the field. The binary orthogonal exception in §7 uses quadratic factorization if needed. The number of factors is unrestricted. In particular, polynomial time suffices whenever

$$
    m_{fk}^{\,2}\deg(f)\log q=O(\log L)
    \quad\text{for each }m_{fk}\ge2
$$

where $L$ is the input length. No condition is imposed on the degrees or number of multiplicity-one factors, or the lengths of any blocks. The same theorem holds for full centralizers of supplied operators, omitting the forms.

Here bounded order means a fixed upper bound on the number of legs per tensor, with an arbitrary number of tensors. In odd characteristic one may omit every binary orthogonal factor specified in §7 from the maximum. In characteristic two one may omit the binary nonalternating factors and the quadratic factors constructed there, even when the reflection has order equal to the characteristic. For split flags with diagonal block groups of individually polynomial order, and no additional large tori, the algorithm also outputs a witness and generators of the full stabilizer. Section 8 describes the extra multiplicative root problem for witness recovery.

This addresses a part of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). The earlier note [Finite-field tensor orbits for forms with distinct Jordan sizes](../TensorDegenerationDistanceAndIsomorphism/Isometry.md) enumerated a product of projective group orders in general, with a separate argument for binary orthogonal factors. The present theorem replaces that enumeration by a polynomial in the **largest individual order**. For example it permits arbitrarily many copies of $\mathrm{GL}_2(2)$ in the semisimple quotient alongside arbitrarily large extension-field scalars. The argument works when $p$ divides those group orders. In particular one cannot justify it by averaging complements over the nonabelian groups.

The main idea is to retain the subgroup of all choices still possible on an initial segment of a filtration. On one further layer only a small image of the nonabelian group needs enumeration. In the kernel of that image, the residual scalar action and translations can be handled separately even if no scalar witness is known.

## 2. The general transport setting

Write the acting group as $U\rtimes(D\rtimes H)$, with the following explicit data.

1. $U$ is generated in a faithful upper unitriangular representation over $\mathbb F_p$. Operations on its elements, including their actions in the given representation, take polynomial time. The space of inputs is written in successive layers $E_1,\ldots,E_l$. Elements of $U$ preserve all tails, inducing the identity on each layer. In coordinates the change in a layer depends only on earlier coordinates.
2. $D$ is a product of multiplicative groups of finite extensions of $F$, possibly subject to monomial equations equal to one. Each layer is a sum of coordinates in explicit extension fields. On each coordinate $D$ acts by a character, specified as a product of integer powers of field embeddings. Parameter and coordinate fields individually have polynomial degree. Write $\rho(d)$ for this diagonal action on the layer under discussion.
3. $H$ is a generated subgroup of a direct product of explicitly listed finite groups of individually polynomial order. Its elements can be stored as tuples. It normalizes $D$, and both preserve each layer of the specified splitting. The image of $H$ on any one layer has polynomial order. Its action there need only be prime-field linear.

In particular $H$ may permute characters **within** a layer. We assume the indicated actions and group operations are available in polynomial time. Bounds below are polynomial in these data and the maximum layer image order. Augmenting the input with extra tensors or conditions obeying this model is allowed.

**Theorem B.** In this setting decision and counting take polynomial time, using field factorizations to construct any required embeddings. The algorithm gives a representative and generators for the projection to $H$ of the transporter coset. It need not find the accompanying scalar parameters. We prove this in §§3–6.

### Elementary group operations

Here are implementation details for the group computations in the proof. They also explain why large subgroups need no enumeration.

For $H$ use the faithful permutation representation on the disjoint union of the factor regular sets. A subgroup given by generators admits polynomial-time order, membership and generator compression by stabilizer chains. One direct description uses the coordinate kernels as a chain. At each level store lifts of the attained entries at that coordinate among elements trivial on earlier coordinates, including identity. Sift by left cancellation. On failure store the remainder for the missing entry. Close the tables by sifting the input generators, products of same-level representatives, and conjugates of later representatives by earlier ones and their inverses. Restart tests after additions. There are at most the sum of the factor orders many entries. At termination the ordered products of one representative per level form the group. Indeed the later subgroup is normalized by the next level, and closure of the cosets under multiplication suffices by finiteness. Sifting distinguishes products. Multiplying the table sizes gives the order.

For a homomorphism with enumerable small image, lift the image by breadth-first traversal on generators, and generate its kernel by the usual Schreier elements. Explicitly if $b_y$ lifts an image element $y$, use $b_{f(s)y}^{-1}s b_y$ for source generators and inverses $s$, with $b_1=1$. Successive cancellation in a word proves generation. Compress after each operation.

For a unitriangular subgroup use the same chain with positions ordered by increasing distance above the diagonal. Each entry group is prime-field additive, and one pivot normalized to entry one suffices at each position. Close by sifting generators, pivot $p$-th powers and commutators. Commutators are deeper than both leading positions, so descending induction again proves the ordered product description. Use binary powering. For a homomorphism from either kind of group to a prime-field vector space, solve its image and lift vectors by linear algebra on generator images. For its kernel choose lifts of an image basis. Take the normal closure of generators corrected by those lifts to have zero image, the lifts' $p$-th powers and their pairwise commutators. The resulting quotient is elementary abelian of dimension at most the image dimension and maps onto the image. Normal closure uses repeated conjugations by generators and compression. Each strict increase at least doubles the subgroup order, so the number of rounds is polynomial.

## 3. Two scalar operations

We use multiplicative equations as both feasibility tests and homomorphisms. Details matter because passing from a coset to one particular member by taking roots could cost more.

**Lemma 1.** For a fixed list of monomial equations in the model above, with right sides $b$ in their indicated fields, one can compute a homomorphism $\Psi$ of the right-side groups into a product of finite-field multiplicative groups such that the equations are soluble exactly when $\Psi(b)=1$. One can count the solutions. Moreover, for a soluble system one can evaluate any further specified character which is constant on all solutions, and test constancy. All operations take polynomial time with the stated field constructions.

**Proof.** Split all parameter and coordinate group orders into powers of pairwise coprime bases $b_j>1$ by repeatedly replacing distinct overlapping factors $r,s$ by $\gcd(r,s),r/\gcd(r,s),s/\gcd(r,s)$, dropping ones and merging duplicates while adjusting exponents. Each step at least halves the product of distinct factors. For each base $b_j=b_*$ project to its part by the Chinese remainder exponent equal to one modulo its power and zero modulo the complementary order.

For that part use a field $K_*$ attaining the largest power $m=b_*^a$. The subgroup of order $b_*^e$ in any participating field lies in its subfield of degree $\operatorname{ord}_{b_*^e}(q)$ over $F$, found by testing powers up to the field degree. The same degree divides $[K_*:F]$. Embed that subfield into $K_*$. Two such identifications along a specified occurrence differ by a computable Frobenius power, found on a basis. Incorporate this exponent into the monomial matrix. This gives a system in the single cyclic group $\mu_m(K_*)$, with extra rows $x_j^{b_*^{e_j}}=1$ imposing the actual parameter orders. Trivial parts have exponent zero in the order description, so their new row is $x_j=1$. This reduction needs no common splitting field.

Use polynomial-time integer Smith reduction with transformations, as in [Kannan and Bachem](https://doi.org/10.1137/0208040). Row operations act on right sides by monomials, and column operations bijectively change variables. For each nonzero diagonal $d_i$ with transformed right side $v_i$, output $v_i^{m/\gcd(m,d_i)}$ in $\Psi$, and on zero rows output $v_i$. These tests are exact by cyclicity. For $s$ variables and $r$ nonzero diagonals the count on success is $m^{s-r}\prod_i\gcd(m,d_i)$. Multiply counts and concatenate tests over the parts.

A character in Smith coordinates is $\prod_i x_i^{c_i}$. It is constant precisely when $\gcd(d_i,m)\mid c_i$ for each variable, using $d_i=0$ on free variables. On the constrained variables solve $d_i t_i=c_i\bmod m$ and use the product of $v_i^{t_i}$. Invert the chosen embeddings on their images and multiply the parts. Include the extra character field in the initial order list. $\square$

**Lemma 2.** Suppose $A\le H$ and a homomorphism $\beta:A\to\prod_i L_i^\times$ is specified by evaluation on group elements. One can compute generators of its kernel and lift a prescribed value if possible, in polynomial time.

**Proof.** Process one coordinate at a time on the remaining kernel, translating the target by a previously found lift. Every image order divides the product $P$ of the listed small group orders. The prime factors of $P$ are polynomially bounded, with known factorization by trial division on the individual orders. In the cyclic coordinate group test the target against the subgroup of order dividing $P$ by powering. Separate the prime parts by Chinese remaindering. For an image in the subgroup of order dividing $\ell^e$, first raise to $\ell^{e-1}$ and use the small-image algorithm for this homomorphism of order at most $\ell$. Update the kernel and target, then decrease $e$. This gives the entire kernel and a lift without taking any discrete logarithm in an uncontrolled group. $\square$

## 4. Canonical coordinates for $U$

On any one layer $E$ and prime-field subspace $R\le E$, choose computably a vector-space complement $C(R)$ satisfying

$$
 C(\rho(d) R)=\rho(d) C(R).
$$

For a single coordinate field $K$ split multiplication on the prime-field space $K$ by extension to $K$ itself, using the ordered Frobenius embeddings. Choose the projection onto the extended subspace along nonpivot coordinate axes in this basis. The pivot set is unchanged by diagonal scalings, so the projection transforms by conjugation. In the original prime-field basis take its entrywise trace after multiplication by an element of trace one, fixed in advance. This fixes $R$ and maps into $R$, since all prime-field equations defining $R$ annihilate the columns. It retains the conjugation rule. Use its kernel. For a sum $E_1\oplus E_2$ use the sum of the chosen complements for $\operatorname{pr}_1R$ and $R\cap E_2$. Intersection with $R$ is zero by inspection and dimensions add. Iterate in a fixed order. Write $P_R$ for the projection onto $C(R)$ along $R$.

Canonicalize a vector one layer at a time. Given the already fixed prefix $Y_0$, its stabilizer in $U$ acts on the next layer by translations. Find their image $R$ and the next stabilizer by the additive homomorphism algorithm of §2. Replace the current layer value $z$ by $P_R z$, applying a lift of the required translation to the full vector. At each step all eligible vectors are precisely the original orbit members with that prefix. Their next values form one coset of $R$. Hence the final representative $c(X)$ depends only on $UX$, and its prefixes equal the canonicalizations of those prefixes. We retain the accumulated element of $U$ and stabilizer generators. Normalization of $U$ by $D$ and the complement rule give $c(dX)=d c(X)$.

On canonical representatives use the induced action $g*X=c(gX)$ of $D\rtimes H$. This is a group action because the representatives parameterize $U$-orbits. It respects prefixes. In general $h*X$ need not equal $hX$. No equivariant choice for $H$ was assumed.

## 5. The stabilizer on a single further layer

Suppose $Y_0$ is a canonical target prefix, and the next layer is $E$. The canonical fiber over $Y_0$ is the vector space $C=C(R)$ of §4. Write

$$
 \widetilde A=\{d a\in D\rtimes H:(d a)*Y_0=Y_0\},\qquad
 A=\operatorname{pr}_H\widetilde A,\qquad D_0=D\cap\widetilde A .
$$

Assume generators of $A$ are available. Let $A_0$ be its kernel on $E$ under the **original linear action** of $H$. It has polynomial index. Write $\widetilde A_0$ for its inverse image in $\widetilde A$. The possible lifts $d a$ of any $a\in A$ are specified by

$$
                d\, c(aY_0)=Y_0.
$$

This is a monomial system on $d$. Indeed the common nonzero coordinate positions of $c(aY_0)$ and $Y_0$ must coincide because $a$ admits a lift. The list of characters in the system is therefore fixed. Including the defining constraints on the parameters, write the system as $\tau(d)=b(a)$. For $a=1$ its solutions give $D_0$.

### 5.1. A computable affine action

Every $d a\in\widetilde A_0$ acts on the canonical fiber as

$$
                       z\longmapsto \rho(d)z+b_a .
$$

To see this, apply $d a$ and choose a unipotent correction returning its prefix to $Y_0$. This correction can be chosen independently of $z$, and acts on the layer by a translation. Conjugation by the corrected element preserves the unipotent prefix stabilizer. Its translation subspace $R$ is thus invariant under $\rho(d)$. Hence so is $C$ by the complement rule. The last canonical projection preserves the stated linear part.

Let $E_0=E^{\rho(D_0)}$. The translation $b_a$ belongs to $E_0$, and depends only on $a$. Indeed $D_0$ acts linearly on $C$ with no translation. Conjugation of $d_0\in D_0$ by $d a$ stays in $D_0$ and has the same action on $E$, since $a$ acts trivially there and the scalar matrices commute. Comparing the affine actions proves $\rho(d_0)b_a=b_a$; changing lifts on the left then has no effect.

This also gives an effective evaluation. $E_0$ is the sum of the coordinates whose characters are trivial on $D_0$, tested by Lemma 1. On these coordinates the matrix $\rho(d)$ is known from $b(a)$ by the same lemma. Apply this known part to the corresponding coordinates of $c(a(Y_0,0))$ in the last layer and put zero elsewhere. This computes $b_a$. Denote the known action on $E_0$ by $L_a$. On $A_0$ it is a homomorphism, because conjugation by $a$ has no effect on layer matrices.

### 5.2. Extracting translations

Let

$$
 A_{00}=\{a\in A_0:\text{some lift has }\rho(d)=1\text{ on }E\}.
$$

Compute this group by applying Lemma 1 to the stacked list $(\tau,\rho)$. The homomorphism test on right sides $(b(a),1)$ gives a homomorphism of $a$ on $A_0$, even if the map $a\mapsto b(a)$ itself is not multiplicative. In fact

$$
     \Psi(b(a),1)=\Psi(1,\rho(d))^{-1}
$$

for any lift. The layer images multiply under lifts, and the right side is independent of their choice. Its kernel is exactly $A_{00}$. Apply Lemma 2.

On $A_{00}$ the map $a\mapsto b_a$ is additive. Compute its image $T\subseteq C\cap E_0$, kernel $N$, and lifts. The translations by $T$ are exactly the actions from elements of $\widetilde A_0$ whose linear action on **all of $E$** is identity, so $T$ is invariant under all the $\rho(d)$ of this subgroup. The affine action on $C/T$ factors through the linear image on $E$, an abelian group of order prime to $p$. It has a common fixed point by averaging the orbit of zero. This average belongs to $(C\cap E_0)/T$, since all translations lie there. Compute a representative $w\in C\cap E_0$ by solving

$$
                  L_a w+b_a-w\in T
$$

on generators of $A_0$. These conditions also hold for all lifts and for $D_0$. This computation requires no averaging in the algorithm itself.

After subtracting $w$, the quotient action is purely diagonal. In the ambient layer choose $P_T$ as in §4. It commutes with every $\rho(d)$ arising from $\widetilde A_0$. For $y\in C$ write $y^\flat=P_T(y-w)$. Equality of these representatives is equality modulo $T$. The chosen representative need not lie in $C$.

## 6. Updating the full transporter

Let $X,Y$ be canonical. Inductively suppose all projected transporters on the prefix are $A h_0$, with $A$ the target projected stabilizer just used. Start with $A=H,h_0=1$. Enumerate representatives $h$ of $A_0\backslash A h_0$ using the small image on the current layer. For each, let $Z=c(hX)$ through this layer and $z$ its last coordinate. There exists a prefix match $dZ_0=Y_0$, given by the same monomial list $\tau(d)=b_h$ with new right sides. We know $\rho(d)$ on $E_0$, since the ambiguity is $D_0$. The point in the target fiber is $\rho(d)z$; its coordinates outside $E_0$ may still be unknown.

### 6.1. Removing the unknown scalar lift

Compute $T'=\rho(d)^{-1}T$ and $w'=\rho(d)^{-1}w$ by the known action on $E_0$. Define

$$
 z^\flat=P_{T'}(z-w'),\qquad t'=(z-w')-z^\flat\in T'.
$$

By equivariance $P_T(\rho(d)z-w)=\rho(d)z^\flat$. A match to target layer $y$ modulo translations is therefore equivalent to

$$
                  \rho(d_a)\rho(d)z^\flat=y^\flat
$$

for a lift $d_a a$ of some $a\in A_0$. All ambiguity in $d$ can be absorbed by left multiplication of $d_a a$ by $D_0$, since $a$ acts trivially on the layer.

Check equality of supports of the two flat vectors. On common support $I$ put $r=y^\flat/z^\flat$ coordinatewise. Apply Lemma 1 to $(\tau,\rho_I)$, denoting its test by $\Psi_I$. For fixed $a$ the exact feasibility criterion is

$$
        \Psi_I(b(a),1)=\Psi_I(b_h,r)^{-1}.                 \tag{1}
$$

Indeed the right sides $(b(a)b_h,r)$ need to come from a single scalar parameter. Given a solution of this joint system, dividing it by any prefix lift $d$ gives an admissible scalar for $a$ with the required layer product. Conversely the product of two successful scalar parameters supplies the joint solution on this layer. The left side of (1) is a homomorphism of $A_0$ by the same lift argument as in §5.2. Lemma 2 finds a suitable $a$ or proves none exists.

The last translation can also be corrected without extracting a root. For an $a$ satisfying (1), some pair of lifts gives the following actual fiber value:

$$
                y^\flat + L_a\bigl(\rho(d)t'+w\bigr)+b_a.
$$

This is obtained by expanding $z=z^\flat+t'+w'$. All terms on the right are known because $t'\in E_0$. Its difference from $y$ belongs to $T$ by the fixed point equation. Take $a'\in A_{00}$ whose translation corrects that difference. Then $a'a h$ is a genuine projected transporter. This operation gives one representative in every successful projected coset of $A_0$.

### 6.2. Recovering the subgroup

Apply the same test with source and target both $Y$ and $h=1$. The subgroup $B\le A_0$ solving the flat problem is the kernel on the left of (1), with $I$ the support of $y^\flat$. It contains $A_{00}$. Correct every generator of $B$ as above by an element of $A_{00}$. These corrected elements and generators of $N$ generate the exact projected stabilizer inside $A_0$. Indeed they generate the required image modulo $A_{00}$. For its intersection with $A_{00}$, any lift of $a\in A_{00}$ acts as $\rho(d_0)y+b_a$ for some $d_0\in D_0$. The difference $(\rho(d_0)-1)y$ is zero on $E_0$ and $b_a$ is supported on $E_0$. Thus a successful lift exists exactly when $b_a=0$, which gives $N$.

If no projected source representative survived, reject. Otherwise choose one surviving $h_1$. Adjoin to the exact subgroup inside $A_0$ all ratios $h_jh_1^{-1}$ from the surviving representatives, and compress. This generates the next target stabilizer because the surviving projected transporters in each enumerated coset form a single left translate by the exact subgroup inside $A_0$. Continue with $h_1$ as representative.

At the end the total count on success is

$$
       |A_{\rm final}|\ \cdot\
       |\{d\in D:dY=Y\}|\ \cdot\
       |\operatorname{Stab}_U(Y)|.
$$

Indeed the ambiguities in lifting through $D$ and then $U$ have precisely these sizes, since the induced action on canonical representatives is the action on $U$-orbits. Compute the middle order by Lemma 1. An empty prefix, a zero layer, a trivial scalar group or empty support simply gives the corresponding unrestricted test. The number of layers and coset representatives per layer is polynomial. Recompute canonical images directly on each candidate when needed. This completes Theorem B.

## 7. Application to centralizers and isometry groups

Put $S=B^{-1}B^{\mathsf T}$. Every isometry commutes with $S$ by the two identities preserving $B$ and $B^{\mathsf T}$. Conversely inside the centralizer append $B$ as a dual two-tensor on both sides to impose the isometry condition exactly. It suffices to give the centralizer algorithm.

Decompose the supporting space $V$ as a module over $F[T]$, with $T$ acting by $S$. In $C=\operatorname{End}_{F[T]} V$, reduce equal-type blocks modulo $f$, keeping the matrix on the copies of each elementary divisor $f^k$. The resulting map is an algebra surjection

$$
            C\longrightarrow A=\prod_{f,k} M_{m_{fk}}(K_f).
$$

Different primary parts do not interact. A map from length $i$ to length $j$ takes its cyclic generator into the multiples of $f^{\max(0,j-i)}$. Thus compositions through other lengths vanish after reduction on equal lengths. In the kernel $J$ an equal-length map gains a factor of $f$ too. Along a long path of composable maps in $J$, every nondecreasing step gains at least one power and decreasing steps never lose powers. Runs of strict decreases are bounded by the maximal length, proving nilpotence. A section of $A$ is obtained by lifting $T\bmod f$ to a root of the separable polynomial $f$ in $F[T]/f^k$ by Newton iteration, then using constant matrices. Hence

$$
                C^\times=(1+J)\rtimes A^\times .
$$

Take $U=1+J$, $D$ the product of multiplicity-one fields' unit groups, and $H$ the product of all remaining general linear groups. Use products of these over supports. The small factors can be explicitly listed in time polynomial in $M$, for example by extending independent columns. On the supporting spaces filter by $J^i V$, with an $A$-stable splitting, obtained by choosing complements on multiplicity spaces over $K_f$ and transporting by matrix units. On duals use the reversed annihilator filtration. The group $U$ is unitriangular in an adapted prime-field basis, with generators $1+x$ from lifts of prime-field bases of $J^i/J^{i+1}$, $i\ge1$, by successive correction. The faithful representation is on the original spaces, so kernels in the tensor actions matter correctly in the counts.

On every tensor take total degree and split each degree into tensor products of single simple summands, changing to a direct sum over the input list. Split ties in any order. The action of $U-1$ strictly raises degree. On a word of order at most $r$, only $r$ factors of $H$ act, giving image order at most $M^r$. To obtain scalar coordinates for $D$, decompose the tensor products of the participating finite fields over $F$ into field factors. For example tensoring $K$ with $F[T]/f$ amounts to factoring $f$ over $K$ and applying the Chinese remainder theorem. Use the trace pairing to identify dual field lines, changing the scalar power to its inverse. Each field degree here is at most the product of the individual degrees on that word. Factoring only on individual words avoids a large simultaneous extension. Section 2 now applies. The algorithm uses standard finite-field factorization, randomized in general and deterministic in fixed characteristic by prime-field Berlekamp splitting. In particular the latter works over large extension fields: the fixed space of $x\mapsto x^p$ on a squarefree polynomial quotient is a product of prime fields, and testing its basis elements against the $p$ constants separates every pair of factors. Subfield embeddings in §3 can in fixed characteristic be found by adjoining a basis one element at a time, factoring its relative minimal polynomial and matching a root. In the given split case no extension construction is needed. This proves Theorem A.

### Binary orthogonal factors

Suppose $p$ is odd. On $C$ the adjunction $a^*=B^{-1}a^{\mathsf T}B$ is an involution, since $S^*=S^{-1}$ and double adjunction is conjugation by $S$. It preserves the radical $J$ by the nilpotent kernel and semisimple quotient above. On any individually preserved $M_2(F)$ factor where this involution is adjoint to a nonsingular symmetric matrix $Q$, the image of every isometry belongs to $O(Q)$. This condition is tested by solving $a^{\mathsf T}Q=Qa^*$ on matrix units with symmetric $Q$. Any nonzero solution is invertible by irreducibility. Restrict the section there to $O(Q)$, still appending $B$ to retain precisely the actual isometries. Surjectivity of the isometry group onto the residue factors is unnecessary.

The two isotropic lines are defined over $F$ or its quadratic extension. An $F$-rational reflection acts by interchange in a basis $v,rv$ of these lines, with $r$ the reflection. Elements preserving both act by reciprocal scalars. In the split case these scalars are arbitrary in $F^\times$, and in the conjugate case they satisfy $z^{q+1}=1$, by Galois descent. Thus put the diagonal subgroup in $D$ and the reflection in $H$. In the conjugate case writing the rational vectors as $xv+x^q v^q$ exhibits the plane as a copy of $\mathbb F_{q^2}$ for the scalar action. Keep the whole binary plane together in each word, including both components in any subsequent decomposition into coordinate fields. The layer image order is bounded by $\max(2,M)^r$ with this factor omitted from $M$. This explains the use of normalization in §2 instead of commutation. It proves the stated exception.

### Two further omissions in characteristic two

Consider the eigenvalue 1, in characteristic two, with $t=S-I$. Write $L_j=\ker t^j$, $L_0=0$, and

$$
 P_j=L_j/(L_{j-1}+tL_{j+1}),\qquad
 b_j(\bar x,\bar y)=B(x,t^{j-1}y).
$$

Here $B(x,y)=x^{\mathsf T}By$. Reading the cyclic summands shows that $P_j$ is precisely the residue space for the $j$-blocks, and the action there is the corresponding residue matrix. Since $t^*=t S^{-1}$, the right orthogonal complement of $L_j$ is $\operatorname{im} t^j$. Hence the right radical of the displayed expression on $L_j$ consists of $y$ with $t^{j-1}y\in\operatorname{im}t^j$, exactly $L_{j-1}+t L_{j+1}$. For $x,y\in L_j$ one has

$$
 B(y,t^{j-1}x)=B(x,t^{j-1} S^{2-j} y)=B(x,t^{j-1}y).
$$

Thus $b_j$ is well defined, nonsingular and symmetric. It is invariant under actual isometries.

**First omission.** If $\dim P_j=2$ and $b_j$ is nonalternating, its isometries fix the nonzero linear functional $x\mapsto\sqrt{b_j(x,x)}$ over the perfect field $F$. Their determinant is one since its square is one. In an adapted basis all lie in a single upper unitriangular subgroup. Restrict to this larger subgroup at each such residue factor. The inverse image $J'$ in $C$ of the sum of these strictly upper triangular matrix spaces, with zero on all other factors, has $(J')^2\subseteq J$. It is a nilpotent algebra normalized by the remaining section. Use $1+J'$ in place of $U$, filtering by powers of $J'$. Splittings can be chosen for the remaining semisimple section by using the scalar algebra on the omitted residue factors. The same proof and the appended form apply.

**Second omission.** Suppose $j$ is even, $\dim P_j=2$, and both $b_{j-1}$ and $b_{j+1}$ are alternating, allowing a missing neighbor. Then the actual residue action preserves a nonsingular quadratic form on the plane, namely

$$
                       Q_j(\bar x)=B(x,t^{j-2}x).
$$

Its polar form on $L_j$ is $B(x,t^{j-2}(1+S^{3-j})y)=b_j(\bar x,\bar y)$, since the coefficient of $t$ in $1+(1+t)^{3-j}$ is one. The quadratic expression vanishes on $L_{j-1}$ by the first neighbor condition. On $x=tz$ with $z\in L_{j+1}$ it equals $B(z,t^j S^{-1}z)=B(z,t^jz)=0$ by the second. The polar form vanishes against both spaces, proving descent. This step requires care because radicality of the polar form alone would not imply descent of the quadratic expression.

The binary quadratic group has the same two-line description as above. Its two lines are distinct over a separable extension since the polar form is nonsingular. For $Q_j(a)\ne0$ the map $x\mapsto x+b_j(x,a)a/Q_j(a)$ preserves $Q_j$ and is a nonidentity involution. It swaps the lines since the subgroup preserving each line consists of reciprocal scalars of odd order. One finds $a$ among two independent vectors and their sum. Place the reflection in $H$ and its diagonal subgroup in $D$ as before. The affine step in §5 averaged only over a diagonal image of order prime to $p$, so it works without division by two. This removes the factor from $M$. In particular every isolated pair of equal even blocks at eigenvalue 1 with neither adjacent size present is covered, with no bound on the number of such pairs.

### Flags and other actions

Exactly the same filtration works for the stabilizer of any supplied flag. Its strict block radical plays the role of $J$. For each diagonal block one may take its full general linear group when individually small, a scalar group on a field line of any degree, or a specified small group normalizing a diagonal scalar action. Theorem B also permits correlations among the small factors given by generators of a subgroup of their product, and among the scalar parameters by monomial constraints stable under that subgroup. Thus the number of nontrivial successive quotients of the flag need not be bounded. In the case of an ordinary parabolic with block sizes $a_i\ge2$ satisfying $a_i^2\log q=O(\log L)$, and arbitrary singleton blocks, the decision and counting algorithm is deterministic polynomial time.

One may impose determinant one on any collection of full supporting spaces in the centralizer and flag applications. Append the corresponding one-dimensional determinant representations with source and target 1. Their unipotent action is trivial, and on $D$ their characters are products of norm powers. If a general linear small factor is present, $q\le M$, so these extra $H$-images also have polynomial order. In the absence of such factors the binary reflections have determinant signs only. A prescribed nonzero determinant is handled by putting it in the target instead. These are simultaneous constraints on a single comparison.

## 8. Search and roots

For the scalar step consider the search problem of finding a root of $x^e=a$ in a finite field on a soluble input with $a\ne0,\ e>0$ in binary. The exponent can first be reduced modulo the field order minus one.

**Upper bound.** With this root operation, Theorem B outputs a transporter whenever one exists. After obtaining $h$ on the final prefix, solve $d\,c(hX)=Y$ for canonical inputs using the Smith systems of §3. On a nonzero diagonal $d_i$ in an ambient cyclic group $\mu_m$, let $g=\gcd(d_i,m)$. For a soluble equation $x^{d_i}=v$, obtain $z^g=v$ in the whole ambient field. Since $z^m=v^{m/g}=1$, this root already belongs to $\mu_m$. Raise it to an inverse of $d_i/g$ modulo $m/g$ to get the desired $x$, taking $x=1$ if $m/g=1$. Undo the column operations and subfield identifications. The canonicalization procedure itself supplies the needed unipotent maps, also for returning to the original inputs.

**When direct search is polynomial.** In the full centralizer application, if all the general linear factors including multiplicity one have individually polynomial order, take them all in $H$ from the outset. For flags with all diagonal blocks explicitly small do the same. With $D=1$ one gets all projected generators. Canonicalization lifts each stabilizer generator to a stabilizer in the original group. These lifts and the computed unipotent kernel generate the full stabilizer. This gives deterministic polynomial search and generator output for split ordinary flag stabilizers with individually polynomial-size diagonal groups. In particular it handles all fixed-size flag blocks over a fixed field.

More generally, in the notation of one Smith equation above, if $\gcd(g,m/g)=1$, raising $v$ to the inverse of $g\bmod m/g$ gives the required $g$-th root in $\mu_m$, with the trivial case $m/g=1$ immediate. Thus for split fields with $q-1$ squarefree one gets deterministic polynomial search without a root oracle, even if $q$ is large. It is enough that this coprimality hold on the actual Smith equations, which is directly testable.

When all prime divisors of the overlaps $\gcd(g,m/g)$ are polynomially bounded, strip their full primary parts out of $m$ by trial division and project to them and the complementary part by Chinese remainder powers. Use the preceding trick on the complementary part. On each removed part of prime-power order $\ell^a$, choose a generator of the ambient field's full $\ell$-part by powering random elements and testing the order. Success probability is $1-1/\ell$. Take a power for a generator of $\mu_{\ell^a}$. The logarithm of the target in that subgroup is obtained a digit at a time by raising to $\ell^{a-1}$, testing $\ell$ choices, removing the low digit and repeating in the subgroup of $\ell$-th powers. This gives Las Vegas polynomial witness recovery. If every ambient $m$ itself has polynomially bounded prime factors, the same procedure supplies generators of each scalar kernel directly from the Smith form. Lift these and the projected stabilizer generators using canonicalization and include the unipotent stabilizer, giving the full stabilizer.

**Matching obstruction.** Conversely the finite-field root operation reduces to finding a witness for one split isometry group in the distinct-size class, even on a single tensor in $V^{\otimes3}$. For small $q$ bounded by an absolute constant use enumeration. For larger $q$ reduce $e$ modulo $q-1$, handling zero directly. Make $O(\log q)$ labels for the successive values in a repeated-squaring and multiplication chain starting at one unknown $x$, ending at $x^e$, and include a separate label $b$ for the constant one. For each label choose a distinct inverse pair of elements $c_i,c_i^{-1}$ of $F^\times$, excluding self-inverse elements. There are enough pairs for all sufficiently large $q$, and enumeration of a linear number in the label count suffices. Use the form

$$
           B=\bigoplus_i\begin{pmatrix}0&1\\ c_i&0\end{pmatrix}.
$$

Its asymmetry is diagonal with entries $c_i^{-1},c_i$ on the indicated pairs. All are distinct. Hence an isometry is precisely the map scaling the two basis vectors $v_i^+,v_i^-$ by $t_i,t_i^{-1}$.

The source tensor has coefficient one at the following ordered positions.

* $(v_b^+,v_b^+,v_b^-)$, forcing $t_b=1$ when the target coefficient is one.
* $(v_i^+,v_j^+,v_k^-)$ for every chain operation $k=i\cdot j$, with target one, enforcing $t_k=t_i t_j$.
* $(v_{\rm out}^+,v_b^+,v_b^-)$ with target $a$.

Use fresh output labels and no constant input in the chain, so these positions are distinct. All other coefficients are zero on both sides. An isometry exists exactly for a soluble root problem, and the entry $t_{\rm in}$ of any witness is a root. This lower bound also has determinant one automatically. Over split inputs the two search problems are therefore polynomial-time Turing equivalent for the distinct-size family with eigenvalues given. The reduction identifies the extra task in search; it asserts no hardness conjecture for it.

## 9. A different bound in terms of the widest simple module

There is an alternative reduction useful when the scalar fields themselves have moderate degrees. It improves the exponent for nonabelian factors and gives full search. The reduction is elementary. One of the two running-time bounds below is conditional on a separate, substantially more difficult transporter theorem.

Use **all** the general linear factors as the section $H$, with no separate $D$. For the centralizer or isometry problem write $a_i=m_{fk}\deg f$ for the $F$-dimension of one natural residue module, including the multiplicity-one cases. For a flag use the diagonal block dimensions. Let $a=\max(1,\max_i a_i)$. For each tensor word in the filtration of §7 let $b$ be the product of the dimensions on its legs, and let $b_*$ be the maximum of these products and $a$. Include any appended forms when measuring $b_*$.

* **Unconditional bound.** Full transporters are computable in $q^{O(b_*)}\operatorname{poly}(L)$ time. This can help on asymmetric inputs, for example for ordinary flag actions where only one leg has wide blocks.
* **Conditional bound for order at most three.** Assuming the complete affine degree-three quotient tensor module transporter of Qiao and Zhang, *Testing isomorphism of finite groups in time polynomial in the group order*, manuscript of 3 November 2026, Definition 25 and Theorem 8.10, full transporters take $q^{O(a)}\operatorname{poly}(L)$ time. The imported statement is that on a group in the product of prime-field linear groups, acting affinely on an invariant subquotient of a sum of tensor words of degree at most three in the indicated modules and duals, with the translation cocycle supplied on generators, point transport returns a witness and stabilizer generators as words in time $p^{O(d)}\operatorname{poly}(\text{input length})$, where $d$ is the sum of original prime-field dimensions including the group encoding. We make no independent assertion of this imported theorem. Here $d$ is charged to at most three factors on each call. No running time in §§1–8 depends on it.

**Proof.** Work with a faithful permutation representation of $H$ on the disjoint union of the underlying sets of its natural modules. Its degree is at most $q^a\operatorname{poly}(L)$. General linear generators are available by elementary transvections with coefficients from a field basis, coordinate swaps and diagonal scalings, listing field units if necessary. Maintain order, generators and membership in successive subgroups by the usual polynomial permutation-group stabilizer chains. For completeness, the table procedure of §2 works along point stabilizers with entries the possible images of the next point. The closure tests at each level use $b_{s y}^{-1}s b_y$ for each stored orbit image $y$ and each generator $s$ from that level and all deeper levels, including inverses. If $s y$ is missing insert $s b_y$. Otherwise sift the resulting point fixer at deeper levels. Also sift the original input generators. There are at most the square of the degree many table entries. On closure the stored images are the actual orbits of the level generators, and the Schreier argument identifies the next group, proving correctness. Store lifts as straight-line programs when needed. Each element of the permutation image is decoded by its values on coordinate bases.

Canonicalize under $U$ as before. A projected target-prefix stabilizer $A\le H$ acts affinely on the next fiber $E/R$, using the unipotent translation space $R$ of §4. Indeed each $h\in A$ admits a unipotent correction returning the prefix, and the corrected map has linear part the original layer action of $h$. It preserves $R$ by conjugation. Its translation class is found by applying $h$ to the target prefix with zero in the next layer and canonicalizing. Independence of the correction modulo $R$ and the cocycle identity both follow from the induced action on $U$-orbits. The given prefix representative sends the source to a computable point of this fiber. For the unconditional bound, traverse its orbit of size at most $q^{b_*}$, and recover the stabilizer by Schreier elements. The new prefix representative and generators are in the original $H$.

For the conditional bound project $A$ to just the natural factors on the current word, denoting the projection by $\pi$. Compute generators for $K=\ker\pi$ by fixing successively the coordinate basis points of these factors in the permutation representation, compressing after each step. This uses polynomial time in the permutation degree even if $\pi A$ itself is much larger. On $K$ the translation map into $E/R$ is additive. Compute its image $T$, lifts and kernel by §2. The translation image is invariant, and the action modulo $T$ descends to $\pi A$, with affine translations read from any lifted generators.

This last group is faithfully encoded on the selected natural modules over $\mathbb F_p$, of total dimension at most $3a[F : \mathbb F_p]$. The layer $E$ is a quotient of their prime-field tensor product by the balancing relations for the tensor product over $F$. For dual legs use the trace pairing to pass from the $F$-linear dual to the prime-field dual. Thus $(E/R)/T$ is a quotient of precisely the required tensor word. All relations are available by linear algebra. The imported transporter applies with this smaller dimension. Lift each output word to $A$, correcting its discrepancy in $T$ with an element of $K$. The corrected stabilizer generators and the translation kernel in $K$ generate the exact stabilizer. Repeat for the remaining layers and lift through $U$ as in §8. The number of calls is polynomial and the prefactor is $p^{O(a[F : \mathbb F_p])}=q^{O(a)}$. The field constructions here can be deterministic by prime-field splitting in time polynomial in $p$ and the ordinary input size, absorbed in either bound. $\square$

## 10. A group consequence in the structure-constant model

Let $G$ be a finite class-at-most-two $p$-group with elementary abelian centre $Z$. Use the vector spaces

$$
             V=G/Z,\qquad W=[G,G]G^p\ \le Z.
$$

Indeed $[x^p,y]=[x,y]^p=1$, so $V$ is elementary abelian as well. Suppose the group is given by bases, lifts and commutator and power tables, together with flags on $V,W$. For two such groups with matching dimensions, the number of group isomorphisms respecting the flags, and a witness with full stabilizer generators in the nonempty case, are computable in deterministic polynomial time if every successive flag dimension $a_i\ge2$ satisfies

$$
                            a_i^2\log p=O(\log L)
$$

and at least one such dimension occurs. With only singleton blocks decision and counting are deterministic polynomial time for arbitrary $p$, and full output holds for polynomially bounded $p$. If the flags are obtained functorially from the groups, every isomorphism respects them, so the restriction to flag-preserving maps can be dropped. The statement uses the length of the structure constants, without listing the group elements.

**Proof.** For odd $p$ use the alternating commutator $\bigwedge^2 V\to W$ and the linear map $xZ\mapsto x^p$ together. Linearity follows from divisibility of $\binom p2$ by $p$. For $p=2$ the map $xZ\mapsto x^2$ is quadratic and its polarization is the commutator. Regard it as a vector of homogeneous quadratic polynomials including diagonal squares. The coefficients are recovered from basis values and pairwise polarizations even over $\mathbb F_2$.

In flag-adapted bases the tensor tuple is transported under the two parabolics of §7. The alternating map may be kept as a full skew tensor; the quadratic map uses $\operatorname{Sym}^2(V^*)\otimes W$. This quotient has the same filtration construction: take unordered pairs of homogeneous blocks from the decomposition of $V^*$ and one block of $W$. For a repeated block use its symmetric square, with the degree inherited from the tensor square. Upper unitriangular corrections still strictly raise filtration degree and each layer still uses at most three diagonal groups. Singleton factors act by monomials. Thus §§7–8 apply. As soon as some $a_i\ge2$ satisfies the given bound, $p$ itself is polynomially bounded. All diagonal groups, including the singleton ones, are then individually of polynomial order.

Each successful pair on $V,W$ lifts to exactly

$$
    p^{(\dim V)(\dim Z)}\,p^{(\dim W)(\dim Z-\dim W)}
                 |\mathrm{GL}_{\dim Z-\dim W}(p)|
$$

group isomorphisms. Extend the prescribed $W$-map arbitrarily to an isomorphism of the centres and choose independent central shifts of the lifted basis of $V$. These assignments preserve the commutator and power relations and are bijective on the centre and the quotient. The relations suffice since collecting words into ordered powers of the lifts with exponents below $p$ and a central element gives exactly the group order as an upper bound. Thus all lifts work and exhaust the possibilities. To generate the kernel of projection onto the $V,W$ actions, take elementary central shifts, maps of a complement of $W$ into $W$ acting by shears, and general linear generators on the complement. Together with arbitrary lifts of projected stabilizer generators they give the full stabilizer. $\square$

## Scope

The cost in Theorem A still depends on the largest remaining nonabelian group. It gives no general polynomial algorithm for an unrestricted classical group or for special-linear tensor isomorphism without flag or centralizer information. The exact counts and projected cosets above avoid any discrete-logarithm or root oracle on large unrestricted multiplicative groups.
