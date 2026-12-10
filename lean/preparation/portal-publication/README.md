# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sahasrabudhe’s question on universal-input morphisms and constant even additive complexity

## Original statement

    Let $A$ be a finite nonempty alphabet. Call a one-sided infinite word $w:\mathbb{N}\to A$ universal if every finite word over $A$ occurs in $w$ as a contiguous factor. A morphism $\varphi$ assigns each letter of $A$ a finite word of integers. Its output $y:\mathbb{N}\to\mathbb{Z}$ is the concatenation $\varphi(w_0)\varphi(w_1)\cdots$, provided the concatenation is infinite.
    
    For a positive factor length $n$, let
    $$S_n(y)=\left\{\sum_{j=0}^{n-1} y_{i+j}: i\in\mathbb{N}\right\}.$$
    The additive complexity at length $n$ is $|S_n(y)|$.
    
    Do there exist such an alphabet $A$, universal word $w$, morphism $\varphi$ and infinite output $y$, and an integer $k\ge 1$, such that $|S_n(y)|=2k$ for every $n\ge 1$? This is the universal-input finite-morphism interpretation of Sahasrabudhe’s first question in §5.

## Source or original work

    Julian Sahasrabudhe, Sturmian Words and Constant Additive Complexity, INTEGERS 15 (2015), A30. DOI 10.5281/zenodo.10456215. §5 “Some Further Questions”, p. 7 (PDF page 7), first paragraph and its final question. “Can a construction of this form be generalized to give constructions of words with fixed even complexity?” See also §2, pp. 1–2, for finite integer alphabets, contiguous factors and additive complexity.

## Definitions and assumptions

    Codewords may be empty. The concatenation is specified by nondecreasing cumulative lengths $b_i$ with $b_0=0$, $b_{i+1}=b_i+|\varphi(w_i)|$ and unbounded $b_i$. For every $0\le j<|\varphi(w_i)|$ the symbol $y_{b_i+j}$ is the $j$-th symbol of $\varphi(w_i)$, indexed from zero. All factor starts are included. The same $k$ applies at every positive length.
