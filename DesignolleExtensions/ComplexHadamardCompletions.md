# Which scalar order-four pairs admit a three-fold unbiased completion?

An amplified scalar complex Hadamard pair with four outcomes admits a third setting forming a 3-UM if and only if the scalar Hadamard matrix is equivalent to the real Sylvester matrix and the outcome rank is a positive even integer. The third setting is arbitrary. This gives an exact criterion across the entire scalar order-four complex Hadamard family.

[Haagerup's order-four classification, as stated in §5.4 of Tadej and Życzkowski](https://arxiv.org/abs/quant-ph/0512154) · [Designolle and Farkas, Theorem 7](https://arxiv.org/html/2609.20728v1#S3.SS3)

Take $P$ coordinate and $Q$ with transition blocks $h_{ab}I_r$ divided by $2$, where $H=(h_{ab})$ is a complex Hadamard of order four. By the order-four classification and Hadamard equivalence, we can use
$$
H=\begin{pmatrix}
1&1&1&1\\
1&-1&u&-u\\
1&1&-1&-1\\
1&-1&-u&u
\end{pmatrix},\qquad |u|=1.
$$
These operations preserve the completion problem: row permutations and phases act by simultaneous unitary conjugation in the coordinate spaces, while column permutations and phases relabel $Q$ or alter its outcome isometries without changing the projections.

Fix any outcome of a purported third measurement. Since it is mutually unbiased to $P$, its isometry has four unitary operator blocks divided by $2$. Use right multiplication to normalize the first block to identity, and denote the remaining blocks by $A,B,C$, indexed by rows $1,2,3$. Write $Z=(I,A,B,C)$ and $\operatorname{Re}X=(X+X^*)/2$. The 3-UM identity anchored at row $a$ of $P$, at each outcome $b$ of $Q$, is
$$
\operatorname{Re}\sum_{e\ne a}h_{ab}\overline{h_{eb}}\,Z_e Z_a^*=0.
\tag{1}
$$
This follows by block multiplication of $P_aQ_bR_cP_a$, with its $e=a$ term yielding exactly the required scalar part.

Apply (1) at $a=0$. Columns $0,1$ give $\operatorname{Re}B=0$ and $\operatorname{Re}(A+C)=0$. Columns $2,3$ give $\operatorname{Re}(\bar u(A-C))=0$. Therefore $B$, $E=(A+C)/2$ and $F=\bar u(A-C)/2$ are skew-Hermitian, with $A=E+uF$, $C=E-uF$. At $a=2$, columns $0,2$ give $\operatorname{Re}(EB^*)=\operatorname{Re}(FB^*)=0$, where the terms involving $B^*$ alone have zero real part. As $B,E,F$ are skew-Hermitian, these last identities are the anticommutations $EB+BE=FB+BF=0$.

At $a=1$, the equations for columns $0,1$, added and subtracted, give $\operatorname{Re}(CA^*)=0$ and $\operatorname{Re}((I+B)A^*)=0$. Both $(I+B)E$ and $(I+B)F$ are skew-Hermitian by the anticommutations. In $(I+B)A^*=-(I+B)E-\bar u(I+B)F$, its Hermitian part can therefore vanish only if $(\operatorname{Im}u)(I+B)F=0$. Now $I+B$ is invertible because $B$ is skew-Hermitian. If $u$ were nonreal, it would follow that $F=0$, hence $A=C$, contrary to $\operatorname{Re}(CA^*)=0$ and $A$ unitary. Thus $u=\pm1$, and $H$ is equivalent to real Sylvester.

For real Sylvester, the [real-pair classification](RealHadamardCompletions.md) gives exactly the ranks divisible by $2^{\lfloor(4-1)/2\rfloor}=2$, and Designolle and Farkas's construction supplies those completions. This also extends the rank-two fixed-pair conclusions to arbitrary amplified scalar complex pairs with four outcomes. The proof is informal and has no Lean formalization.
