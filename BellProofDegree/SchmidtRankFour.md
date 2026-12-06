# A robust Schmidt-rank-four threshold with linear classical proof degree

**Theorem.** There are explicit bounded-occurrence two-player ternary binary-constraint games with a connected bounded-degree expanding question-support graph. Two EPR pairs win perfectly with four legal answers for Alice and two for Bob. Every strategy of Schmidt number at most three loses a fixed positive fraction of questions even with shared randomness. The classical value has a closed formula in the minimum violation count of the input. Every valid classical bound strictly below one needs linear classical sum-of-squares degree.

## A private magic-square parity switch

Start with the explicit bounded-occurrence hard 3-XOR family from Hopkins and Lin. For each original equation $xyz=b$, add a private Mermin–Peres square, keeping the first two columns and all three rows with positive parity. Call the three entries of the last column $a_1,a_2,a_3$. Append four new ternary equations with fresh $d_1,d_2,d_3$:
$$
xy d_1=1,qquad d_1 z d_2=1,qquad d_2a_1d_3=1,qquad d_3a_2a_3=b.
$$
Classically the five retained square equations force $a_1a_2a_3=1$. Hence all nine equations imply $xyz=b$. Conversely, set every square sign to $1$, set $d_1=xy$, and set $d_2=d_3=xyz$. This violates exactly one equation if $xyz\ne b$ and zero otherwise. Thus the new minimum violation count is the old $u_*$. All extension functions have degree at most three. [Hopkins and Lin](https://arxiv.org/abs/2204.11469) · [Cleve and Mittal on operator solutions](https://arxiv.org/abs/1209.2729)

For a connected and expanding support, add an explicit fixed-degree simple expander on the original variables, padded by finitely many harmless variables if needed. For each edge $uv$, add a row $x_u x_v w_{uv}=1$ with a private sign $w_{uv}$. These rows cost no violations after optimizing the private signs and preserve bounded occurrence. Each such sign is a degree-two expression in the input, with padded anchors set to $1$ in the pseudoexpectation. The Alice–Bob support graph is an incidence graph. Partition its vertices into fibres rooted at the original and padded variables. Assign all private vertices and row-questions from a nine-row block to its first variable $x$, and assign each connector row and its private variable to one of its endpoints. Each fibre is connected and has bounded size, since the seed has bounded occurrence. Each expander edge is represented by an edge between the corresponding fibres. To see expansion, for a support subset let $A,B,C$ denote the sets of entirely included, entirely excluded, and mixed fibres. The mixed fibres give at least $|C|$ boundary edges. The size of the expander cut of $A$ is at most the support boundary plus $D|C|$, where $D$ is the expander degree. It follows from base expansion that $\min(|A|,|B|)$ is bounded by a constant times the support boundary. The smaller support side has size at most the fibre size bound times $\min(|A|,|B|)+|C|$ with the same fibre size factor on both terms. This gives a uniform edge expansion. [Alon, Theorem 1.3](https://arxiv.org/abs/2003.11673)

## Exact classical value and perfect quantum play

Choose uniformly one of the $R$ transformed parity rows and then uniformly one of its three positions. Alice sees the row and returns a legal triple. Bob sees the variable at that position and returns a sign. A deterministic Bob assignment failing $u$ rows incurs at least $u$ inconsistencies among the $3R$ tests. Alice can match the first two signs and force the correct third one, attaining that number. Therefore the exact classical value is $1-u_*/(3R)$, and $u_*/R$ is bounded below because $R=\Theta(m)$ for the original row count $m$.

For perfect quantum play, set original and connector observables to $I$. In positive blocks use the identity square. In negative blocks use the array
$$
\begin{matrix}
X\otimes I&I\otimes X&X\otimes X\
I\otimes Z&Z\otimes I&Z\otimes Z\
X\otimes Z&Z\otimes X&Y\otimes Y
\end{matrix}.
$$
Rows and columns consist of commuting reflections, with the last column having product $-I$ and all other products $I$. Set $d_1=d_2=I$ and $d_3=a_1$. All nine equations then hold as commuting operator relations row by row. Alice jointly measures the requested row and Bob uses the transposed corresponding measurement on $|\Phi_4\rangle$. The same state is used for every block.

Use one classical sign variable for each Bob question and two sign variables per row for Alice's first two responses, with the legal third response forced as their product times the right side. This is an exact parametrization of deterministic strategies and makes the objective cubic. In the seed pseudoexpectation specialize Bob to the displayed classical extension and Alice's two variables to the corresponding Bob functions. The score is $1$ minus the input number of failed rows divided by $3R$. Hence the degree-linear pulled-back pseudoexpectation gives score one. Squared indicators of all classical assignments give a linear upper bound in the number of questions. This proves the classical degree on the entire half-open interval.

## Uniform rounding of Schmidt number at most three

The following estimate applies to any ternary parity game with uniform position within each row, allowing arbitrary row weights. Let $\delta>0$ be the minimum weighted fraction of rows violated by a classical sign assignment. Every Schmidt-number-at-most-three strategy has loss at least
$$
(\delta/100)^6/16.
$$
It suffices to prove the bound for a pure strategy of Schmidt rank at most three, since Schmidt number bounds such a decomposition of a mixed state and the score is affine.

Put $s=\delta/100$ and consider the normalized monotone Schmidt amplitudes of a pure strategy with loss $\eta$. Retain amplitudes through the first successive ratio below $s$, or all amplitudes if there is no such ratio. The least retained amplitude $\tau$ is at least $s^2/\sqrt3$, and the discarded squared mass is at most $2s^2\tau^2$. Compress the measurements to the retained Schmidt supports. If $\eta'$ is the loss after normalizing, the triangle inequality for the square root of the averaged losing effect gives
$$
\sqrt{\eta'}\le 2(\sqrt\eta+\sqrt2\,s\tau).
$$
The factor two bounds the normalization since the discarded mass is at most $2s^2$.

For each compressed Bob observable $B_i$ let $R_i=\operatorname{sgn} B_i$ be its spectral reflection, choosing either sign at zero. In a row with right side $b$, write $\rho_a$ for Bob's subnormalized conditional states for Alice's legal triples $a$. Their sum is the compressed reduced state, at least $\tau^2 I$. At position $i$ the wrong-output effect is $(I-a_i B_i)/2$. On the eigenspaces where $R_i$ has sign opposite to $a_i$, that effect is at least $1/2$. Thus
$$
\sum_a\|(R_i-a_i I)\rho_a^{1/2}\|_F^2
\le 8\sum_a \operatorname{Tr}\!\left(\rho_a (I-a_i B_i)/2\right).
$$
Telescope $R_1R_2R_3-a_1a_2a_3 I$ on each conditional state and use the sum-of-three-squares bound. Summing over $a$ and then using the lower bound on their sum gives
$$
\|R_1R_2R_3-bI\|\le \sqrt{72\eta'_C}/\tau
$$
where $\eta'_C$ is average loss conditional on that row. For a row with $\eta'_C\le \tau^2/288$, the right side is at most $1/2$. The determinant of the product must agree with that of $bI$: the difference in determinants of two unitaries at operator distance $e$ is at most $de$ in dimension $d\le3$, by telescoping over columns, and these two determinants have values in $\{1,-1\}$.

In odd retained dimension, assign every variable the determinant of its reflection. This satisfies each such row. In dimension two, the determinant condition forces zero or two nonscalar reflections. Keep the sign of each scalar reflection and round all nonscalar reflections' unit Bloch vectors by one common uniformly random hyperplane. For the two nonscalar reflections in a row the chord between their two unit Bloch vectors, after reversing one vector if required by the row sign, is bounded by $\|R_1R_2R_3-bI\|$. The probability of inconsistent hyperplane signs is their angle divided by $\pi$, at most half their chord. Markov for the excluded rows and Cauchy–Schwarz for the retained rows show that the expected violated-row fraction of this classical assignment is at most
$$
288\eta'/\tau^2+\sqrt{72\eta'}/(2\tau).
$$
If $\eta\le s^6/16$, the truncation estimate gives $\sqrt{\eta'}/\tau\le 4s$, so that last bound is at most $4608s^2+2\sqrt{72}\,s<\delta$. This contradicts the definition of $\delta$, and proves the uniform gap. The construction above has $\delta=u_*/R$, bounded below by a constant. Thus exactly Schmidt rank four is needed for perfect play and the separation survives a fixed error.

The magic-square operator solution and exact dimension restrictions for general binary constraint systems have prior literature. The private substitution preserves the classical objective and the hard pseudoexpectation. The rounding estimate controls near-perfect play in the whole ternary parity class, including the sparse hard instances. [Ji](https://arxiv.org/abs/1310.3794) · [Frembs](https://arxiv.org/abs/2609.16490) · [Coladangelo and Stark](https://arxiv.org/abs/1709.09267)
