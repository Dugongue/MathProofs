# Cohomology gives an exact test for additive lifting translations

A lifting problem with a fixed additive obstruction can distinguish three things: which boundary values extend, which classes of extensions exist, and which symmetries identify them. A finite cochain model gives a separate test for each.

## The comparison theorem

Let \(C,D\) be cochain complexes and \(f:C\to D\) a cochain map. The groups can be arbitrary abelian groups for the structural claims. For a pin \(b\in Z^1(C)\), the source witnesses are \(x\in C^0\) with \(dx=b\). A change of witness \(x\to x'\) is represented by \(h\in C^{-1}/dC^{-2}\) with \(dh=x'-x\). The target pin is \(f(b)\). This defines a functor of witness groupoids. Write \(f_i:H^i(C)\to H^i(D)\) for the induced maps.

**Theorem.** On all source pins, the translation preserves and reflects existence exactly when \(f_1\) is injective. On each solvable source pin the map on witness classes is injective exactly when \(f_0\) is injective, and is surjective onto the corresponding target classes exactly when \(f_0\) is surjective. Accordingly it gives a bijection on witness classes for every pin exactly when \(f_1\) is injective and \(f_0\) is an isomorphism. It gives an equivalence of witness groupoids for every pin exactly when, additionally, \(f_{-1}\) is an isomorphism. For finite class counts, the numerical counts agree for all pins exactly when \(f_1\) is injective and \(|H^0(C)|=|H^0(D)|\). If only some pins are allowed, the existence criterion restricts to their realized classes in \(H^1(C)\). As long as at least one allowed source pin is solvable, the witness and count tests on solvable pins are the same.

**Proof.** Solvability is the vanishing of \([b]\) in \(H^1(C)\). Every class has a representative pin, so the all-pin existence statement is equivalent to injectivity of \(f_1\). For a solvable pin, subtract a chosen source solution and its image on the target side. The class sets thereby identify with \(H^0(C)\) and \(H^0(D)\), and their map becomes \(f_0\). In particular the zero pin suffices for the homogeneous comparison of all solvable pins. For two isomorphic source witnesses, the set of arrows between them is a torsor for \(H^{-1}(C)\). Once \(f_0\) gives injectivity on classes, two distinct source classes cannot become isomorphic. The arrow map on each nonempty set is, after choosing an arrow, the map \(f_{-1}\). This proves the groupoid test. Finally each yes pin has the class count of its degree-zero group, and the zero pin is yes. [Checked additive normalization](PinnedTorsor.lean)

