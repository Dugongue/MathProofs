# Local solubility at every place of the rational function field over the rationals

**Research note.** This written corollary carries no priority claim, independent verification or formal verification. It applies to the very same polynomial as in *Undecidable rational points on smooth hypersurfaces over real function fields* [T].

## Theorem

Let $k$ be any formally real algebraic extension of $\mathbb Q$. The family $H_j$ of [T] over $K=k(t)$ contains lines over

* the henselization at **every** nontrivial valuation of $K$, including valuations nontrivial on the constants, and
* the completion for **every** nontrivial absolute value of $K$, including archimedean absolute values.

Nevertheless existence of a rational point over $K$ can represent any preassigned computably enumerable set of parameters $j$. These members have closed points of degrees two and three. This gives undecidability under the local and index-one promises over $\mathbb Q(t)$ itself.

**Every closed fibre has a line.** Take the scheme-theoretic closure in $\mathbb P^1_k\times\mathbb P^N_k$ for each parameter $j$. Every closed fibre of this family contains a line defined over the residue field of that very point, including fibres of bad reduction. Deciding whether there is a rational section of the family, or of its relative scheme of lines, is still undecidable for a complete set of parameters. Indeed a rational section amounts to the corresponding generic point or line. The relative scheme of lines is closed in the relative Grassmannian and hence proper over the base. At every closed point the local line supplied below extends over the henselian discrete valuation ring by properness, and reduction gives the asserted line over the unchanged residue field.

## Proof

All the schemes of [T, Section 5] are multiplied by a projective line embedded as a ruling. It suffices to exhibit points on the corresponding factors.

### Valuations trivial on the constants

A nontrivial valuation trivial on $k$ has a closed centre on $\mathbb P^1_k$. At infinity put $s=1/t$. The cubic factor in [T] gives
$$
y^3+s^2 y=1+s+s^2
$$
with simple residue root $1$, so Hensel's lemma applies.

At a finite point let $\alpha$ be the residue of $t$. It is algebraic over $\mathbb Q$. Set all elliptic representatives equal to the origin in [T, Section 3]. This gives $f=P(j,0,\ldots,0)\in\mathbb Z$ and $B=f/(1+f^2)\in\mathbb Q$, with $|B|\le1/2$. We seek
$$
c^2-tB^2=\sum_{i=1}^5a_i^2,\qquad 1+t^2-c^4=\sum_{i=1}^5 b_i^2.
$$
Choose $c_0\in\mathbb Q(\alpha)$ by weak approximation at its real embeddings so that both differences at $(c_0,\alpha)$ are strictly positive at every such embedding. For a real image $x$ of $\alpha$ one needs
$$
\sqrt{\max(0,xB^2)}<c_0<(1+x^2)^{1/4}
$$
in that embedding, an open nonempty interval because $B^4\le1/16$. Avoid exact zeros of both differences as well, which excludes only finitely many possibilities even if there are no real embeddings.

By Siegel's theorem on four squares in number fields [S] these two nonzero differences are sums of four squares in $\mathbb Q(\alpha)$. Each representation has a nonzero coordinate. Lift $c_0$ and all but one nonzero coordinate of each representation arbitrarily to integral elements, using zero for the fifth square. In the remaining coordinate of each equation Hensel's lemma applies because the residue characteristic is zero. Thus the equations of [T] have a point over the henselization.

### Valuations nontrivial on the constants

Since $k$ is algebraic over $\mathbb Q$, the restriction to $\mathbb Q$ is nontrivial and has positive value at some prime $p$. Indeed every integer has nonnegative value, and valuation triviality on a field persists on its algebraic extensions. The henselization contains a representation of $-1$ by four squares. For odd $p$, the sets of squares and of $-1$ minus squares in $\mathbb F_p$ each have size $(p+1)/2$, so they intersect. One coordinate of the resulting representation of $-1$ by two squares is nonzero and can be lifted by Hensel's lemma. For $p=2$ the polynomial $X^2+7$ has a root by the strong Hensel inequality at $1$, since $v(8)>2v(2)$. Then $-1=1^2+1^2+2^2+(\sqrt{-7})^2$.

Again choose the zero elliptic representatives. Both right sides of the sum-of-squares requirements can be realized with five squares for any $c$, because every $z$ can be written
$$
z=\left(\frac{z+1}{2}\right)^2+(-1)\left(\frac{z-1}{2}\right)^2 .
$$
This also handles valuations of higher rank.

### Absolute values

Nonarchimedean completions are henselian. A complete archimedean valued field of characteristic zero is $\mathbb R$ or $\mathbb C$ up to equivalence of the absolute value. The cubic $x^3+x=t^3+t^2+t$ has a root in either. This proves all local assertions. The global equivalence and the degree-one zero-cycle are those of [T].

The algebraicity assumption on $k$ matters for this argument. For example, a valuation at $t-u$ over $k=\mathbb Q(u)$ has transcendental residue for $t$. Its residue field can retain the entire global obstruction.

## References

* [S] C. L. Siegel's four-squares theorem, as recalled in [A p-adic analogue of Siegel's theorem on sums of squares](https://arxiv.org/abs/1904.03466), introduction.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, Sections 2, 3 and 5.
