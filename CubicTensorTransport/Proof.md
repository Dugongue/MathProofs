# Cubic polynomial paths for special-linear tensor isomorphism

For explicit ordered tensors over \(k=\mathbb F_3\), the aim is one deterministic polynomial-time reduction from special-linear tensor isomorphism to ordinary tensor isomorphism over \(k\). The missing operation is to require determinant one of the same witness that transports the tensor. This note constructs a finite linear-space incidence test for that operation in every dimension. It also determines exactly which groups of witnesses can satisfy the test under composition through a common polynomial lift. The unrestricted ordinary TI reduction remains open. [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)

## A finite test for every determinant-one map

Let \(h\in GL_n(k)\), \(m=2n\), and \(H=h\oplus I_n\). Define
\[
 R=k[t]/(t^4(t-1)^3),\qquad D=k\cdot1,\qquad
 C=\operatorname{span}_k(1,t,t^2,t^3)\subset R .
\]
The dimensions of \(D,C,R\) are respectively \(1,4,7\), independently of \(n\).

**Theorem 1.** The matrix \(h\) has determinant one precisely when some \(P\in GL_m(R)\) satisfies
\[
 P(0)=I_m,\qquad P(1)=H,\qquad
 P D^m\subseteq C^m,\qquad P^{-t}D^m\subseteq C^m .
\]
Here \(P^{-t}\) is the inverse transpose; \(t\) in this superscript denotes transpose.

The two inclusions say exactly that every entry of \(P\) and of \(P^{-1}\) has a representative of degree at most three. Let \(p,q\) be these polynomial matrices. Every entry of \(pq-I\) has degree at most six. Since it vanishes modulo a polynomial of degree seven, it is zero in \(k[t]\). Thus \(\det p\) is a unit in \(k[t]\), hence constant. Its value at zero is one, so \(\det h=1\).

