# Indistinguishability in finite quotients

For the group and field in [the reduction](Groups.md), there is a fixed nonidentity $w\in H$ and a choice of reduction with these additional properties for **every input**, including every negative instance.

* The equations have a simultaneous solution in the profinite completion with distinguished commutator equal to $w$.
* In every finite quotient where $w$ survives, the full conjunction including the inequation holds. These quotients are cofinal.
* In the discrete group the conjunction still has exactly the original answer.

The element $w$ is a certificate for the local statement only. It never occurs as a constant in the group sentence. No field undecidability theorem is needed.

## A polynomial with no global branch

Choose distinct odd primes $p,q$ unramified in $K$ with $p\equiv1\bmod 8$ and $q\equiv1\bmod 8p$ by Dirichlet's theorem. Set

$$
 R(t)=(t^2-p)(t^2-q)(t^2-pq).
$$

None of the three square roots belongs to $K$, by the odd valuation at a prime over $p$ or $q$. Yet $R$ has an integral root over every $\mathbb Z_\ell$. At 2 use $p$, at $p$ use $q$, at $q$ use $p$ by quadratic reciprocity, and elsewhere use the fact that among two units and their product at least one is a square modulo the odd prime. Lift the unit roots by Hensel's lemma.

Use an integral primitive element of $K$ and retain its minimal equation unconditionally. For each remaining equation $f=0$ impose $R(t) f=0$ instead. This has exactly the original global answer by field selection. For a fixed exponent family, keep $E=e,N=n$ unguarded and guard every other equation except the primitive equation. At each prime use the primitive element in $\mathcal O_K\otimes\mathbb Z_\ell$, a local root of $R$, the prescribed integer inputs, and zero for the remaining original unknowns. Gate variables, if used, take their evaluated values. These choices solve the equations in that algebra even when it is not a field.

## One common output

Fix rational maps witnessing visibility of $K$. Clear the denominators of their two input maps on an integral basis once. This makes the scaled input maps integral on the entire ring of integers, hence on each completed algebra. Their product scaling multiplies $h(1)$ by a fixed integer independent of all monomials and inputs. The group realization multiplies it further by $m^c$. Denote the resulting nonzero element of $\gamma_c$ by $w$.

The local input tables combine to vectors over $\widehat{\mathbb Z}=\prod_\ell\mathbb Z_\ell$. To realize them, fix lifts of bases of the free factors and the finite list of generating commutators used in the group construction. Express right basis vectors as integral combinations of those generators. Use the resulting profinite integer coefficients as powers of fixed elements in the completion, absorbing a commutator coefficient into the first letter. This is legitimate because integer powers of any single element extend continuously from $\mathbb Z$ to $\widehat{\mathbb Z}$ in a profinite group. The bilinear evaluation identity extends by density from integral coefficients. Equivalently check it modulo each finite quotient exponent by simultaneous congruences. Thus the distinguished output is the image of the **same** $w$ everywhere.

Residual finiteness supplies one finite quotient detecting $w$. Refine any finite quotient by intersecting its kernel with that one's kernel. This proves cofinality and also shows why a claim about every quotient without qualification would fail.

## Consequence for equations with constants

There is an unconditional analogue for the [one-base construction](Integral.md) in finitely generated virtually nilpotent hosts. Work in the interpreted $\mathcal O_K$ of that construction. Pick primes unramified in this new $K$ as above. Guard the entire system over $\mathcal O_K$, including all integer-definition and nonnegativity witnesses, leaving only the two input equalities unguarded. There are local integral solutions by the same zero assignments. The discrete solutions are unchanged because this ring is a domain with no root of $R$.

Here are details that justify the passage through the interpretation. The rings, ideals and input lattices used there are finite free abelian groups. The surjections onto the order and its scaled lattice admit additive sections by lifting bases. After extension to $\widehat{\mathbb Z}$ these sections lift every required element. Kernels and membership tests expressed by fixed additive generators lift as well, since a surjection onto a free lattice splits. Multiplication, adjoint and commutator identities extend by continuity. Represent lifted columns by ordered products of basis lifts with profinite exponents as above. In the transfer from the power subgroup use the same finite commutator collection with coefficients in $\widehat{\mathbb Z}$, or use compactness of the image of the surjective word on the completion. The pinned columns for the two input powers can be taken to be the actual scalar multiples of the identity. Thus every resulting system of **equations alone with constants** has a profinite solution. In particular the set of soluble instances remains computably enumerable complete even under the promise of solutions in every finite quotient.