# Independent check of the unscored four-prime extension

**Passed as a restricted proof.** No hypothesis about higher-cycle curves, analytic ranks or any new preprint is used. This follow-up is outside the trial scores. I developed N06 and independently checked the extension, so this review does not supply a fresh audit of the common N06 method.

I verified [Eliahou and Fares](https://arxiv.org/pdf/1903.08865) for the good-prime alternatives (Theorem 2.11), denominator divisibility (Theorem 2.12), 18-point bound (Corollary 3.11) and earlier two-prime case (Theorem 3.16). Once 2 and 3 are forced, each length other than six is absent from at least three of the remaining listed good-prime rows. In particular eight is absent at 7, 11, 19. The only length left therefore requires 2,3,5 bad. At least one of 7,13 must then be good. The pair-sum factorization from N06 holds for each prime individually. Padding by the identity covers all supports of size at most four. The argument neither assumes independence of the true residues nor requires that an arbitrary test vector arise globally.

I executed Follow4.py with assertions enabled. A second implementation used orbit detection by first repeated value, direct equal-bit exponent −1 and otherwise the number of following agreements, and discrete logs of squares with respective bases 2, 3, 4. I formed unordered double sums with repetition in (ℤ/((p−1)/2))^15 and tested membership after subtracting them from each log target. All seven good-prime period tables matched. The independent sizes were

| p | Single | Double | Targets | Four-factor hits |
|---|---|---|---|---|
|7|55|1449|4|0|
|11|109|5689|3|3|
|13|136|8829|8|0|

The failed check at 11 plays no role in this contradiction. These computations together with the good-3 Taylor argument exclude the final case. A targeted search on the four-prime extension found no prior proof. Priority is unconfirmed, and unrestricted supports remain outside the conclusion.
