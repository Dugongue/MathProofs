# Orthogonal chaining in residue characteristic two

## A public quotient of the chaining equations

Let $R$ be a commutative ring with a unital homomorphism $R\to\mathbb F_2$, written $x\mapsto\bar x$, and fix a symmetric $m\times m$ matrix $J$ over $R$. Consider block equations $c_i=A_i(m_i+c_{i-1})$ with public $c_0,c_1,\ldots,c_t$. Each $A_i$ may be secret or vary by block, subject to $A_i^\mathsf{T}JA_i=J$.

**Theorem.** Set $\lambda(x)=\sum_{j=1}^{m}\bar J_{jj}\bar x_j$. Every allowed block sequence satisfies
$$
\lambda(c_i)=\lambda(m_i)+\lambda(c_{i-1}).
$$
If the diagonal of $\bar J$ is nonzero, plaintext sequences whose vectors of $\lambda$-values differ induce disjoint public-transcript supports. This holds for every distribution on the permitted transformations and public initial block.

**Proof.** The symmetric off-diagonal terms in $\bar x^\mathsf{T}\bar J\bar x$ occur twice and vanish. Diagonal terms satisfy $\bar x_j^2=\bar x_j$, so the reduction of $x^\mathsf{T}Jx$ equals the linear functional $\lambda(x)$ over the residue field. Form preservation gives $\lambda(A_ix)=\lambda(x)$, and additivity gives the displayed identity. The public sequence determines the left and predecessor terms for each block. Consequently a transcript cannot arise from two plaintext sequences with different $\lambda$-vectors. A nonzero diagonal makes $\lambda$ surjective on $R^m$, so both block labels occur on the unrestricted message space. $\square$

There is also a count over the byte ring. If $R=\mathbb Z/256\mathbb Z$ and $J=I$, each label fixes one of two equal-size classes of $256^m/2$ blocks. For independently uniform plaintext blocks, the labels form $t$ independent, unbiased bits determined by the transcript. For a symmetric form with alternating reduction the diagonal is zero, so this particular residue-field functional vanishes.

## Application to the printed tensor model

Peyrière takes $A=R_1\otimes\cdots\otimes R_n$ with $R_j^\mathsf{T}R_j=I$ over $\mathbb Z/256\mathbb Z$. The tensor-product transpose and multiplication identities give $A^\mathsf{T}A=\bigotimes_j(R_j^\mathsf{T}R_j)=I$. Section 4.2 transmits its initial transformed block and uses public additive feedback in the remaining block equations, so the theorem applies with $J=I$. The exposed label is the parity of the sum of the plaintext bytes in each block. The disjoint-support conclusion refutes statistical or computational plaintext indistinguishability on the unrestricted block message space in this public-IV model. [Peyrière, arXiv:2609.14782v1, §§3–4.2](https://arxiv.org/html/2609.14782v1#S4.SS2)

A variant with a hidden initial block only satisfies the public-predecessor hypothesis once the first ciphertext block is visible. The result concerns the published mathematical construction. Its proof uses the form-preservation identity and public feedback and is independent of the cost of evaluating the tensor transform.
