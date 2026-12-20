# From continuous gates to finite observable algebras

## A uniform robustness theorem

Let a fixed library have finitely many constant states, finitely many gates of bounded arity on a compact metric space $K$, and a binary root observation. An execution may replace the state just produced at **every** node, including a leaf or the root, by any point of $K$ within distance $\delta>0$. Choices at different nodes can be made independently. Call an expression stable if all such executions have the same answer.

**Theorem.** If every ground expression is stable at the same radius, the observable system has a finite canonical quotient of size at most the size of any $\delta$-net. Every sufficiently fine deterministic quantization gives the same quotient up to isomorphism. This holds even with no derivative bound and no restriction on depth.

**Proof.** Fix a finite net and a choice of nearby representative at every point. Round each constant and each gate result to its representative, with the gate applied to the already rounded children. This is an allowed execution, by induction. Hence the finite algebra so obtained agrees on every term. Minimize by the [context congruence](Contexts.md). Its states are the context classes of the same observed term language regardless of net or rounding convention. The size bound follows. Alternatively two terms admitting a common perturbed result cannot be distinguished by any context. A common continuation yields one answer for both and stability fixes their answers.

In particular, for a fixed library of rational polynomial gates mapping a rational cube into itself, rational constants, a rational positive noise bound and a rational threshold observation, rational grid points and exact rational comparisons give finite tables. Apply the context tests and the pair graph of [Recovery](Recovery.md). Whenever one of the classification criteria applies, the resulting complexity theorem holds for the original succinct real-valued trees. Both translations use the same expression. Constants for quotient classes expand to fixed terms. The finite library can be very large as a function of dimension or inverse tolerance. It is fixed before the input-size analysis.

**Limits.** Stability is a hypothesis, not a general decision procedure. If only certain inputs are stable, every fixed rounding still gives a correct answer on that promise, hence upper bounds. A lower-bound compiler must then prove that its outputs satisfy the promise. If tolerance shrinks with the instance, fixed finite tables cannot be inferred. A tolerance on the initial state alone does not imply tolerance to perturbations after every operation. The theorem does not give a finite model for unrestricted Newtonian prediction.

## Certifying a robust subalgebra

Use disjoint nonempty regions $B_a$ indexed by finite symbols, with allowed constants in their designated regions even after noise. For every gate $f$ and tuple $a$, require the entire $\delta$-neighborhood in $K$ of $f(\prod B_{a_i})$ to lie in $B_{F(a)}$ for a fixed finite table $F$. Require the readout to be constant on each region. Induction gives uniform stability and exact realization of the finite operations. For rational boxes and fixed polynomial gates, these inclusions can be expressed by first-order formulas over the reals, so the usual real closed field decision theorem suffices to check a proposed certificate. No search bound on possible certificates is implied.

### A smooth family realizing every Boolean library

Let $K=[0,1]$, with bit boxes $[0,\epsilon]$ and $[1-\epsilon,1]$. For any finite family of Boolean tables with maximum arity $r\ge1$, extend each table $f$ to the multilinear polynomial
$$
 P_f(x)=\sum_{a:f(a)=1}\prod_{i:a_i=1}x_i\prod_{i:a_i=0}(1-x_i).
$$
This is the probability of a true output on independent bits of means $x_i$. If each input is in its designated box, the union bound gives error at most $r\epsilon$ from the intended output. Apply the same restoring polynomial $S(t)=3t^2-2t^3$ after every gate. It maps the unit interval into itself and satisfies $S(t)\le3t^2$ and $1-S(t)=S(1-t)$. Thus the error before noise is at most $3r^2\epsilon^2$. Choose $0<\epsilon\le1/(6r^2)$ and $0<\delta\le\epsilon/2$. Constants zero and one, gates $S\circ P_f$ and a half threshold now meet the certificate, at every depth.

Accordingly the five Boolean classifications hold for these continuous polynomial libraries under independent bounded errors. At the Boolean endpoints all nondecreasing unary maps are constants or identity, already available by leaf replacement or bypass. For example the single gate $S(1-xy)$ suffices for PSPACE-completeness in the succinct tree model. Bare $1-xy$ agrees on exact bits, but that fact alone would not establish this uniform noisy conclusion.

### Lifting a whole finite alphabet

For completeness, take the probability simplex on $d$ symbols in the maximum norm and a box around each vertex given by mass at least $1-\epsilon$ on that vertex. Extend each table by the distribution of its value on independent input draws. The intended output mass is at least $1-r\epsilon$. Restore by taking three independent draws from this output distribution, returning their majority if one exists and the first sample otherwise. This is a polynomial map of the simplex. Failure requires at least two wrong samples, of probability at most $3r^2\epsilon^2$. The same constants as above suffice under noise within the simplex. This construction also works for all unary adapters of a finite chain.

Consequently the robust continuous and finite models simulate each other at the level of observed term languages: each uniformly robust library admits a finite realization, and each finite library admits a uniformly robust polynomial realization. This is an equality of expressive scope for these conventions. It does not identify the ambient physical state spaces.
