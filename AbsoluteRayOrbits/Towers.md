# Trace coherence with every positive and negative power

Let $K$ be a number field. All fields are in a fixed algebraic closure. In a finite abelian extension $L/K$ with group $G$, call $x$ completely normal if its orbit under each subgroup $H$ is a basis over $L^H$. The dual of a normal generator always refers to the base $K$. It satisfies

$$
\operatorname{Tr}_{L/K}(g(x)x^\vee)=\mathbf 1_{g=1}\qquad(g\in G).
$$

For background on coherent families see P. Lundström, [*An infinite completely normal basis theorem*](https://arxiv.org/abs/2610.22247). The issue here is an infinite collection of nonlinear conditions at **each** finite level. Avoiding countably many algebraic hypersurfaces by genericity would be unjustified over a number field.

## Theorem 1. Simultaneous powers and dual bases on the abelian closure

There are elements $x_L\in L$ for every finite abelian $L/K$, with $x_K=1$, such that

$$
\operatorname{Tr}_{L/E}x_L=x_E,\qquad
\operatorname{Tr}_{L/E}x_L^\vee=x_E^\vee\qquad(K\subseteq E\subseteq L).
$$

For **both** choices $z=x_L,x_L^\vee$ and **every** nonzero integer $a$, the elements $z^a$ and $(z^a)^\vee$ are completely normal. Their ordinary traces to every intermediate field are again dual completely normal generators. The powers themselves need not be trace coherent.

There is simultaneous local control. Specify finitely many finite primes $v$ of $K$, an extension of each valuation to the closure, and positive integers $b_v$. Whenever $v$ splits completely in $L$ we can require

$$
g(x_L)\equiv g(x_L^\vee)\equiv\mathbf1_{g=1}\pmod{\mathfrak p_v^{b_v}}
\qquad(g\in G)
\tag{1}
$$

in the chosen completion. In particular these bases are integral normal bases locally at every such split prime. At any one finite abelian starting level one may prescribe the generator exactly, provided its trace to the base is one and its ordinary traces already satisfy the stated conditions at all sublevels, including (1) where applicable.

### Fourier facts

Write $r_\chi(x)=\sum_{g\in G}\chi(g)^{-1}g(x)$. Normality is equivalent to nonvanishing of all these resolvents by diagonalizing the embedding matrix $(gh^{-1}(x))_{g,h\in G}$. For a subgroup $H$ and a character $\psi$ of $H$, the analogous subgroup resolvent equals

$$
\frac{|H|}{|G|}\sum_{\chi|_H=\psi}r_\chi(x).
$$

This follows from orthogonality. The corresponding formula for $x^\vee$ uses $r_\chi(x^\vee)=1/r_{\chi^{-1}}(x)$ by grouping the product of opposite resolvents according to the ratio of indices. Thus complete normality for an element and its dual amounts to nonvanishing of the sum and the sum of reciprocals over every extension set, together with nonzero individual coordinates. Trace to a quotient keeps exactly the resolvents of inflated characters. Subgroup resolvents downstairs are subgroup resolvents upstairs for the inverse image and inflated character. This proves the assertions about trace descent.

### A local lemma uniform in the exponent

At a completely split prime of residue characteristic $p>2$ prime to $|G|$, identify an element with its vector $X=(X_g)_{g\in G}$ in the split algebra. Take the valuation normalized by $v(p)=1$ and assume the base completion unramified. Suppose for some $d\ne1$ that

$$
X_1=A,\qquad X_d=-A+B,\qquad v(A)=-2,\quad v(B)=0,
\qquad v(X_g)\ge0\quad(g\ne1,d).
\tag{2}
$$

Then for every integer $a\ge2$ the coordinatewise power $X^a$ and its dual pass all the resolvent tests above.

Indeed work in an extension containing the character values. Write $\theta=\chi(d)^{-1}$ and $\epsilon=(-1)^a$. The resolvent divided by $A^a$ is

$$
R_\chi=1+\epsilon\theta(1-B/A)^a+O_v(p^{2a}),
$$

where the error has valuation at least $2a$. If $\theta\ne-\epsilon$, the residue is $1+\epsilon\theta\ne0$ since the roots of unity involved have order prime to $p$. Otherwise $R_\chi$ has the same leading term as $aB/A$, of valuation $2+v_p(a)<2a$. Indeed for $i\ge2$ the binomial term has valuation at least $v_p(a)-v_p(i)+2i>v_p(a)+2$.

On a set of extensions of $\psi$, the values of $\theta$ run with equal multiplicity through a coset of the $m$th roots of unity, where $m$ is the order of $d$ modulo $H$. All multiplicities and $m$ are units. If $m=1$ the leading terms agree, for both the sum and reciprocal sum. For $m>1$ the sum has nonzero residue because the roots sum to zero. For the reciprocal sum, if the exceptional value $-\epsilon$ occurs, precisely its terms dominate with the same leading term. Otherwise use

$$
\sum_{\theta\in\theta_0\mu_m}(1+\epsilon\theta)^{-1}
=\frac{m}{1-(-\epsilon\theta_0)^m},
$$

a unit by the exclusion. This proves the lemma. A second local test is simpler. If $X_1$ has strictly positive valuation and every other coordinate is a unit, all negative powers have a unique dominant entry at the identity. After dividing by this entry the vector reduces to the identity delta function, and so does its dual, by inversion of the trace pairing matrix. This gives complete normality on both sides for every negative exponent.

### Extending one prescribed trace

Let $L/E$ have prime degree with $L/K$ abelian, and assume $y=x_E$ and its traces have all required properties. Work in the affine $K$-space of $x\in L$ with $\operatorname{Tr}_{L/E}x=y$. For every intermediate $T$ of $L/K$ not contained in $E$, put $T_0=T\cap E$. Then $ET=L$, $[T:T_0]=[L:E]$, and the image under trace to $T$ is exactly the affine fibre over $y_0=\operatorname{Tr}_{E/T_0}y$. More generally for any $T$, any compatible prescription $z$ in that fibre is realized by

$$
\frac{y}{[L:E]}+\frac{z}{[L:T]}-\frac{y_0}{[L:T_0]}.
$$

Taking the two traces verifies this by Galois correspondence. These linear identities remain valid over completions.

First handle exponent one. In the embedding coordinates over an algebraic closure, the fibre at $T$ fixes exactly the Fourier coordinates belonging to $T_0$, all nonzero, leaving the others independent. A sum of coordinates in an extension set and the corresponding sum of reciprocals are both nonzero rational functions if any coordinate is free. If all are fixed, the subgroup contains $\operatorname{Gal}(T/T_0)$ since the ratios in the extension set exhaust its subgroup's annihilator. The character is trivial on $\operatorname{Gal}(T/T_0)$, so both tests hold by the hypotheses on $y_0$. Hence exponent one on every $T$ and both sides holds on a nonempty Zariski open subset of the original fibre. On the normal locus the map $x\mapsto x^\vee$ is an isomorphism to the normal locus of the fibre over $y^\vee$, by Fourier inversion and trace descent.

Now take a separate fresh completely split prime for each $T$ under consideration, each choice of primal or dual, and each of the two local tests. This is a finite list. Chebotarev permits arbitrarily large residue characteristics, unramified over the rationals and away from the divisors of the finitely many nonzero lower traces and their conjugates. Thus the prescribed sums over each $\operatorname{Gal}(T/T_0)$-coset are units.

For (2) choose $d$ in that kernel other than one. In the identity coset put the entire prescribed sum in $B$, and zero outside the displayed pair in that coset. On other cosets assign the prescribed sum to one entry and put zero elsewhere. For the negative-power test choose the identity entry of valuation one. In its coset put units elsewhere summing to the required remainder. In the other cosets divide the prescribed sum equally among the entries. This works at sufficiently large residue characteristic, also in the identity coset by dividing the remaining unit equally. Both tests describe nonempty relatively open conditions. Lift them by the affine trace formula, working on the dual fibre when appropriate. Such an open set meets the normal locus since a nonzero polynomial cannot vanish on a local open ball. Duality therefore pulls the dual conditions back to nonempty local open conditions on the original fibre.

At each previously specified prime $v$, let $T$ be the maximal subfield of $L$ split at $v$, the fixed field of its decomposition group. Then $T_0$ is the corresponding subfield of $E$. Its prescribed vector satisfies (1). Lift by placing each coset sum at a single representative, choosing the identity in the identity coset. This achieves (1) on $T$ and all its subfields by trace. Duality preserves the congruence since the pairing matrix reduces to a permutation matrix, with inverse giving the same identity delta vector for the dual.

Weak approximation on the original affine space meets these finitely many nonempty open conditions simultaneously. The finite Zariski open conditions may be imposed at one additional completion by the same open-ball argument. This completes the lifting step, including all integer exponents, without any countable avoidance argument.

Enumerate the finite abelian extensions and take successive composita, refining each step by a series of prime-degree extensions. Apply the lifting step and use transitivity of trace on all subfields. This proves Theorem 1. $\square$
