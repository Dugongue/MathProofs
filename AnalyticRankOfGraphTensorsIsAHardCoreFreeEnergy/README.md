# The analytic rank of a graph tensor is a hard-core lattice-gas free energy

Status: written proof, audited once; not peer-reviewed.

## Summary

Graph tensors $T_G$ encode a properly $3$-coloured graph $G$ as a $3$-tensor with $0/1$ entries. We show that the bias of $T_G$ over $\mathbb F_q$, the quantity whose negative logarithm is the analytic rank, is exactly the probability that a uniformly random vector $w\in\mathbb F_q^{V(G)}$ satisfies $w_aw_b=0$ on every edge. Equivalently it is $q^{-n}$ times the partition function of the hard-core lattice gas on $G$ at activity $q-1$.

Several consequences follow by elementary arguments or from classical results on the hard-core model:

- the analytic rank of $T_G$ does not depend on the colouring, and the geometric rank equals the vertex cover number;
- passing from $\mathbb F_q$ to $\mathbb F_{q^k}$ is the same as replacing every vertex by $k$ non-adjacent twins;
- approximating the analytic rank of bounded-degree graph tensors is hard for every fixed field (by the Sly–Sun theorem), and easy for small fields and degrees (by Weitz's algorithm);
- on deep $b$-ary trees, the marginal analytic rank of the root converges if $q-1\le b^b/(b-1)^{b+1}$ and oscillates with period $2$ otherwise; for binary trees $\mathbb F_5$ is exactly critical.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 | $\#Z(T_G)(\mathbb F_q)=q^{P-\lvert D\rvert}I(G;q-1)$, so $\mathrm{AR}_{\mathbb F_q}(T_G)=n-\log_qI(G;q-1)$ | [Proof](Proof.md), §2 |
| Corollary 2.1 | Colouring independence, $\mathrm{AR}\le\tau(G)$, asymptotics over $\mathbb F_{q^m}$, marginal analytic rank in $[0,1]$ | [Proof](Proof.md), §2 |
| Proposition 2.2 | Motivic identity $[Z(T_G)]=\mathbb L^{P-\lvert D\rvert}[Q_G]$; geometric rank of $T_G$ equals $\tau(G)$ | [Proof](Proof.md), §2 |
| Theorem 2 | $\mathrm{AR}_{\mathbb F_q}(T_{G[k]})=k\,\mathrm{AR}_{\mathbb F_{q^k}}(T_G)$ for the twin blow-up $G[k]$ | [Proof](Proof.md), §3 |
| Theorem 3 | FPTAS when $q-1<\lambda_c(\Delta)$; no FPRAS for every fixed $q$ at maximum degree $9$, $6$ or $3$ unless NP $=$ RP | [Proof](Proof.md), §4 |
| Proposition 4.1 | The two-spin system of subdivided graph tensors satisfies tree uniqueness at all large degrees, but violates it at degree $4$ for $q\ge67$ | [Proof](Proof.md), §4 |
| Theorem 4 | Marginal analytic rank on $b$-ary trees: convergence if and only if $q-1\le b^b/(b-1)^{b+1}$, explicit period-two limits otherwise | [Proof](Proof.md), §5 |

## What is new and what is known

- Graph tensors, the identity $\mathrm{GR}(T_G)=\tau(G)$, a stratified point count of $Z(T_G)$, and a two-spin description for double subdivisions are in *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195). We use only its definition of $T_G$ and reprove everything else.
- **New here, as far as we know:** Theorem 1 and its identification of the bias with the hard-core partition function on $G$ itself; Proposition 2.2; Theorem 2; Theorem 3 as a statement about analytic rank (its proof is a direct reduction to the theorems of Weitz and of Sly and Sun); Proposition 4.1, which partially answers a question of Hexagon 2612.04195 about this two-spin system; and the reading of Theorem 4 as a statement about analytic rank.
- **Known:** the count $\#Q_G(\mathbb F_q)=I(G;q-1)$ is folklore. The threshold $b^b/(b-1)^{b+1}$ and the even and odd boundary phases of the hard-core model on the Bethe lattice are classical (F. Spitzer, *Markov random fields on an infinite tree*, Ann. Probab. 3 (1975); F. P. Kelly, *Stochastic models of computer communication systems*, J. Roy. Statist. Soc. Ser. B 47 (1985)); we include a self-contained proof with an explicit hyperbolic parametrisation of the two-cycle.

## Open questions

- The complexity of approximating $\mathrm{bias}_{\mathbb F_q}(T_G)$ for $q=2$ and maximum degree $6,7,8$; for $q\in\{3,4\}$ and degree $4,5$; and for $q=5$ and degree $3,4,5$. The case $q=5$, degree $3$ sits exactly at the uniqueness threshold $\lambda_c(3)=4$.
- The exact set of $q$ for which the two-spin system of subdivided graph tensors satisfies the uniqueness criterion at every degree.
- The rate of convergence of the marginal analytic rank at the critical field $\mathbb F_5$ on binary trees.

## References

- W. T. Gowers and J. Wolf, *Linear forms and higher-degree uniformity for functions on $\mathbb F_p^n$*, Geom. Funct. Anal. 21 (2011), 36–69.
- S. Lovett, *The analytic rank of tensors and its applications*, Discrete Analysis 2019:7.
- D. Weitz, *Counting independent sets up to the tree threshold*, Proc. 38th ACM STOC (2006), 140–149.
- A. Sly and N. Sun, *Counting in two-spin models on $d$-regular graphs*, Ann. Probab. 42 (2014), 2383–2416.
- A. Galanis, D. Štefankovič and E. Vigoda, *Inapproximability of the partition function for the antiferromagnetic Ising and hard-core models*, Combin. Probab. Comput. 25 (2016), 500–559.
- L. Li, P. Lu and Y. Yin, *Correlation decay up to uniqueness in spin systems*, Proc. SODA 2013; arXiv:1111.7064.
- L. Lovász, *Three short proofs in graph theory*, J. Combin. Theory Ser. B 19 (1975), 269–271.
- J. S. Provan and M. O. Ball, *The complexity of counting cuts and of computing the probability that a graph is connected*, SIAM J. Comput. 12 (1983), 777–788.
- F. Spitzer, *Markov random fields on an infinite tree*, Ann. Probab. 3 (1975), 387–398.
- F. P. Kelly, *Stochastic models of computer communication systems*, J. Roy. Statist. Soc. Ser. B 47 (1985), 379–395.
- *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank*, Hexagon 2612.04195.
