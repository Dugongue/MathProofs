# Face holonomies classify non-abelian CFI structures

Status: written proof, audited once; not peer-reviewed.

## Summary

The Cai–Fürer–Immerman (CFI) construction attaches to a base graph and an abelian group $\Gamma$ a family of coloured graphs, one for each placement of "twists" at the vertices; two members are isomorphic exactly when the total twists agree up to an automorphism of $\Gamma$. These graphs are the standard hard instances for Weisfeiler–Leman and related algorithms, precisely because a twist can be moved anywhere in the graph. We study the most direct non-abelian version: gadget vertices are tuples whose ordered product equals the twist, which requires a cyclic order of the edges at each vertex, i.e. a ribbon structure on the base graph. We prove that isomorphism is then governed by the faces of the associated surface: two structures are isomorphic iff there is one automorphism $\varphi$ of $\Gamma$ such that, face by face, the product of the twists met around the face (the face holonomy) is mapped by $\varphi$ to a conjugate of the new holonomy, up to central factors whose product over all faces is trivial. Consequently non-central twists cannot travel between faces; only the centre behaves as in the abelian construction. We also compute the automorphism group order $|\mathrm{Aut}(\Gamma)|\cdot|\Gamma|^{F-1}\cdot|Z(\Gamma)|^{2g}$, where $F$ is the number of faces and $g$ the genus.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2.1 | A $d$-ary isotopy ($d\ge3$) between product relations in a group is an automorphism twisted by translations ($d$-ary Albert theorem). | [Proof](Proof.md), §2 |
| Theorem 3.2 | $X_\Gamma(B,\rho,t)\cong X_\Gamma(B,\rho,t')$ iff $T_f(t')=C_fa_f^{-1}\varphi(T_f(t))a_f$ for all faces, with one $\varphi\in\mathrm{Aut}(\Gamma)$, central $C_f$ with $\prod C_f=1$. | [Proof](Proof.md), §3 |
| Corollary 4.1 | Abelian $\Gamma$: only $\prod_vt_v$ up to $\mathrm{Aut}(\Gamma)$ matters (the classical CFI statement). | [Proof](Proof.md), §4 |
| Corollary 4.2 | Centreless $\Gamma$ with only inner automorphisms: isomorphic iff every face holonomy keeps its conjugacy class. | [Proof](Proof.md), §4 |
| Corollary 4.3 | $\lvert\mathrm{Aut}\,X_\Gamma(B,\rho,\mathbf 1)\rvert=\lvert\mathrm{Aut}(\Gamma)\rvert\,\lvert\Gamma\rvert^{F-1}\,\lvert Z(\Gamma)\rvert^{2g}$. | [Proof](Proof.md), §4 |

## What is new and what is known

* The CFI construction over abelian groups and its isomorphism criterion are classical (Cai, Fürer, Immerman; for general abelian groups see the literature on rank logic, e.g. Holm, and Lichter's CFI graphs over $\mathbb Z/2^k$). Corollary 4.1 recovers this criterion.
* Lemma 2.1 is a $d$-ary form of Albert's theorem on isotopies of groups (Albert 1943) and is included with a complete proof.
* Theorem 3.2 and Corollaries 4.2 and 4.3 are, as far as we know, new. They show that the natural non-abelian generalization of the CFI construction on a ribbon graph has one unit of non-central freedom per face, while only the centre carries the global freedom indexed by the first homology of the surface, which is the source of the classical lower bounds.

## Open questions

* For centreless $\Gamma$, is there a constant $c(\Gamma)$ such that $c(\Gamma)$-dimensional Weisfeiler–Leman distinguishes any two non-isomorphic structures $X_\Gamma(B,\rho,t)$, $X_\Gamma(B,\rho,t')$, even on maps with a single face? Corollary 4.2 reduces isomorphism to a face-local condition, but faces may be long.
* Is there a non-abelian CFI-type construction (for example on $2$-complexes, or with coset gadgets) in which non-central freedom propagates globally, and could it give lower bounds against algorithms that defeat abelian CFI instances?
* How hard is isomorphism of these structures when the ribbon structure is not given, or when $\Gamma$ is given as input?

## References

* A. A. Albert, Quasigroups I, Trans. Amer. Math. Soc. 54 (1943) 507–519.
* J.-Y. Cai, M. Fürer, N. Immerman, An optimal lower bound on the number of variables for graph identification, Combinatorica 12 (1992) 389–410.
* B. Holm, Descriptive complexity of linear algebra, PhD thesis, University of Cambridge, 2010.
* M. Lichter, Separating rank logic from polynomial time, LICS 2021.
* B. Mohar, C. Thomassen, Graphs on Surfaces, Johns Hopkins University Press 2001.
