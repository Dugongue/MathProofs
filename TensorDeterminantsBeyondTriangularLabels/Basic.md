# Prescribing tensor determinants for a basic label algebra

**Theorem.** Fix a finite field $k=\mathbb F_q$ of characteristic $p$. Let $\Lambda\subseteq\operatorname{End}_k(V)$ be a unital algebra given by a basis and let $I$ be its Jacobson radical. Suppose $\Lambda/I$ is commutative. For any $k$-linear maps $A,B:V\to\operatorname{Hom}_k(X,Y)$ and any fixed label isomorphism $f_0$, one can compute the full set of simultaneous determinant triples of solutions of
$$
 h A(v)g^{-1}=B(f_0 t v),\qquad t\in\Lambda^\times
$$
in deterministic polynomial time. This is an informal proof. The algorithm does not need a tensor-isomorphism oracle or an explicit parameter in a large multiplicative coset.

There are no bounds on the field degrees in $\Lambda/I$ or on the nilpotence class of $I$. In particular the radical may be noncommutative and field units may act on it by conjugation. Over a finite field these algebras are called basic algebras. For example the permitted maps may be block upper triangular with the diagonal blocks restricted to arbitrary extension-field multipliers and **all** upper off-diagonal blocks free.

The proof combines two operations. Small-prime subgroups are stored by actual generators. Large-prime subgroups are stored by their weights and can be used to describe transporters without finding a point in the parameter coset. A change of the latter point can conjugate the former groups. Keeping the groups at both ends of the comparison lets us perform a correction on the target when its source coordinates depend on the unknown point.

## 1. Representation of the groups

Absorb $f_0$ into $B$, accounting for its determinant at the end. Write
$$
 D=\operatorname{End}_k(X)\times\operatorname{End}_k(Y),
 \quad M=\operatorname{Hom}_k(V,\operatorname{Hom}_k(X,Y)).
$$
Use the bimodule actions of the output on the left and the input on the right. For a label $f$ and $u=(g,h)\in D^\times$ let
$$
 L_{(f,u)} A(v)=h A(f^{-1}v)g^{-1}.
$$
This is a left group action, including for noncommuting labels.

Choose a semisimple section of $\Lambda/I$ by the separability construction in [Torus, Section 2](Torus.md). Thus $\Lambda^\times=P\rtimes (T_s\times T_l)$, where $P=1+I$, the smooth part $T_s$ contains the primary factors of the field units for primes at most a polynomial cutoff, and $T_l$ has only larger primes. Take one common cutoff larger than $q+2$, all original dimensions, all field degrees used by the local scalar calculations, the numbers of geometric vertices, and all module dimensions in those calculations. The tenth power of $q+2+\dim_k D+\dim_k M+\dim_k\Lambda+\dim_k V$ suffices for the parameter and multiplicity bounds here. The dimensions in recursive calls never increase. Auxiliary splitting extensions used solely for linear algebra do not impose a new cutoff.

Use [Descent, Section 1](Descent.md) for the large-prime character calculus, including extension of subgroup weights without increasing their Frobenius orbit degrees. Use [Smooth, Sections 1 and 2](Smooth.md) for prime-power digit coordinates on $T_s$. The smooth group $P\rtimes T_s$ has an explicit short subgroup chain. First use the successive prime indices of $T_s$. For $1+I$ then use the additive layers $I^j/I^{j+1}$ one $\mathbb F_p$-coordinate at a time. Each step is normal in its immediate predecessor. The collection and sifting proof in [Subgroups, Section 1](Subgroups.md) applies with these prime indices, now polynomially bounded. It uses only the quotient coordinates and matrix products. For example normalization of a nonzero pivot uses inversion modulo its prime index. Restricting to the kernel of the diagonal projection is just taking the corresponding tail. The same arguments apply to products with explicit elementary abelian groups. For a smooth cyclic image of polynomial bit length with bounded prime factors use the prime-power coordinates, including in the graph of a homomorphism. Lifted generators are tracked by words, compressed by sifting at every group update.

## 2. An interval in the residual filtration

A call starts with two residual bounds $N_{\rm bot}\subseteq N\subseteq M$ and ends when the upper bound has been reduced to $N_{\rm bot}$. At the root these are $0,M$. We store a subgroup $G$ of source corrections in $\Lambda^\times\times D^\times$ and a translate of it consisting of candidate comparisons. The following are the invariants.

