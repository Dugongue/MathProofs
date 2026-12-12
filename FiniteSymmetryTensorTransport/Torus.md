# Alternating forms and a missing sign in determinant inference

All results here are informal. Work over a fixed finite field $k=\mathbb F_q$, with $m=q-1$. We use ordinary tensor isomorphism (TI) for decision and, where indicated, for polynomially many additional queries. Matrices act naturally on the spaces indicated. Replacing a mode by its dual inverts its determinant.

There are two results.

1. In the truncated word algebra one can read additional determinant characters using transported pairings. For a self-dual simple constituent this fixes the entire determinant if it has an alternating pairing, if its adjoint involution acts nontrivially on the endomorphism field, or if that field has even degree. In the other self-dual case only a sign can remain. The construction also permits pairings with a one-dimensional multiplier, which occur when no scalar-valued pairing is invariant.
2. For every odd $q$ there are growing concise tensors on which even **all** the determinant tensor-product and duality equations on the available subquotients, together with the exact joint small-factor profile, admit a spurious sign. The size threshold may be any number smaller than $2n$ for the family in Section 5, whose modes have dimension $2n+2$. The pairing computation gives the true answers. The spurious solution is constructed from an actual group action, yet it is not a determinant tuple of any actual solution.

The second assertion concerns a specific system of linear determinant inferences. It places no limit on the use of the input entries, on arbitrary TI queries or on the general reduction question.

## 1. Setup and the baseline system

For clarity here are the algebraic conventions needed in the proof. Use a tensor on three spaces and unknown matrices $X_i$ and $Y_i=X_i^{-\mathsf T}$ on the natural and dual spaces. With natural coordinates on the three tensor factors, include the equations
$$
 X_i Y_i^{\mathsf T}=Y_i^{\mathsf T}X_i=I,\qquad
 (X_i\otimes X_j\otimes 1)A=(1\otimes1\otimes Y_l^{\mathsf T})B
$$
in every ordering of the three positions. Include also the equations for the reverse arrow with inverse variables substituted. For fixed $d\ge2$ take their span in polynomials of degree at most $d$, adding the field equations when $d\ge q$. Close the space under multiplying by variables whenever the resulting degree is at most $d$, including multiplication after cancellation. Write $J_{AB}$ for the result.

Write $\rho$ for the direct sum of the word matrices, the tensor products for all words of length at most $d$ in the six spaces, including the trivial word $k$. Define
$$
 M_{AB}=\{\lambda(\rho):\lambda\text{ linear on the truncated polynomial space and zero on }J_{AB}\},
 \qquad R=M_{AA}.
$$
For background on truncated categories see [Derksen](https://arxiv.org/abs/1012.2081). We record why the needed properties hold. Substituting products of two arrows in any generating equation gives an element of $J_{BC}\otimes P_d+P_d\otimes J_{AB}$, where $P_d$ is the degree bound. Inverse equations telescope, and the tensor equations telescope by first using the two forward factors of the outer arrow and then the remaining inverse factor of the inner one. Field equations use Frobenius additivity. For a consequence of lower degree $e$ the substituted expression lies in $P_e\otimes P_e$. Its membership in the preceding sum is then membership in the corresponding sum using the two intersections with $P_e$, by restricting the tensor product of quotient maps. This proves preservation under all allowed multiplication steps. Applying functionals gives $M_{BC}M_{AB}\subseteq M_{AC}$.

Thus $R$ is a unital algebra, and transpose with interchange of dual letters defines its involution $*$. For any genuine comparison $g$ we have $M_{AB}=\rho(g)R$ by composition both ways. We can use a TI query first and henceforth assume ordinary isomorphism. Find an invertible generator $P$ of this right module by finite algebra algorithms in fixed characteristic, as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). Explicitly, for $I=\operatorname{rad}R$ write
$$
 R/I=\prod_j\operatorname{Mat}_{t_j}(E_j).
$$
In $M_{AB}/M_{AB}I$ take a basis $u_1,\ldots,u_{t_j}$ over $E_j$ on the part cut out on the right by $e_{11}$ of the indicated factor. Then $\sum_i u_i e_{1i}$ generates that factor. Sum across factors and lift. The result generates by nilpotence, hence is invertible by $M_{AB}=\rho(g)R$.

