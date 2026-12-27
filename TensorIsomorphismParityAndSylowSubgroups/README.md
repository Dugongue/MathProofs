# Tensor isomorphism, parity and Sylow subgroups

Seven research notes for review. The counting results cover both ordinary and special-linear comparison. The algorithms using ordinary tensor decisions cover specified classes of inputs. The unrestricted polynomial-time reduction of special-linear to ordinary tensor isomorphism over $\mathbb F_3$ remains open here.

## One verifier for finite fields of all sizes

For every fixed integer $m\ge2$ we obtain
$$
\mathrm{TI}_{\mathrm{fin}},\quad \mathrm{TI}_{SL,\mathrm{fin}}
\quad\in\quad\mathrm{Mod}_m\mathrm P .
$$
The subscript denotes a finite field **included in the input** by a binary prime and a monic irreducible polynomial. In particular one parity verifier works for every such field. The result also allows simultaneous prescribed products of determinant powers. The input tables are explicit and of bounded order. Infinite fields are outside this statement.

* [A short parity proof](twentytwo-parity.md) explains the counting idea over $\mathbb F_3$. An orbit of size $s$ contributes $s^2$ pairs, which has parity $s$. A general form uses an odd number of marks and a polynomial-time local comparison procedure.
* [The uniform theorem](twentytwo-uniform.md) covers large binary characteristics and unbounded field degrees. It avoids enumerating vectors in constant-dimensional blocks over a large field. Unique auxiliary field choices prevent extraneous witness multiplicity. The proof includes the extension to every fixed modulus, adaptive decision reductions and modular-oracle search.
* [Exact signed counts](twentytwo-arithmetic.md) gives a different bound under a group promise over a fixed finite field. One signed count is exactly zero or one as an integer, independently of the modulus. It handles a normal Sylow subgroup in defining characteristic with nilpotent quotient supported on a fixed finite prime set. The proof uses canonical subgroup encodings and cancellation along chains. It gives no unrestricted SPP claim.

## When ordinary TI decisions suffice over the ternary field

Take the joint action on any selected vertices. An attainable determinant vector and the image of the source automorphism group determine all attainable signs. All original equations are retained in the ordinary decision queries. Arbitrary unselected vertices are allowed.

* [Growing a visible two-subgroup](twentytwo-growth.md) starts from any supplied two-subgroup on the selected spaces, uses ordinary comparisons to test whether it can grow, and obtains a Sylow subgroup when the commutant has small orbits on a basis as specified there. The starting groups on the two objects need no correspondence. In particular diagonal signs with logarithmic weight multiplicities suffice, with no restriction on relations among distinct weights. The method recovers actual comparison matrices on the selected spaces.
* [Arbitrary radical layers](twentytwo-radical.md) intersects the commutant with an available algebra of linear restrictions. For simple factors $M_{a_i}(\mathbb F_{3^{e_i}})$ of the resulting semisimple quotient, the cost is $2^{O(\max_i a_i e_i)}$ times a polynomial with ordinary TI decisions. The radical can be arbitrarily large.
* [Binary decompositions](twentytwo-algebra.md) supplies the alignment theorem used in growth. Given Sylow generators on both sides, the only remaining sign costs come from absolute linear characters. The multiplicities of nonlinear constituents are unrestricted for this sign conclusion.
* [Unmatched diagonal signs](twentytwo-geometry.md) gives a direct argument under stronger separation hypotheses by grouping coordinate planes. It does not require the permutation Sylow algorithms used in growth.

The gap is particularly visible on rigid diagrams. Their only possible starting subgroup is trivial. If the available algebra stays a full matrix algebra on a large vertex, the algorithms here give no polynomial bound. The unconditional parity verifier still works there. No step in that verifier makes an ordinary TI decision oracle evaluate the parity of its accepting paths.