* The kernel at label one is $R^\times$ for a unital algebra $R\subseteq D$. The unit components normalize $R$. Both bounds are $R$-bimodules invariant under $L_G$. We have $[R,A]\subseteq N$ and $L_g A-A\in N$ for $g\in G$.
* Write $\pi$ for projection of a pair to $T_l$. The group $G_s=G\cap\ker\pi$ is stored by its smooth labels, lifts of their generators and the algebra $R$. Write $H=\pi G$. A rational representation $\rho:T_l\to\Lambda^\times\times D^\times$ with $\pi\rho(t)=t$ lifts $H$ into $G$. In particular $G=G_s\rtimes\rho(H)$. Only the representation by weights is needed.
* The candidate translate has representatives $g(t)=g_0\rho(t)$, $t\in C=\tau H$. They satisfy $\pi g(t)=t$ and $L_{g(t)}^{-1}B-A\in N$. At each $t$ all candidates are $g(t)G_s$. There is a second copy of the explicit smooth group data at the target, describing
$$
 G_{s,B}=g(t)G_s g(t)^{-1}.
$$
It is independent of $t$ by normality. We also know the target bounds $L_{g(t)}N$ and $L_{g(t)}N_{\rm bot}$. An invariant subspace transported in this way is computable without choosing $t$. Expand the images of a basis by characters, group equal restricted weights and divide out one extending character per group, as in [Descent, Section 2.3](Descent.md). Character orthogonality gives the span and rational equations recover the subspace. The same rule gives conjugate algebras.

The initial data are the whole product group on both sides, $R=D$, $g_0=1$, $C=T_l$ and the standard large-prime label representation. The call returns precisely the comparisons for which the pulled-back discrepancy lies in $N_{\rm bot}$, or emptiness. This condition is a coset condition because the lower bound is invariant. At the end of the call the kernel algebra is the subalgebra of the initial $R$ defined by $[r,A]\subseteq N_{\rm bot}$, writing $[r,A]=rA-Ar$ and interpreting the inclusion as membership of this vector.

Normalize $\rho|_H$ on $R$ to centralize an invariant section of $S=R/J$, where $J=\operatorname{rad}R$. Use the lifting of inner actions and the constant correction formula of [Torus, Section 2.2](Torus.md), with the rational weight extensions of [Descent, Section 3](Descent.md). In detail the change on $H$ is division by a homomorphism into the section. Extend that homomorphism and the modified lift using their respective old weight spaces. Then the old representation times the inverse section extension times the inverse new lift is constant on $C$ because the old subgroup action commutes with the section extension. Absorb that constant into $g_0$. For the label component keep the original extension unchanged. The new representation still projects to $t$. The same procedure applies when twisting by central characters of $S$ below.

## 3. Taking a layer

Choose $N_{\rm bot}\subseteq N'\subsetneq N$ so that $Z=N/N'$ is simple for the two $R$ actions and the linear actions of $G$ together. First factor out $JN+NJ+N_{\rm bot}$, then take a simple quotient by the head construction of [Triangular, Section 2](Triangular.md). The algebra of the large-prime operators uses one field per orbit of weights. Both actions on $Z$ factor through $S$.

We will also use the following local description for an interval with $Z$ not necessarily simple but killed by $J$ on both sides. Write brackets for projection of $N$ to $Z$ and set
$$
 d(r)=[r A-A r],\qquad \Delta_g=[L_g A-A].
$$
For a simple layer $d(J)$ is all or zero since it is an invariant subbimodule. When it is all, every parameter survives. For the explicit groups the correction equations in $J$ are linear, as in [Triangular, Section 2](Triangular.md). For the symbolic representative use the surjective update of [Torus, Section 3.1](Torus.md) with only $\rho(H)$ and $R^\times$ acting. Indeed $A_0$ is the large-subgroup average of $A$, so $A-A_0\in N$ and replacing $A$ by $A_0$ does not change $d$ on $J$. An equivariant linear section $j$ of $d|_J$ gives units $u_A=1-j([A-A_0])$ and $u_B(t)=1-j([L_{g(t)}^{-1}B-A_0])$. The element $\rho(t)u_B(t)\rho(t)^{-1}$ is constant on $C$ by equivariance. Thus $g(t)u_B(t)^{-1}u_A$ has the required constant times representation form by conjugating the old lift by $u_A$. All expressions in brackets use any linear extension of the projection when expanding terms. The full smooth groups are updated as in Section 7.

