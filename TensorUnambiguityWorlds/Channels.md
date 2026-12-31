# Packing comparison bits into stabilizer orders

This chapter gives a one-sided test that already recovers both polarities of **ordinary** comparison. It is independent of $M$. The distinction between a tensor alone and a tensor with construction data matters.

## Theorem 1. Simultaneous residues

Let $(X_i,Y_i)$ be a polynomial list of ordinary comparisons over explicitly given fields of one characteristic $p$. Write $\delta_i=[X_i\cong Y_i]$. Choose distinct primes $\ell_1,\ldots,\ell_h$ of polynomial magnitude and an integer $t\ge2$ of polynomial magnitude. Given arbitrary integer coefficients $b_j,a_{ji}$ in binary, one can construct one prime-field tensor $Z$ with
$$
 \begin{aligned}
 v_{\ell_j}(|\operatorname{Aut}_{\rm GL} Z|)
       &\equiv b_j+\sum_i a_{ji}\delta_i\pmod t
                         &&(1\le j\le h).
 \end{aligned}
$$
The same theorem holds for special stabilizer orders with a possibly different output. When $t=2$ the same tensor works for both. The outputs are concise with three consecutive dimensions, even middle dimension and scalar adjoints on all three pairs. Write the small numerical parameters in unary for uniformity.

**Proof.** First restrict scalars on the bilinear presentations of $X_i,Y_i$ to $\mathbb F_p$ with loops for multiplication by the field generator. This retains exactly the original rational comparisons. As in [the cyclic diagram construction](Ratio.md), take the coordinate algebra $\mathbb F_p^{\ell_j}$ with cyclic shift and use one distinguished coordinate carrying $X_i$, all others carrying $Y_i$. Attach $t$ separately named copies of the diagram spaces and arrows to the **same** coordinate algebra by componentwise action. No permutation of the copies is allowed. The map to shifts has image order $\ell_j^{\delta_i}$. With shift zero the local maps are arbitrary independent automorphisms. Hence the order is
$$
       \ell_j^{\delta_i}
       \left(|\operatorname{Aut}X_i|\,
            |\operatorname{Aut}Y_i|^{\ell_j-1}\right)^t .
$$
This argument uses primitive idempotents of a split algebra and remains valid for $\ell_j=p$. It does not require roots of unity. A coordinate algebra with shift alone contributes $\ell_j$.

Reduce coefficients to $0,\ldots,t-1$ and take the corresponding numbers of separately named factors, sharing only the fixed base field line. A pinned line may be added to an empty diagram. The group order is the product. Apply [Components, Sections 2–6](../PrimeFieldsAndTensorStabilizerOrders/Components.md) with the diagram spaces and their duals. This yields exactly that order for the special stabilizer and multiplies it by $(p-1)^2$ for the ordinary one. For the ordinary version insert $t-2$ free named lines with their duals before applying the construction, so the net extra factor is $(p-1)^t$. This proves the assertion including $t=2$. All lists, copies and dimensions cost polynomial size. $\square$

Choosing the identity coefficient matrix stores the whole answer vector in one order. Choosing one prime, $m$ queries, $t=m+1$ and all coefficients one stores the exact number of yes answers. For $m\ge1$ and proposed bits $y_i$, choose constant $\sum_i y_i$ and coefficients $1-2y_i$. The residue is then exactly the number of discrepancies. This works for the queries produced along a guessed adaptive transcript as well. Zero means that the entire transcript is correct, including its negative answers. No witnesses for the guesses are required.

## Theorem 2. Every nonconstant fixed residue test has the same two-sided threshold

Fix one prime $\ell$, a modulus $t\ge2$, a nonempty proper subset $B$ of residues, and either kind of stabilizer order. On the **labelled** family whose input is the construction data above with this one prime, ask whether the valuation of the output order modulo $t$ belongs to $B$. Call the language $D_B$. Use deterministic construction conventions and reject invalid data. Equivalently include the tensor and check agreement with the reconstructed output.

Then
$$
 D_B\in\mathsf{UP}\ \iff\ D_B\in\mathsf{coUP}\
 \iff\ D_B\in\mathsf{UP}\cap\mathsf{coUP}\
 \iff\ G\in\mathsf{UP}\cap\mathsf{coUP}.
$$
Indeed choose $r\notin B$ and $s\in B$. The affine expression $r+(s-r)\delta$ sends a single ordinary comparison to this test. The expression $s+(r-s)\delta$ does the same for its complement. Therefore either unambiguous polarity for $D_B$ yields both for $G$. Conversely given both ordinary polarities, certify all comparison bits uniquely and evaluate the displayed formula. In fact $D_B$ is polynomial-time truth-table equivalent to $G$, and on the fixed one-comparison subfamilies just two residues suffice.

For an **unlabelled** test on the raw output tensors only the implication from either polarity to both for $G$ is proved. No reconstruction of the labels from a tensor is assumed. In every profile where $G$ lacks even one polarity, neither a uniform yes verifier nor a uniform no verifier for this restricted arithmetic test is possible. In particular in B, despite positive unambiguity of both comparison languages, even the parity of a single prime valuation of either order on these tensors has neither polarity. This is an implication of the proposed profile, not an unconditional separation.

Under $G\in M$, the labelled tests already belong to SPP by the adaptive signed simulation in [Counting](Counting.md). Whenever $G$ has exactly one polarity, this gives explicit labelled arithmetic languages in SPP outside the union of UP and coUP. These deductions do not require the separate structural assumptions sometimes used to recover full stabilizer orders.
