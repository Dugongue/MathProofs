# Composition closure for the near-linear-width branching program bounds

This note shows that the branching-program lower bound of Paper 1 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (Theorem 1.2 there; Theorem 6.10 and Corollaries 6.11–6.12 in the body) extends to models that combine formulas and branching programs. Two kinds of combination are covered: formulas whose leaves are branching programs, and branching programs whose queries are branching programs or formulas.

Everything below uses Paper 1 only as a black box: whatever function is computed by the combined model is computed exactly by a single layered program whose width and length we bound. The simulations themselves are elementary and close to folklore. What is new is assembling them against Paper 1's parameter regime, where length may be superpolynomial and width nearly linear, so that polynomial blow-ups in length are absorbed. **Paper 1 is AI-generated and unverified, so every lower bound here is conditional on it.**

## 0. Models and the black box

We use Definition 2.3 of Paper 1. A **deterministic layered BP** of width $W$ and length $L$ has a start state, an accepting set $A$, and for each layer $i$ and state $u$ a queried variable together with two successors. A **layered switching network** has a label $\lambda_i(u,v)\in\{0,1,x_k,\neg x_k\}$ for each layer $i$ and each ordered pair $(u,v)$. Read nondeterministically, it accepts when some accepting consistent path exists. Read as a parity program, it accepts when the number of accepting consistent paths is odd. Write $\mathrm{BP}_{\det}(W,L)$, $\mathrm{BP}_{\mathrm{nd}}(W,L)$ and $\mathrm{BP}_{\oplus}(W,L)$ for the three classes. Programs need not be oblivious.

Padding is free. A deterministic state may query any variable and send both answers to the same successor. A switching-network state may carry one label-$1$ edge to a copy of itself. In both cases exactly one consistent path passes through, so every class is monotone in $W$ and $L$.

Let $\lambda(N)=\log\log N/\log\log\log N$.

**Black box (Paper 1, Theorem 1.2).** There are a language $\mathcal L\in\mathsf E^{\mathsf{NP}}$ and a constant $c>0$ such that, for every fixed $\varepsilon,\varepsilon'>0$ and all large $N$, $\mathcal L_N$ has correlation at most $2^{-N^{1-\varepsilon'}}$ with every function in

- $\mathrm{BP}_{\det}(N^{1-\varepsilon},\,N^{c\varepsilon\lambda(N)})$, and
- $\mathrm{BP}_{\mathrm{nd}}(N^{1/2-\varepsilon},\,N^{2c\varepsilon\lambda(N)})$ and $\mathrm{BP}_{\oplus}(N^{1/2-\varepsilon},\,N^{2c\varepsilon\lambda(N)})$.

## 1. Gadgets

A **gadget** for a function $g$ occupies a contiguous block of layers. It has one entry state at the first cut and the following exits at the last cut.

- Deterministic: two exits, $\top$ and $\bot$, and the path from the entry ends in $\top$ exactly when $g(x)=1$.
- Nondeterministic: one exit, reachable exactly when $g(x)=1$.
- Parity: one exit, and the number of consistent paths from the entry to it is congruent to $g(x)$ mod 2.

Any program in one of the classes becomes a gadget of the same width with one extra layer. In the deterministic case the last layer's successor map is composed with membership in $A$. In the switching-network case a layer is appended in which every $a\in A$ has a label-$1$ edge to a single new exit state. Since these edges leave distinct states, path counts add, and the exit receives exactly the number of accepting paths. So a program in $\mathrm{BP}(w,\ell)$ yields a gadget of width at most $w+1$ and length $\ell+1$. A negated leaf costs nothing in the deterministic case (swap $\top$ and $\bot$) or in the parity case (add one bypass path; see Lemma 3).

## 2. Formulas over branching-program leaves

Let $F$ be a formula of depth $D$ with $s$ leaves. Leaf $j$ is labelled by a function $g_j$. Order the leaves left to right and give each leaf its own block of layers, of length $\ell+1$, in that order.

**Lemma 1 (De Morgan formulas over deterministic BPs).** Suppose the gates of $F$ are $\wedge$ and $\vee$, and each leaf is some $g_j$ or $\neg g_j$ with $g_j\in\mathrm{BP}_{\det}(w,\ell)$. Then $F(g_1,\dots,g_s)\in\mathrm{BP}_{\det}(w+D+3,\;s(\ell+1))$.

*Proof.* This is the classical construction that turns a formula into a branching program, with leaves replaced by gadgets. Each leaf's two exits are wired as follows.

