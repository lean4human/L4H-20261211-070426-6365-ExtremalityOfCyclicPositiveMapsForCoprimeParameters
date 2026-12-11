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

## Source attribution

Authors: Anindita Bera, Gniewomir Sarbicki, Dariusz Chruściński

Location: Section Four, page ten of the first arXiv version, asks the question. Equations Three through Five on pages one and two identify the reduction map at n equal to three and k equal to two, and the discussion of Equation One on page one rules out extremality of that map.

Registration kind: `written-result`

Bera, Sarbicki, and Chruściński pose the question in the conclusions and identify the reduction-map subfamily in the introduction. On page one they credit the review by Chruściński and Sarbicki for nonextremality of the reduction map in dimensions above two. The three-dimensional reduction map is an admissible coprime case and settles the universal question in the negative.

Previous manuscript commit: `c6159b239b870875b9d90fa4e03bf1e46c852a20`

## 中文题面

设 $M_n(\mathbb C)$ 为复数域上的 $n\times n$ 矩阵代数。对每对满足 $1\le k<n$ 的自然数 $n,k$，定义复线性正映射 $\tau_{n,k}\colon M_n(\mathbb C)\to M_n(\mathbb C)$：
$$
\tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{i=1}^{k}\varepsilon\bigl(S^i X(S^i)^*\bigr)-X.
$$
是否对每对满足上述范围且 $\gcd(n,k)=1$ 的参数，$\tau_{n,k}$ 都生成从 $M_n(\mathbb C)$ 到自身的复线性正映射锥的一条极射线？
