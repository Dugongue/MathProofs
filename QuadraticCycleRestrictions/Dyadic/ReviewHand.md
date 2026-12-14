# Internal review of the dyadic argument by hand

Reviewed source SHA-256 with published LF line endings

    0FAFF5EB1F22D8DB02E7FD0778A0444A44F472536FCC1E3471ADDFBACFF666BB  HandProof.md

The argument passes an independent algebraic check of the dyadic step. It uses the local-symbol lemma in the companion proof. The numerical seven-symbol enumeration is unnecessary for this derivation.

- The recurrence follows from $d_{i+1}=d_i s_i/2$ and $s_{i+1}-s_i=d_{i+1}+d_i$. If $s_0=-2$ then $d_1=-d_0$, giving period at most two. Otherwise the product of the two proposed Hilbert entries is $1+s_0/2$, whose pairing with $-s_0/2$ is trivial by the Steinberg relation. The entries sum to a number of valuation $-1$, and each has valuation at least $-1$. This forces precisely one odd numerator when the entries are doubled.
- For odd $t,s$, the expression $-(t-1)(s+1)/4+(t^2+s^2-2)/8$ equals $((t-s-1)^2-1)/8$. In the first case substitute $s=t-2+2tl$ to obtain $tl(tl-1)/2$. Since $l(1+vl)$ and $l(tl-1)$ are both even, discarding odd multipliers after division by two is legitimate. The two simplified expressions differ by $l(l-1)$.
- In the second case substituting $t^{-1}\equiv t\bmod 8$ gives $d_0\equiv4w+4-5t\equiv4w-t$. Expanding once more gives $s_2\equiv2+w-(4w+5)t\equiv2+w-t$. In $d_4$ the product $L(L+1)$ is even, so the odd factors $d_2,d_2^2$ drop out modulo two. Subtracting $\binom L2$ leaves $L^2+L$, also even. The Hilbert expression above at $s=w$ is exactly $\binom z2$.
- The two parity rules force either constant change bits or a repetition of $011$. Each block of the latter flips the residue twice, returning it to its initial value. Distinct rotations agreeing forever would lower the valuation of a nonzero difference indefinitely, so the full rational cycle has period at most three.

This establishes the stated obstruction at $v_2(D)=2$. It gives no exclusion when $8\mid D$.