One can test the lifting of every target class over every pin without constructing a candidate witness. The mapping-cone exact sequence gives
\[
 0\longrightarrow \operatorname{coker}(f_0)
 \longrightarrow H^0(\operatorname{Cone} f)
 \longrightarrow \ker(f_1)\longrightarrow 0 .
\]
Thus \(H^0(\operatorname{Cone} f)=0\) is exactly the joint answer-and-surjectivity test, and exact witness-class preservation also requires \(\ker f_0=0\). These are finite integer matrix calculations when the complexes and chain map are explicitly supplied on finite free abelian groups. Smith normal forms and the induced maps on presented groups compute the tests and exact finite counts in polynomial bit time. For a concrete target witness class, solving the cochain equations for a source solution and a target gauge gives a lift in the same model. This uses ordinary classical homological algebra. The point of the criterion is which degrees test which part of the translation. [Standard cone exact sequence](https://stacks.math.columbia.edu/tag/014D)

## When one modulus preserves the full problem

Assume \(C\) is a bounded complex of finite-rank free abelian groups, and write \(H^i=H^i(C)\). Reduce the cochains modulo one \(m\ge 2\), allowing all target cochains over \(\mathbb Z/m\), and use the induced map at every integral pin. The long exact sequence of multiplication by \(m\) gives
\[
 0\longrightarrow H^i/mH^i
 \longrightarrow H^i(C/m)
 \longrightarrow H^{i+1}[m]\longrightarrow 0 ,
 \qquad H^j[m]=\{a:ma=0\}.
\]
The reduction map on \(H^i\) has kernel \(mH^i\) and cokernel \(H^{i+1}[m]\). Therefore the exact simultaneous conditions are as follows.

| Required preservation for every integral pin | Necessary and sufficient condition |
| --- | --- |
| Yes/no answers | \(mH^1=0\) |
| Answers and bijection of witness classes | \(H^1=0\) and \(mH^0=0\) |
| Answers and equivalence of witness groupoids | \(H^1=H^0=0\) and \(mH^{-1}=0\) |
| Answers and numerical class counts, for finite \(H^0\) | \(mH^1=0\) and \(|mH^0|=|H^1|\) |

For the second row, answer reflection forces \(H^1[m]=H^1\). Surjectivity on witness classes then forces this entire group to vanish. For the groupoid row, apply the same calculation one degree lower. For the last row, the target has \(|H^0/mH^0|\,|H^1[m]|\) classes at every yes pin. The finite target count makes a positive-rank \(H^0\) incompatible with equality of counts. All four rows are effective because Smith invariants determine annihilation, torsion, and order.

Here is an explicit distinction between the second and fourth rows. Take the direct sum of \(\mathbb Z\xrightarrow{4}\mathbb Z\) in degrees \((-1,0)\) and \(\mathbb Z\xrightarrow{2}\mathbb Z\) in degrees \((0,1)\). Now \(H^0=\mathbb Z/4\), \(H^1=\mathbb Z/2\), and \(m=2\) preserves all answers and counts. Every yes pin has four classes on either side. The map on those classes has only two image classes, each with two preimages. The target gains two classes from the Bockstein term at exactly the same time as the source classes merge in pairs. A still smaller example is the raw equation \(2x=b\) over integers. Modulo \(2\) the parity test answers correctly for every integer \(b\), and each positive answer has two residue witnesses for its single integer witness.

## Which sets of moduli can preserve all answers?

Let \(S\) be any nonempty set of positive moduli and test existence over each \(C/m\), for \(m\in S\). A pin passes all tests exactly when its class belongs to
\[
 J_S=\bigcap_{m\in S}mH^1.
\]
This subgroup has an explicit formula. Write \(H^1=\mathbb Z^r\oplus\bigoplus_p T_p\), where \(T_p\) is the finite \(p\)-primary part with exponent \(p^{a_p}\). In the free summand, take \(L\mathbb Z^r\) if the moduli have a finite least common multiple \(L\), and take zero otherwise. In \(T_p\), take \(p^{\min(a_p,\sup_{m\in S}v_p(m))}T_p\). The two formulas follow by ordinary integer divisibility and the invertibility of multiplication by integers prime to \(p\) on \(T_p\). Thus the tests reflect all answers exactly when their least common multiple is infinite if \(r>0\), and each torsion prime is tested to at least its exponent. For specified allowed pins, it suffices that their nonzero obstruction classes avoid this explicit subgroup.

Taking all moduli always preserves existence. For the comparison with *compatible* completed cochain witnesses, form \(\widehat C=C\otimes\widehat{\mathbb Z}\). The module \(\widehat{\mathbb Z}\) is torsion-free, hence flat over \(\mathbb Z\), so \(H^i(\widehat C)=H^i(C)\otimes\widehat{\mathbb Z}\). This is the completion of \(H^i(C)\) because the cohomology groups are finitely generated. The map from a finitely generated abelian group to its completion is injective. It is surjective exactly when the group is finite, since each nonzero free factor completes from \(\mathbb Z\) to the uncountable group \(\widehat{\mathbb Z}\). The comparison theorem gives the following exact boundary.

- Integral and completed existence agree for all pins.
- Integral and completed classes are in bijection for all pins precisely when \(H^0(C)\) is finite. This is also exactly when the cardinal counts agree.
- The groupoids agree precisely when both \(H^0(C)\) and \(H^{-1}(C)\) are finite.

Existence of a solution in \(\widehat C\) is equivalently the existence of a solution at every modulus. Along the cofinal chain of factorial moduli the solution sets are finite. If every one is nonempty, the finite intersection property in the product of these sets gives a compatible choice, even when the finite transition maps are not surjective. This contrasting example to the quiver construction gives an exact positive boundary for a familiar local-to-global test, including what it does to actual witnesses.

## Concrete applications

For a finite CW pair and a principal Eilenberg–Mac Lane lifting stage over a prescribed base map with a prescribed boundary lift, take the relative cellular cochains shifted so the lift variables are in degree zero. An obstruction cocycle goes in degree one, its cohomology class is the extension obstruction, and the degree-zero group acts simply transitively on the homotopy classes once the obstruction vanishes. The arrow group is the next lower group of relative cohomology if paths are taken up to homotopy. These follow either from the cochain model of the principal fibre or from cohomology representability and the relative mapping-space sequence. In this model changing a coefficient group or an explicitly supplied cochain map is tested directly by the theorem. For a fixed topological target and restricted pins, use only the obstruction classes actually realized by those pins. [Hatcher, representability and obstruction-theory background](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)

For a fixed pair over integer coefficients, the three governing groups in this stage are \(H^{n+1}(X,A;\mathbb Z),H^n(X,A;\mathbb Z),H^{n-1}(X,A;\mathbb Z)\). For example, a degree-one lift into \(K(\mathbb Z,1)\) with a point pinned in \(X=S^1\) has integral classes indexed by the degrees \(\mathbb Z\). Completion preserves existence and changes that class set to \(\widehat{\mathbb Z}\). Taking a point-pinned Moore space with reduced integral cohomology \(H^n=\mathbb Z/4\) and \(H^{n+1}=\mathbb Z/2\), obtained for \(n\ge3\) as \(M(\mathbb Z/4,n-1)\vee M(\mathbb Z/2,n)\) with \(M(A,j)\) denoting the Moore space with reduced homology \(A\) in degree \(j\), realizes the finite equal-count but nonbijective reduction example in the relative cochain model. Separately, the scalar-unit diagram calculation in the tensor paper gives finite abelian groups with exactly this obstruction, class, and symmetry pattern whenever a centroid diagram is prescribed.

The written theorem concerns an additive stage with the remaining input held fixed. In a tower where prior lifts change the later differential or the allowed pins, the theorem applies to each fixed stage input. A uniform classification of the whole tower additionally needs a model for the interaction between these stages.
