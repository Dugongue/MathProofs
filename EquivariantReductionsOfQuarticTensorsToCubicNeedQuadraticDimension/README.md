# Equivariant reductions from $d$-tensors to degree-three problems need dimension $n^{\lceil d/3\rceil}$

Status: written proof, audited once; not peer-reviewed.

## Summary

Isomorphism problems of "degree three" (isomorphism of $3$-tensors, of cubic forms, of algebras, of $p$-groups of class two) are the subject of much recent algorithmic work, with running times measured in the dimensions of the spaces involved. To transfer such algorithms to $4$-tensors or quartic forms one would reduce these to a degree-three problem of small dimension. We show that this cannot be done with the usual kind of reduction: every affine map from $d$-tensors over $\mathbb F_q$ that is equivariant for $\mathrm{GL}(n,q)^d$ (acting on the target through any homomorphism) and sends only $0$ to the image of $0$, into any subquotient of sums of tensor products of at most three modules, must use a module of dimension at least $n^{\lceil d/3\rceil}$. For $4$-tensors and for quartic forms in $k$ variables this is quadratic ($n^2$, respectively $\lfloor k/4\rfloor^2$), whereas orbit counting alone only requires dimension about $n^{4/3}$. The proof uses only that the tensor module is simple with all factors acting nontrivially, Clifford's theorem, and the fact (from Steinberg's restriction theorem) that nontrivial simple modules of $\mathrm{SL}(n,q)$ in defining characteristic have dimension at least $n$.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2.4 | A simple $\mathrm{GL}(n,q)^d$-module on which $j$ of the factors $\mathrm{SL}(n,q)$ act nontrivially has dimension $\ge n^j$. | [Proof](Proof.md), §2 |
| Theorem 3.1 | A functorial affine reduction from $d$-tensor isomorphism to a degree-at-most-three target has a slot of dimension $\ge n^{\lceil d/3\rceil}$. | [Proof](Proof.md), §3 |
| Corollary 3.2 | The same for degree-$d$ forms in $k$ variables, with bound $\lfloor k/d\rfloor^{\lceil d/3\rceil}$. | [Proof](Proof.md), §3 |
| Remarks 3.3–3.5 | Extension-field targets; the bound is attained by flattenings for $d=4,5,6$; comparison with the counting bound. | [Proof](Proof.md), §3 |

## What is new and what is known

* Theorem 3.1 is, as far as we know, new; we did not find this representation-theoretic argument in the literature on reductions between tensor isomorphism problems, which uses orbit counting (Grochow–Qiao). It may be folklore among specialists.
* The facts used (Burnside's theorem, Clifford's theorem, Steinberg's restriction theorem) are classical and cited.
* The theorem does not rule out non-functorial reductions (for example canonical-form-based maps), Turing reductions with many branches, polynomial maps of higher degree, or algorithms that exploit the special structure of gadget instances.

## Open questions

* Extend the bound to polynomial (non-affine) equivariant reductions of arbitrary degree.
* Extend it to reductions that first individualize a few vectors, i.e. functorial reductions defined only on stabilizers, with $q^{o(n^2)}$ branches.
* Is there any reduction (necessarily outside this class) from quartic form equivalence over $\mathbb F_q$ to a degree-three problem of dimension $o(k^2)$?

## References

* A. H. Clifford, Representations induced in an invariant subgroup, Ann. of Math. 38 (1937) 533–550.
* C. W. Curtis, I. Reiner, Methods of Representation Theory, Vol. I, Wiley 1981.
* J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309.
* J. A. Grochow, Y. Qiao, On the complexity of isomorphism problems for tensors, groups, and polynomials IV: linear-length reductions and their applications.
* J. E. Humphreys, Modular Representations of Finite Groups of Lie Type, Cambridge 2006.
* R. Steinberg, Representations of algebraic groups, Nagoya Math. J. 22 (1963) 33–56.
