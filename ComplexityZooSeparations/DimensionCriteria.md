# Two dimension criteria for group co-word problems

Let $\pi\colon\Sigma^*\twoheadrightarrow G$ be a monoid morphism from words on a finite alphabet. We consider [measure-once recognition](CoWordProblems.md) of the nonidentity words, with unitary transitions, a pure initial state, and acceptance with positive probability exactly on those words. Use row vectors and right actions. The number of basis states is the dimension. An empty minimum below means infinity.

## One rejecting direction

**Theorem 1.** The minimum dimension when the rejecting subspace is a line equals

$$
\min\{[G:H]s\mid H\le G,\ [G:H]<\infty,\ H\hookrightarrow\mathrm{PU}(s)\}.
$$

Here $\mathrm{PU}(s)$ is the unitary group modulo scalar unitaries. The subgroup matters, as the example below shows.

**Proof.** Let $\psi$ be the initial vector and $U_w$ the product of the transitions of $w$. The spans

$$
E_g=\operatorname{span}\{\psi U_w\mid \pi(w)=g\}
$$

obey $E_gU_x=E_{g\pi(x)}$. Inclusion follows from concatenation and equality from the reverse dimension inequality using a word of inverse value. Only $E_1$ lies inside the rejecting space. Translating by an inverse shows the spans are pairwise distinct. All have the same dimension, so here all are lines.

Join nonorthogonal lines. Components have mutually orthogonal spans and are permuted transitively by $G$. Let $H$ stabilize the component of $E_1$, with span of dimension $s$. There are $[G:H]$ components of dimension $s$. Two words of value $h\in H$ have restrictions to this span differing by a scalar, because their quotient fixes each line in the component and nonorthogonal eigenvectors of a unitary have equal eigenvalues. The resulting homomorphism $H\to\mathrm{PU}(s)$ is faithful since it sends $E_1$ to $E_h$. This proves the lower bound.

Conversely, choose an embedding $\rho$ as in the minimum. There is a line $\ell$ in $\mathbb C^s$ with trivial stabilizer under $\rho(H)$. Each nonidentity projective element excludes only finitely many proper eigenspaces of a lift. A countable union of these has measure zero, and $H$ is countable.

Choose one representative $t$ per right coset $Ht$, using $1$ for $H$, and one copy of $\mathbb C^s$ per coset. For a letter of value $g$, send the block $Ht$ to $Ht'$ where $Ht'=Htg$, by a unitary lift of

$$
\rho(tg(t')^{-1}).
$$

This permutes the blocks unitarily. Start on $\ell$ in the identity block and reject on that same line. Along any word, consecutive representatives cancel in the projective product. A word of value $x$ ends in the block $Hx$. If $x\in H$, the product in the initial block represents $\rho(x)$, so the state returns to its line precisely for $x=1$. No compatibility between the scalar phases accumulated in different blocks is needed. $\square$

## Arbitrary rejecting subspace

**Theorem 2.** The unrestricted minimum dimension is the minimum of $\sum_i s_i$ over finite sums

$$
\mathcal A=\bigoplus_i M_{s_i}(\mathbb C)
$$

with a right action of $G$ by complex-linear $*$-automorphisms and a nonzero orthogonal projection $P\in\mathcal A$ having trivial stabilizer.

**Proof.** In an arbitrary realization of dimension $d$, form the same $E_g$ and let $P_g$ be the orthogonal projector onto $E_g$. The unital complex $*$-algebra they generate in $M_d(\mathbb C)$ admits a right action by $P_g\mapsto P_{gh}$. Indeed, a word of value $h$ implements this permutation by unitary conjugation, and the images of the generators determine the automorphism. The projector $P_1$ has trivial stabilizer. The matrix-algebra decomposition proved in [the dimension gap argument](SingleDirection.md#lower-bound-for-any-rejecting-subspace) gives $\sum_i s_i\le d$.

Conversely, represent the algebra on one copy of each block space. Each letter acts on the algebra by permuting equal-sized summands and applying matrix-algebra isomorphisms. Choosing matrix units as in [the same argument](SingleDirection.md#two-realizations) realizes it by $A\mapsto U_a^*AU_a$ for a unitary on their direct sum. Take $R$ to be the row range of $P$. Then $RU_w$ is the row range of $P\cdot\pi(w)$, so $RU_w=R$ precisely on identity words. For each nonidentity word the set of $\psi\in R$ with $\psi U_w\in R$ is a proper subspace of $R$, by equal dimensions and distinctness. Choose a unit vector outside the countable union of these subspaces. Starting there and rejecting on $R$ gives the required realization. $\square$

## Why the subgroup cannot in general be dropped

Let $p$ be an odd prime, $V=\mathbb F_p^2$ and

$$
J=V\rtimes\{A\in\mathrm{GL}_2(\mathbb F_p):\det A\in\{1,-1\}\}.
$$

Its index-two subgroup $K=V\rtimes\mathrm{SL}_2(\mathbb F_p)$ embeds in $\mathrm{PU}(p)$ by the [explicit unitary construction](SingleDirection.md#two-realizations). Thus Theorem 1 gives a single rejecting line in dimension $2p$.

In contrast, every embedding $J\hookrightarrow\mathrm{PU}(s)$ requires $s\ge p^2-1$. To see this, choose unitary lifts of $V$. Their commutators are scalar $p$th roots of unity since each lift has scalar $p$th power. The exponents give an invariant alternating bilinear form over $\mathbb F_p$, by multiplicativity of central commutators. In dimension two any matrix of determinant $-1$ negates this form. Since $p$ is odd the form vanishes.

Consequently the lifts commute. Normalize the lifts of two basis vectors to have order $p$ and extend multiplicatively to an ordinary representation $T$ of $V$. The simultaneous eigenspaces are indexed by a subset of the dual $V^*$ containing at least two characters, since the projective action on $V$ is faithful. For a lift $B$ of a linear element $A$, conjugation gives

$$
B^{-1}T_vB=\exp(2\pi i c_A(v)/p)\,T_{A^{-1}v}
$$

for a linear functional $c_A$, by multiplicativity. Thus the weights are invariant under the affine action $\chi\mapsto\chi\circ A^{-1}+c_A$. Composition follows by composing conjugations. The central linear element $-I$ acts by an affine inversion with one fixed point. The entire linear subgroup preserves this point. Taking it as origin, $\mathrm{SL}_2(\mathbb F_p)$ is transitive on all other points, so the weights include at least $p^2-1$ characters.

As $p^2-1>2p$, single-line recognition at dimension $2p$ need not give a projective embedding of the whole group at that dimension. After exchanging acceptance and rejection, this is a counterexample to the implication in Theorem 4.9(ii) of [Remscrim's original 2019 report, p. 36](https://eccc.weizmann.ac.il/report/2019/182/download/#page=36). The induction step in Lemma 4.8(iii) would require the block phases to combine into a single global phase. [Revision 1](https://eccc.weizmann.ac.il/report/2019/182/revision/1/download/) omits that section.
