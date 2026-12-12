# Linear proof degree for matrix amplifications of thin algebras

## 1. The result and a general reduction

Use the literal three-tensor equations
$$
 (X_1\otimes X_2\otimes X_3)T=S,\qquad
 X_iY_i=Y_iX_i=I
$$
without field equations. Let $K$ be an algebraic closure of the input field. Assume that $T,S$ are nonisomorphic over $K$, and that on its three minimal supports $T$ is equivalent over $K$ to multiplication in a unital finite-dimensional associative algebra $A$ of dimension $n$. The target is arbitrary.

Write $J_A$ for the Jacobson radical and
$$
 A/J_A=\prod_{i=1}^m M_{u_i}(K).
$$
Use lifted matrix units $e_{i,ab}$, with $e_i=\sum_a e_{i,aa}$ and $e_i^0=e_{i,11}$. Such lifts exist by [Wedderburn–Malcev](https://www.math.uni-bielefeld.de/birep/activities/topics/files/ws05-farnsteiner-theorem-of-wedderburn-malcev.pdf). The basic corners are $A_{ij}^0=e_i^0 A e_j^0$.

**Theorem 1.** If $\dim A_{ij}^0\le1$ for every ordered pair, the system admits a degree-$O(n+1)$ Nullstellensatz refutation, hence an ordinary Polynomial Calculus (PC) refutation of the same degree. This holds in every characteristic, with unrestricted and possibly unequal matrix multiplicities $u_i$.

Each flattening has rank $n$ by unitality, so this bound is linear also in geometric border rank and ordinary rank. This gives a case of [Galesi, Grochow, Pitassi and She, Questions 7.1 and 7.4](https://arxiv.org/pdf/2305.19320#page=31). The proof avoids a loss in small characteristic when transporting radicals, and another possible loss when choosing generators of moving one-dimensional spaces.

We prove a more general reduction under the hypothesis
$$
 e_i J_A e_i=0\qquad(1\le i\le m).
 \tag{1}
$$
Theorem 1 satisfies (1) by multiplication with matrix units. Condition (1) leaves all off-diagonal corner dimensions unrestricted. The basic algebra has vector space $\bigoplus_{ij} A_{ij}^0$ and multiplication inherited from $A$. The full algebra is recovered by replacing each corner with $u_i\times u_j$ matrices over that corner, using ordinary block multiplication with the given corner products. Indeed each entry is extracted with two matrix units and reinserted with the opposite units.

**Theorem 2.** Under (1), after the elementary target normalization below, consider all matchings of source and target simple blocks preserving the matrix sizes and all basic corner dimensions. For each matching compare the two basic algebras by a separate variable linear map on every off-diagonal corner, with named inverse, fixing the diagonal units. Use the two inverse equations in each corner and the forward multiplication equations on basis elements. If these comparisons admit degree-$D$ refutations then the original comparison admits a degree-$O(n+D+1)$ refutation. This holds separately for ordinary PC and for static Nullstellensatz certificates. With no matchings or a failed normalization take $D=0$. Every matched basic comparison is indeed negative, since an actual isomorphism would amplify entrywise.

### Certificate conventions

A static certificate of a polynomial expresses it as a sum of axiom multiples, with degree the maximum degree of the products. We use telescoping for substituting derived identities. A bounded number of rounds of bounded-degree multiplications and any number of linear combinations preserve constant degree. Multiplying a previously certified identity by a degree-$d$ polynomial costs at most $d$ extra degree. In ordinary PC a line can instead be reused at its actual polynomial degree, with multiplication expanded one variable at a time. Both systems descend from $K$ by projecting the finitely many coefficients onto base-field coordinates in an extension basis containing one.

## 2. From a tensor comparison to unital maps

Apply the three named inverses for a reverse comparison of degree six. If any flattening ranks differ, a nonzero minor one larger than the smaller rank refutes by Cauchy–Binet and telescoping in degree $O(n+1)$. Otherwise choose constant bases adapted to the supports. In each mode cancel the two other actions and project outside the target support. This gives the forbidden block times the supported source flattening equal to zero. A constant right inverse yields the forbidden block equal to zero. Do the same in reverse. Thus the supported inverse laws and tensor equations have constant-degree certificates. Genuine isomorphisms there extend on complements.

By cancelling the two input actions and using their inverse transposes, the supported comparison reads
$$
 S(Px,Qy)=R(xy)
$$
with named inverse maps $P',Q',R'$. If the target has no invertible left slice, its left determinant polynomial vanishes identically. But $S(P1,-)Q=R$ contradicts this by determinants and inverse laws in degree $O(n+1)$. The right analogue uses $Q1$. Choose constant $x_0,y_0$ giving invertible slices and identify both target inputs with the output via $S(-,y_0)$ and $S(x_0,-)$. The resulting product $*$ has unit $e=S(x_0,y_0)$.

In the new coordinates put $u=P'e,\ v=Q'e$. The reverse comparison gives $R'z=u(Q'z)=(P'z)v$. Hence the left and right multiplication operators of $u,v$ in $A$ have inverses $Q'R,P'R$ respectively. Evaluating at the unit gives two-sided inverses $\bar u,\bar v$ by associativity and injectivity using these named operator inverses. Now
$$
 \psi(z)=\bar u(R'z)\bar v,\qquad \phi(x)=R(uxv)
$$
are inverse and unital, and $\psi(z*w)=\psi(z)\psi(w)$ by substitution in the reverse comparison. These formulas have constant degree throughout. Transporting associators refutes a nonassociative target immediately. We have therefore reduced to a second unital associative algebra $B$ and multiplicative inverse maps in both directions. Use notation $J_B,f_k,f_k^0,v_k$ on $B$ corresponding to the notation on $A$.

## 3. Transport of the radical in all characteristics

Put $P_i=\phi(e_i)$. For $i\ne j$ the source identity
$$
 e_i A e_j A e_i=0
$$
follows from (1) since off-diagonal corners lie in the radical. Consequently $P_i x P_j y P_i=0$ for arbitrary constant $x,y\in B$ by transport with $\psi$. Write $p_i$ temporarily for the projection of $P_i$ onto any one target simple quotient block. Taking $x,y$ lifting elementary matrices shows that every product of two entries of $p_i$ and one entry of $p_j$ vanishes. Since $p_i^2=p_i$, each product of an entry of $p_i$ and one of $p_j$ vanishes. Also $\sum_i p_i=I$. Multiplying any entry of $p_i$ by any diagonal entry of that sum shows $p_i$ is scalar. The off-diagonal entries vanish by multiplying them first by the sum of diagonal entries at a fixed position and comparing instead against the zero sum at that off-diagonal position. The same exchange equates all diagonal entries. Thus for each target block $k$ there are orthogonal scalar idempotents $\epsilon_{ki}$ summing to one with
$$
 P_i\bmod J_B=(\epsilon_{ki} I_{v_k})_k .
$$
These certificates have bounded degree and the selectors are linear in the entries of $\phi$.

Branch on one source index per target block, imposing the selected idempotent equal to one. The products of selected idempotents have degree $O(n)$ and sum to one in degree $O(n)$. A conditional certificate is discharged by multiplying it by the corresponding product, using idempotency for the extra axioms, at additive cost $O(n)$ in either proof system.

A missed source index gives $P_i\in J_B$, hence $P_i=P_i^n=0$ since $J_B^n=0$, contradicting $\psi(P_i)=e_i$. All such assertions about membership in a fixed subspace mean linear projection equations. For the nilpotence step project the entries into that fixed space and telescope the $n$-fold product. The cost is linear.

Each assigned target block $k$ receives a unital multiplicative map $\theta_k$ from the assigned source diagonal block $M_{u_i}$ by projecting $\phi$. The other diagonal blocks and all off-diagonal corners map to zero there by sandwiching with the $P_i$. This uses (1) for the identification $e_i A e_i=M_{u_i}$. The map $\theta_k$ has a bounded-degree left inverse on its image. Indeed for $x\in M_{u_i}$,
$$
 \sum_a \theta_k(E_{ab})\theta_k(x)\theta_k(E_{ca})=x_{bc} I_{v_k}.
$$
Take one diagonal entry. If two target blocks receive the same source block, lift the identity of one alone to $B$ and apply $\psi$. Its source diagonal component would map to zero under one $\theta$ and identity under the other, contradicting this left inverse. Thus the assignment is a permutation. Relabel it as identity.

Each $\theta_i$ also has a right inverse by lifting a basis of the target block and applying $\psi$ followed by source diagonal projection. Unequal block dimensions give a rectangular inverse contradiction of linear degree by a minor, since $u_i^2,v_i^2\le n$. We now have exact radical transport. The forward direction follows from the off-diagonal vanishing and (1). For the reverse, the source diagonal projections of $\psi(J_B)$ vanish by the displayed left inverses. Neither Frobenius powers nor a trace form on the regular module are needed.

### Matching the lifted corners

For $x\in J_B$ we have $P_i x P_i=0$, by transport of $e_i\psi(x)e_i=0$. Thus if $x\in f_i J_B^s f_i$ for $s\ge1$, expansion with $P_i=f_i+(P_i-f_i)$ shows $x\in J_B^{s+1}$ since $P_i-f_i\in J_B$. Any nonzero $f_iJ_B f_i$ therefore gives a contradiction. More explicitly choose a nonzero element at the largest $s$ for which this corner is nonzero, and project the expansion to the quotient by $J_B^{s+1}$. A nonzero constant coordinate refutes.

Set $U=\sum_i P_i f_i,\ V=\sum_i f_i P_i$. Then $VU=1$ since $f_i(P_i-f_i)f_i=0$. Also $1-UV$ is idempotent in $J_B$, hence zero by the degree-$O(n)$ power argument. Conjugate $\phi$ by replacing it with $V\phi(-)U$, and $\psi$ with the inverse correction. The new maps have constant polynomial degree and linear-degree certificates of their algebra laws. They send $e_i$ to $f_i$ and vice versa by orthogonality. Thus $e_iAe_j$ and $f_i B f_j$ have induced inverse maps. A dimension mismatch refutes in linear degree by a minor and these maps have equal dimensions exactly when the basic dimensions match, since the matrix sizes already match.

## 4. A matrix in place of each scalar variable

On each target diagonal block put $p_i=\phi(e_i^0)$ using the corrected map. We will represent abstract scalar variables by maps between the image lines of these projectors. All polynomial matrix entries used in this representation have bounded degree independent of $n$.

First each $p=p_i$ is idempotent of trace one with zero two-row minors. To derive this without dividing by the size of a block, write $P_{ab}=\phi(e_{i,ab})$ in the diagonal block. The identity
$$
 p E_{bc}p=\gamma_{bc}p
$$
holds for $\gamma_{bc}$ equal to the $(1,1)$ coefficient of $\psi(E_{bc})$ by the inverse maps. In entries $p_{ab}p_{cd}=\gamma_{bc}p_{ad}$. Set $d=a$ and sum over $a$ to get $p_{cb}=\gamma_{bc}\tau$ where $\tau=\operatorname{Tr}p$. Substitution in $\sum_a P_{a1}pP_{1a}=I$ gives an inverse of $\tau$ of bounded polynomial degree by taking a diagonal entry. Hence all two-row minors vanish, since multiplying by $\tau$ gives the required two-product equalities. These minors yield $p^2=\tau p$. Use $p^2=p$ and the matrix-unit sum again to get $\tau=1$. In particular $pXp=\operatorname{Tr}(pX)p$ for arbitrary $X$ by the same minors.

For an off-diagonal corner $(i,j)$ use indices $\alpha$ for its source basic basis and $b$ for its target basic basis. The image of a basic vector $\alpha$ under $\phi$ is a list of rectangular matrices
$$
 W_{b\alpha}=p_i W_{b\alpha}p_j.
$$
Use these matrices to represent the coefficients of the forward basic map. For the inverse coefficient $(\alpha,b)$ take the functional sending a target component matrix $X$ in position $b$ to the $(1,1)$ entry of the component $\alpha$ of its preimage under $\psi$. Write it as $\operatorname{Tr}(H_{\alpha b}X)$ by the rectangular trace pairing and set
$$
 L_{\alpha b}=p_j H_{\alpha b}p_i.
$$
Then
$$
 \sum_b L_{\alpha b}W_{b\beta}=\delta_{\alpha\beta}p_j,\qquad
 \sum_\alpha W_{b\alpha}L_{\alpha d}=\delta_{bd}p_i .
 \tag{2}
$$
For the first equality both sides are supported on $p_j$ and their traces agree by $\psi\phi=1$. For the second apply $\phi\psi$ to $p_i X p_j$ in target component $d$, which gives
$$
 \sum_\alpha W_{b\alpha}\operatorname{Tr}(L_{\alpha d}X)
 =\delta_{bd}p_i X p_j.
$$
Indeed the preimage is supported in the basic corner. Substitute every elementary $X=E_{kl}$ and sum the output entries in position $(s,l)$ over $l$. The result is entry $(s,k)$ of the second equality by trace one. Cyclicity of rectangular trace and support on $p_i,p_j$ also give both identities with order of the two factors reversed and the other endpoint projector.

The forward basic multiplication identities hold for the $W$'s under composable matrix multiplication, with the fixed diagonal units represented by $p_i$, directly by multiplicativity of $\phi$. Products of opposite off-diagonal corners into a diagonal block vanish on both sides by (1) and its target counterpart. The nontrivial equations equate linear combinations of products from $i$ through $j$ to $k$ with linear combinations of matrices from $i$ to $k$. All matrix laws so far have linear-degree certificates, since only boundedly many operations on bounded-degree entries follow the corner correction.

## 5. Transfer of arbitrary proofs on the basic corners

Grade scalar variables by $\mathbb Z^m$, giving a forward coefficient on $(i,j)$ weight $\mathbf e_i-\mathbf e_j$ and its inverse coefficient the opposite weight. Every comparison axiom is homogeneous in this grading. Split any ordinary PC derivation into weight components. A variable multiplication shifts weights by its own weight and addition acts componentwise, so this preserves degree. For a static identity keep only terms of weight zero, splitting multipliers into monomials.

Here is the replacement of a monomial of degree at most $D$ and weight $w$. Draw its variable occurrences as directed edges from the row block to the column block of the representing matrix. At each vertex pair incoming and outgoing ends arbitrarily, leaving only $|w_i|$ unmatched ends, all of the same kind. Form the tensor of matrix entries, summing over each paired index in its block. This gives a tensor on the unmatched indices, ordered in any prescribed way. At weight zero it gives a scalar, and the empty product gives one. The entry polynomials have degree $O(D)$.

**Independence of the pairings.** Every edge matrix has the form $p_i Z p_j$ with the order of endpoints as indicated by its orientation. Expand these projectors explicitly at all ends. A contracted pair of adjacent copies of $p_i$ reduces to one copy. Reassigning two paired ends exchanges the partners of two such copies, which gives the same product by a two-row minor of $p_i$. The same argument exchanges a paired and an unmatched end on the same side, or two unmatched positions. These transpositions connect all choices. Each comparison uses a single certified projector or minor identity multiplied by the other bounded-degree factors of the expanded expression. Thus all rearrangements together cost degree $O(n+D+1)$ by summing the differences, with no factor for the number of swaps. One may also insert an identity wire $p_i$ on an existing index since every end is supported there. A closed wire contributes $\operatorname{Tr}p_i=1$.

Use a fixed pairing convention for each monomial and extend linearly within a weight. Each basic axiom now maps to a certified identity by (2) or the multiplication laws. For instance the weight-zero inverse equation contracts along its two-edge cycle and takes the trace of (2). For a multiplication to a different endpoint the intermediate indices contract and the outer indices remain open. For PC multiplication by a variable, tensor the preceding line with its matrix and contract any newly opposite unmatched ends. This produces an admissible pairing on every monomial. The independence argument changes it to the fixed one. Coordinatewise this uses PC multiplication by bounded-degree polynomials, additions and the certified rearrangement differences. Every line has entry degree $O(D+1)$ and each individual simulation costs at most $O(n+D+1)$. The last line is one. For a static proof tensor each axiom directly with its multiplier monomial and close all remaining ends, then use the same independence argument. This is a static certificate of the same bound. In particular high powers of scalar variables do not require long paths to a reference line.

Combining with the permutation branches proves Theorem 2. $\square$

## 6. A larger linear-degree class allowing arbitrary multiplicities of paths

An off-diagonal basic corner will be called active if its product with some off-diagonal basic corner, in at least one order, is nonzero. In the basic algebra under (1) the sum of off-diagonal corners is its radical $J$.

**Theorem 3.** The linear static and ordinary bounds of Theorem 1 hold more generally under (1) if every active basic corner is spanned by products of elements from **one-dimensional off-diagonal basic corners**. Products of length one count. The dimensions of both active and inactive corners can be unbounded.

For example this covers path algebras of finite acyclic quivers with no parallel arrows and with no arrow bypassed by another path between its endpoints. All arrows belong to one-dimensional corners in that case. Quotients by relations among longer paths are allowed. Arbitrary parallel arrows are allowed for radical-square-zero algebras without loops, since there are no active corners there.

To see how far this goes beyond one-dimensional corners, concatenate $s$ oriented diamonds, each consisting of two different directed paths of length two with common endpoints, and put one extra outgoing arrow at the end. In the path algebra the corner between the first and last endpoints of the diamond chain is active and has dimension $2^s$. There are no bypasses of individual arrows. One may also amplify the vertices by arbitrarily chosen positive matrix sizes.

**Proof.** Use Theorem 2 and fix a matching. Denote the basic comparison maps by $F_{ij}$ with named inverse $F'_{ij}$. Their reverse multiplication identities follow by inserting inverse maps in the forward ones and cancelling, in constant degree. Inactivity is therefore preserved in both directions, or a constant nonzero product refutes the comparison in bounded degree.

In each one-dimensional off-diagonal corner choose nonzero source and target generators. Their scalar transitions have named scalar inverses. For every active corner choose a source basis of nonzero paths, meaning products of the chosen generators. The path lengths are at most $n$ since $J^n=0$. Associate the corresponding target path to each such basis vector. The transport equation on the path gives
$$
 F_{ij} v=\left(\prod_{e\text{ in path}}s_e\right)v',
$$
where $s_e$ is the generator transition and $v'$ the target product. This has a linear-degree static certificate by induction, multiplying at each step by just the next generator image and using multiplication on a constant prefix and generator. The reverse identity follows in the same way with inverse scalars. A dependence among the target paths, transported back, gives a dependence among the source basis vectors with coefficients scaled by invertible monomials. Extract a nonzero coefficient and cancel with its reciprocal. This refutes in linear degree.

Thus the paths yield bases on both sides. In those bases every active transition is diagonal, with diagonal entries and reciprocals represented by **linear** forms in the basic maps and inverse maps. Only the off-diagonal zero equations need to be retained from the path calculations. This step prevents long paths from increasing the degrees of all subsequent calculations.

Every possibly nonzero product of two off-diagonal basis vectors now involves two active inputs. For an active output, comparing coefficients gives equations
$$
 c\,s_k=c'\,s_i s_j
$$
with constants $c,c'$ and diagonal variables of the chosen bases. A zero mismatch refutes in constant additional degree. For an inactive output collect all those products ending there as two lists $v_l,w_l$ of source and target vectors. The conditions in this corner are exactly
$$
 F v_l=d_l w_l,\qquad d_l=s_i s_j
$$
where $F$ is that inactive transition. Select a sublist giving a basis of the source span. Its target partners are independent, or applying the inverse with reciprocal monomials to a fixed dependence gives a contradiction as above. Express each other source vector as $\sum_h a_{lh}v_h$ in the selected basis. Then $d_l w_l=\sum_h a_{lh}d_h w_h$. A target vector outside the selected span refutes by applying a separating row and cancelling $d_l$. Otherwise writing $w_l=\sum_h b_{lh}w_h$ gives the scalar equations
$$
 b_{lh}d_l=a_{lh}d_h.
$$
Again a mismatch of zeros refutes. These arguments include a zero product span, with an empty basis.

A scalar solution with nonzero coordinates would define a basic isomorphism. Use the diagonal maps on active corners. On each inactive corner use the prescribed map on the selected basis and extend by any invertible map on complementary spaces. Products involving inactive inputs vanish, and all others hold by the coefficient equations. The diagonal units are fixed. Thus on a negative branch the scalar equations are inconsistent.

There are at most $n$ scalar variables, with linear named inverses. After cancelling zero cases the equations are Laurent binomials whose exponent differences have $\ell_1$ norm at most four. Over the algebraic closure some integer relation among those differences has a nontrivial corresponding product of constants. Otherwise the constants define a character on the exponent lattice extending by Smith normal form and extraction of roots to the full lattice, a solution. Expand into signed copies and use the [Steinitz rearrangement lemma](https://doi.org/10.1007/BF01086559) to order this zero-sum list with partial sums of norm at most $4n$. Represent each partial sum by its monomial using the named inverses. Multiply the next signed equation by the preceding monomial and telescope the inverse cancellations, using reciprocal equations first obtained by multiplying by the inverse monomials when necessary. Each consecutive comparison has a static certificate of degree $O(n+1)$ including the certificates for the linear representatives and binomials. Summing with constant weights telescopes to the nonzero constant discrepancy. This proves Theorem 3, and Theorem 1 is the case of one-dimensional nonzero basic corners. $\square$

Theorem 2 is a degree reduction. The matrix contractions can expand into many terms, so the argument does not give polynomial sparse size. The unrestricted degree question, including local algebras with nonzero diagonal radical corners, remains open here.