If $d(J)=0$, take $a\in Z$ with $d(r)=r a-a r$ by separability. The exact action for the layer is
$$
 \widehat L_g z=U_g z+\eta_g,\quad
 U_g=L_g|_Z,\quad \eta_g=\Delta_g-(U_g a-a).
$$
The comparison at $g(t)y$, $y\in G_s$, is
$$
 \widehat L_y a=b(t),\qquad b(t)=a+[L_{g(t)}^{-1}B-A].
$$
The translations commute with $S$, form a cocycle and vanish on $R^\times$ by the derivation identity, exactly as in [Triangular, Section 2](Triangular.md). Modify $a$ by a central vector to make $\eta_{\rho(H)}=0$, possible by averaging over this prime-to-characteristic subgroup. Equivalently project an implementer for the averaged $A_0$ to the fixed space and add $[A-A_0]$. Thus $b(th)=U_{\rho(h)}^{-1}b(t)$.

## 4. Dividing a permuted layer into blocks

Write $S=\prod_i M_{n_i}(K_i)$ over $k$. The nonzero rational summands $e_i Z e_j$ form a transitive permutation set. The large subgroup fixes every such summand. The smooth image is a $p$-group by an abelian group, so the primitive quotient bound in [Subgroups, Section 2](Subgroups.md) applies. That proof uses only abelianness of the quotient above the normal $p$-group. If there is more than one summand, take a maximal proper invariant equivalence relation with $b_0$ classes. The primitive quotient has order at most $b_0^2$.

Branch by the image of the comparison on these classes. The target classes are the images under $g(t)$, independent of $t$, since $\rho(H)$ fixes every summand. In a branch multiply $g(t)$ on the right by a fixed smooth lift $w$ of the selected permutation, replacing $\rho$ by $w^{-1}\rho w$ and $g_0$ by $g_0w$. Constrain $G$ to the kernel of the action on classes. It includes this conjugated large lift on $H$. On the target restrict the explicit group to the kernel on the corresponding target classes, by its induced permutation action. This is precisely the conjugate group because the old smooth groups were conjugate and the class systems correspond.

Process the classes successively. Use the preimages in $N$ of the sums of the unprocessed classes as intermediate lower bounds. They are invariant under the restricted group and are bimodules. Thus a recursive call reducing from one such bound to the next has dimension $\dim Z/b_0$. Its stabilizer continues to preserve all later bounds. The target preimages are known as well. This recursion uses the original $A,B$ at every depth and never requires explicitly pulling back an unknown large parameter.

Take the union over successful branches. The condition after the entire layer is one coset. Each nonempty branch has the **same** large projection as the union. Indeed its source subgroup is the full updated stabilizer intersected with the kernel of the class permutation, of index with no prime beyond the cutoff. Its projection to the large group therefore cannot shrink. Retain any one successful symbolic base and lift. To obtain both full smooth groups use Section 7. This avoids taking differences of representatives at unknown parameters.

## 5. One rational pair and the scalar action

We now have $Z=e_i Z e_j$. Write $H_s$ for the smooth labels of $G_s$, and $P_s=H_s\cap P$. The following details address how to obtain a common field of scalars **before** attempting to eliminate the translations.

Let $H_0\le H_s$ be the kernel of the permutations of the embeddings of the two incident centers. The quotient $H_0/P_0$ embeds in the smooth diagonal part. The index $[H_s:H_0]$ is polynomial and $H_s/H_0$ is abelian, generated by at most two elements, since it embeds into a product of two cyclic Galois groups. Put $P_0=P_s\cap H_0$. The labels of the entire group $G$ modulo $P_0$ are abelian. Indeed they have abelian diagonal image and abelian action on the two centers, and the large subgroup fixes the centers by its order. Hence every commutator of labels lies in $P_0$.

As in [Triangular, Section 4.1](Triangular.md), adjust each lift over $H_0$ by $R^\times$ to remove its inner actions on the incident factors of $S$. Write $L_x$ for the resulting linear action on $Z$ and
$$
 C_0=\operatorname{Ad}(Z(S)^\times)|_Z
