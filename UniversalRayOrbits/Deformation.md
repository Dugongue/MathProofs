# Moving the Fourier multipliers at several levels

Fix a number field $K\subset\mathbf C$. Write $G=\operatorname{Gal}(K^{\rm ab}/K)$ with Haar probability measure, and use arithmetic reciprocity. For each nonzero integral ideal $m$ put $L_m=K(m,S_*)$ with all real places included, and $G_m=\operatorname{Gal}(L_m/K)$. Put

$$
\alpha_m=V_{m,S_*,1}(1),\qquad F_m(g)=g(\alpha_m).
$$

We use the identity-class values of W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1). Here are the precise inputs from (27), (37), (41) and Proposition 5.1.

* The conjugates of $\alpha_m$ are a normal basis of $L_m/K$.
* There are coefficients $b_\chi$, independent of the level and absolutely summable over all finite characters of $G$, for which
$$
 F_m=\sum_{\chi\in\widehat G_m} C_\chi(m)\chi,\qquad
 C_\chi(m)=b_\chi
 \prod_{\substack{\mathfrak p\mid m\\\mathfrak p\nmid\mathfrak f_\chi}}
 \frac{1-\chi(\mathfrak p)^{-1}/N\mathfrak p}{1-1/N\mathfrak p}.
$$
Here $\mathfrak f_\chi$ is the finite conductor. Characters at different levels are identified by inflation.

All $C_\chi(m)$ are nonzero. Indeed the matrix of embeddings of the basis, with columns indexed inversely, is a convolution matrix. Its eigenvalues are the Fourier coefficients multiplied by $|G_m|$, up to inversion of indices. Conversely nonvanishing of every coefficient is sufficient for normality. In particular $b_1=C_1(m)$ is a nonzero element of $K$, the normalized trace of $\alpha_m$. Write $A_m=F_m/b_1$ so that its mean is one.

## Lemma 1. Successive deformations

Fix an initial level $m$, put $H=G_m$, and choose finitely many arrays $t_{i,h}\ge0$ indexed by $h\in H$ and $1\le i\le s$. Put

$$
 D_i(\chi)=\exp\left(\sum_{h\in H} t_{i,h}(1-\chi(h)^{-1})\right).
$$

There exist nested moduli $m_i=m q_1\cdots q_i$ with the $q_i$ pairwise coprime squarefree ideals prime to $m$, for which, simultaneously for all $i$,

$$
 A_{m_i}\ \text{is arbitrarily close in the uniform norm to}\
 \sum_{\chi\in\widehat H}\frac{C_\chi(m)}{b_1}\chi\prod_{j\le i}D_j(\chi).
$$

The fresh primes may all have arbitrarily large norm and avoid any prescribed finite set. The fields may be required to increase strictly.

**Proof.** For fixed arrays and a cutoff $Y$, in each class $h$ select disjoint finite sets of primes of norms above $Y$ whose reciprocal norm sums approximate $t_{i,h}$ from above within $1/Y$. Chebotarev gives divergence of the reciprocal sum in every class, even with finitely many exclusions. For $Q=N\mathfrak p$ the logarithm of the additional multiplier equals $(1-\chi(h)^{-1})/Q+O(Q^{-2})$ uniformly in the character. The total error tends to zero, proving convergence at every old frequency.

For every character, old or new, the product is bounded by a constant depending only on the starting modulus and the arrays. Indeed each factor has modulus at most $(Q+1)/(Q-1)$ and the new reciprocal sums are bounded. Every new character has finite conductor divisible by a prime above the cutoff in norm, since all signs were already included. Its contribution belongs to an absolutely summable tail whose total tends to zero. The approximation therefore holds on the entire group, with no dependence on the lifts of the elements of $H$.

For strict growth, at each step include one more sufficiently large fresh prime where every global unit reduces to a square and the residue characteristic is odd. Such primes split completely in the finite extension obtained by adjoining square roots of generators of the units. The kernel on deleting that prime contains the residue unit group modulo the reductions of the units satisfying the other ray conditions, by the ray exact sequence. This quotient has even order. The additional reciprocal sums can be made arbitrarily small. $\square$

## Lemma 2. An open set of feasible increments

Call an array $D$ admissible if $D(1)=1$, $D(\chi^{-1})=\overline{D(\chi)}$, all entries are nonzero, and entries at quadratic characters are positive. The increments of Lemma 1 contain a relative neighborhood, within admissible arrays, of every array equal to a constant $c>1$ off the trivial character.

Indeed choose conjugate logarithms at inverse characters, real logarithms at quadratic characters and zero at the identity. On real arrays of sum zero the map

$$
t\longmapsto\left(\sum_h t_h(1-\chi(h)^{-1})\right)_\chi
$$

is the negative Fourier transform and hence an isomorphism onto logarithms with conjugate symmetry and trivial entry zero. At the constant increment one may take all $t_h=(\log c)/|H|>0$. Small changes in the logarithms lift to small real changes by the isomorphism. In particular the statement is local for each fixed finite $H$. No lower bound for the size of this neighborhood uniform in $H$ is needed.

More generally, multiplying any admissible array off the trivial character by a sufficiently large positive constant makes it feasible. Solve for a real array first and then add the same positive number to every coordinate. This shifts every nontrivial logarithm by the same amount.
