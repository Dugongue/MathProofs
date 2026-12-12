# A commutative label algebra with nilpotents

**Theorem.** Over a fixed finite field $k$ let $\Lambda\subseteq\operatorname{End}_k(V)$ be any given commutative unital algebra. For $A,B:V\to\operatorname{Hom}_k(X,Y)$ and a prescribed invertible preliminary label map $f_0$, the entire set of simultaneous determinant triples of solutions
$$
 hA(v)g^{-1}=B(f_0 t v),\qquad t\in\Lambda^\times
$$
is computable in deterministic polynomial time. The triple is that of $(f_0t,g,h)$. No tensor-isomorphism oracle is used. This includes arbitrary dimensions and nilpotence indices, over each fixed finite field.

This extends the [many-field argument](Arbitrary.md). We give the changes in detail. In particular one must allow affine translations on the quotient where that proof used averaging. Throughout put $p=\operatorname{char}k$.

## 1. Coordinates and the quotient action

Let $I=\operatorname{rad}\Lambda$. Choose a semisimple section of $\Lambda/I$ as in the descent proof. Since $\Lambda$ is commutative we have an internal direct product of the units of the section with $1+I$. Place the latter in $T_s$, the explicit smooth part. Use the same cutoff for all local cyclic calls as for the original parameter. The large-prime part $T_l$ and the computation with weights are unchanged. Commutativity ensures all the label actions still commute.

For clarity, the abelian $p$-group $1+I$ has effective exponent coordinates. For each $j\ge1$ choose lifts $v$ of an $\mathbb F_p$-basis of $I^j/I^{j+1}$, using generators $1+v$ in layer order. Modulo the next layer the group law is addition. Successively reading off and dividing out the leading layer writes every element as a word with digits in $\{0,\ldots,p-1\}$. For each generator express its $p$-th power in later generators by the same procedure. These give a complete triangular abelian presentation since they reduce every word to its unique digits. Smith form now gives invariant factors and conversions in both directions. There are only polynomially many generators and the relation entries have polynomial bit length.

Use the invariant in Section 2 of the many-field proof. Its representation normalization and commutation with the explicit lifts use averaging only over $H_l$, so remain valid. Take the simple combined quotient $Z$ by taking the head as in Section 3 there, with no semisimplicity requirement on the smooth actions. It still has a commuting field $F$ and the large-prime action still takes values in $F^\times$. In particular no assumption that a $p$-element fixes the simple factors of the current right algebra is made.

The [vertex lemma](Vertex.md) remains valid for abelian smooth groups whose order is divisible by $p$. To check this extension, the actions on the associated graded space come from normalizers of the semisimple algebra, so the tensor factorizations use only matrix algebra structure. The geometric orbit argument uses simplicity of the chosen quotient. Commutators are still scalar on a vertex multiplicity space, and eigenvectors with distinct characters are linearly independent in any characteristic. The Frobenius return uses a scalar norm equation over finite fields. The order projection uses only the order of a finite field's multiplicative group, which is automatically prime to $p$. None of these steps takes an average over the smooth group or assumes diagonalizability of its lifts.

## 2. The central discrepancy

Keep the notation $R,J,S,N,N',Z,G,U$ of the many-field proof. The case $d(J)=Z$ in its Section 3 is unchanged, since only the large-prime lift needs to be symbolic. In the other case choose an inner implementer $m$ for the derivation as there. Set
$$
 c(u)=U(m)-m-[U(A)-A]\in Z^S .
$$
Here $u$ abbreviates the lift with its parameter, and $Z^S$ consists of the vectors commuting with the two $S$ actions. This is the discrepancy of that proof. It factors as a one-cocycle on $H_s\times H_l$ since the kernel acts trivially on $Z^S$ with zero discrepancy. For $b_P=m+[B_P-A]$, where $B_P$ is the current target pulled back to source coordinates, right multiplication of the candidate by $u$ now gives
$$
 b_{P u}=U^{-1}(b_P+c(u)). \tag{1}
$$
This follows directly by substituting $B_{P u}=U^{-1}(B_P)$ and using $c(u^{-1})=-U^{-1}c(u)$. Solubility at that candidate means $s m s^{-1}=b_P$ for some $s\in S^\times$.

Use the vertex lemma to obtain $K\subseteq H_s$ and adjusted generator lifts acting by elements of $F^\times$ on $Z$. If any such multiplier, or any multiplier of $H_l$, differs from one, the discrepancy can be killed globally. Indeed for commuting parameters $a,b$, with actions on the central space denoted by the same letters, the cocycle law gives
$$
 (a-1)c(b)=(b-1)c(a).
