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

## Theorem 2. A common exact starting period and two Brumer–Stark towers

Let $F$ be totally real of degree $n$ and let $v$ range over two distinct finite primes of odd residue characteristic unramified over the rationals. Fix a desired positive precision $b_v$ at each. Theorem 1 admits the following simultaneous specifications with $K=F$.

* A **single** starting element $b=x_B$ generates a multiquadratic field $B/F$ of degree $2^{n-1}$ split at both primes. It can be written as an $F$-linear combination of conjugates of a single marked value of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1). All the bases and powers on its subfields already satisfy Theorem 1.
* For every finite abelian $E/F$ split at either $v$, there is a CM field $H/F$ split at $v$, with $E\subseteq HB$ and $H\cap B=F$. There is a monomial $z_H$ in translates of powers of Brumer–Stark units of cyclic CM subfields of $H$. At the chosen place, for **all** positive $i,j$ the coherent generator $x_E$ agrees modulo $\mathfrak p_v^{b_v}$ in every conjugate coordinate with
$$
\frac{\operatorname{Tr}_{HB/E}(b^i z_H^j)}{\operatorname{Tr}_{HB/F}(b^i z_H^j)}.
$$
The same congruence holds between the two duals. The monomials $z_H$ may be chosen so their rational powers are norm coherent on the CM tower.
* Over the compositum of both CM towers, the degree needed to obtain $F^{\rm ab}$ is exactly $2^{n-1}$. Thus the common starting period has the smallest possible degree for this generation problem.

**Proof.** Let $D_v$ be the maximal abelian extension split at $v$ and $C_v$ its compositum of CM subfields. By weak approximation choose $\beta_i$ negative at precisely the $i$th real place and congruent to one at both finite primes. They are local squares at the two primes, with independent global square classes by signs. Put $B=F(\sqrt{\beta_i}:i<n)$ and $J=F(\sqrt{\prod_i\beta_i})$. In $L=EBJ$ the complex conjugations $c_i$ at the real places generate a group of order $2^n$ by their action on $BJ$. The subgroup generated by $c_ic_n$ for $i<n$ acts faithfully on $B$ and has order $2^{n-1}$. Its fixed field $H$ is CM because all conjugations agree there and are nontrivial on $J$. Their common fixed field is totally real. Consequently $L=HB$ and $H\cap B=F$. Thus $D_v=C_vB$ for each prime. The same products of conjugations act trivially on all CM fields and give the full degree on $B$.

For completeness the two $D_v$ generate $F^{\rm ab}$. Given any global finite character, prescribe its local character at the first prime and zero at the second. Such prescriptions extend to a global finite character if extra ramification and larger order are allowed. Here is a direct argument. Let $\Gamma$ be the units outside these two primes and take $m$ even killing both local characters. In $A=F(\mu_{2m})$, use Chebotarev over $F$ to realize generators of $\operatorname{Gal}(A(\Gamma^{1/(2m)})/A)$ at fresh primes splitting in $A$, avoiding $2m$. A totally positive $\gamma\in\Gamma$ congruent to one there is a $2m$th power in $A$ by the Kummer pairing. If $\gamma=x^{2m}$ then $x\bar x$ belongs to $F$ because conjugation commutes with every automorphism of $A/F$ and the ratios of conjugates of $x$ are roots of unity. Thus $\gamma=(x\bar x)^m$ by positivity and $x\bar x\in\Gamma$. The prescribed character sum on $\Gamma$ therefore factors through the finite residue and sign groups at the fresh and real places. Extend its negative there by divisibility of $\mathbf Q/\mathbf Z$. Together these local characters kill diagonal $\Gamma$ and give a character on the image of the idèles that are units outside the two original primes at finite places. This image is open of finite index in the idèle class group by finiteness of the class group, so the character extends continuously with finite order by divisibility. Subtracting the extension from the given character yields the desired splitting into characters vanishing at the two respective decomposition groups. This proves the degree assertion.

We next enforce **all** starting-level conditions. At each of the two primes prescribe valuation zero for $b$ in the identity coordinate and distinct integer valuations strictly between $M$ and $2M$ in all other coordinates, where $M$ exceeds the degree and both prescribed precisions. Weak approximation in $B$ gives such an element, which we divide by its trace to $F$, a unit at both places. For any subgroup the coset sums retain pairwise distinct valuations by taking minima. At every subfield the dual vector has the same valuations up to inversion of indices. Indeed in the group algebra its coefficients come from convolution inversion and index reversal. After factoring the unit identity coefficient, the inverse of $1+u$ equals $1-u$ modulo terms of valuation at least $2M$, since all nonidentity coefficients have valuation greater than $M$. Hence each nonzero power of either vector has a unique dominant coordinate. At the place corresponding to that coordinate its embedding matrix, divided by the dominant element, reduces to the identity. The dual has the same dominance property there by inversion. This proves complete normality for all these elements by the subgroup determinant criterion, as in [Koo and Shin](https://arxiv.org/abs/1110.1852). Congruence (1) follows from trace one. A marked normal basis on any ray field containing $B$ spans $B$ after tracing, by disjoint coset summation, giving the asserted expression for $b$. For $n=1$ simply take $b=1$. Theorem 1 now extends this **exact** choice to the whole abelian closure.

Finally fix the prime $P$ of $H$ selected by the chosen valuation at $v$ and write $c$ for complex conjugation on $H$. The Brumer–Stark divisor formula gives a monomial with divisor $(cP/P)^a$ for some $a>0$. We recall the argument to specify the inputs. On every cyclic CM subfield use a Brumer–Stark unit at the restricted prime with minimal archimedean and ramified set and an admissible smoothing set avoiding that prime. Its vector of conjugate valuations there is odd under $c$ and has nonzero component at every faithful odd character. Indeed the component is a smoothed $L$-value at zero, up to inversion, nonzero by the functional equation since the character is totally odd and faithful, and no smoothing factor vanishes. See [Dasgupta and Kakde](https://arxiv.org/abs/2103.02516), §§1–2, and the [integral Brumer–Stark theorem](https://arxiv.org/abs/2310.16399). Every odd character of $\operatorname{Gal}(H/F)$ is faithful on its cyclic CM quotient. Inflation preserves these nonzero components since the place splits. Thus translates of all these valuation vectors span the rational odd space, by character projection after complexification. The same holds using only powers $Nv-1$ of the units. Express the vector $\delta_c-\delta_1$ in this span and clear denominators. Raising the resulting monomial to a further positive power arranges $a\ge b_v$. All archimedean absolute values are one and all finite valuations away from $v$ vanish. The rational class $z_H\otimes(1/a)$ in $H^\times\otimes_{\mathbf Z}\mathbf Q$ is consequently norm coherent under restriction to CM subfields, by the divisor formula, residue degree one and Kronecker's theorem on units of absolute value one.

The product $b^i z_H^j$ has a unique lowest valuation at the identity, with gap at least $b_v$, because the two restrictions together separate the automorphisms of $HB$. Its trace to $F$ is therefore nonzero. Dividing by that trace gives the identity delta vector modulo the required power, as does every lower trace by summing cosets. Inversion preserves the congruence on duals. Comparison with (1) gives all claims simultaneously. $\square$
