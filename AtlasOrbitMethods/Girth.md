# Directed girth with two abelian orbits

**Theorem.** Let a finite abelian group act by automorphisms on a finite simple digraph with two vertex orbits. For minimum outdegree $k>0$ and order $n$, directed girth is at most $\lceil n/k\rceil$. Orbit sizes may differ and both may have internal arcs.

This addresses [ProofAtlas 432](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Compare [Hamidoune's vertex-transitive theorem presented by Nathanson](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2009-128.pdf) and the [cyclic layers of OpenAI Codex for Cinna Davis](https://itsdavis.com/solved-conjectures/results/caccetta-haggkvist/) which give the bipartite case and the lifting idea. Here internal steps and two-edge returns share one budget. We take the stabilizer of a union over all mixtures.

## Mixed sumset theorem

In a finite abelian group $G$ of order $m$ write $jS$ for a sum of $j$ copies of $S$, with $0S=\{0\}$. Let $L\ge3$ be an integer and $A,X,Y$ subsets with $0\notin jA$ for $1\le j\le L$. Assume

$$
|X|,|Y|>m/L,\qquad |X|+|Y|+2|A|\ge4m/L.
$$

Then $0\in t(X+Y)+(L-2t)(A\cup\{0\})$ for some $1\le t\le\lfloor L/2\rfloor$.

By [Kneser and Kemperman–Scherk](https://imsc.uni-graz.at/geroldinger/64-barcelona.pdf), a sum of nonempty sets has size at least $1+\sum_i(|S_i|-1)$ if its translation stabilizer is trivial or if some element has a unique representation. Iterate the two-set results since periods survive addition and uniqueness holds on all partial sums of that representation. Thus for any subgroup $J$,

$$
1+L|A\cap J|\le |J|,
$$

by adding $L$ copies of $(A\cap J)\cup\{0\}$ and using uniqueness at zero.

Write $L=2T+e$, $e\in\{0,1\}$. Put $U=A\cup\{0\}$, $D=X+Y$ and $V=D\cup 2U$. Suppose the conclusion fails. Then

$$
Z=D+(T-1)V+eU
$$

omits zero, since distributing the union gives exactly the sums in the conclusion. Let $H$ be its stabilizer of order $h$. In $G/H$ write primes for images and put

$$
M=m/h,\quad z=M/L,\quad b=|U'|-1,\quad
s=|X'|+|Y'|,\quad \alpha=|A|/h,\quad w=|V'|-1.
$$

Since $Z$ consists of whole cosets, $Z'$ omits zero and is aperiodic. Thus $0\notin D'$ since $0\in U'$. Also $D'$ is aperiodic, so $w\ge |D'|\ge s-1$. Applying Kneser to the full sum gives

$$
M\ge s+(T-1)w+eb. \tag{1}
$$

Counting cosets gives $|X'|,|Y'|>z$, $s+2\alpha\ge4z$ and $\alpha<b+1/L$, the last by the subgroup bound in $H$.

**Case $b<z$.** Set $d=M-Lb$ and $v=s-2b$. Each cross image has size at least $b+1$, so $v\ge2$. Equation (1) and $w\ge s-1$ give $d\ge T(v-1)+1$. But $Lv>4d-2$ by the bound on $\alpha$. Together these give $(2T-e)v<4T-2$, impossible for $v\ge2$.

**Case $b\ge z$.** Since $s>2z$, (1) is impossible if $T=1$ or $w\ge2z$. Assume $T\ge2$. If $2U'$ is aperiodic then $w\ge2b$ as required. Otherwise its stabilizer $P$ has order $p\ge2$. Let $U'$ meet $c+1$ cosets of $P$. Applying the subgroup bound to the preimage of $P$ gives $\alpha<p(c+1/L)$. Kneser in the further quotient gives $|2U'|\ge p(2c+1)$. Now $V'$ is aperiodic because it occurs in the sum for $Z'$. Hence it strictly contains $2U'$. Consequently

$$
w\ge p(2c+1)>2\alpha+p(1-2/L)\ge2\alpha+1.
$$

Here $L\ge4$. Combining with $w\ge s-1$ gives $2w\ge s+2\alpha\ge4z$. This ends the proof.

## From directed graphs to sumsets

Take $L=\lceil n/k\rceil$. For $L=2$ there are more arcs than unordered pairs, so a digon exists. Otherwise suppose no directed cycle of length at most $L$ exists. Choose a base vertex $v_i$ of each orbit. Let $S_{ij}$ consist of the elements $g$ with $v_i\to g v_j$. By equal fiber sizes $|S_{ij}|/m$ is the fraction of orbit $j$ seen from $v_i$. Steps add along paths. Zero displacement on a nonempty closed sequence of orbit indices gives a directed closed walk and hence a cycle of at most its length.

Choose $A$ to be the larger internal step set and label its orbit first. Write $a=|A|/m$ and $a_2$ for the other internal proportion. Then $a_2\le a<1/L$ by the subgroup estimate for $G$, since any short zero sum of internal steps is forbidden. Put $X=S_{12},Y=S_{21}$ and let $u$ be the size of the first orbit divided by the second. The two outdegree bounds $k\ge n/L$ give

$$
|X|/m\ge 1/L+u(1/L-a),\qquad
|Y|/m\ge 1/L+u^{-1}(1/L-a_2).
$$

As $u+u^{-1}\ge2$, the mixed theorem applies. Its representation gives $t$ trips out and back and at most $L-2t$ internal steps on the first orbit, ignoring zero padding. This is a forbidden closed walk. The unrestricted conjecture remains open.

## A transferable density criterion

For a stronger test fix $L\ge3$ and assume both internal digraphs have girth greater than $L$. Write $x,y$ for the two cross proportions. If both exceed $1/L$, absence of a short cycle forces

$$
(x-1/L)(y-1/L)<(1/L-a)(1/L-a_2).
$$

Indeed the reverse inequality gives $x+y\ge 2/L+2\sqrt{(1/L-a)(1/L-a_2)}\ge 4/L-2a$, enough for the mixed theorem. This also works on a selected pair of orbits in a larger action. In the full two-orbit setting the degree hypothesis forces the reverse product inequality directly.

## Computation

The [solver](girth.py) uses a direct product of cyclic groups. Supply their positive orders as moduli. Each of the two optional kernel lists generates a subgroup whose cosets form the corresponding orbit. Both default to the zero subgroup. A row $[i,j,g]$ generates all arcs from the coset of $x$ in orbit $i$ to that of $x+g$ in orbit $j$ as $x$ varies. Use indices zero and one. The graph must be loopless with positive minimum outdegree.

~~~json
{"kind":"girth","moduli":[7],"arcs":[[0,0,[1]],[1,1,[1]],[0,1,[0]],[1,0,[1]]]}
~~~

The two orbits have degree two, giving bound seven, attained by an internal seven-cycle. For unequal orbits try moduli $[6]$, kernels $[[[6]],[[3]]]$ and the same arcs. The solver saturates source shifts by the source subgroup, keeps distinct destination cosets and searches for shortest returns from one origin per orbit. Transitivity within each orbit makes this exact. It returns the cycle as pairs of orbit and representative, with the final arc back to the start understood. The arithmetic engine verifies infeasibility of the last integer inequality in the first case for the computed $L\ge3$. The solver enumerates group elements, so use small products.

[Tests](test_girth.py) compare 150 examples against independent all-pairs distances, exercise a product group and check the mixed lemma for all cyclic groups through order seven and budgets three through eight. For each possible cross sumset the largest feasible total cross size is sufficient because this makes the hypothesis easiest to satisfy. These checks do not constitute a formal proof.
