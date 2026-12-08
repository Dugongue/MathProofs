# NormFormDanielewskiEntireWitnesses

**Status: written proof, not independently audited.** Cited inputs: the Weierstrass and Mittag-Leffler / interpolation theorems on open Riemann surfaces (Florack; Forster), Behnke–Stein vanishing of $H^1(C', \mathcal{O}_{C'})$, and the algebraic-group rigidity theorem for entire witnesses (../TwistedFormsAndRigidEntireWitnesses/). No priority claimed.

## Abstract

A Diophantine definition of the exponential graph $E = \{(c, e^{cz}) : c \in \mathbb{C}\}$ over the ring $\mathcal{O}(\mathbb{C})$ of entire functions requires a witness variety $V$ over $K = \mathbb{C}(z)$ on which a transcendental coordinate is *rigid* under jet-preserving deformations on a finite set $\Sigma \subset \mathbb{C}$. Earlier work (../TwistedFormsAndRigidEntireWitnesses/) ruled out twisted Danielewski surfaces $u^2 - d(z)v^2 = p(z, w)$ only when $d$ is squarefree and $\Sigma$ contains at most one zero of $d$, citing a putative $\mathbb{Z}/2$ sign obstruction at multiple ramified points and pole difficulties at singular points of $t^2 = d(z)$. Here we remove both restrictions completely and generalize to arbitrary finite Galois norm-form Danielewski varieties $N_{L/K}(u_1, \dots, u_m) = p(z, w_1, \dots, w_r)$ over $K = \mathbb{C}(z)$. Using the exponential exact sequence on the smooth normalization $C' \to \mathbb{C}$ and an explicit cochain construction on the lifted branch tree, we prove that the group of norm-one holomorphic units $\mathcal{O}(C')^*_{N=1}$ surjects onto the product of local root-of-unity groups $\bigoplus_{j=1}^k \mu_{e_j}$ at all branch points; combined with Galois averaging for trace-zero jet interpolation, every entire function $\Phi \equiv 1$ to high order on a finite set splits as a holomorphic norm $N_{C'/\mathbb{C}}(A) = \pi^*\Phi$ with $A \equiv 1$ to prescribed order on $\pi^{-1}(\Sigma)$. Consequently, no Galois norm-form Danielewski variety—and in particular no twisted Danielewski variety $u^2 - d(z)v^2 = p(z, w_1, \dots, w_r)$ for any nonzero $d \in \bar{\mathbb{Q}}[z]$ and any finite set $\Sigma$—admits a witness rigid in any transcendental function.

## Results

| Claim | Status |
|---|---|
| **Theorem 1 (Surjectivity of norm-one units at branch points).** For any connected finite Galois branched cover $\pi: C' \to \mathbb{C}$ with Galois group $G$ of order $m$ and branch points $r_1, \dots, r_k$ of ramification indices $e_1, \dots, e_k$, the map $\mathcal{O}(C')^*_{N=1} \to \bigoplus_{j=1}^k \mu_{e_j}$, $B \mapsto (\prod_{P \in \pi^{-1}(r_j)} B(P))_j$, is surjective | PROVED |
| **Theorem 2 (Jet-preserving holomorphic norm splitting).** For any finite Galois branched cover $\pi: C' \to \mathbb{C}$, any finite set $\Sigma_0 \subset \mathbb{C}$, any $M \ge 1$, and any entire $\Phi \in \mathcal{O}(\mathbb{C})$ with $\Phi - 1$ vanishing to order $\ge M$ on $\Sigma_0$, there exists $A \in \mathcal{O}(C')$ with $N_{C'/\mathbb{C}}(A) = \pi^*\Phi$ such that $A - 1$ vanishes to order $\ge e_s M$ at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$) | PROVED |
| **Theorem 3 (Galois norm-form Danielewski varieties).** Let $L/K$ be a finite Galois extension of $K = \mathbb{C}(z)$ of degree $m \ge 2$ with $K$-basis $\omega_1, \dots, \omega_m$, and $V : N_{L/K}(u_1, \dots, u_m) = p(z, w_1, \dots, w_r)$ with $p \neq 0$. No entire witness with closure $V$ is rigid in any transcendental function at any finite $(\Sigma, N)$ | PROVED |
| **Corollary 4 (All twisted Danielewski varieties).** For any nonzero $d \in \bar{\mathbb{Q}}[z]$ (squarefree, non-squarefree, or a square), any nonzero $p \in \bar{\mathbb{Q}}[z][w_1, \dots, w_r]$, any finite $\Sigma \subset \mathbb{C}$, and any $N \ge 0$, no entire witness on $u^2 - d(z)v^2 = p(z, w_1, \dots, w_r)$ with closure $V$ is rigid in any transcendental function; none can carry witnesses for $E$ | PROVED |
| Twisted forms whose split symmetries generate no algebraic $K$-group and are not norm-form Danielewski; $\mathbb{A}^1$-fibrations over complete bases; non-isotrivial semi-abelian fibres; is $E$ Diophantine over $\mathcal{O}(\mathbb{C})$ | OPEN |

## Open questions

1. Do twisted $K$-forms of flexible varieties outside the Galois norm-form Danielewski class (for instance, non-norm-form twists of Koras–Russell threefolds or higher-rank non-linearizable group quotients) admit rigid entire witnesses?
2. Can an $\mathbb{A}^1$-fibration over a complete base (such as an affine Jouanolou-type torsor over a curve of genus $g \ge 0$) carry a rigid entire witness?
3. Non-isotrivial semi-abelian fibres (moving-target logarithmic Bloch–Ochiai) and whether $E = \{(c, e^{cz})\}$ is Diophantine over $\mathcal{O}(\mathbb{C})$.

## References and credits

- O. Forster, *Lectures on Riemann Surfaces*, GTM 81, Springer (Behnke–Stein theorem $H^1(X, \mathcal{O}_X) = 0$, Theorem 26.1; Weierstrass and Mittag-Leffler / interpolation theorems on open Riemann surfaces, Theorem 26.5).
- H. Florack, *Reguläre und meromorphe Funktionen auf nicht geschlossenen Riemannschen Flächen*, Schr. Math. Inst. Univ. Münster 1 (1948).
- G. Freudenburg, *Algebraic Theory of Locally Nilpotent Derivations*, Encyclopaedia of Mathematical Sciences 136, Springer.
- Related packages in this repository: [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/), [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/), [ExponentialsAndTorusFibresOverEntireFunctions](../ExponentialsAndTorusFibresOverEntireFunctions/).

See [Proof.md](Proof.md).