Conversely, a theorem of de Seguins Pazzis gives \(H=(I+N_1)(I+N_2)(I+N_3)\) with each \(N_j^2=0\) whenever \(\det h=1\). Take \(p(t)=\prod_{j=1}^3(I+tN_j)\) in the displayed order. Its inverse is the reverse product of \(I-tN_j\). Both have degree at most three, and their endpoint values are correct. Reduction modulo \(t^4(t-1)^3\) proves the assertion. The reduction never needs to know \(h\) or compute its factors. An alternative uses six block shears with prescribed alternating block positions; the stable three-factor theorem yields the smaller precision used here. [De Seguins Pazzis, Theorem 1.8](https://arxiv.org/pdf/1808.01579#page=7) · [Block unitriangular factorization, Theorem 1](https://pmc.ncbi.nlm.nih.gov/articles/PMC10558096/)

**Application to the original inputs.** Retain the original tensor and its three ordinary leg maps \(h_i\). For each leg introduce an \(R^{2n_i}\) space, written as a \(k\)-space. Mark multiplication by \(t\) to force its map \(P_i\) to be \(R\)-linear. Mark the two quotient maps given by evaluation at zero and one. Pin the zero-fiber basis, and identify the one-fiber action with \(h_i\oplus I_{n_i}\) by the direct-sum inclusions. A pinned space of any dimension uses just a fixed cyclic shift and its cyclic vector. A nondegenerate pairing realizes the inverse transpose on another copy of the \(R\)-space: take the coefficient of \(t^6\) in the reduced representative of \(\sum u_jv_j\). The scalar pairing is nonsingular because a nonzero polynomial of degree \(a\le6\) pairs nontrivially with \(t^{6-a}\). All of these marks are ordinary tensor-system data over \(k\).

Take the direct sum of the primal and dual roles across the three legs. There is **one additional requirement**, that the witness on that sum send the direct sum of the constant-vector subspaces *into* the direct sum of the cubic-vector subspaces. By Theorem 1, this augmented system accepts exactly the original SL-equivalent pairs, including empty transporter sets. The same construction on a single role applies to the alternating-form orientation problem. Its matrices and marks have polynomial size. The ordinary marks alone can be compiled with the fixed-component tensor-system theorem. That theorem transports a named subspace to its counterpart by equality. The extra requirement here is containment in a larger space, so invoking the compiler does not finish the reduction. [Tensor-system compilation, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4)

## Two counterchecks on attempts to compile the incidence

**Precision six admits a wrong sign.** Replace \(R\) by \(R_6=k[t]/(t^3(t-1)^3)\). Then \(p(t)=1+t^3\) is its own inverse, because in characteristic three
\[
 p(t)^2-1=t^3(t-1)^3 .
\]
Its two endpoint values are \(1,-1\). Putting \(p\) in one diagonal position admits a reflection even with *both* cubic requirements. This gives an actual orientation false positive: the standard alternating volume form on \(k^3\) and its negative have ordinary single-map isometries, all of determinant \(-1\). The false path supplies such an endpoint in the stabilized test. Retaining the fourth coefficient at zero, with three at one, removes every such false positive by the degree argument. Over the seven-dimensional ring, dropping the inverse requirement also admits a reflection: \(1+t^2\) is a unit at both fibers, with values \(1,-1\).

**Ordinary equality marking loses true positives.** Suppose the extra requirement were \(P C^m=C^m\). Each entry \(a\) of \(P\) then satisfies \(aC\subseteq C\). In particular \(a\) is represented by a cubic, and \(a t^3\in C\). Its ordinary product has degree at most six, so no reduction modulo the degree-seven polynomial can change it. Hence \(a\) is constant. With \(P(0)=I\), only the identity endpoint remains. This rejects, for example, inequivalent coordinate presentations related only by nonidentity determinant-one maps. One concrete pair consists of the two based trilinear tensors \(e_1^*\otimes e_1^*\otimes e_1^*\) and \((e_1^*+e_2^*)\otimes e_1^*\otimes e_1^*\) on three copies of \(k^2\); a determinant-one shear relates them.

## Which collections of cubic witnesses can coexist in one group?

The preceding countercheck concerns one naive marking. The next result addresses arbitrary compatible choices of lifts. For a subgroup \(G\le GL(V)\), write \(J^r V\) for the span of all \((g_1-I)\cdots(g_r-I)v\), with \(g_i\in G\) and \(v\in V\), and put \(J^0V=V\).

**Theorem 2.** For any field \(k\) and \(d\ge0\), the following are equivalent.

1. There is a group of polynomial matrices, all of degree at most \(d\) and equal to \(I\) at zero, whose values at one are exactly \(G\). Multiple lifts of the same endpoint are allowed.
2. \(J^{d+1}V=0\).
3. \(V\) admits a flag with at most \(d+1\) successive quotients, preserved by \(G\), on each of which \(G\) acts as the identity.

For \(1\Rightarrow2\), choose lifts \(P_i\) of any \(d+1\) endpoints. Every entry of \(B(t)=\prod_i(P_i(t)-I)\) is divisible by \(t^{d+1}\). On expansion \(B(t)\) is a signed sum of ordered subproducts of the \(P_i\), including the identity. Since the lifts form a group with the same degree bound on *every* element, the whole sum has degree at most \(d\). It vanishes identically. Evaluate at one. For \(2\Rightarrow3\), use the descending filtration by the \(J^r V\). Each \(g-I\) carries one level into the next. For \(3\Rightarrow1\), choose bases for complements of successive levels. On level \(j\) let \(S(t)\) act by \(t^j\). In these coordinates \(S(t)gS(t)^{-1}\) has diagonal blocks \(I\); a block lowering the filtration from level \(i\) to level \(j>i\) acquires the factor \(t^{j-i}\). This is a polynomial of degree at most \(d\), with constant term \(I\) and value \(g\) at one. Conjugation makes this choice multiplicative.

The theorem applies without change to a group of matrices over the seven-dimensional ring in Theorem 1 whose entries are cubic and whose zero-fiber action is the identity. Take the unique cubic representatives. The product of two has degree at most six and agrees in \(R\) with the cubic representing their group product. The polynomial matrices are therefore exactly equal. Inverses lift as well. More generally any modulus of degree greater than \(2d\) has this property. If endpoints are stabilized as \(g\oplus I\), the vanishing product restricts to the original \(V\), so padding does not evade the flag criterion.

**Exact branch size.** Over \(\mathbb F_3\) a group of cubic-lift endpoints in dimension \(n\) has order at most \(3^b\), where
\[
 b=\max_{r_0+\cdots+r_3=n}\sum_{i<j}r_i r_j .
\]
The four nonnegative block sizes differ by at most one at the maximum. Indeed, for a fixed flag these are exactly the numbers of freely chosen entries in the strict block triangular part. The entire block unitriangular group attains the bound by Theorem 2. Balancing minimizes \(\sum r_i^2\) in \(2b=n^2-\sum r_i^2\). For \(n\ge2\), this group cannot be all of \(SL_n(k)\); for example the latter contains \((-I_2)\oplus I_{n-2}\), whereas all the flag-group elements are unipotent.

Thus any input-independent positive cover of \(SL_n(k)\) by cosets of such endpoint groups needs at least \(|SL_n(k)|/3^b\) pieces. The bound is sharp as a count of cosets, by taking the cosets of a largest block unitriangular group. It is exponential in \(n^2\). The classifying theorem also gives a positive construction: any maps already constrained to act identically on the quotients of a known four-step flag have a single compatible cubic lift. The full block unitriangular constraint itself is enforced by ordinary subspace and quotient marks. An unrestricted pair-dependent reduction could use other witnesses or forget the lift matrices. The count gives no lower bound on such reductions.

### What changes when choices depend on the tensor?

Within one oriented orbit the group of automorphisms of a single tensor can be far smaller than the entire group of changes of presentation. In fact, suppose its action on the tested leg has a flag of length at most \(r+1\) with identity quotient actions. Then there exist polynomial lifts for *all arrows on that orbit*, compatible with every composition, of degree at most \(r+6\) in both directions after stabilization. Choose a base object, and choose one oriented arrow \(s_x\) from it to each object \(x\). Lift each stabilized leg map of \(s_x\) by Theorem 1 to a cubic polynomial \(Q_x\) with cubic inverse. Use Theorem 2 to lift the base stabilizer action by a homomorphism \(L\) of degree at most \(r\), adjoining identity coordinates. Give an arrow \(g:x\to y\) the lift
\[
 Q_y\,L(s_y^{-1}g s_x)\,Q_x^{-1},
\]
where \(L\) acts on the indicated leg representation. Its endpoints are the identity and the stabilized leg map of \(g\). The middle factors cancel in compositions, and degrees add. Conversely, any compatible degree-\(d\) assignment on that orbit restricts to the base stabilizer, where Theorem 2 supplies a flag of length at most \(d+1\).

For trivial stabilizer action, degree six thus suffices coherently even if changing the presentation realizes every special-linear matrix somewhere on the orbit. This distinguishes an obstruction from a genuine algorithmic gap: the uniform group obstruction does not rule out object-dependent choices, but the construction just given chooses oriented base arrows. It provides no polynomial procedure to find those choices from raw tensors.

## Degree two can be classified exactly

**Theorem 3.** Without dimension padding, \(H\in GL(V)\) is the endpoint at one of an identity-based polynomial path with both forward and inverse degree at most two if and only if \(H\) is a product of two matrices of the form \(I+N\), \(N^2=0\).

One direction uses the two linear factors and their inverses. For the converse write \(p=I+tA+t^2 B\). Its inverse must be \(I-tA+t^2(A^2-B)\). Equating the remaining coefficients in both multiplication orders gives
\[
 A^3=AB+BA,\quad B(A^2-B)=(A^2-B)B=0,\quad [A^2,B]=0 .
\]
Split \(V\) into the nilpotent and invertible parts of \(A^2\) by its Fitting decomposition. Both are stable under \(A,B,H\). On the invertible part put \(X=BA^{-1}\), \(Y=A-X\). The displayed identities give \(A^{-1}BA=A^2-B\), \(X^2=0\), \(XA=B\), \(AX=A^2-B\), and hence \(Y^2=0,\ XY=B\). Thus \(H=(I+X)(I+Y)\).

On the other part \(H+H^{-1}-2I=A^2\). It follows that \((H-I)^2=H A^2\) is nilpotent, so \(H\) is unipotent. Every unipotent Jordan block is a product of two square-zero perturbations of the identity: place the adjacent superdiagonal units alternately in matrices \(X,Y\). Their squares vanish, and \((I+X)(I+Y)-I\) is strictly upper triangular with every first superdiagonal entry one, so it has one Jordan block. Conjugate and take direct sums to finish.

The cubic bound after padding is sharp. If \(H=(-I_2)\oplus I_s\) were a product \(UV\) of two square-zero perturbations, it would have a quadratic path. For such a path \(A^2=H+H^{-1}-2I\) is \(-4I\) on the negative plane and zero on the complement. Both coefficient matrices preserve the negative plane since they commute with \(A^2\). Restricted there, \(UV=-I\) would imply \(V=-U^{-1}\), with sole eigenvalue \(-1\) over \(k=\mathbb F_3\). This contradicts unipotence. Here \(U,V\) on the plane can be taken from the factorization in the proof of Theorem 3. This also gives the obstruction with any number of identity coordinates added.

## Verification and scope

An exhaustive calculation over \(\mathbb F_3\) considered all \(6{,}561\) choices of \(A,B\) in dimension two. Exactly 81 give a quadratic inverse, yielding 23 distinct endpoints. These were exactly the products of two square-zero perturbations. One such factor gives 9 endpoints; three factors give all 24 elements of \(SL_2(\mathbb F_3)\). The sole determinant-one matrix missed by degree two is \(-I_2\).

The tensor incidence construction and group classification are mathematical proofs in prose. Two auxiliary Lean proofs check the noncommutative splitting identity in Theorem 3 and the vanishing of a product of polynomial matrices whose entries have the degree and divisibility bounds used in Theorem 2. The finite test uses a genuinely different operation from ordinary TI at exactly the two-sided cubic-window constraint. Its finite dimension, sharp precision, and the existence of short individual witnesses do not supply a polynomial ordinary-TI implementation of that operation.