$$
for the ambiguity, where $Z(S)$ denotes the center. This group is a quotient of at most two multiplicative groups of finite fields. It commutes with all adjusted actions, and is normalized by all lifts. Modulo $C_0$ the action over $P_0$ is trivial. Indeed the group of adjusted actions over $P_0$ is a central extension of a $p$-group by $C_0$, so has a unique Sylow $p$-subgroup. Its nonzero fixed space is stable under both sides and all lifts, including the large lifts since they normalize $P_0$. Simplicity proves the claim. For a generator of $P_0$ one can therefore realize the identity linear action by an explicit correction. To implement an element $L\in C_0$ solve $c_i z=(Lz)c_j$ on a basis, with $c_i,c_j$ in the centers and a single variable if $i=j$. Every nonzero solution has both entries invertible. Use identity elsewhere and lift through the section.

### 5.1 Commutation and the small obstruction

Denote the normalized large action on $Z$ by $Y_h=U_{\rho(h)}$. It is a bimodule map. The commutator of $Y_h$ with any $L_x$ for $x\in H_0$ belongs to $C_0$ because their label commutator belongs to $P_0$. This commutator is central for the two maps and killed by the orders of both maps modulo $C_0$. These orders are coprime, so the maps commute.

Apply the commutator argument of [Triangular, Section 4.2](Triangular.md) to $H_0/P_0$, now of possibly large smooth exponent. On one geometric pair the commutator is scalar. Lifts of distinct radical cosets of its pairing are independent eigenmatrices, giving index at most $(\dim_k Z)^2$. Triviality propagates to all geometric pairs under Frobenius and the original lifts, since the adjusted conjugates differ only by $C_0$ and the pairs form one joint orbit. Obtain $H_1\subseteq H_0$ containing $P_0$ whose adjusted actions commute with all adjusted actions over $H_0$. The radical is computed by tracing the polynomial-size commutator image as in that argument.

Here one cannot bound the size of the smooth part of $C_0$ by a polynomial. Instead put $D_0=H_s/H_0$. For a chosen lift $V_d$ of $d\in D_0$, consider
$$
 z_x(d)=V_d L_x V_d^{-1} L_x^{-1}\in C_0,\qquad x\in H_1.
$$
It depends only on $d$ because $L_x$ commutes with the original lifts over $H_0$ as well. The conjugation action on $C_0$ also factors through $D_0$. Thus $z_x$ is a one-cocycle. Correcting $L_x$ by $C_0$ changes it by a coboundary. The resulting class is a homomorphism of $H_1/P_0$ into the first cohomology group.

Here is an explicit polynomial bound and calculation. A cocycle is specified by its values on at most two generators. The abelian group of cocycles is a subgroup of $C_0^2$ and has at most four generators. Cohomology is killed by $|D_0|$, as is seen by summing the cocycle law over $D_0$ in additive notation. Therefore the class image has order at most $|D_0|^4$. To test the zero class for a word, solve for a central correction making its linear action commute with all the $V_d$. It suffices to work in the smooth part of $C_0$. In fact if $r$ is the smooth order of $x$ then $L_x^r\in C_0$. Project $L_x$ to its smooth component using a matrix order bound with an exponent congruent to one modulo $r$ and modulo the smooth part of the bound, and zero modulo its remaining part. This changes the map by a power of $L_x^r$, implemented by the center solve above. Now all values of the cocycle are smooth since the maps differ from their conjugates by commuting central elements. A solution in $C_0$ projects to a smooth solution. The smooth images of the two center fields are effective by digit logarithms. More explicitly, for any smooth element of $C_0$ take a preimage by the center solve and project to the smooth part. The kernel on the two smooth field groups can be found by their scalar action on each geometric pair, using smooth logarithms in a compositum of the two fields. Ordinary linear congruences then test the coboundary equations and give corrections.

Trace this bounded class image using the zero-class test on quotients of words. The kernel $K\supseteq P_0$ has polynomial index in $H_s$. Its generators now have adjusted lifts whose linear actions commute with both sides, the smooth lifts and the large lifts. Hence these actions are scalars $\lambda_x$ in the finite field $F$ commuting with all combined operators on the simple $Z$. Compute $F$ by linear equations. The $\lambda_x$ have smooth order. Use identity linear lifts for the generators of $P_0$.