- At an $\wedge$-node $v$ with children $a$ and $b$, the $\top$-exit of $a$ leads to the entry of $b$, and the $\bot$-exit of $a$ is the $\bot$-exit of $v$.
- At an $\vee$-node, the $\bot$-exit of $a$ leads to the entry of $b$, and the $\top$-exit of $a$ is the $\top$-exit of $v$.
- The root's exits are ACC and REJ.

By induction over the tree, the unique computation path ends at ACC exactly when $F(g(x))=1$.

Now count states. At a cut inside block $i$, the path is either inside leaf $i$'s gadget, using at most $w+1$ states, or *waiting* for a target $t$ that lies after block $i$. A waiting target is the entry of the right child of some node $v$ that was reached from a leaf $i'<i$ in $v$'s left subtree, or else ACC or REJ.

The leaves of $v$'s left subtree form an interval that ends just before $t$ and contains $i'$. So that interval also contains $i$, which makes $v$ an ancestor of leaf $i$ with $i$ in its left subtree. There are at most $D$ such ancestors. Waiting states pass through padded layers, so the width at every cut is at most $(w+1)+D+2$. $\square$

**Lemma 2 (full binary basis, deterministic).** Suppose every gate of $F$ is an arbitrary binary Boolean function and each $g_j\in\mathrm{BP}_{\det}(w,\ell)$. Then $F(g)\in\mathrm{BP}_{\det}((w+1)\,s,\;s(\ell+1))$.

*Proof.* Evaluate depth-first, always evaluating the child with more leaves first. The state records leaf $i$'s gadget state together with a stack. The stack holds the values of the already-evaluated first children of those ancestors of leaf $i$ in which leaf $i$ lies in the second-evaluated child.

Each time we descend into a second-evaluated child, the number of leaves at least halves. So the stack holds at most $\lfloor\log_2 s\rfloor$ bits.

At the boundary between blocks $i$ and $i+1$, the stack is updated deterministically from the stack and the leaf's output. The update completes every ancestor whose second child has just finished and pushes the required bits. It is built into the successor map of the last layer of block $i$. The width is at most $(w+1)2^{\lfloor\log_2 s\rfloor}\le (w+1)s$. $\square$

**Lemma 3 (parity programs absorb full-basis formulas).** Suppose every gate of $F$ is an arbitrary binary function and each $g_j\in\mathrm{BP}_{\oplus}(w,\ell)$. Then $F(g)\in\mathrm{BP}_{\oplus}(w+2D+3,\;s(\ell+1))$.

*Proof.* First simplify $F$. A gate that ignores a child has that subtree deleted, and constant gates are propagated. This does not increase $s$ or $D$, so every remaining gate depends on both inputs.

Over $\mathbb F_2$, every such gate has one of two forms:

- $a\oplus b\oplus\gamma$ (XOR type), or
- $(a\oplus\alpha)(b\oplus\beta)\oplus\gamma$ with $\alpha,\beta,\gamma\in\{0,1\}$ (every gate of degree 2).

Write $P_G(x)$ for the number of entry-to-exit paths of a gadget $G$. We build a parity gadget for each subformula $F_v$ on the block of its leaves, and prove by induction that $P\equiv F_v(x)$ and that its width at each cut is at most $w+1+2\cdot\mathrm{depth}(F_v)$.

- **Bypass ($\oplus 1$).** Add one waiting state that starts with a label-$1$ edge from the gadget's entry and runs through the block to the exit. It adds exactly one path and one state.
- **XOR type.** Give the entry of $F_v$ a label-$1$ edge into $G_a$'s entry and another into a waiting state $z$. The state $z$ waits through $a$'s block and then enters $G_b$'s entry. $G_a$'s exit goes to a waiting state $y$, which runs through $b$'s block and joins the exit of $F_v$ together with $G_b$'s exit.

  The two routes contribute $P_a+P_b$ paths. Add a bypass if $\gamma=1$. Each block gains at most two states.
- **Degree-2 type.** Put the gadgets $G_a'=G_a(\oplus\alpha)$ and $G_b'=G_b(\oplus\beta)$ in series. Path counts multiply, giving $(P_a+\alpha)(P_b+\beta)$. Add a bypass if $\gamma=1$. Each block gains at most two states.

Reducing mod 2 proves both claims. $\square$

*Remark.* Leaves may be literals, which are parity programs of width 1. So Lemma 3 together with the black box recovers a superpolynomial bound for full-binary-basis formulas, by a route independent of Paper 1's Section 4. Its constant in the exponent is worse than Paper 1's $1/12$. This serves only as a consistency check.

