# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Franklín's conjecture on indecomposable 321- and 1342-avoiders by inversions

## Original statement

    Let $I_k(321,1342)$ be the set of all direct-sum indecomposable permutations of positive finite length that have exactly $k$ inversions and avoid the classical patterns $321$ and $1342$. Franklín conjectured that for every $k\in\mathbb{N}$, $|I_k(321,1342)|=k(k+1)/2+1$. Is this formula correct?

## Source or original work

    Atli Fannar Franklín, “Pattern avoiding permutations enumerated by inversions,” arXiv:2410.07467v4, Section 1, printed pages 2–3.

## Definitions and assumptions

    A permutation of positive length $n$ is a list of the numbers $1,\ldots,n$, each occurring exactly once. A permutation is direct-sum decomposable if there exists a cut after position $i$, with $1\le i<n$, such that every entry on the left is smaller than every entry on the right. It is direct-sum indecomposable if no such cut exists. An inversion is a pair of positions $i<j$ with the left entry larger than the right entry. A permutation avoids a classical pattern if it has no subsequence with the same relative order as the pattern. The parameter $k$ ranges over all natural numbers, including $0$.

## Source attribution

Authors: Atli Fannar Franklín

Location: Section 1, printed pages 2 and 3. The introduction conjectures the cardinality for the direct-sum indecomposable permutations that avoid both patterns, counted by inversion number.

Registration kind: `written-result`

Atli Fannar Franklín stated the conjecture in the introduction. Lemma 1 and Theorem 7 of the same version imply the one-inversion counterexample. The cited Trureturing result gives a formal refutation.

Previous manuscript commit: `9f32aded5792ce4be055c2e45b1a5ce48bea2c68`

## 中文题名

Franklín 关于按逆序数计数的不可分 321、1342-避排列猜想

## 中文题面

令 $I_k(321,1342)$ 为所有长度为正的直和不可分置换中，恰有 $k$ 个逆序且避免经典模式 $321$ 和 $1342$ 的置换所成的集合。Franklín 猜想对每个 $k\in\mathbb{N}$ 都有 $|I_k(321,1342)|=k(k+1)/2+1$。这个公式是否正确？

## 中文假设

长度为正的置换是由 $1,\ldots,n$ 各出现一次组成的列表，其中 $n$ 是列表长度。若存在一个位于第 $i$ 个位置之后的切口，满足 $1\le i<n$，且左侧每个值都小于右侧每个值，则该置换可作直和分解。不存在这样的切口时，称该置换直和不可分。逆序是满足 $i<j$ 且左值大于右值的一对位置。若置换没有与某个经典模式相对次序相同的子序列，就称它避免该模式。参数 $k$ 遍历所有自然数，包括 $0$。

## Mathematical value

At one inversion the admissible family consists of the decreasing permutation of length two, which refutes the printed count.

## 中文价值说明

恰有一个逆序时，符合条件的置换只有长度为二的递减置换，因此印刷版的计数不成立。