### 5.2 Making the large action scalar

It remains to make $Y_h$ commute with the smooth lifts outside $H_0$. As above,
$$
 V_d Y_h V_d^{-1}Y_h^{-1}\in C_0.
$$
It depends only on $d$. For fixed $h$ these values form a cocycle, now of large-prime order since the two conjugate maps commute and have large-prime order. For each $d$ the values are characters of $h$ on each geometric pair. Multiply $Y_h$ by the following central correction
$$
 c(h)=\left(\prod_{d\in D_0}V_dY_hV_d^{-1}Y_h^{-1}\right)^{1/|D_0|},
$$
where the exponent is interpreted modulo the exponent of $T_l$. The corrected map is the multiplicative average of the conjugates of $Y_h$, so commutes with the smooth lifts. It also commutes with the old large action. Thus it is multiplication by $\psi(h)\in F^\times$.

To implement this change at the group level, the character of each central ratio on each geometric pair is read from the products of the two weight decompositions. Multiply the exponent rows, in additive notation by summing them, then use the inverse power shown above. No expanded product of many weight sums is required. On the graph of incident geometric vertices solve for vertex characters with the indicated ratios on the edges. Propagate along trees with one trivial choice per component. The cycle equations hold identically because each $c(h)$ belongs to the image of the center. Make this assignment Frobenius equivariant by averaging its Frobenius conjugates in the character group. A valid averaging length is the least common multiple of the two incident center degrees. After this many steps the vertex and edge indices return, and the original tree characters also return because they are products of edge characters. The length has only small prime divisors. This gives a homomorphism $H\to Z(S)^\times$ implementing $c$, extended to $T_l$ by the weight rule of [Descent](Descent.md). Lift through the invariant section and apply the constant correction procedure in Section 2. These modifications do not affect the affine actions of the kernel, the smooth group, or the field of common endomorphisms. Take the large-invariant choice of the implementer in Section 3 **after** normalization.

The resulting scalar character $\psi$ extends to $T_l$ with values in $F^\times$. We can further require its image to lie in $L^\times$, where $L$ is the prime-field subfield generated by the scalar images of $H$ and the smooth generators of $K$. Indeed start with an extension to $F^\times$ by the weight rule. Project to the primary components for primes dividing $|L|-1$ by gcd saturation and Chinese remaindering. For every large prime dividing $|L|-1$ the valuation of $|F|-1$ equals that of $|L|-1$ by the degree bound. This projection thus keeps the original restriction and lands in $L^\times$. We use this extension only for writing $b(t)=\psi(t)^{-1}b$ with $b$ constant and computable.

## 6. Removing the translations on the single pair

For $P_0$ use lifts whose linear action on $Z$ is the identity. The translation of such a lift is independent of the choice since any two differ by a kernel unit with identity linear action. It is a homomorphism on $P_0$ with image an explicit additive group $W\subseteq Z^S$, where $Z^S$ denotes the central vectors. Compute the image, kernel and preimages by the graph calculation in Section 1. Normality of $P_0$ and conjugation of translations show that $W$ is preserved by every linear action here. It is a vector space over the field generated over $\mathbb F_p$ by the multipliers $\lambda_x$ and $\psi(H)$.

We may assume the adjusted generators above $K$ have zero translation, while the large lifts still have zero translation. To see this, take the discrepancy cocycle on $Z^S/W$. Kernel units contribute zero, and $P_0$ has trivial linear action on central vectors with translation in $W$. Thus for the subgroup generated by $K$ and $\rho(H)$ the cocycle factors through an abelian group of order prime to $p$, since $K/P_0$ embeds into the smooth diagonal part. It can be killed by changing $a$ by a central vector on this quotient. The change can be taken fixed by the large action since the discrepancy there already vanishes. Lift the change to a large-invariant vector in $Z^S$ using averaging over $H$. These are linear equations over $\mathbb F_p$ on the smooth generators and the large fixed subspace. Now remove the actual translations over $K$ by explicit $P_0$ corrections. The corrected words together with $P_0$ still cover $K$, since only their images modulo $P_0$ are needed. Use the updated $b(t)$ below.

