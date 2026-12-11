# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are the cyclic positive maps extremal for coprime parameters?

## Original statement

    Let $M_n(\mathbb C)$ be the algebra of complex $n\times n$ matrices. For each pair of natural numbers $n,k$ with $1\le k<n$, define the positive complex-linear map $\tau_{n,k}\colon M_n(\mathbb C)\to M_n(\mathbb C)$ by
    $$
    \tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{i=1}^{k}\varepsilon\bigl(S^i X(S^i)^*\bigr)-X.
    $$
    Is it true that for every such pair with $\gcd(n,k)=1$, the map $\tau_{n,k}$ generates an extreme ray of the cone of positive complex-linear maps from $M_n(\mathbb C)$ to itself?

## Source or original work

    Anindita Bera, Gniewomir Sarbicki, and Dariusz Chruściński, Optimizing positive maps in the matrix algebra, first arXiv version, September 2023, closing paragraph of Section Four on page ten.

## Definitions and assumptions

    The map $\varepsilon$ keeps the diagonal entries and zeros out the others. For the standard basis indexed by $0,\ldots,n-1$, the cyclic shift is $Se_j=e_{(j+1)\bmod n}$. The star denotes the conjugate transpose. Positivity means preservation of positive semidefinite matrices. A map generates an extreme ray if it is nonzero and positive and, whenever $\tau_{n,k}=B+C$ with $B$ and $C$ positive complex-linear maps, each summand is a nonnegative real multiple of $\tau_{n,k}$.
