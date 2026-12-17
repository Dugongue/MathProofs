# Symbolic powers and invariant fibers

Informal research results for review. These are proposed proofs, without formal verification or a priority claim. The two main arguments have separate inputs.

## Commutative algebra

1. [Ordinary and symbolic powers](Powers.md). The proposed equality for the symplectic pairing ideal is stronger than finite generation. The other equality concerns the entire reduced union defined by a generic matrix product. The key step is passing a highest-weight truncation through multiplication in arbitrary characteristic. The symplectic proof uses Hu's tensor theorem.
2. [Complementary ranks](Complexes.md). A simultaneous formula for intersections of symbolic powers using minors and entries of a matrix product. The additional step to check is the lifting of determinant characters through the determinantal ideal. The formula requires complementary rank bounds.
3. [Regularity slopes](Slopes.md). Exact largest generator degrees and limiting regularity slopes from the first two arguments.
4. [Transfer](Transfer.md). The symplectic result passes to fixed nonzero symplectic Grams, reduced symmetric Gram fibers in characteristic two and the full tensor fibers on the charts below.

[Pandey, Tarasova and Walther](https://arxiv.org/abs/2310.01816) pose Noetherianity questions. [Hoang and Tam](https://arxiv.org/abs/2612.20514) report finite generation. The issues here are equality of filtrations, explicit generators and quantitative consequences. The arguments do not depend on the latter preprint.

## Characteristic-two geometry

1. [Ordinary Gram equations](Gram.md). The primary, Cohen–Macaulay, Gorenstein and flatness criteria apply to arbitrary attained matrices. The proof uses the independent-column and Pfaffian arguments of [Trace](Trace.md), sections 2–4, and the symplectic nullcone result cited in [Fibers](Fibers.md). No symbolic-power equality is required.
2. [Quotient charts](Quotient.md). Simultaneous marked-vector transfer, finite generation, unique factorization, and the local quotient by the two domain groups.
3. [Full invariant fibers](Fibers.md). A symplectic nullcone bundle gives normality, strong F-regularity, class groups, singular strata and a flatness test.
4. [Missing values](Image.md). In even ambient dimension the quotient can miss smooth points. The construction works for every middle dimension at least three with even largest dimension at most the product of the others.
5. [Trace fibers](Trace.md). The finite trace list and the full invariant ring give different scheme structures. The trace calculation determines their comparison, including generic length and the exact support of nilradical powers.

## A single example linking the results

In the two by three by six example of [Image](Image.md), the ordinary alternating Gram has rank four. The full invariant fiber is smooth, with an affine plane's worth of closed orbits, and the quotient is not flat there. The trace fiber has that same reduction. In [Trace](Trace.md) the data are $d=3$, $J=1$, $L=5$, $h=2$. Its generic multiplicity is $2^8$. The ninth nilradical power is supported precisely at rank four and the tenth vanishes. Thus the rank-four closure is embedded, even though the reduced fiber is smooth. All these assertions concern bilinear isometries in characteristic two.