Choose a smooth transversal lift $w$ for $K$ in $H_s$, with affine action $U_w z+\eta_w$. Then
$$
 \widehat L_w^{-1} b(t)=\psi(t)^{-1} U_w^{-1} b - U_w^{-1}\eta_w.
$$
Here every smooth linear action commutes with $F$ by construction. If $\psi(H)$ is trivial, use the trivial extension and put the whole right hand side into $b_w$. Otherwise $\eta_w\in W$. Indeed on $Z^S/W$ the discrepancy factors through the labels modulo $P_0$, which commute. It vanishes on the large subgroup, hence its value at $w$ is fixed by all $\psi(h)$. For any nonidentity $\psi(h)$ the map $\psi(h)-1$ is invertible on the central space and on $W$, hence also on their quotient. Correct $w$ by a translation and take $b_w=U_w^{-1}b$.

Let $v$ be a word in the corrected generators over $K$, acting by $\lambda\in F^\times$ and with translation zero. Its products with $P_0$ range over the whole corresponding parameter fiber modulo $P_0$. Using a further kernel unit with image $s\in S^\times$, the test for this branch is therefore
$$
 s a s^{-1}=x b_w+z,\qquad
 x=\lambda^{-1}\psi(t)^{-1},\quad z\in W. \tag{1}
$$
Use the generators with their scalar values on the word group. Equivalently work in a product of cyclic exponent coordinates of orders the least common multiples of the respective orders modulo $P_0$ and the scalar orders. These coordinates surject onto $K/P_0$, which is abelian. Different descriptions of a given parameter modulo $P_0$ give the same feasibility because the permitted corrections include every $P_0$ lift and every kernel unit.

The hypotheses of [the affine scalar lemma](Affine.md) hold. If the central space is nonzero, the bimodule it generates is the whole $Z$ by simplicity. For the full scalar range the scalar field there contains the allowed coset by the choice of extension of $\psi$. The lemma decides (1) and returns the surviving scalar coset. Pull back by the smooth coordinates and the large characters using its Section 4. The coprime parts separate. If there is a solution, fix one surviving smooth word $v$ on this branch, leaving the entire surviving large coset on the branch. Apply the same lemma with this word fixed. Its subfield normalization allows the new scalar range to be a coset outside the subfield it generates by ratios.

For precision about this last normalization, let $x(t)=\lambda^{-1}\psi(t)^{-1}$ on the selected coset $C'$, and let $C_1$ be the subgroup of its ratios. The conclusion in original coordinates is
$$
 a+\alpha\ \sim\ x(t)b_w + x(t)y^{-1}\beta,\qquad
 \alpha,\beta\in W,\quad x(t)/y\in\mathbb F_p[C_1]^\times . \tag{2}
$$
Here $y$ is explicit, $\sim$ means conjugacy by $S^\times$, and the displayed right correction is in $W$. We can always take $y=1$ for a range already in that subfield. In the general normalization we choose $y$ in the larger field $\mathbb F_p[\lambda_x,\psi(H)]$, by solving the same linear equation inside it, since a solution there exists. Consequently $y^{-1}\beta\in W$ as well. Formula (2) is required only for the passing large coset.

### 6.1 Realizing the moving correction

The source translation by $\alpha$ is explicit. For the right side of (2), write $r(t)=g(t) w v$. The correction in target coordinates is
$$
 L_{r(t)}\bigl(x(t)y^{-1}\beta\bigr)
$$
on the quotient $Z_B=L_{g(t)}N/L_{g(t)}N'$. This is constant on $C'$ by substitution of $th$ for $t$ and cancellation of the character $\psi(h)$. Evaluate the constant by the weight rule. This expression uses the induced map between the two quotients and hence only linear actions on their differences.

There is a target lift giving exactly this translation. In fact conjugating the source $P_0$ and its identity-linear lifts by $r(t)$ gives precisely the analogous group at the target. The conditions defining $P_0$ are the kernel of the diagonal label map and the kernel of the center permutation on the incident factors. Both are carried to their target counterparts under conjugation. The identity-linear condition is preserved too. For such a lift $u$ its translation is $[L_u A-A]$, independent of the choice of $a$. Replacing $A$ by $L_{r(t)}^{-1}B$ leaves this translation unchanged since the difference belongs to $N$ and $u$ acts identically on $Z$. This proves the conjugation assertion for translations. Use the explicit old target group to find the desired lift $u_B$ by linear correction of the inner actions and the additive preimage procedure. Its computation does not need $t$.