For each genuine $g$ write $\rho(g)=Pr$, $r\in R^\times$. The latent coordinate $z_j$ is the logarithm in $k^\times$ of the norm of the determinant of $r_j$ over $E_j$. For an $R$-subquotient $U$ of a word, use the target subquotient obtained by applying $P$ to its defining spaces. It is also the target under any genuine $g$, since $r$ preserves these spaces. With chosen source and target bases the log determinant is
$$
 y_U=c_U+v_U z,
$$
where $c_U$ is the log determinant of the induced $P$ and $v_U$ the composition multiplicity row of $U$. This follows by determinant multiplication along a composition series. The multiplicities are computable by radical layers and matrix units. Use the laws
$$
 y_k=0,\qquad y_{U^*}=-y_U,\qquad
 y_{U\otimes V}=(\dim V)y_U+(\dim U)y_V
$$
with the corresponding unit, dual and tensor bases, including all available subquotients one wishes to use. By available tensor products we mean those in the length bound with the natural tensor subquotient structures. Their defining spaces are stable because the action of $R$ on the concatenation belongs to the tensor product of the restricted operator spaces. Indeed any linear relation on entries on one side lies in $J_{AA}$ at degree at most the word length there. Multiplying by an entry on the other side stays within the bound, proving the claim by annihilators. The same argument gives the compatible target spaces.