$$
For a nontrivial scalar $a$, $a-1$ is invertible on $Z$ and hence on the invariant subspace $Z^S$. The discrepancy is therefore a coboundary. Subtract a central vector from $m$ to arrange $c=0$, solving by linear equations on the smooth generators and weight coefficients on $H_l$ as in the many-field proof. We need only detect nontriviality of the symbolic large action by its weights. With $c=0$ that proof applies without change. In its scalar test the characteristic-primary part of the explicit group has trivial multiplicative image, and its exponent coordinates are still carried through the preimage computation.

## 3. The additive case

Suppose all the indicated scalar actions are trivial. Then $H_l$ has zero discrepancy, because a homomorphism from a group of order prime to $p$ to an additive space in characteristic $p$ is zero. On $K$ the discrepancy is an additive homomorphism. Its image lies in
$$
 L=(Z^S)^{H_s\times H_l}
$$
by the commutation identity above. For a smooth transversal lift $w$ form $b'=U_w^{-1}(b_P+c(w))$ at the base. This vector is independent of the large parameter by (1) and the trivial action of $H_l$. It is computable by the forced coefficient rule. After the transversal choice the entire test is
$$
 s m s^{-1}=b'+z,\qquad z\in c(K),\qquad s\in S^\times . \tag{2}
$$

If the image is zero, use one fixed module-isomorphism test. Otherwise choose any nonzero $v\in c(K)$. The map
$$
 S\longrightarrow Z,\qquad a\longmapsto a v
$$
is a bimodule map with nonzero image stable under all combined actions. By simplicity it is surjective. Its kernel is a two-sided ideal, so it identifies $Z$ with the regular bimodule on a product of simple factors of $S$. Use this identification, computed by linear equations. Every element of $L$ maps to a central element in this product. Projection of $L$ to any one retained factor is injective. In fact for any nonzero $v'\in L$ the same argument gives $S v'=Z$, precluding a zero component.

Choose one such factor $\operatorname{Mat}_a(K_0)$. If the image of $z$ there is $\beta I$, equation (2) forces
$$
 \det(X I-m_0)=\det((X-\beta)I-b'_0).
$$
Here subscripts denote the chosen components. There are at most $a$ candidates for $\beta$. For example take one root $\xi$ of the left polynomial in an extension of degree at most $a$ over $K_0$, factor the right side at $X=\xi$ as a polynomial in $\beta$ there, and keep roots in $K_0$. This bound also holds for inseparable characteristic polynomials. For each candidate recover the unique possible $z\in c(K)$ and all its preimages in $K$ by linear algebra over $\mathbb F_p$ on the generators of $K$. The map kills $pK$ in additive group notation. Test (2) at the resulting fixed vector by the module test of [Section 5 of the cyclic argument](Smooth.md). Thus each transversal produces at most polynomially many smooth parameter cosets, with no additional large parameter restriction.

## 4. Updating and concluding

As in Section 5 of [the many-field proof](Arbitrary.md), all successful projections together form one parameter coset since $N'$ is invariant. In the additive case take the union by generating the smooth subgroup from the returned subgroups and the differences of their representatives from one successful base. At that base take a fixed correcting unit $s$ from (2). For a new smooth subgroup generator $u$ over the identity large parameter the correction equation on the source is
$$
 s m s^{-1}=U^{-1}(m+c(u)).
$$
It is soluble by construction and uses the same fixed module test. There is no need to change the large lift in this case, since it already fixes $A$ modulo $N'$ by the discrepancy identity and its trivial action on $Z$. The change of smooth base and fixed section correction commute with the large lift by normalization. The new right algebra and residual module are exactly those of the many-field proof.

The determinant calculation there now finishes the proof. In particular the label determinant on $1+I$ is one, although its possible lifts must still be accounted for on the other two modes. All indices and candidate lists used in one update are polynomially bounded, and cosets are merged before the next update.

**Application to partial geometric frames.** Suppose a polynomial-time intrinsic procedure gives polynomially many candidate matches of geometric label subspaces of equal corresponding dimensions in explicit extensions of polynomial degree, covering all actual transporters. Let the algebra of rational endomorphisms fixing every source subspace individually be commutative. Its radical is allowed. For a match, compute the linear space $U$ of label maps satisfying all the indicated subspace inclusions. If an invertible map is present, $U$ is its translate of that algebra. To find such a map or reject, use the regular-module generator procedure of Section 2.3 of [Descent.md](Descent.md). Test the module multiplicities and the invertibility of the resulting generator, rejecting failures. Thus the theorem applies to each surviving match. This is a same-field many-one reduction to ordinary TI by decision. With an arbitrary permutation action on polynomially many intrinsic subspaces one has the stabilizer-chain Turing reduction instead. No claim is made about arbitrary tensors without a recovered commutative restriction.