For each $t\in C'$ the remaining task is now the exact comparison (2). Use the local split and descent step of [Descent, Section 3](Descent.md) with action by the character of $t$ in $x(t)$ and fixed vectors $a+\alpha$ and $\lambda^{-1}(b_w+y^{-1}\beta)$. It returns a section unit $s_0\delta(t)$ with $\delta$ a rational representation of $T_l$. Take a section invariant and fixed pointwise under the large lift conjugated by the smooth word and the source translation as appropriate. More explicitly, if $u_A$ acts by $+\alpha$, a new base is
$$
 u_B^{-1} g(t) w v\, s_0\delta(t)\,u_A. \tag{3}
$$
In this order lift $s_0,\delta$ through the old section conjugated by $(wv)^{-1}$. That is, take the unique element of that conjugate subalgebra reducing to the given element of $S$ under the original quotient map. The conjugated section is fixed pointwise by $(wv)^{-1}\rho(H)(wv)$. Hence on the new large subgroup the product of this conjugated representation and $\delta$ is a representation. Conjugate that product by $u_A^{-1}$, extend by weights keeping its label extension as before under the same conjugations, and divide (3) on the right by this new extension. The quotient is constant on $C'$ by substitution, so the base has the required explicit form. The signs in (3) follow by pulling $B$ back first through the target translation $+\ L_{r(t)}(x(t)y^{-1}\beta)$ and applying the source translation $+\alpha$ to $a$ before the section unit. Equation (2) is exactly the equality of the two resulting quotient vectors.

A nonempty branch supplies the entire large projection of the solution set. Indeed the branch fixes the coset in the smooth diagonal and in the center permutations, or even the smooth class modulo $P_0$ after choosing $v$. These are restrictions of index supported on small primes. More explicitly, the label projection modulo $P_0$ is abelian, and its subgroup coming from $\rho(H)$ is the large-primary part. Thus the smooth class is independent of $t$. The solution coset in this quotient is a product of its primary cosets. The chosen smooth word cannot discard a feasible large projection. This also shows why any successful representative in the block recursion suffices once the full smooth groups are restored.

## 7. Computing the two full smooth groups

For clarity we first give a separate implementation when the entire parameter group is explicit and smooth. This is needed even for the symbolic procedure. It does not call the symbolic algorithm recursively.

**Explicit interval solver.** Use the same filtration, with $H=1$ and a single actual comparison representative. In a comparison subcall absorb this representative by pulling back the target. Output a representative and generators above the smooth label projection of the stabilizer, with its kernel algebra. For $d(J)=Z$ lift generators and a representative by the linear equations in Section 3. In the block recursion combine the explicit successful cosets by retaining any representative, and generating the stabilizer by the returned subgroups and the differences from the retained representative. No target subgroup is needed in this solver. At a single pair, Section 5.1 gives the scalar lifts in $F^\times$ by commutation with the smooth action alone. Section 5.2 is absent. Section 6 now has only smooth scalar constraints.

Here are details ensuring one gets the **whole** stabilizer in the explicit solver. For each transversal choice $w$ the admissible parameters modulo $P_0$ form a computed coset, by projecting the scalar constraints on generator words to $K/P_0$. We can choose actual representatives and subgroup generators in these coordinates by Smith form. For a specified successful word solve for one shift by the fixed-scalar test of [Affine, Section 2](Affine.md), lift the translation using $P_0$, and solve the fixed conjugacy equation for the section unit. This realizes a representative at that projected value. For the representatives of the projected coset and their products with its subgroup generators retain such lifts. Do this on each passing transversal choice. Relative differences give generators above the entire projected source stabilizer modulo $P_0$, by the coset property.

At the identity projection modulo $P_0$, the missing stabilizer consists of lifts over $P_0$ and the kernel units satisfying the source comparison on the layer. Use identity-linear lifts of $P_0$. Their translations form the group $W$. Test $s a s^{-1}=a-z$ for $z\in W$. If the central space vanishes only $z=0$ is needed. Otherwise the joint eigenvalue procedure of the affine lemma lists every possible $z$, with at most the square of the incident matrix size many. Include a lift for each successful $z$ with the required section correction, the generators of the translation kernel with zero translations, and the units of the new right algebra. This generates the complete kernel of the projected stabilizer, as any two preimages of the same shift differ by the zero-shift and unit choices. Thus the explicit solver is independent of any access to the target smooth group.