For the baseline system one may supply the exact joint set of $z_j$ on factors $t_j\le b$. The obstruction below holds even if one has this information for free. For $b=O(\log N)$ with $N$ input size, it can also be read with a TI oracle. Here are details to specify the algorithmic scope. Force the word maps by tensor product and evaluation pairings. Embedding $R$ as its columns in a direct sum of copies of the word space, with $PR$ as the target, forces on $R$ the operation of left multiplication by $r$, using $P$ as target identification. Taking the first column of a chosen factor is a quotient map forcing $r_j$ on $E_j^{t_j}$. Impose successive exterior powers by wedge maps over the pinned field $E_j$, then the field norm on the last line by a multiplication chain. The dimension cost is $O([E_j : k]2^{t_j})$ per exterior ladder. Marking a vector prescribes a value. These are polynomial-size systems of arrows and bilinear maps. Bundle spaces into a direct sum with pinned coordinate algebra acting by summand projections, adding one slot for each occurrence of a space and linking it by the identity to its original slot. One block linear map gives all the links, one gives the unary maps and one bilinear map on occurrence slots gives the binary maps. A pinned space uses a first vector and a forward shift. Thus a fixed number of tensors suffices and the compiler of [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies. Find a base profile one coordinate at a time with the prefix prescribed. For self-comparisons take $P=I$ and in each successive coordinate kernel complete every feasible next value. The resulting profiles generate the self image by the subgroup chain. Translate by the base. This uses polynomially many queries and reads the simultaneous small profile.

## 2. Transporting a form by the two-letter action

Take an $R$-subquotient $U$ of a word of length $e$ with $2e\le d$. Put $Q=U\otimes U$ in the doubled word. Let $L$ be a one-dimensional subquotient of any available word, allowing the empty word. Find an $R$-linear map
$$
 B_A:Q\longrightarrow L .
$$
Alternation or symmetry may be imposed by linear equations. Simplicity for $R$ need not imply irreducibility under the genuine automorphism group. For all forms in this section retain only those passing the ordinary matrix nonsingularity test.

**Transport rule.** Compute
$$
 B_B=P_L B_A P_Q^{-1}.
$$
Although $P_Q$ need not equal $P_U\otimes P_U$, every genuine transporter satisfies
$$
 B_B(g_U u,g_U v)=g_L B_A(u,v).
 \tag{1}
$$
In fact $g_Q=P_Q r_Q$ and $B_A r_Q=r_L B_A$, while $g_Q=g_U\otimes g_U$ by the genuine tensor action. This proves (1) and in particular transports the type and nonsingularity of the form. All calculations use ordinary linear algebra over the base field.

In dimension $2a$ a nonsingular alternating form therefore gives
$$
 \det g_U=\frac{\operatorname{Pf}(B_A)}{\operatorname{Pf}(B_B)}
                (g_L)^a . \tag{2}
$$
The line multiplier is in the chosen bases. The formula follows from the alternating determinant law $\operatorname{Pf}(D^{\mathsf T}BD)=\det(D)\operatorname{Pf}(B)$, which follows by alternating elimination or the universal integer polynomial identity. Alternating elimination also computes the Pfaffian in polynomial time. For a symmetric nonsingular form in dimension $u$ the corresponding law is
$$
 (\det g_U)^2=\frac{\det B_A}{\det B_B}(g_L)^u. \tag{3}
$$
These are linear relations in the log coordinates. In particular (3) determines every odd-primary component given $g_L$. All line multipliers are available in the joint small profile. The target form in these formulas must use the double-word block of $P$.

For clarity about deterministic discovery, one always has the option of taking a basis of the space of candidate pairings and checking each basis member for nonsingularity. More can be done when $U$ is simple and $L$ is trivial, as shown next. No claim about deterministic search for arbitrary nonsingular members of matrix spaces is used here.

## 3. The automatic self-dual case

Let $U$ be simple, with the length condition of Section 2. Its dual is defined by transpose and the involution of $R$. Self-duality means that some nonzero $k$-bilinear form $H$ satisfies
$$
 H(xu,v)=H(u,x^*v)\qquad(x\in R).
 \tag{4}
$$
This condition is a linear system. Every nonzero solution is nonsingular since its left radical is an $R$-submodule.

Every such $H$ gives the form of Section 2 with $L=k$ trivial. Here is the degree check. On the word of length $e$ the two formal matrices $X$ and $X^*$ of the word and its inverse substitution satisfy $X^*X=1$ modulo $J_{AA}$, by telescoping the inverse equations with degree at most $2e$. Each linear relation valid on the entries of the corresponding blocks of $R$ is a member of $J_{AA}$ of degree at most $e$. Indeed the defining functionals run through the entire annihilator. Consequently the stability of the two spaces defining $U$, and (4), hold for these formal matrices modulo $J_{AA}$ at degree at most $e$. A basis adapted to the subquotient thus gives $X_U^*X_U=1$ modulo $J_{AA}$ as well, since the omitted off-block products contain such linear relations multiplied by entries of degree at most $e$. Apply (4) to obtain
$$
 H(X_U u,X_U v)=H(u,v)\pmod{J_{AA}} .
$$
Applying a defining functional gives $H r_Q=r_k H$ for all $r\in R$, exactly the required intertwining statement. This reasoning uses both word lengths. Invariance only on actual automorphisms would not justify application of an arbitrary functional.

In characteristic two (3) with multiplier one determines the determinant whenever we have a symmetric form. A symmetric solution exists in the absence of a nonzero alternating one, since a nonsymmetric solution added to its transpose is a nonzero alternating solution in this characteristic. In odd characteristic take the symmetric and alternating parts. A nonzero alternating solution gives (2). Suppose now that all solutions are symmetric, and fix one $H$.

Write $E=\operatorname{End}_R(U)$, a finite field. For any $\lambda\in E$ the form $H(\lambda u,v)$ still satisfies (4). Since every such form is symmetric, $H(\lambda u,v)=H(u,\lambda v)$. In particular a nontrivial adjoint automorphism on $E$ could not occur in this remaining case. Regard $U$ as an $E$-space. The trace pairing gives a unique nonsingular symmetric $E$-bilinear form $\widetilde H$ such that
$$
 \operatorname{Tr}_{E/k}(\lambda\widetilde H(u,v))=H(\lambda u,v)\qquad(\lambda\in E).
$$
Transport the target $E$-action by $P_U$. Every actual $g_U=P_U r_U$ is $E$-linear in these identifications, since $r_U$ commutes with $E$. Thus the transported target $k$-form of Section 2 is also balanced over $E$ and lifts by the same trace formula. In corresponding $E$-bases the unknown $E$-determinant satisfies
$$
 (\det_E g_U)^2=\det_E(\widetilde H_A)/\det_E(\widetilde H_B).
$$
The two roots have equal norm if $[E : k]$ is even. Use bases on the target obtained by $P_U$ from the source, so the rational determinant in these coordinates is the norm. In other bases include the fixed change of basis. The roots are computable by degree-two factorization. If $[E : k]$ is odd the only ambiguity is the sign. This proves the first assertion about self-duality.

One can apply the rules on composition factors in all relevant words, add their rows to the determinant system, and take any additional verified pairings. All the resulting log expressions are affine functions of $z$. A sufficient criterion is that the desired mode logs be determined by these equations for each feasible small profile, modulo any subgroup $L_0$ of known realized self determinants. Indeed every such profile is realized, and translating by $L_0$ keeps the tuple realizable, even if it changes the profile. Solve the linear congruences and add $L_0$ to their image. The criterion is tested on the homogeneous solution kernel with the small coordinates set to zero. This gives a deterministic polynomial-time Turing reduction to TI for that class. When every relevant simple factor is small or is read by the unambiguous case above, the criterion holds with $L_0=0$.

## 4. From a group commutator to a spurious sign

Assume $q$ odd. Let $c$ be an involution in the genuine automorphism group of the source which is a commutator $[s,t]$ of elements centralizing $c$. For any module $U$ of this group put $n_-(U)=\dim_k\ker(c+1)$ on $U$. This dimension is even. Indeed on the negative eigenspace $c$ is a commutator of the two restricted linear operators, and therefore has determinant one.

Define
$$
 \epsilon(U)=n_-(U)/2\bmod 2 .
$$
This quantity is additive along exact sequences, since projection to the negative eigenspace is given by $(1-c)/2$. It is unchanged under duality. It also satisfies
$$
 \epsilon(U\otimes V)=\dim V\,\epsilon(U)+\dim U\,\epsilon(V)\pmod 2 .
$$
In fact $n_-(U\otimes V)=\dim V\,n_-(U)+\dim U\,n_-(V)-2n_-(U)n_-(V)$, and the last product vanishes modulo two after division by two.

Apply this function to every simple $R$-module $S_j$ by restriction along the evaluation homomorphism of the genuine group into $R^\times$. Shift the formal coordinates by
$$
 \Delta z_j=(m/2)\epsilon(S_j)\pmod m .
$$
On each subquotient the output changes by $(m/2)\epsilon(U)$. Consequently the shift preserves the empty-word equation, every duality and tensor-product equation of Section 1, and composition multiplicities. This holds simultaneously even for any choice of flags of stable subspaces. The shift may be added to the coordinates of a genuine comparison. The constants $c_U$ do not matter when testing these homogeneous differences.

To show that small readings need not see the shift, suppose the group contains $n$ commuting copies of the quaternion group of order eight, with central involutions $c_i$, permuted as factors by the symmetric group on $n$ letters. Use $c=c_1$. Each $c_i$ is a commutator as above. On any representation over any finite extension field in odd characteristic, decompose into the joint eigenspaces of the $c_i$. A nonzero eigenspace with $j>0$ negative positions has dimension at least $2^j$. For a direct proof extend scalars to split $X^2+1$, and on these positions diagonalize one quaternion generator per factor. The other generator flips the corresponding eigenvalue between the two square roots of minus one, preserving the other positions. The $2^j$ sign choices therefore all occur. The permutation action gives at least $\binom nj$ spaces with the same dimension. Thus if any central involution is nontrivial, the representation has dimension at least $\binom nj 2^j\ge 2n$. This last inequality uses $\binom nj\ge n$ for $1\le j<n$ and $2^n\ge2n$ for $j=n$.

In particular $c$ acts trivially on every $S_j=E_j^{t_j}$ with $t_j<2n$, since the representation on that module is $E_j$-linear. It is the matrix size, independently of extension degree, that matters here. Thus all these shifted coordinates leave the exact joint small profile unchanged.

## 5. A concise family on which the new law is decisive

Fix an odd $q$. Choose arbitrarily large $n$ with $q-1\mid n+1$. Let $W$ have dimension $2n$ and a nondegenerate alternating form $\omega$ over $k$. Consider the associative unital algebra
$$
 D=k1\oplus W\oplus k z,\qquad
 u v=\omega(u,v)z\quad(u,v\in W),\qquad
 zW=Wz=0,\quad z^2=0 .
$$
Associativity follows because all triple products in $J=W\oplus k z$ vanish. Use the multiplication map $D\times D\to D$ as a three-tensor. The unit makes the tensor concise. We use bilinear coordinates here, with the first two natural tensor spaces dualized. Inversion of signs has no effect on the argument.

### 5.1 Genuine determinants

An ordinary self comparison satisfies
$$
 h(xy)=f(x)g(y).
$$
Put $u=f(1)$ and $v=g(1)$. Both are units, since $h(x)=f(x)v=u g(x)$ with $f,g,h$ invertible. Explicitly the units of $D$ are the elements with nonzero scalar part, by nilpotence of $J$. Then
$$
 \phi(x)=u^{-1}h(x)v^{-1}
$$
is an algebra automorphism. It sends the unit to the unit and preserves multiplication by substituting the two expressions for $h$. Conversely all comparisons are
$$
 f=L_u\phi,\qquad g=R_v\phi,\qquad h=L_u R_v\phi,
$$
where $L,R$ here mean left and right multiplication. The commutator span is $k z$ since the characteristic is odd, and its annihilator is $J$. Both are characteristic subspaces. An algebra automorphism acts on $k z$ by a scalar $\mu$ and on $J/k z$ by a similitude of $\omega$ with multiplier $\mu$. Its determinant is $\mu^{n+1}$ by (2). The determinants of left and right multiplication by a unit of scalar part $c$ are $c^{2n+2}$, by the same filtration. Thus all three self determinants are one.

Every symplectic transformation of $W$ extends to an algebra automorphism fixing $1,z$. Decompose $W$ as an orthogonal direct sum of $n$ symplectic planes. On each plane the following matrices generate a quaternion group in $\mathrm{SL}_2(k)$, which preserves its alternating form.
$$
 i=\begin{pmatrix}0&1\\-1&0\end{pmatrix},
 \qquad j=\begin{pmatrix}a&b\\b&-a\end{pmatrix},
 \qquad a^2+b^2=-1 .
$$
Such $a,b$ exist since the set of squares and minus one minus the set of squares each have size $(q+1)/2$. Both matrices square to minus the identity and they anticommute, so their commutator is minus the identity on the plane. The other planes are fixed. Permutations of the symplectic planes normalize these copies as required in Section 4.

It follows that $n_-$ is two on each original mode and its dual for the first central involution. The formal shift from Section 4 multiplies **all three** determinant predictions by minus one, while preserving every baseline equation and the true small profile for $b<2n$ in the notation of Section 1. No enlargement by verified self determinants can remove this ambiguity since the entire true self image is trivial. In particular take a target obtained by a determinant-minus-one change of basis on each mode. The true set is the singleton $(-1,-1,-1)$, whereas the formal upper set also contains $(1,1,1)$. This works for every word degree, even if all the subquotient tensor equations in the bound are used. For fixed degree and a logarithmic matrix threshold the inequality $b<2n$ holds eventually. This is a false positive of the upper set alone, not a claim about TI oracles or other invariants.

### 5.2 Reading the determinant by twisted pairings

For each $p\in\{f,g,h\}$ let $p_0,p_1,p_2$ denote the actions on $D/J,J/kz,kz$. For a self comparison,
$$
 \omega(p_1 x,p_1 y)=p_0 p_2\,\omega(x,y)
$$
because left or right multiplication by a unit acts by its scalar part on all three layers. Thus the multiplier is precisely the tensor product of the top and bottom lines. The Pfaffian relation gives $\det p_1=(p_0p_2)^n$ and $\det p=(p_0p_2)^{n+1}=1$. It is the half-power in (2) which supplies the lost sign.

We verify that this relation is accessible even within a fixed-degree word calculation augmented by Section 2. It is insufficient merely to know it holds on genuine automorphisms. Write $\bar f,\bar g,\bar h$ for the formal inverse matrices in the equations. The bilinear identity for $h$ is the reverse tensor relation with $Y_1=f$, $Y_2=g$, $X_3=h$ and the input factors dualized. The following manipulations are polynomial consequences in the truncated closure for $d\ge64$. We include the degree details to avoid an assumption of completeness of that closure.

Put $u=f(1)$, $v=g(1)$ as before, and set $u'=g\bar h(1)$, $v'=f\bar h(1)$, both of degree two. From $h=L_u g=R_v f$ obtain $uu'=1$ and $v'v=1$. Both inverse identities in the other order also hold in the closure. For example $g\bar h L_u=I$ follows by right multiplication of $L_u g=h$ by $\bar g$ and left multiplication by $g\bar h$, using both inverse equations. Since $L_u L_{u'}=I$, it follows that $L_{u'}=g\bar h$ and $L_{u'}L_u=I$. Similarly $R_{v'}=f\bar h$ and $R_{v'}R_v=I$. These consequences need degree at most six.

Now $\phi=L_{u'}R_{v'}h$ has degree at most five and $\phi'=\bar h L_u R_v$ has degree at most three. We obtain $\phi'\phi=I$, $\phi(1)=1$ and the three expressions for $f,g,h$ above. Also $\phi(x)=u'f(x)=g(x)v'$, so $\phi(x)\phi(y)=u'f(x)g(y)v'=\phi(xy)$. These steps need only products of two displayed operators and unit or inverse cancellations, with intermediate degrees at most sixteen. Express $z$ as a commutator and conclude $\phi(z)=\mu z$ by multiplication preservation, where $\mu$ is its coefficient of $z$. Taking the $z$ coefficient of $\phi'\phi(z)$ gives a polynomial inverse of $\mu$ of degree at most three. For $x\in J$, use $\phi(x)\phi(z)=0$ and this inverse to obtain $\phi(x)\in J$. The $z$ coordinate of $\phi(x)\phi(y)=\phi(xy)$ for $x,y\in W$ then gives the similitude law for $\phi_1$ on the middle quotient.

For an explicit bound on these substitutions, each use of a proved equation times a polynomial of degree $s$ requires at most its previous proof degree plus $s$, by multiplying successively by the monomials. From the degree-sixteen identities the commutator claim costs no extra degree, its inverse consequence costs at most three more, the annihilator claim at most eight more than sixteen, and comparing the two factors in the middle quotient costs at most another five. Substitute the expressions for $p$, whose unit prefactors have degree at most two, on the top, middle and bottom layers. This gives the invariance of the flag and the displayed multiplier law using at most another sixteen degrees, within the stated bound. All substitutions refer to entries in fixed bases, with linear combinations free.

Applying the defining linear functionals now shows that $D\supset J\supset kz$ is an $R$-flag in each of these one-letter spaces and that $\omega$ is the required $R$-map on the middle tensor square to the tensor product of the two lines. The degree-two expression on the right uses the actual top and bottom entries of $p$. Thus the twisted pairing test applies. These statements are preserved by independent basis changes, by the composition lemma and the action of actual isomorphisms.

### 5.3 Obtaining the flags and pairings on raw tensors

The example does not require the multiplication table to be supplied in the displayed coordinates. For a tensor $T:X\times Y\to Z$ of equal dimensions try basis elements $a\in X,b\in Y$ with $T(a,-)$ and $T(-,b)$ invertible. In any isotope of $D$ the failure set on either side is a hyperplane, so such elements exist. Normalize to the product on $Z$
$$
 x\star y=T\bigl(T(-,b)^{-1}x,T(a,-)^{-1}y\bigr).
$$
For the original multiplication in transported coordinates this is $x(ab)^{-1}y$. It is isomorphic to $D$ by right multiplication by $(ab)^{-1}$. Thus each successful normalization on a true instance works.

Check associativity and the unit, compute the commutator line and its common annihilator $J$, and verify the displayed multiplication rules. In detail require $1\notin J$, $J$ of codimension one, $kz\subseteq J$, and the product of elements of $J$ to lie in $kz$ and induce a nondegenerate alternating form on $J/kz$. These tests suffice since a choice of generator $z$ and a symplectic basis of a complement then identifies all products. The two fixed invertible slices transport the flag back to the inputs. A normalization can be checked against the entire table by linear algebra. It also gives explicit coordinate changes to the standard model, so one can recover witnesses and adjust all determinants by the basis determinants. In particular no pairing search problem or unproved genericity assertion is hidden in the example.

The conclusion is that full tensor-product determinant information on the word modules can miss a sign even with arbitrarily many small-factor readings. A transported alternating line pairing recovers that sign in this family. The construction does not supply such a pairing on every active large factor of an arbitrary tensor.
