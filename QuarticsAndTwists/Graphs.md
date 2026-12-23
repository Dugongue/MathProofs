# Arithmetic zero-error alphabets and uniform obstructions to catalytic simulation

Fix the integer ring $R$ of a totally real field $K$. We use the distinction between local and global witnesses from [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161) in a question about finite channels. A channel here means a finite nonempty alphabet and a symmetric irreflexive relation of **distinguishability**. A code of block length $m$ is a set of words in which any two distinct words are distinguishable somewhere. Denote the largest size by $M_m$ and Shannon capacity by $\Theta=\sup_m M_m^{1/m}$. Graphs use distinguishability as adjacency throughout. Thus product $\vee$ uses logical OR on adjacency, and a simulation $A\to B$ is a graph homomorphism. Simulations preserve codes injectively on each code. They need not be injective on the alphabet.

We construct finite alphabets consisting of **all** integral points of smooth hypersurface fibers. Their pair tests use fixed bilinear forms of rank at most six, possibly indefinite. We specify the external inputs by title and contribution number in Truth Mines.

## A lifting lemma

For any computably enumerable relation $D\subset R\times R^d$ in integral basis coordinates with nonempty finite sections, there is a single polynomial of total degree at most four, with parameter $e$ and designated coordinates $y\in R^d$, such that the integral solution alphabet at each $e$ is finite and projects exactly onto $D_e$. It suffices also to prescribe the sections just at ordinary natural parameters and add a fixed singleton elsewhere.

Projection to $(e,y)$ is smooth and surjective on points over each completed integer ring, each real completion, and every nonzero ideal quotient. Each geometric fiber is integral. These geometric conclusions hold also for projection onto $e$ alone.

**Proof.** Apply [Geometry, Theorem 1](Geometry.md) to the base $(e,y)$ using the relation $D$. The formula there is quartic in all coordinates jointly and the integral witnesses are finite for each label. The assertion on ideal quotients follows from the completed local assertions by reduction and the Chinese remainder theorem. Upon retaining only $e$ as base, smoothness follows by composition. The geometric fibers remain integral since their smooth surjection to the affine label space has geometrically integral fibers. Indeed two different components of a smooth variety over an algebraically closed field would be disjoint open sets with overlapping open images, disconnecting a fiber. ∎

Consequently the alphabets below can also be realized exactly as integral classes of tensor restrictions with symmetric slices and a single varying diagonal entry by [Geometry, Theorem 3](Geometry.md), using the designated coordinates of the recovered solution for the pair tests. For any prescribed integral label, even one absent from the alphabet, the variety of witnesses has strong approximation away from every finite place by Geometry, Theorem 2.

Whenever a pair test uses only designated labels and gives no edge between equal labels, projection and a choice of one lift per label give simulations both ways. This handles arbitrary uneven finite witness counts.

## Theorem 1. Integral alphabets with a uniform catalytic gap at a dense mesh limit

Fix any c.e. set $C\subseteq\mathbb N$. There is a family as above with a fixed symmetric bilinear **positive sign** test of rank at most five and a constant $\eta>0$ independent of $C$. Write $A_n$ for the channel at a natural parameter, $P$ for the pentagon. Every $A_n$ simulates into $P$. At $n\in C$ the converse holds. At $n\notin C$ even a simulation

$$
P^{\vee m}\vee H\longrightarrow A_n^{\vee k}\vee H
$$

for any nonempty finite catalyst $H$ and positive $m,k$ forces $m\le(1-\eta)k$. In both cases the labels interpreted as sites on the unit circle contain an equally spaced mesh of spacing $1/(5n+2)$. The same circular distance threshold applies throughout.

**Proof.** Put $p=5n+2$ and use all sites $j/p$ for $0\le j<p$, adding all sites $i/5$ for $0\le i<5$ if $n\in C$. These have the common denominator $L=5p$. For a site $a/L$ prescribe five label coordinates

$$
1,\quad a,\quad a^2,\quad 2500a^3-325L^2a,\quad -625a^4+325L^2a^2-18L^4+1/2 .
$$

We can double the fifth coordinate to keep them integral and adjust the bilinear form accordingly. Indeed the desired test is positivity of

$$
(25(a-b)^2-4L^2)(9L^2-25(a-b)^2)+1 .
$$


Before doubling, pair the fifth with the first and the fourth with the second in both orders, and the third with itself with coefficient $-3750$. The unit correction includes equality since the uncorrected expression is integral. Thus two sites are adjacent exactly at circular distance at least $2/5$. Use the lifting lemma for the c.e. list of label tuples.

Mapping a site $x$ to $\lfloor5x\rfloor$ modulo five sends each edge to an edge of the pentagon with steps $\pm2$, since the larger minus smaller real site is between $2/5$ and $3/5$ on an edge. The five added sites realize the reverse map. In their absence the graph on sites is the fraction graph $E_{p/q}$ with steps from $q=2n+1$ through $p-q$, since $q=\lceil2p/5\rceil$.