The recursion has the cost bound of [Subgroups, Section 2](Subgroups.md). Within an interval the decreases of the residual dimension sum to its length $\dim N-\dim N_{\rm bot}$. A divided layer of dimension $z$ makes at most $b_0^3$ calls of length $z/b_0$. Their fourth powers sum to at most $z^4/2$. All groups are compressed against the original ambient chain. Each local operation has polynomial cost in the initial input size, including the cyclic call from the affine lemma, which never calls this interval solver. The total work of the explicit solver is polynomial.

**Returning to the symbolic algorithm.** For a passing layer with old smooth groups $G_s,G_{s,B}$, take
$$
 G_s'=\{y\in G_s:L_y A-A\in N'\},\qquad
 G_{s,B}'=\{y\in G_{s,B}:L_y B-B\in N'_B\}.
$$
Here $N'_B=L_{g(t)}N'$ is independent of $t$ and unaffected by smooth choices. Compute the two groups by independent calls of the explicit interval solver on the source and target self-comparisons between the old upper bounds and these new lower bounds. The requirements at the target follow by conjugacy, since the difference between $B$ and the image of $A$ belongs to the old target upper bound. In particular the target commutator condition holds because that bound is a bimodule. The target group computed in this way is conjugate to the updated source group by any passing representative. To see this, transport the membership tests using that the discrepancy for such a representative is in $N'_B$, and both groups preserve the corresponding lower bounds.

The new source kernel algebra is $\{r\in R:[rA-Ar]=0\}$ on the layer, using brackets for its quotient. The old subgroup preserving $A$ modulo $N'$ normalizes this algebra by the commutator condition. The new symbolic base supplies the large lifts on the entire surviving large subgroup by comparing its values at $t$ and $th$. These lifts and the recomputed smooth kernel generate the updated group by projection. The new bounds and representatives thus restore every invariant of Section 2. The symbolic recursion has the same fourth-power bound, with polynomial-cost explicit solver calls as local operations. There is no recursion from an explicit solver back to a symbolic interval.

## 8. Determinant calculation and raw applications

At the root with final residual space zero, the translated group consists of exactly the transporters. In each of the three original modes the determinant of the representation $\rho(t)$ is one by coprimality with $q-1$. Take the determinant triple of $g_0$ and multiply by the subgroup generated by the smooth generator lifts and the determinant image of $R^\times$. This last image is computed from simple multiplicities on radical layers and field norms as in [Descent, Section 4](Descent.md). Restore the fixed preliminary label determinant. This proves the theorem.

If a construction produces polynomially many possible matches of equal-dimensional label subspaces covering all transporters, compute the algebra preserving these subspaces by linear equations. For a given match, if an invertible label map exists then its space of linear solutions is that map times the source algebra. The regular-module generator procedure of [Descent, Section 2.3](Descent.md) therefore finds an invertible map or certifies its absence, testing multiplicities and invertibility. The theorem applies if all actual transporters are covered by candidates with commutative semisimple quotient. One can also use the intrinsic multiplicity construction of [Application.md](Application.md) to mark such a configuration while permitting arbitrary extra data.

For example take a flag with successive quotients $V_i=E_i^2$ for arbitrarily large extension fields $E_i/k$. In each quotient $E_i\oplus E_i$ mark both summands, the graph of the identity, and the graph of multiplication by a field generator. Mark these as preimages between successive flag spaces. For degrees greater than one the four marks are distinct. Endomorphisms preserving the marked flag induce a common scalar multiplication by an element of $E_i$ on the two summands of each quotient, since the commutant of multiplication by a field generator on the regular field is the field itself. The strict upper blocks are arbitrary. The diagonal quotient is thus a product of the fields and the full ideal of strict upper blocks is the radical. For repeated-summand marking use all distinct nonzero proper spaces in this list with distinct prescribed multiplicities as in the cited construction. This supplies raw instances with both unbounded field degrees and long noncommutative upper block filtrations. It does not supply an equivalent marking procedure for every tensor.
