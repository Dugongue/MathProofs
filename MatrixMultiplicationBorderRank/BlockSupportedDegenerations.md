# Exact length for block-supported matrix multiplication

Work over \(\mathbb C\). Write the \(3\times3\) matrix-multiplication tensor in trace order as
\[
M_3=\sum_{i,j,k=1}^3 a_{ij}\otimes b_{jk}\otimes c_{ki}.
\]
Partition the middle index into nonempty blocks \(I_1,\ldots,I_m\). In the first tensor factor write \(A_h=\operatorname{span}\{a_{ij}:j\in I_h,\ 1\le i\le3\}\). Restrict the allowable degenerations by requiring that the first-factor curve in each summand lie entirely in one fixed \(A_h\). The other two factor curves are arbitrary.

**Theorem.** The exact minimum length under this restriction is
\[
\sum_{h=1}^m \underline R(M_{\langle3,|I_h|,3\rangle}).
\]
In particular the minimum is \(23\) for the split \(1+2\) and \(27\) for \(1+1+1\). The same conclusions hold in any of the three tensor factors and for any corresponding direct-sum decomposition of the chosen three-dimensional matrix index space.

**Proof.** Let \(\pi_h:A\to A_h\) be the projection associated with the decomposition \(A=\bigoplus_h A_h\), where \(A\) is the first tensor factor space. It projects \(M_3\) to the rectangular multiplication tensor \(M_{\langle3,|I_h|,3\rangle}\) embedded in \(A_h\otimes B\otimes C\). Its intrinsic border rank is the same as its border rank in this embedding. The inclusion and projections back onto the smaller spaces send pure tensors to pure tensors or zero, so the two ranks bound each other. Applying \(\pi_h\) to a restricted degeneration keeps only the summands assigned to \(h\). Thus their number is at least the border rank of the rectangular tensor. Summing over \(h\) gives the lower bound. Conversely, concatenate a minimum-length degeneration of each rectangular tensor, embedding its first-factor curves in \(A_h\). The sum gives \(M_3\) in the limit and attains the bound.

The tensor \(M_{\langle3,1,3\rangle}=\sum_{i,k}a_{i1}\otimes b_{1k}\otimes c_{ki}\) has a flattening of rank \(9\) and an evident length-\(9\) exact expression. By cyclically permuting tensor factors, \(\underline R(M_{\langle3,2,3\rangle})=\underline R(M_{\langle2,3,3\rangle})=14\). [Conner, Harper and Landsberg, Theorem 1.4(1)](https://arxiv.org/html/1911.07981)

The proof extends to a split of either matrix index in each factor. Cyclic permutations of the trace order relabel the matrix factors, and transposing all three matrices and reversing their order exchanges the two index roles. An arbitrary fixed basis change on a shared index of an adjacent pair of factors acts via the change and its dual, preserving the contracted identity tensor on that index. It therefore preserves \(M_3\) and carries coordinate decompositions to arbitrary direct-sum decompositions of the same block dimensions.

**Quantitative consequence for mixed summands.** For any prescribed \(1+2\) split, call a summand mixed when its chosen factor curve has nonzero projections onto both blocks. For a length-\(r\) degeneration with \(s\) mixed summands, projection to the two blocks counts each confined summand at most once and each mixed summand twice. The two projected limits have border rank \(9\) and \(14\), so \(r+s\ge23\). Consequently any length-\(19\) degeneration must have at least four mixed summands for every such split. For three line blocks, projection gives \(\sum_s k_s\ge27\), where \(k_s\) counts the nonzero block projections of that summand's chosen factor curve. These conclusions follow from the projected limits even if the original Laurent factors have arbitrary poles.
