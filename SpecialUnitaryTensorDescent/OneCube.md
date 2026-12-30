# One determinant on a balanced cube with a binary presentation

Throughout this note $K=\mathbf F_4$, $\bar z=z^2$ and all three actions are independent. A balanced cube is a three-tensor with equal side lengths whose three matrix flattenings $A$ satisfy $A\bar A^t=I$. A binary presentation is a tensor with entries in $\mathbf F_2$ obtained by a change of basis in each mode. Specify unitary or special unitary changes as appropriate.

The goal is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) over this field. The statements below isolate an equivalent remaining test. They do not supply a reduction of that test to ordinary TI.

## 1. Single-cube problem

The input is one based balanced cube $B$ of odd side length divisible by three. Make the following promises.

* There is a binary presentation by ordinary unitary changes. No presentation or change is supplied.
* Every unitary comparison from $B$ to $\bar B$ has determinants one on modes two and three.
* If $B$ and $\bar B$ are special unitarily equivalent then $B$ has a binary presentation by special unitary changes.

Ask whether a unitary comparison from $B$ to $\bar B$ has determinant one on the first mode. Equivalently, ask for a binary presentation by special unitary changes. In the reverse implication here if $U B$ is binary, then $\bar U^{-1}U$ sends $B$ to $\bar B$.

**Theorem.** The following statements are equivalent for deterministic polynomial-time many-one reductions over $K$.

1. Arbitrary special-linear three-tensor isomorphism reduces to ordinary three-tensor isomorphism.
2. The single-cube problem reduces to ordinary three-tensor isomorphism, with correctness required only on the promise.

The implication from 2 uses one initial ordinary comparison and thirteen independent uses of the putative reduction, all packed into a single ordinary comparison. In particular this implication requires no test for the promise. The assertion concerns reductions to ordinary TI. It does not claim that a general three-determinant test reduces by a single query to one determinant.

## 2. From any pair to one cube

First let $T,S$ be arbitrary tensors of matching format. We describe a construction $B(T,S)$ without any promise on the pair, establishing the following three equivalences.

| For the input | For the output |
|---|---|
| Ordinary linear comparison exists | Ordinary unitary comparison to the conjugate exists |
| Ordinary linear comparison exists | Binary presentation by unitary changes exists |
| Special-linear comparison exists | Special unitary comparison to the conjugate exists, equivalently a binary presentation by special unitary changes exists |

Apply [cyclic descent](CyclicDescent.md) with $s=d=2$ and obtain $X$. Its output is concise with all dimensions divisible by three, by the [three-character construction](../DeterminantCharacterReductions/ThreeCharacters.md). Write $B(T,S)=S_*(X)$ for the [balanced embedding](Balanced.md) with the [conjugation-compatible choice](BalancedConjugate.md). These constructions are applied before attempting any comparison. The embedding commutes with coefficient conjugation and takes the profile of all ordinary comparisons to the profile of all unitary comparisons by componentwise inversion. This gives the first equivalence by the cyclic block description and gives the special comparison equivalence by Theorem 1 of cyclic descent.

For either group, if the input comparison exists, the shift around the cycle using a comparison and its inverse has product identity after the successive conjugations. Its preferred lift still has that property. Section 3 of cyclic descent gives a change from $X$ to a binary array $X_0$, omitting the determinant normalization in the ordinary case. The profile statement for $S_*$ gives a corresponding unitary comparison to $S_*(X_0)$, special when required. This is a binary array by conjugation compatibility. The converse follows by composing a change with its inverse conjugate. This proves the table.

In particular, even without promises, the decision problem for arbitrary special-linear TI is many-one equivalent to special unitary comparison of balanced cubes with their own conjugates, with all three determinants imposed. For the reverse direction, supply the three standard Hermitian forms using the basis squares inside symmetric squares and apply the three-character construction retaining all three determinants. This reverse direction needs no binary-presentation hypothesis.

## 3. Reducing to a single determinant under the promise

Take one of the thirteen nonzero linear functionals $\ell$ on $\mathbf F_3^3$ up to nonzero scalar. Identify $K^\times$ with $\mathbf F_3$ additively via a fixed generator. On the original pair first apply the three-character construction with outputs $(\ell,0,0)$ in exponent notation. Use the resulting pair as input to Section 2. Since the second and third reported determinants are now always one, they remain one in every comparison to the conjugate after cyclic descent. Indeed the two blocks are compared in opposite directions and each block has those two determinants one. They remain one under the balanced embedding as well.

Include the ordinary comparison of the original pair as a conjunct. If it passes, **all thirteen** resulting cubes satisfy all three promises by the table and the preceding observation. The answer on the cube indexed by $\ell$ is precisely whether the original profile meets $\ker\ell$.

For completeness, a nonempty profile is an affine subspace $x+H$ of $\mathbf F_3^3$. If $0$ belongs to it then it meets every kernel. Otherwise some functional annihilates $H$ and is nonzero at $x$, by extending a basis of $H$ first by $x$ and then to a basis of the whole space. Its kernel misses the profile. There are $(3^3-1)/2=13$ projective choices. Thus passing all tests is equivalent to the existence of **one** comparison with the three desired determinants.

Apply the assumed polynomial-time promise reduction to the thirteen cubes. On a pair failing the ordinary conjunct their answers can be arbitrary. Use a polynomial clock and a default valid output for malformed answers if needed. Pack all ordinary comparisons into one using disjoint names and the three-character construction with trivial characters. This proves 2 implies 1. Conversely the reverse direction of the table followed by 1 proves 2.

## 4. What the promise leaves unknown

There are genuine negative inputs on the promise. Start with the one-entry tensors $1,\omega$ where $\omega$ generates $K^\times$. Their ordinary comparisons have product of the three determinants exactly $\omega$. Take $\ell$ equal to the sum in exponent notation. The resulting cube has a unitary binary presentation and fails the single-determinant test. By contrast starting with $1,1$ gives a positive input. In both cases the dimensions and the three Gram matrices coincide.

There is a simple description of the missing information. For any cube on the promise, let $H\le K^\times$ be the first determinant image of its unitary automorphisms. The first determinants of unitary comparisons to its conjugate form one coset $aH$. If $H$ is nontrivial every value is available. Otherwise a unique value is forced.

More precisely, take any unitary $U$ sending $B$ to any binary array and write $u=\det U_1$. Then
$$
 aH=(u/\bar u)H=u^{-1}H .
$$
The second and third determinants of $U$ must be one, since $z/\bar z=1$ in $K^\times$ implies $z=1$. Conversely precomposition by a unitary automorphism realizes every first determinant in $uH$ while retaining the same binary array. All such automorphisms have second and third determinants one by the nonempty comparison promise. So $uH$ describes the first determinants for **all** unitary binary presentations, including different resulting binary arrays.

The unknown phase can thus be read from any actual unitary descent, up to the source automorphism image. Neither a descent nor this image is provided by the mere existence of an ordinary comparison. The residual task is to recognize the neutral coset using ordinary TI.
