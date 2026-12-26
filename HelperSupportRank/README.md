# Exact rank and entanglement prices for a single assisted encoder

Informal proof. We use the modified noiseless network of [One joint bit versus linear communication](../OneEncoderBit/README.md), based on [Peng and Wu](https://hexagonmath.org/pdf/2612.08517v1). We allow the assisted site to use **both** $C$ and $X$ even during the interactive computation. The support argument does not require a rectangular transcript. The quantum model charges all communication, with no free classical messages.

## Theorem

Take $0<\delta<1/27$ rational. For the network below, with rates in the source box, put
$$
F=2r_C+2r_X+2r_Y+3r_K.
$$
Suppose the parties at $(C,X)$ and $Y$ may run an exact quantum protocol to produce a deterministic classical bottleneck word $A$ at the first site. Only that word is used downstream from the protocol, and other bottlenecks retain their original inputs. With at most $Q$ qubits per use of total two-way communication and prior pure-state Schmidt rank of log rate at most $E$, the exact closed zero-error region is
$$
F\le196-\delta+\min\{\delta,2Q,Q+E\}.
$$
With unlimited prior entanglement omit $Q+E$. In particular the full corner costs $\delta$ qubits per use without entanglement and $\delta/2$ with unlimited entanglement. Yet a joint observer of $X,Y$ alone can supply a single binary symbol per block that achieves the same corner, even with exponentially vanishing entropy.

The model uses fixed communication schedules and finite-dimensional local systems, with arbitrary local operations and purification. The entanglement budget is log Schmidt rank, not entropy. All rates are limsup budgets, with closure over growing blocks. The theorem holds for weighted index keys as well.

### Network data

The source limits for $C,X,Y,K$ are $28,14,14,28$ bits per use. The words $A,B,U,V,W$ respectively cost at most $30,28,14,26-\delta,28$ bits per use. At deletion their allowed source sets are $(C,X),(C,Y),(C,X,Y),(X,Y),(C,X,Y,K)$. One sink recovers $C,X,Y$ from $A,B$. Three recover the missing one given two and $W,K$. Three recover $K$ given $(W,A,U),(W,B,U),(W,C,V)$ respectively.

More generally let $K$ be a tuple of independent uniform keys and replace each key sink by a fixed index-coding instance as in the [weighted transfer theorem](../NetworkIndexTransfer/README.md), with the indicated observations in addition to the designated known keys. Denote by $\alpha$ the maximum independent set size of the key confusion graph, and put $R=|\mathcal K|/\alpha$. The graph joins two tuples whenever some receiver has identical known keys but distinct demanded values. For one key, $R=N_K$, where $N$ denotes alphabet size. In the limit replace $r_K$ by the weighted broadcast cost and require it at most 28. This use of $\log_2 R$ up to sublinear error follows from the greedy cover by translates of a largest independent set, as in the linked proof.

## Support-rank inequality

For fixed block length let the admissible outputs of $A$ at $(c,x,y)$ form a nonempty set. Every choice is required to work at zero error. Write $\rho$ for the smallest rank over any **specified** field of a matrix with rows $(c,x,a)$ and columns $y$ that is nonzero exactly when $a$ is admissible. In particular all its nonzero entries may be chosen freely. Then
$$
N_C^2N_X^2N_Y^2R^3\le
\rho\,N_A N_B N_U^2 N_V N_W^3. \tag{1}
$$
If instead a helper $f(x,y)$ alone is charged, with $A$ a function of $c,x,f(x,y)$, one may use the rank for the support on rows $(x,u)$, columns $y$, of $f(x,y)=u$. Indeed the proof below in that case uses the row for the actual helper output, which certifies the same $A$ value on all its nonzero entries. This avoids any requirement that many-to-one postprocessing preserve minimum support rank.

A square matrix of order $t$ and rank at most $\rho$ with nonzero diagonal has at least $t^2/\rho$ nonzeros. For a uniformly random ordering retain index $i$ if it is earliest in its row support. On the retained indices the principal matrix in that order is triangular with nonzero diagonal. If the row sizes are $d_i$, then $\rho\ge\sum_i 1/d_i$, proving the bound.

Fix a key tuple $k$ and word $w$. In the fibre of triples $(c,x,y)$ producing $w$, choose one allowed $A$ per triple. Denote fibre size by $m_k$ and the respective numbers of $A,B,C$ values by $a_k,b_k,c_k$. At fixed $c$ the $t_c$ pairs $(x_i,y_i)$ form a matching by the missing-message demands. Restrict a rank witness to rows $(c,x_i,A_i)$ and columns $y_j$. Its nonzero diagonal yields at least $t_c^2/\rho$ legal crosses. Every such cross produces $(A_i,B(c,y_j))$ at the main sink on the crossed input. All these cells are distinct over all $(c,i,j)$ by exact main recovery and the matching property. The crossed input need not yield $w$. Therefore
$$
\sum_c t_c^2\le\rho a_k b_k,\qquad
m_k^3\le\rho N_XN_Y a_k b_k c_k,
$$
by Cauchy–Schwarz and $m_k\le N_XN_Y$ from missing-$C$ recovery. At fixed $w$ the keys occurring with any one pair $(A,U)$ are independent in the confusion graph. Likewise for $(B,U)$ and $(C,V)$. Thus the three projection sums over $k$ are at most $\alpha N_A N_U,\alpha N_B N_U,\alpha N_C N_V$ respectively. Take cube roots, sum using Hölder, then sum over $w$ and cube. Cancelling gives (1).


For a deterministic helper and deterministic code with joint error $\epsilon$, (1) still holds after multiplication of its left side by $\eta^3$, where
$$
\eta=\max(0,1-\epsilon(1+\min(N_X,N_Y))).
$$
If $N_Y\le N_X$, discard every input whose $(c,x)$ gives a main failure at any $y$. Their fraction is at most $\epsilon N_Y$, since the main sink is independent of the keys. Then discard all other failures. Every counted cross has correct main decoding. In the opposite order discard using $(c,y)$ instead. The proof now counts at least the fraction $\eta$ of all inputs.

## Two quantum bounds

Use the complex field. Suppose $q$ qubits are exchanged and the initial Schmidt rank is $s$. Keep local copies of the classical inputs and run the protocol coherently on a product of two local uniform superpositions. Local measurements and discarded systems may be purified. Each transmitted qubit multiplies the Schmidt rank across the parties by at most two, by expanding that subsystem in a basis. Hence the final rank is at most $s2^q$.

Project the first party onto each input and output label and the second onto each input label. In the matrix of amplitudes the corresponding block is nonzero exactly for outputs possible on that input. Contract remaining local indices with generic linear functionals for each row label and column label. A nonzero block has a nonzero bilinear contraction polynomial, and finitely many such polynomials can be kept nonzero simultaneously over $\mathbb C$. These local maps cannot increase rank. Thus
$$
\rho\le s2^q.
$$
This part still works for protocols with a possible abort and positive success probability on every input provided all nonabort outputs are allowed and correct. No such relaxation is needed for the theorem.

For an exact **deterministic** output also use the clean-protocol rank argument of [Buhrman and de Wolf, Communication Complexity Lower Bounds by Polynomials](https://arxiv.org/abs/cs/9910010). Copy the answer coherently to a fresh local register and reverse the computation, returning all workspace including the prior state. On basis inputs the output register had a definite value, so copying leaves the computation reversible on these states. On superpositions the final Schmidt rank is exactly $s$ times the ordinary complex rank of the zero-one support matrix, since the state is the tensor product of the restored prior state and the input-output superposition. Communication was $2q$ qubits. Cancelling $s$ gives
$$
\rho\le\operatorname{rank}_{\mathbb C}(\text{support indicator})\le 2^{2q}.
$$
The two bounds and (1) give the claimed converse. The broadcast cost bound 28 follows separately by fixing all non-key inputs and counting independent key fibres at $W$.

## Sharpness

For any $0\le h\le\delta$ the [one-way construction](../OneEncoderBit/README.md) achieves exactly the box cut by $F\le196-\delta+h$ using only $hn$ selected bits of $Y$ sent to the first encoder, up to closure. Briefly, spend $h$ units on the sketch code of that proof, $\delta-h$ on the four reduced corners of Peng–Wu Section 5 and the rest on the no-deficit codes there. The key substitution is pointwise. Both the sketch indicator and the actual deterministic $A$ indicator have rank at most $2^{hn}$ up to rounding, by grouping columns according to the sketch. Thus even a budget on log minimum support rank alone gives exactly this rate formula, independently of the chosen field.

For quantum communication, use one shared Bell pair per dense-coded qubit, sending two chosen bits by the four Pauli encodings and a Bell measurement. Each other qubit sends one bit. With rates $Q,E$ this gives $Q+\min(Q,E)$ classical bits per use, hence implements the sketch at the entire claimed boundary. Rational approximation handles all real budgets. This proof concerns an exact classical output at the assisted encoder, with downstream communication still classical.

For the actual rare flag of the one-encoder construction, the payload over $n$ uses fits in $n+1$ ordinary uses. Substituting its full message sizes into (1) forces log support rank at least $\delta n-O(1)$ over **every field** for the helper alone. In particular this specific binary function requires at least $\delta n/2-O(1)$ exact communicated qubits even with unlimited prior entanglement. The upper construction for the region may use a different helper and does not assert a matching protocol for that specific flag.
