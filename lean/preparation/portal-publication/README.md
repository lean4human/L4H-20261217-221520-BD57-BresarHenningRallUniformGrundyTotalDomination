# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brešar, Henning and Rall’s Question 1 on Grundy total domination

## Original statement

    Does there exist a real constant $c>0$ such that $\gamma_{\mathrm{gr}}^t(G)\ge c|V(G)|$ for every finite simple bipartite graph $G$ with minimum degree at least two and no cycle of length four?

## Source or original work

    Boštjan Brešar, Michael A. Henning and Douglas F. Rall, Total Dominating Sequences in Graphs, arXiv:1601.07525v1 (2016), §9, Question 1, p. 18. The invariant is defined in §1, p. 2.

## Definitions and assumptions

    The same constant must work for all graphs in the class, including disconnected graphs. A legal sequence consists of distinct vertices. From the second position onward, each vertex has a neighbor that is adjacent to none of the earlier vertices. The sequence is total dominating if every vertex of the graph has a neighbor in it. The Grundy total domination number is the maximum length of such a total dominating sequence.

## Source attribution

Authors: Boštjan Brešar, Michael A. Henning, Douglas F. Rall

Location: arXiv:1601.07525v1, §9, Question 1, p. 18

Boštjan Brešar, Michael A. Henning and Douglas F. Rall asked Question 1. Trureturing’s Lean proof refutes the bound using bipartite graphs of points and nonvertical lines over prime fields. Earlier incidence estimates by Le Anh Vinh and by Stefaan De Winter, Jeroen Schillewaert and Jacques Verstraete also imply the negative answer after reducing a long legal sequence to two large sets with no incidences between them.

Previous manuscript commit: `db4d0601b93bb255162c451c243a1508feb09eea`

## 中文题面

是否存在实常数 $c>0$，使每个最小度至少为二且不含四圈的有限简单二部图 $G$ 都满足 $\gamma_{\mathrm{gr}}^t(G)\ge c|V(G)|$？

## Mathematical value

The question asks whether excluding four-cycles and requiring minimum degree at least two forces a linear lower bound that is independent of the graph. The formal refutation bounds legal sequences on an unbounded family of regular bipartite incidence graphs and makes the ratio of the Grundy total domination number to the order arbitrarily small.

## 中文价值说明

问题问的是，排除四圈并要求最小度至少为二，是否能得到与具体图无关的线性下界。形式化反证在一族阶数无上界的正则二部关联图上限制合法序列的长度，使 Grundy 全支配数与顶点数之比可以任意小。