Use contribution 694, *Disprove left continuity of fraction graphs in asymptotic spectrum distance*. It gives one normalized graph spectral point $F$ and $\epsilon>0$ with $F(E_{p/q})\le F(P)-\epsilon$ throughout $2\le p/q<5/2$. In this convention $F$ is monotone under homomorphisms, multiplicative for $\vee$ and takes value $r$ on a complete graph of order $r$. Thus $F(H)\ge1$ cancels on the two sides. The conclusion follows with $\eta=1-\log(F(P)-\epsilon)/\log F(P)>0$, since each mesh has an edge. This argument uses a spectral gap, without assuming any gap for Shannon capacity. ∎


## Theorem 2. Exact three-use profile with rank-six bilinear tests

For any integer-valued $N(n)\ge2$ with uniformly c.e. lower cuts $\{(n,i):0\le i\le N(n)\}$ there is one family as in the lemma, with a fixed symmetric bilinear nonvanishing test of rank at most six, such that

$$
M_3(A_n)=
\left\lfloor\frac{N(n)}2\left\lfloor\frac{N(n)}2
\left\lfloor\frac{N(n)}2\right\rfloor\right\rfloor\right\rfloor .
$$

Furthermore a code attaining size $m$ in three uses demands at least $\lceil 2m^{1/3}\rceil$ distinct underlying integer symbols across its labels.

**Proof.** At $n$ take the pairs $1\le a<b\le N(n)$. Writing $s=a+b,p=ab$, encode each by $(1,s,p,s^2,sp,p^2)$. These tuples form a c.e. relation, so apply the lifting lemma. The test between pairs with parameters $(s,p),(t,q)$ is nonvanishing of

$$
(p-q)^2+(s-t)(sq-tp).
$$

This is bilinear on the six coordinates and equals $(a-c)(a-d)(b-c)(b-d)$ for the other pair $c,d$. Thus distinguishability means disjointness. Codewords over three uses give disjoint boxes of size eight in a cube on the symbols used, proving the alphabet lower bound. Slicing along the first coordinate counts each box twice. Iterating from dimension zero yields the displayed nested floors as upper bound. Contribution 596, *Determine the strong-cube independence number of every triangular graph*, gives the matching packing for every width. Lift each pair in that packing to an integral letter to attain equality. ∎


## Theorem 3. Exact growth spectra and the convergence threshold

In the rank-six model every positive integer sequence $f(n)$ with uniformly c.e. lower cuts can occur simultaneously as the Shannon capacity and the reversible-automaton capacity, with $M_m(A_n)=f(n)^m$ at every positive block length. In one fixed such family even the **boundedness** of capacity along a specified row of parameters is $\Sigma^0_2$-complete, and **convergence** along a row is $\Sigma^0_3$-complete. These assertions hold for both capacities.

**Proof.** Take $N(n)=2f(n)$ in Theorem 2. Partition the symbols into pairs. All words in these $f(n)$ letters give a code. Conversely each word occupies $2^m$ points of the symbol cube, so no larger code exists. For reversible capacity we use contribution 750, *Prove reversible-automaton capacity equals Shannon capacity for all finite simple graphs*, under both Meiburg conventions. Here the lower bound is also realized simply by allowing repetitions of the disjoint pairs.

A row consists of parameters indexed by $(e,j)$ with $e$ fixed and $j$ varying, using an ordinary computable pairing. For boundedness take $f(e,j)$ to be one plus the number of distinct elements of $W_e$ seen by stage $j$ in a standard enumeration of c.e. sets. Then boundedness is finiteness of $W_e$. This is $\Sigma^0_2$ by asking for a final stage of growth. Conversely to test $\exists i\forall k\,P(e,i,k)$ with decidable matrix enumerate every $m$ for which all $i<m$ have received counterexamples. This set is finite precisely in the positive case.

On a second, disjoint collection of rows set $f(e,2j)=2$ and $f(e,2j+1)=1+\mathbf1_{W_e}(j)$. Convergence means cofiniteness of $W_e$. For hardness reduce $\exists i\forall j\exists k\,P(e,i,j,k)$ to cofiniteness. At stage $s$ introduce a new marker with index $s$. For each $i\le s$ track the length, capped at $s$, of the verified initial segment of row $i$ using witnesses $k\le s$. Whenever it increases, move every existing marker of index at least $i$, enumerating vacated positions. Assign fresh positions above the stage and all previously used numbers. Enumerate all unmarked numbers up to the stage. The complement consists of final positions of markers moving only finitely often. A successful row leaves only finitely many such markers. If no row succeeds each marker is moved only finitely often.

Combine both collections by a parity tag on $e$. For any uniformly c.e. lower cuts, boundedness asks for a bound never exceeded by any enumerated lower witness on that row. Convergence to a finite value means eventual constancy, expressible by guessing a cutoff and a constant, then requiring at every later index that the constant appear in the lower cut and its successor never appear. These are the matching upper bounds. ∎