**Lemma 4 (monotone formulas over nondeterministic BPs).** Suppose $F$ has gates $\wedge$ and $\vee$, no negations, and each $g_j\in\mathrm{BP}_{\mathrm{nd}}(w,\ell)$. Then $F(g)\in\mathrm{BP}_{\mathrm{nd}}(w+D+2,\;s(\ell+1))$.

*Proof.* An $\wedge$-node is a series composition. An $\vee$-node branches nondeterministically from its entry: one label-$1$ edge goes into the left child, and the other goes to a waiting state that enters the right child's entry.

The left child's exit becomes the $\vee$-node's exit. The right child's exit is the same state, entered later. The exit therefore waits as a state until the path reaches it.

The waiting targets are the same as in Lemma 1. Each is the entry of the right child of an ancestor $v$ of the current leaf, with the current leaf in $v$'s left subtree. The other possibility is the exit of an ancestor whose right child is still ahead; that exit is wired to a target of the same kind further up the tree, or to ACC. So at most $D+1$ waiting states are live. $\square$

**Balancing.** By Spira's theorem (1971), a formula with $s$ leaves over the full binary basis, or over $\{\wedge,\vee\}$ with negated leaves, has an equivalent formula over the same basis whose leaves are copies of the original leaves, with depth $D\le\kappa\log_2 s$ and hence at most $s^{\kappa}$ leaves. Here $\kappa$ is an absolute constant.

The monotone case also works, using $F=F|_{y=0}\vee(C\wedge F|_{y=1})$. This identity holds because $F|_{y=0}\le F|_{y=1}$ for monotone $F$, so Spira's recursion never introduces a negation.

## 3. Branching programs that query branching programs

A **$\mathcal G$-querying deterministic BP** of width $W$ and length $L$ is like a deterministic BP, except that state $u$ in layer $i$ branches on $g_{i,u}(x)$ for some $g_{i,u}\in\mathcal G$ instead of on a variable.

A **$\mathcal G$-querying switching network** assigns to each state $u$ in each layer $i$ one query $g_{i,u}\in\mathcal G$, and labels its out-edges by $0$, $1$, $g_{i,u}$ or $\neg g_{i,u}$.

**Lemma 5 (deterministic).** A $\mathrm{BP}_{\det}(w,\ell)$-querying deterministic BP of width $W$ and length $L$ lies in $\mathrm{BP}_{\det}(W(w+1),\;L(\ell+1))$.

*Proof.* Replace layer $i$ by a block of length $\ell+1$. In the block, the states are the pairs $(u,q)$, where $u$ is a state of layer $i$ and $q$ is a state of the gadget for $g_{i,u}$. Only the pairs with the actual $u$ are ever visited, but all are allotted. Gadget exit $b$ at $(u,\cdot)$ leads to the entry of the gadget belonging to $\sigma_i(u,b)$ in the next block. $\square$

**Lemma 6 (parity queries parity).** A $\mathrm{BP}_{\oplus}(w,\ell)$-querying parity switching network of width $W$ and length $L$ lies in $\mathrm{BP}_{\oplus}(W(w+5),\;L(\ell+2))$.

This is the branching-program counterpart of $\oplus\mathsf L^{\oplus\mathsf L}=\oplus\mathsf L$ (Hertrampf, Reith and Vollmer, 2000), and the proof below gives explicit width and length.

*Proof.* For each state $u$ of layer $i$, build a block of length $\ell+2$ containing three parts:

- the parity gadget for $g=g_{i,u}$, whose exit $X$ is reached by $P_g$ paths;
- one waiting state, entered from $u$ by a label-$1$ edge;
- three final states $E_1,E_0,E_c$.

These are wired as follows:

- $X\to E_1$.
- $X\to E_0$, and also waiting $\to E_0$. So $E_0$ receives $P_g+1\equiv\neg g$ paths.
- waiting $\to E_c$. So $E_c$ receives exactly one path.

In the next block, $E_1$ has a label-$1$ edge to the entry of $v$ for every $v$ with $\lambda_i(u,v)=g$. Likewise $E_0$ serves the $v$ with $\lambda_i(u,v)=\neg g$, and $E_c$ serves the $v$ with $\lambda_i(u,v)=1$.

Since $\lambda_i(u,v)$ is a single label, each pair $(u,v)$ is served by exactly one route. That route carries a number of paths congruent to $[\lambda_i(u,v)(x)=1]$. Path counts multiply along layers and add across choices, so the total accepting count is congruent mod 2 to the original count. $\square$

The width counts $w+1$ states for the gadget, one waiting state and three final states. That gives at most $w+5$ states per $u$.

Lemmas 1–6 compose. Nesting $k$ levels of formula-over-BP and BP-query operations multiplies the widths by at most the products shown and the lengths by at most the products shown.

