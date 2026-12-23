# Tensor isomorphism with determinant constraints

For a field $K$, let ordinary TI ask whether two explicit three-tensors of matching format are in the same orbit under three independent invertible linear maps. Special-linear TI requires determinant one in each mode. Write $\mathrm{TI}(K)$ and $\mathrm{TI}_{\rm SL}(K)$ for the respective downward closures under deterministic polynomial-time many-one reductions on pairs. The question is equality of these classes. Orbit equality on the original tensors is a different statement.

**The unrestricted equality remains open here.** These notes prove the forward reduction for all fields and two sufficient results in the reverse direction. The proofs are analytical and informal. No priority claim is made.

## Results

| Input class | Conclusion |
| --- | --- |
| [A fixed bound on one mode](Slices.md) | Deterministic polynomial decision over varying explicit finite fields, algebraically closed fields and real closed fields in the respective models below. This includes all matrix pencils and permits either GL or SL independently in each mode. |
| [Supports and complementary dimensions](Slices.md) | The same decision theorem applies if support restriction or the stated sequence of complementary transformations reaches bounded width. |
| [Bounded generators for intrinsic filtrations](Volumes.md) | Over any field, a direct polynomial reduction to one ordinary tensor pair, allowing all three mode dimensions and the layer widths to grow. |
| [Flags and exact coefficient cuts](Cuts.md) | Extensions to many named generator spaces, including an explicit family with growing generator count and exponentially growing layers. |

The [finite-field descent lemma](Descent.md) detects whether any top-dimensional geometric component of a fixed-variable locally closed set is defined over the base field. In the slice proof, the full transporter is a homogeneous space with a simply transitive stabilizer action. This extra structure is what turns the component test into rational existence.

The slice result gives polynomial bit complexity for explicit finite fields presented by a polynomial basis with characteristic and irreducible modulus supplied. Algebraically closed fields use arithmetic and equality, and real closed fields use ordered field operations. The direct filtered construction uses arithmetic and equality over arbitrary fields and includes bit bounds over the rationals and finite fields. All format bounds in the slice theorem are fixed independently of the input. No claim of a polynomial bound uniform in the number of slices is made.

## The unrestricted forward reduction

Append one zero coordinate to each of the three modes of both tensors. If $g_i$ are ordinary transporters, then $\operatorname{diag}(g_i,\det(g_i)^{-1})$ are special-linear transporters of the padded tensors.

Conversely any padded transporter carries each intrinsic support to the corresponding support. Indeed contracting against all functionals on the other two modes gives that support, and the inverse changes of functionals are bijective. The padded supports lie inside the old ambient spaces. Restrict the transporter maps to them and extend the resulting isomorphisms to the old spaces using arbitrary complements. Since each tensor belongs to the product of its supports, these extensions transport the original tensors. This includes zero and nonconcise tensors. Padding increases the entry count by at most a factor of eight for positive dimensions.

Thus $\mathrm{TI}(K)\subseteq\mathrm{TI}_{\rm SL}(K)$. For the reverse direction the decision and encoding results above apply only on their stated classes. In particular a concise tensor of growing balanced format need not have either a bounded slice parameter or the required intrinsic small generator spaces.
