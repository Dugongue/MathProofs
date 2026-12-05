# Analytic-complete integral Gram completion on a periodic strip

There is one computably described symmetric partial matrix on a two-sided sequence of finite blocks. Its observed positions and binary entries repeat by a shift, apart from one additional symmetric pair of observed positions carrying a single input integer. No diagonal is observed. The observation graph has maximum degree seven and bounded bandwidth. The input can be restricted to a computable list $s_e$ with the following properties.

- Every finite window containing a complete block admits an integral positive semidefinite completion of rank exactly three.
- For every input, the entire matrix admits a rational Gram completion of rank three and a single Gram completion over $\widehat{\mathbb Z}$ giving compatible completions modulo every positive integer.
- Existence of an integral completion with all four-by-four minors zero is lightface $\Sigma^1_1$-complete. Every such completion is a Gram matrix of integer three-vectors, and thus positive semidefinite over the reals.

A window means a finite interval of full blocks, with observations inherited from the entire matrix. Any finite set of indices is contained in such a window and inherits a Gram completion of rank at most three. There is a single finite period independent of $e$; its size depends on a universal Diophantine polynomial. Bounded bandwidth refers to the graph of observed pairs. The completed matrices may be dense.

## Arithmetic inside one block

Use the fixed equation $F(u,v,\mathbf w,h)=0$ from [Coherent extension on periodic spaces](CoherentExtensions.md). Its integral projection is the recursive directed edge relation $R$, and every rational pair satisfies it for some witnesses. Apply the finite symmetric degree-seven Gram compiler to this fixed circuit with two distinguished scalar wires $u,v$. The following features of the finite construction specify what is needed to join the blocks. [Sparse rank-three construction, sections 1–3](https://github.com/Dugongue/MathProofs/blob/c6360291765fbf637698442854df6ba2863c739b/PortfolioCrossoverTheoremsIII/SparseRankThree.md)

Three disjoint triples $A,B,C$ have all three mutual cross blocks pinned to $I_3$. The bordered minors at $(A,B)$ force $M_{ij}=M_{iB}M_{Aj}$ for all indices. Thus the $C$-rows equal the $A$-rows and the $C$-columns equal the $B$-columns. In particular $M_{CC}=I_3$. Bordering that principal block now gives $M_{ij}=M_{iC}M_{Cj}$, so all the vectors have unique coordinates relative to $C$. Conversely the Gram matrix of any allowed vector assignment has all four-by-four minors zero. Only finitely many entries occur in any one bordered identity, so this reasoning applies unchanged to a matrix of arbitrary cardinality. It uses minors on possibly different row and column sets.

The finite circuit supplies three features.

1. It provides as many private standard-basis triples as needed. Consecutive triples are fixed by cross block $I_3$. The first is fixed from $A,B,C$ by distributing its nine pins with one extra incidence at each of those nine vertices. An interior frame vertex uses six incidences along the chain and has one spare slot.
2. A fresh occurrence for scalar $x$ carries $V_x=(x,x,1)$ and a readout $C_x^1=(1,0,-x)$ in the block frame. Hence $V_x\cdot C_y^1=0$ enforces $x=y$. Make separate occurrences for each gate and propagate equalities along finite chains. An extra occurrence with no gate use is available at either end of a wire chain.
3. Addition and multiplication use division-free binary dot-product pins, with zero tests and constant pins. Given a solution, all the indicated vectors in the standard frame are constructed over its coefficient ring. Conversely the pins enforce the scalar gates over every commutative ring.

For example multiplication uses $(x,z,1)\cdot(y,-1,0)=0$, with the coordinates forced by the finite compiler. The entire construction here works with integral coordinates. A rational positive semidefinite factorization alone would not establish the integral conclusion.

## Joining the frames and state wires

Repeat the finite circuit on the line indexed by $\mathbb Z$, with fresh vertices in each block. Add eighteen unused private triples to each block's frame chain, nine for each direction. For each pair $1\le j,k\le3$, take a separate unused copy of the $j$-th basis vector among the right triples of block $i$, and a separate unused copy of the $k$-th basis vector among the left triples of block $i+1$. Pin their pairing to $\delta_{jk}$. Each selected frame vertex acquires just one extra neighbor. All these observations are off diagonal.

Relative to $C$ of block zero, let the three columns of $Q_i$ be the basis of block $i$. The finite identities give $Q_i^{\mathsf T}Q_i=I_3$. This makes $Q_i$ invertible over any commutative ring, by taking determinants and using the adjugate. Its private frames are copies of these columns. The nine linking pins give $Q_i^{\mathsf T}Q_{i+1}=I_3$, whence $Q_{i+1}=Q_i$. Induction along both sides of the line gives one common frame.

Join the last reserved occurrence of the output wire $v_i$ to the first reserved occurrence of $u_{i+1}$ by $V_{v_i}\cdot C^1_{u_{i+1}}=0$. In the common frame this is exactly $v_i=u_{i+1}$. Finally pin the first coordinate of the reserved $u_0$ occurrence by pairing its carrier with its private first basis vector, giving the single input $s_e$. Reserve that private slot solely for this pin. The underlying circuit has a separate wire for each of $u$ and $v$ whether or not the polynomial presentation reuses their values.

A wire carrier uses a third-coordinate pin, a comparator, two readout pairings, at most one outgoing equality and at most one scalar pin. A readout uses two coordinate pins, one carrier pairing, at most one incoming equality and at most one gate incidence. At the link the outgoing equality is on the last occurrence and the incoming equality on the first. Every frame vertex has at most seven neighbors, including those at the two links. All other gate vertices retain the finite bound. Each block contains a fixed finite number $m$ of vertices and every observation is inside a block or crosses to its immediate neighbor. Ordering the blocks along $\mathbb Z$ gives label difference at most $2m$ on every edge. Folding the two-sided order as $0,1,-1,2,-2,\ldots$ gives a labeling by natural numbers with bound $3m$.

## Global and finite solutions

Over the integers, the displayed identities extract a bi-infinite $R$-path from every completion pinned by $s_e$. Conversely use a path, choose Diophantine witnesses at each edge, and give every block the standard frame. The coordinate assignments fit all linking pins. Their full Gram matrix is an integral solution. The anchor forces rank three. This proves the equivalence for *unrestricted* symmetric completions satisfying the minor equations. The analytic upper bound also follows by quantifying over one sequence coding the upper triangular entries, followed by the computable checks of all pins and minors.

Every finite window extends to a larger finite window containing the marked layer. Use the feeder on the past and a sufficiently long countdown on the future. Include an extra transition at either end if necessary to fill endpoint blocks. All local edges have integral witnesses, giving one integer Gram configuration throughout that finite window. Restrict it to the original indices.

For a global rational completion one may take every state equal to $s_e$, set $h=1/2$ in each block and choose the remaining free witnesses arbitrarily. Evaluate the gates and form the Gram matrix. For a global profinite completion, use the compact product of copies of $\widehat{\mathbb Z}^3$, one coordinate vector per vertex. The dot-product pins are closed. Every finite subset has an integral vector assignment by the window result, which can be extended arbitrarily on the other coordinates for this finite test. Compactness supplies a single profinite vector assignment. It has a unimodular rank-three anchor and satisfies all modular tests compatibly.

Thus the same finite pieces realize topological extension into $S^2$, group extension into the integral Heisenberg group, and Gram completion at fixed rank through their common relation on successive integer states. The matrix proof uses the full relation at each link. Counting the number of solutions of isolated blocks would discard the state that the next block must use.

The matrix construction and its complexity classification have written proofs. The [Lean companion](LeanCompanion.md) proves the general compactness and path statements used in the argument.
