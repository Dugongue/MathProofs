# Four comparison and reconstruction problems

These standalone manuscripts are research proofs for independent review. Each TeX file includes its bibliography. Compile with pdfLaTeX until references resolve. No external data, computational experiments or proof assistants are needed.

## 1. [Directed diameter and subquadratic synchronization on cyclic groups](cyclic.tex)

Fix a generating translation alphabet on a cyclic group of order n. Let R be the worst reset threshold over synchronizing completions and D the directed diameter. The main statement is that R is subquadratic along a sequence precisely when D is sublinear. Inverse-closed alphabets have sharp asymptotic maximum n²/2. The paper also treats exact thresholds for a single specified defect-one letter and asymptotics for prescribed integer jumps.

**Priority.** [Thompson, Regular clusters and the Černý bound](https://hexagonmath.org/2611.01512v2) already treats every finite group. The cyclic case is included as an alternative proof. The quantitative results are the reason for this paper.

**Checks for readers.** When working backwards from a singleton, a shrinking idempotent removes the last point of the interval. It cannot reduce the translation cost between increases. For the upper bound the first average eliminates quotient frequencies and the second separates lifts. The two costs must fit independently. In the signed version the order-two frequency requires separate treatment.

## 2. [Schemes of large planes on smooth hypersurfaces of fixed degree](planes.tex)

The degree is fixed and the vector rank of the planes grows. Over infinite fields the construction identifies an interval of whole plane schemes on one smooth hypersurface. A second construction gives smooth families in characteristics dividing the degree minus one, including over small finite fields. The integral family controls plane schemes after arbitrary base change. Its smoothness assertion is narrower.

**Priority.** [The earlier paper on lines](https://hexagonmath.org/2612.00619v1) already controls several ranks when the degree can grow. Here the target is fixed degree, including cubics over infinite fields, and a growing interval of ranks. The characteristic-p construction does not settle smooth cubics over every odd finite field.

**Checks for readers.** Exclusion of extra geometric planes and generation of the correct ideal at prescribed planes are separate tasks. The latter requires generation modulo the maximal ideal times the target ideal. The finite-grid argument must exclude witnesses over an algebraic closure. The obstruction limiting the interval applies to the specified ruling.

## 3. [Canonical multiplication tables for groups with central solvable radical](radical.tex)

The goal is a multiplication table determined by a single isomorphism class, together with a labeling and automorphism generators. The method uses restrictions of cohomology classes, products of generator orders, and nested objects on a logarithmic number of atoms. Extensions beyond central radicals carry explicit module hypotheses.

**Priority.** [Qiao and Zhang, Theorem 9.1](https://arxiv.org/pdf/2612.33273) give a prior general isomorphism-coset claim in the multiplication-table model. No priority is claimed here for deciding isomorphism of central-radical groups. Canonical output on a single input is the distinct target. See also [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) for combinatorial object canonization.

**Checks for readers.** The procedure must preserve the entire family of allowed choices under transport of the simple factors. It must account for shared word objects, all normalized lifts and the diagonal endomorphism blocks. Canonical quotient coordinates must give canonical representative rows for the extension even when different trials attain the same minimum.

## 4. [Tensor isomorphism among smooth hypersurfaces with one zeta function](fano.tex)

For fixed prime p, tensor comparison over explicit finite extensions of the prime field is encoded by abstract isomorphism of smooth degree p+1 Fano hypersurfaces over the prime field. Same-format outputs agree on extension counts and on the functor restricted to finite commutative algebras. Binary outputs are rational cubics. Interpolation gives the optimal order of the exponent for the number of geometric isomorphism classes in such a family. A companion result treats linear comparison of gradient maps conjugate as permutations on finite extensions.

**Priority.** [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [the characteristic-free polynomial comparison paper](https://hexagonmath.org/2612.09300v1) provide baselines for unrestricted forms. This manuscript imposes simultaneous geometric and arithmetic restrictions. Natural agreement on finite algebras also follows from equal zeta functions for smooth schemes of the same pure dimension. The explicit perfect-field comparison gives a further statement.

**Checks for readers.** Full polarization erases Frobenius terms, so the reverse reduction on arbitrary input equations uses their entire symmetric-power vectors. For exact lift counts the binary case uses alternating pairings and extra axis shifts. A determinant-one substitution in the ambient coordinates imposes no separate determinant conditions on the recovered tensor maps. The size estimate bounds points on a geometric orbit including substitutions defined over larger fields.

## Status

The literature comparisons identify specific overlaps and motivate the scope of the manuscripts. They do not establish exclusive priority. Independent mathematical review remains outstanding.
