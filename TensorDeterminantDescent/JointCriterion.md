# Combining one hidden classical action with simultaneous determinant constraints

The question of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) asks about the unrestricted relation between special-linear and ordinary tensor isomorphism. The results here are sufficient conditions for a deterministic polynomial-time many-one reduction. This note gives a joint criterion and explains how to use the accompanying results without assuming independence between determinant tests.

## 1. A joint reduction with one remaining action

Over a fixed finite field $k$ identify the scalar group with $R=\mathbf Z/(q-1)$, written additively. The case $q=2$ is immediate. Let $g$ denote a comparison of bounded-order named data, and $d(g)\in R^3$ the three desired determinant coordinates. We seek $d(g)=\tau$. Additional visible subquotients are allowed. Use one of them, $V$, for the character $v(g)=\log\det(g_V)$.

Suppose the following data of polynomial size are available.

1. A vector $x(g)$ of scalar characters recorded on named lines by ordinary marks. Every comparison extends to these marks and the recorded scalars are forced. Use fixed frames at both ends. Under composition the values add, so in particular they are homomorphisms on self-comparisons.
2. Further determinant characters $z(g)$ which need not be readable by ordinary marks. For every comparison we have known affine equations over $R$
$$
 A x(g)+B z(g)+c\,v(g)=b,\qquad
 d(g)=d_0+E x(g)+F z(g)+u\,v(g).
 \tag{1}
$$
On source automorphisms the corresponding homogeneous equations hold with the same left-hand matrices. This is automatic by taking differences if any comparison exists. We require the homogeneous statement separately to cover empty comparisons.
3. A subgroup $J$ of the **joint** image $d(\operatorname{Aut})$ on the source, with
$$
 F(\ker B)\ \subseteq\ J.
 \tag{2}
$$
It is enough to know any subgroup satisfying both inclusions.

Assume that the original projection of the source automorphism group to $V$ contains one of the natural groups in *Classical projections of tensor stabilizers without supplied forms*. All marks declared visible or readable above must extend every source automorphism as well as every cross comparison.

**Theorem.** Under these hypotheses the simultaneous test reduces to one ordinary three-tensor comparison over $k$. Neither generators of the projected group nor its invariant form are needed.

**Proof.** Branch over $r\in R$. In a branch retain all ordinary data and the lines for $x$. Introduce free invertible scalars $z$ on new lines and impose the ordinary equations
$$
 A x+B z=b-c r,\qquad E x+F z=\tau-d_0-u r .
$$
Use line multiplications and powers for the left sides, with the final scalars prescribed by marked vectors. A commutator of source automorphisms has $x=0$ and extends with $z=0$, since the constraints on self-comparisons are the homogeneous versions of these displayed equations. Thus the new ordinary system retains the action of the entire derived subgroup of the original source group. One must avoid imposing a determinant equality on $V$ at this stage.

Apply the strengthened version of the classical theorem to prescribe $v(g)=r$ on this system. Its proof uses the commutator containment just established. In particular a reflection or norm-one correction, when needed, is obtained **inside** the augmented source group, where it preserves the scalar equations.

A comparison with the desired three determinants extends using the actual $z(g)$ in the branch $r=v(g)$. Conversely a passing branch gives an underlying comparison $g$ with $v(g)=r$ and formal values $z$. Equation (1) implies $z-z(g)\in\ker B$. Hence
$$
 \tau-d(g)=F(z-z(g))\in J .
$$
Precompose $g$ by any source automorphism realizing this difference on the original three roles. This final correction need not preserve the branch, since the objective concerns only the original data. The constant disjunction of ordinary comparisons is again an ordinary comparison by the guarded addition construction in *Determinant comparison with a hidden classical form*. This proves the theorem. $\square$

The condition (2) is a module inclusion over a finite cyclic ring. One can test it by Smith reduction. Equivalently for each character killing $J$, its composition with $F$ must vanish on $\ker B$. The argument never selects three unrelated maps to satisfy the three target coordinates.

### A visible filtration example

Suppose each role has a comparison-invariant filtration, presented with the inclusions and quotient maps, or recovered in polynomial time and preserved by all comparisons and self-comparisons. Use bases adapted to it. Determinants multiply over the consecutive quotients. Include the ratio of target to source basis determinants in $d_0$.

* For pieces of dimension $O(\log L)$, where $L$ is explicit input length, successive exterior products supply $x$. There can be polynomially many pieces.
* Permit arbitrarily many copies of one large $V$, its dual, and products with the small pieces, whenever the identifications themselves are transported. If the two maps on factors are $P,Q$ with dimensions $a,b$, the product contributes $b\log\det P+a\log\det Q$. This gives the column of $v$ in (1). The projection on $V$ must satisfy the classical promise.
* Other large pieces can be left in $z$ when the displayed equations and (2) hold. For instance if two large pieces must have inverse determinants and occur with identical multiplicities in each measured role, their entire contribution cancels. The individual maps can be arbitrary. Alternatively the difference can be a multiple of a known joint automorphism value.

This extends the approach in *A single ordinary comparison from partial determinant information*. A single large action can now be removed even if it influences all three target coordinates and cannot be removed by the correction subgroup. For example, on roles $V,V^*,V\otimes V$ with their evaluation and product maps the weights on the same unknown determinant are $1,-1,2\dim V$.

