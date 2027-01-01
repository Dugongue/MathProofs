# Prescribed determinants for rigid tensors

**Result.** For each source class below, comparison with any target by invertible matrices of prescribed nonzero determinants reduces to one ordinary three-tensor isomorphism instance over the same field. This includes determinant one in all three sites. Over represented finite fields the proofs give deterministic polynomial-time decision directly.

These are informal proofs for independent review. They address the direction asked about in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted inclusion of special-linear TI in ordinary TI remains open here.

## Source classes

* [Wedge projectors](Koszul.md) give explicit tests passing on a dense open subset of the entire tensor space in **every characteristic** for
  $$
  (n,\ h\binom nk+l(k+1),\ h\binom n{k+1}+l(n-k)),
  \qquad n\ge5,\quad 1\le k\le(n-1)/2,\quad h\ge1,\quad l\ge0 .
  $$
  This includes $(n,n,\binom n2)$. The parameters can all vary. [The pole calculation](Poles.md) proves nonemptiness, including in characteristic two. [Pencils](Pencils.md) give a second open test covering $(n,2s,s(n-1))$ for $n\ge6,s\ge2$ in characteristic zero or characteristic greater than $\max(n,s)$.
* [Balanced tensors](Balanced.md) cover **every** cube of side $n\ge2c+2$ admitting a sum of $n+c$ simple tensors over the algebraic closure with every $n$ columns independent in each factor, for any fixed $c\ge2$. There is also a distinct-weight version for $c=1$. No presentation is supplied. This is a condition on factor data, with no density claim in the full cube.
* [Configurations](Configurations.md) recover unordered rank-one lines and use a bounded space of relations among their powers. The degree and the difference between the number of labels and each of the two factor dimensions may grow. [Matched rational normal curves](Curves.md) are covered for arbitrary degrees at least two with the stated number of labels. The examples include tensors over every fixed finite field with only scalar geometric stabilizers and no rational rank-one labels.
* [Extensions](Extensions.md) allow decreasing complementary-space steps. Over finite fields the new families can also be combined with the earlier hidden-summand theorem, with no bound on the number of summands.

The tests are on the input tensor in arbitrary bases and allow permutation of the three roles. A dense open assertion refers to the algebraic closure. A specified tensor over any field must pass the indicated tests. No bound on a mode size or on a pair commutant is needed. In particular the wedge and balanced proofs include families whose only infinitesimal symmetries are scalar triples of sum zero. Their pair commutants are full matrix algebras and they admit no nontrivial direct sum.

## Proof strategy and cost

For the wedge families the inverse of a restricted exterior multiplication map produces a projector. Partial traces of products of its contractions span an entire matrix algebra or give a scalar common commutant. This recovers a comparison up to scalars. For background on Koszul flattenings in tensor decomposition see [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344). The rank proofs here are given directly.

For the configurations there may be multiple comparisons even modulo scalars. A finite étale algebra records their projective choices with their field of definition. [The final reduction](Algebra.md) puts the determinant equations in a finite commutative algebra and compares its multiplication tensor with the self-comparison version. It retains inseparable powers and tests existence over the original field.

The cost measure over arbitrary fields is polynomially many field operations and equality tests in the dense size, with polynomial output dimension. This does not assert a bit bound over arbitrary number fields or a projection reduction. Over finite fields the time bound is polynomial in the dense size and $\log q$ with standard field representations. All conclusions concern decision. In the single-projective-comparison case the ordinary comparison itself is also recovered.
