# One cubic kernel suffices for unrestricted ternary orientation

Let $k=\mathbb F_3$. Given $Q\subset S^2V$ define
$$
N=S^2 V/Q,\qquad H(Q)=\ker(V\otimes Q\longrightarrow S^3V)
$$
by ordinary multiplication. Specify bases on the two kernels when comparing two instances. The question asks whether some $g:V\to V'$ taking $Q$ onto $Q'$ induces a prescribed determinant sign on $H(Q)\to H(Q')$. Only maps induced by such a $g$ count.

**Theorem.** This test is equivalent under constant-query deterministic polynomial-time reductions to unrestricted special-linear three-tensor isomorphism over $k$, even on the domain
$$
n=\dim V\equiv1\pmod4,\qquad
c=\dim N\text{ even},\qquad VQ=S^3V.
$$
For the forward reduction one can require $c=O(n)$ and a surjective product with no common radical. No quartic terms, Frobenius correction or second residual space are needed on these instances. The target test still asks for a determinant sign.

## Identity

Write $v=\det g$, $w=\det(S^2g|_Q)$ and $z=\det(g_N)$ for the quotient sign, initially in compatible frames. Put $m=\dim Q$. For odd $n$ one has $wz=v^{n+1}=1$. Surjectivity yields
$$
\det(g_H)
=v^{m+\binom{n+2}{2}}w^n
=v^{c}z.
$$
Indeed $\det(S^3g)=v^{\binom{n+2}{2}}$ by counting the occurrences of one variable on cubic monomials, and elementary transvections have determinant one in that representation. The difference of $\binom{n+2}{2}$ and $\binom{n+1}{2}$ is $n+1$, even. Thus for even $c$ the single kernel sign equals the quotient sign. This is the opposite parity of the even-dimensional input used for the earlier degree-six transfer.

Explicitly, in the sequence for $S^2V$ let $P$ have columns a $Q$ basis and lifts of an $N$ basis in the monomial frame. In $V\otimes Q$ let $R$ have columns the given kernel basis and lifts of the cubic monomial basis in the product frame. Use primes for target frames. Then
$$
wz=\det P/\det P',\qquad
\det(g_H)=v^c z\cdot(\det P/\det P')(\det R/\det R').
$$
This follows by writing the two maps in those adapted frames. Thus arbitrary basis choices only change the requested sign by a known constant.

## Forward reduction

Apply the output-only character construction of [A single quartic syzygy suffices](ten-algebra.md) through the construction of its spaces $M,N$, with one change. Adjust the number of isolated dummy markers to make $u+b+t+1$ **odd**. Choose the distinct even pad dimensions with the final pad large enough that $\dim M\equiv1\pmod4$. This is possible by increasing it by two if necessary. The marker graph, its edge parity and every pad parity condition are unchanged. In particular the output dimension remains even. The rank threshold in that construction uses the revised $t$.

For clarity, $M$ contains the original two inputs, the pads, the individual markers and one common marker. The output consists of the original output, copies of each marked input, two copies of each pad and the edge lines. The individual marker degrees in the graph have the parity of their designated input dimension. Thus the two pad determinants cancel and all marker scalars have even exponents on $N$. The number of copies of each original input has the parity of its requested exponent. The same intrinsic kernels recover every original transporter, and every such transporter extends. There is no common radical: test against each pad to eliminate all marker coefficients, then against the markers to eliminate all remaining coordinates. All auxiliary dimensions are linear in the sum of the original dimensions and $c=O(\dim M)$ by the pad lower bounds.

Set $V=M$ and use the kernel of its symmetric product for $Q$. The triangle-free support and zero squares on the basis force every cubic monomial to have a factor in $Q$, so multiplication onto $S^3V$ is surjective. The identity above now transfers each output character directly to $H(Q)$. The support, automatic-sign and affine-separation argument in the companion construction applies unchanged. One may use at most seven character tests and two opposite tests for nonemptiness. All are nonadaptive and an ordinary-equivalence promise is preserved.

## Reverse reduction

Start on the stated domain. Form $\widetilde V=V\oplus k e$ and extend the quotient product to $N$ by killing $e$ against everything. Its kernel $\widetilde Q$ has codimension $c$ and $\dim\widetilde V\equiv2\pmod4$. The possible quotient maps on $N$ are unchanged. Indeed every original transporter extends by sending the added basis vector to its counterpart. Conversely every extended transporter descends modulo the common radical, which is the old common radical plus the added line. After descent lift across arbitrary splittings on the original spaces and any isomorphism of their common radicals. The dimensions match, and the products factor through these quotients. This proves the assertion even without a zero-radical promise.

Use the unital algebra
$$
k\oplus\widetilde V^*\oplus\widetilde Q^*
$$
with radical product dual to inclusion and radical cube zero. Its radical square is the last summand by surjectivity. Its dimension is even since $\dim\widetilde Q$ is odd. The radical filtration forces any algebra isomorphism to induce a transporter of $\widetilde Q$ by inverse duality. Conversely every such transporter lifts. Its algebra determinant equals the quotient sign on $N$ up to known frame changes because $\dim\widetilde V$ is even. For multiplication isotopies the two input maps are a common algebra isomorphism followed by multiplication by units, and the output uses their product. This follows by evaluating at the two units and dividing by their images. Unit multiplication is triangular with the residue scalar on each layer and hence has determinant one. All three signs therefore agree. A simultaneous change of target algebra basis of determinant minus one reverses all three if required. One special-linear decision suffices.

## Scope

The kernel has dimension $n(\binom{n+1}{2}-c)-\binom{n+2}{3}$, which is cubic for the constructed instances as dimensions grow. A single kernel is therefore not a bounded-size sign gadget. Its orientation may equally be sought on the much smaller quotient $N$. The identity permits choosing whichever representation gives better cancellation in the [linear category test](ten-joint.md). In particular it does not justify inferring a sign from the dimension of either representation.