## 2. What follows for the unrestricted question?

The following distinctions matter when combining reductions.

**Simultaneous versus separate probes.** In $G=R^3$, a fixed linear transfer of profiles from the requirement $H$ to $K$ exists precisely when $G/H$ embeds in $G/K$. Lift the injected quotient map by arbitrarily lifting the three generator images, all killed by $q-1$. Conversely singleton profiles force the required kernel. The quotient types give the upper bound $\prod_{p^e\parallel(q-1)}\binom{e+3}{3}$ on the number of degrees appearing this way. But $R^3$ does not inject into $R$ for $q>2$. The cyclic probes for membership of zero in an affine coset work as a **conjunction** by character separation. If the one-determinant comparison reduces to ordinary TI, these probes can all be made ordinary and conjoined, proving the full reduction. The converse uses the compiler retaining one character and putting zero in the other two. Equivalence of these two endpoint questions does not give a single one-determinant output for three tests. The simultaneous-list hypothesis in *From simultaneous determinant comparisons to ordinary tensor isomorphism* is additional.

Even checking just the three individual coordinates fails. Over $\mathbf F_3$ the affine set $\{(1,0,0),(0,1,0)\}$ in sign bits meets every individual zero hyperplane but misses the origin. The exact probe counts in *Affine determinant probes at prime powers* apply to the specified coset queries. The adaptive proof cannot presume a unique active line for an arbitrary subgroup.

**Known transporters.** [Qiao and Zhang, Theorem 8.1](https://arxiv.org/pdf/2612.33273#page=77) states a deterministic complete transporter bound for a supplied matrix subgroup, with time $q^{O(n_1+n_2+n_3)}$ times a polynomial in the input length. Taking that theorem as given, input the product of the special linear groups directly, generated by elementary transvections with parameters from a prime-field basis. Row elimination gives generation, and dimension one needs only the identity.
 Alternatively ask for the ordinary coset on the original dimensions. Map its representative and generators to the three determinants **jointly**. For a fixed field this yields the whole joint profile within the same bound, by closure in a fixed finite group. Neither argument makes a polynomial-time decision reduction to ordinary TI. Substituting an arbitrary polynomial-size compiled tensor into a singly exponential bound need not preserve the original linear exponent.

**Forms and flags.** Even with a known form, special orthogonal transitivity on all maximal singular flags can fail. On the split plane $Q(x,y)=xy$ over an odd field the two singular axes are exchanged by determinant-minus-one isometries only. The classical result here instead forces lifts in large dimensions and recovers Gram entries on short frames by pointed comparisons. Every corrective transformation uses a lift on the whole system. Mere irreducibility does not produce the form or such a lift.

**Hyperbolic intersection.** On $V\oplus V^*$ the embedding $g\mapsto g\oplus g^{-t}$ preserves $Q(x,f)=f(x)$. It fixes the entire maximal singular subspace $V\oplus0$ setwise. Its intersection dimension with the image is always $\dim V$, including for $g=\operatorname{diag}(a,1,\ldots,1)$ with $a$ nonsquare. Thus this intersection test cannot impose even the square-class condition on $\det g$.

**Which obstructions apply.** The exact largest-space bound $\binom n{\lceil n/d\rceil}$ for sufficiently large $n$ in the one-role attachment theorem concerns fixed marked data with all required lifts, counting the largest individual space. The degree-free rational obstruction uses its specified equivariance and field hypotheses. The oriented flag orders allowing many witness-preserving branches and the affine orders on character profiles are distinct models. The fifteen binary types in *A classification of two determinant conditions by matrix pencils* concern its correction format. None of these results gives an unrestricted separation. Nor does an adjoint radical filtration by itself identify the projected automorphism groups of its pieces, force their independence, or supply a bounded base. Even an elementary abelian group acting by independent swaps on $b$ pairs and fixing $2^b$ further labels has polynomial order in its degree and needs $b$ points to kill its action.

## 3. Routes through this collection

| Starting data | Strongest directly applicable conclusions here |
|---|---|
| One classical projected action on a raw tensor | *A quadratic range for three simultaneous determinants* gives a normal form and exact profile in its size range. The companion largest-mode proof exhibits the initial compression. |
| A hidden classical action amid other equations | The short-frame and overgroup results give the one-character test used in Section 1. |
| Products of local Frobenius algebras | The local pairing theorem and its hidden product extension treat arbitrary residue degrees and the stated remaining multiplicities. |
| Two spanning projective lists | The bounded-base theorem treats an unrestricted scalar kernel. The filtered version permits different short tuples for different quotient actions under its group assumptions. |
| Permuted labels | The local word results, coprime transfer and two perfect-group reductions give simultaneous character tests. Weighted minors supply an intrinsic determinant formula in the stated code setting. |
| Other sources of group or counting information | The graph, diameter and counting notes distinguish unconditional transfer lemmas from consequences conditional on recent manuscripts. |

The unresolved step is to obtain a sufficient structure or a different ordinary comparison for an arbitrary tensor pair. In particular the large-group normal form does not establish that an arbitrary difficult input has a large classical projection.