## 4. Consequences, conditional on Paper 1

Fix $\varepsilon,\varepsilon'>0$, and let $\mathcal L$, $c$ and $\lambda$ be as in the black box. Then for all large $N$, each family below has correlation at most $2^{-N^{1-\varepsilon'}}$ with $\mathcal L_N$.

**Corollary A (De Morgan formulas of deterministic BPs).** Formulas over $\{\wedge,\vee,\neg\}$ with at most $N^{c\varepsilon\lambda/(2\kappa)}$ leaves, each leaf a deterministic BP of width at most $N^{1-\varepsilon}/2$ and length at most $N^{c\varepsilon\lambda/2}/2$.

*Proof.* Balance with Spira, then apply Lemma 1. The width is $N^{1-\varepsilon}/2+\kappa\log s+3\le N^{1-\varepsilon}$. The length is at most $s^{\kappa}(\ell+1)\le N^{c\varepsilon\lambda/2}\cdot N^{c\varepsilon\lambda/2}$. $\square$

Both the formula size and the leaf length are superpolynomial.

**Corollary B (full-basis formulas of deterministic BPs).** Formulas with $s$ leaves over arbitrary binary gates, each leaf in $\mathrm{BP}_{\det}(w,\ell)$, whenever $(w+1)s\le N^{1-\varepsilon}$ and $s(\ell+1)\le N^{c\varepsilon\lambda}$. This follows from Lemma 2.

**Corollary C (full-basis formulas of parity BPs).** Formulas with at most $N^{c\varepsilon\lambda/\kappa}$ leaves over arbitrary binary gates, each leaf a parity BP of width at most $N^{1/2-\varepsilon}/2$ and length at most $N^{c\varepsilon\lambda}/2$. This follows from Spira and Lemma 3, since $s^{\kappa}(\ell+1)\le N^{2c\varepsilon\lambda}$.

**Corollary D (monotone formulas of nondeterministic BPs).** The same parameters as in Corollary C, with nondeterministic leaves and a monotone formula on top. This follows from Lemma 4.

**Corollary E (BPs with formula or BP queries).**

- Deterministic BPs of width $W$ and length $L$ whose queries are deterministic BPs of width $w$ and length $\ell$, whenever $W(w+1)\le N^{1-\varepsilon}$ and $L(\ell+1)\le N^{c\varepsilon\lambda}$.
- In particular, the queries may be De Morgan formulas of size $t$. These lie in $\mathrm{BP}_{\det}(\kappa\log t+3,\;t^{\kappa}+1)$ by Spira and Lemma 1, so it suffices that $W\le N^{1-\varepsilon}/(\kappa\log t+4)$ and $Lt^{\kappa}\le N^{c\varepsilon\lambda}/2$.
- Parity switching networks of width $W$ and length $L$ with parity-BP queries, whenever $W(w+5)\le N^{1/2-\varepsilon}$ and $L(\ell+2)\le N^{2c\varepsilon\lambda}$. By Lemma 3 the queries may also be full-basis formulas of size $t\le N^{c\varepsilon\lambda/(2\kappa)}$, using width $O(\log t)$.

## 5. What is and is not new

- **Lemmas 1–6** are standard simulations. Formula-to-BP, the heavier-first stack and Spira balancing are folklore or classical. Lemma 6 is the nonuniform form of the Hertrampf–Reith–Vollmer closure. The width bounds are written out here because Paper 1's width threshold is the binding constraint.
- **Corollaries A–E** are corollaries of Paper 1, Theorem 1.2, and are conditional on its correctness. Paper 1 is AI-generated and has not been verified by humans. None of these corollaries is a direct sum. They are compositions, which was the requested lead (combinations of Paper 1's models beyond direct sums).
- **Open.**
  - (i) Nondeterministic BPs that query nondeterministic BPs. These need complements of the queries, and a nonuniform Immerman–Szelepcsényi with only polynomial width blow-up would be required. That is not addressed here.
  - (ii) Composition with the **oblivious** wide-width regime of Paper 1 (Theorems 6.16 and 6.18). There the length budget is only $N^{1+o(1)}$, so the factor-$s$ length blow-up above is not affordable. Formulas over oblivious programs remain open beyond $s=N^{o(1)}$.
  - (iii) Lead (b), a PRG for wide oblivious BPs. The Nisan–Wigderson route fails for the same length-budget reason. A design with intersections $a=N^{1-\delta}$ costs width $2^{a}$, which fits the deterministic oblivious width $2^{N^{1-o(1)}}$, but it costs length $\ell a$ against a budget of $N^{1+o(1)}$. This lead was not completed.
