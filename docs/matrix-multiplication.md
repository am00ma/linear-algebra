# Matrix Multiplication

- Imagine 5 different schooling systems across the world.
- How did they learn addition and multiplication?
- Apples, Bananas and Cashews

We shall do the same for the basic matrix operations.

Let us start of by renaming a few common terms:

!!! info inline end "Relation to ML"

    Stores AKA vectors are also known as:

    - features
    - embeddings
    - encodings

| name   | etymology | our lingo        |
| ------ | --------- | ---------------- |
| Scalar | Ladder    | Scaler           |
| Vector | Carrier   | Store            |
| Value  | Strength  | Apple/Banana/... |

## Scalers

Simply _scales_. Is exactly the same as multiplication.

!!! info inline end "Intuitions"

    Note that this gives us $7 \times 7$ combinations when multipying scalars themselves.
    This involves getting familiar with things like

    - if $b = a \times c$ where $c = 0.5$, then is $b > a$?
    - if $a = 0.5$, $b = 0.5$, is $a \times b < 0.5$?

    In other words, getting familiar with multiplication.

Special Cases:

1. Interval: $(-inf, -1)$
2. Value: $-1$
3. Interval: $(-1, 0)$
4. Value: $0$
5. Interval: $(0, 1)$
6. Value: $1$
7. Interval: $(1, inf)$

## Stores

Basic concept: A store is one 'solid' group of things.

We can 'scale' _stores_ by multiplying by _scaler_.

$\newcommand\vec[1]{\begin{bmatrix}#1\end{bmatrix}}$

### One dimension

- Store A $S_A$ sells apples _by sets of 1 apple each_
- I want 3 apples =>

$$3 \times [1 \, \mbox{apples}] = [3 \, \mbox{apples}]$$

- Pay attention to the units
  - the units of the _scaler_ 3
  - the units of the lhs _column_ $[1 \mbox{apples}]$
  - the units of the rhs _column_ $[3 \mbox{apples}]$

### Two dimensions

- Store A $S_A$ sells apples _by sets of 1 apple each_
- Store B $S_B$ sells bananas _by sets of 1 banana each_
- I want 3 apples and 2 bananas =>

$$3 \times [1 \, \mbox{apples}] + 2 \times [1 \, \mbox{bananas}] = [??]$$

- But what about the units? We cannot combine apples and bananas, so why not:

$$3 \times \vec{1 \, \mbox{apples} \\ 0 \, \mbox{bananas}}  + 2 \times \vec{0 \, \mbox{apples} \\ 1 \, \mbox{bananas}} = [??]$$

- Now all the units work out, and we have:

$$3 \times \vec{1 \, \mbox{apples} \\ 0 \, \mbox{bananas}}  + 2 \times \vec{0 \, \mbox{apples} \\ 1 \, \mbox{bananas}} = \vec{3 \, \mbox{apples} \\ 2 \, \mbox{bananas}}$$

- Leaving out the units:

$$3 \times \vec{1 \\ 0 }  + 2 \times \vec{0  \\ 1 } = \vec{3  \\ 2 }$$

- In words:
  - 3 times a set of (1 apple and 0 bananas)
  - _plus_ 2 times a set of (0 apples and 1 banana)
  - _equals_ a set of (3 apples and 2 bananas)

- Again:
  - $3 \times \vec{1 \\ 0}$ from store A
  - $+ 2 \times \vec{0 \\ 1}$ from store B
  - $= \vec{3 \\ 2}$ what we finally get

- Giving us a _combination of columns_:

$$3 \times \vec{1 \\ 0 } \mbox{from store A}  + 2 \times \vec{0  \\ 1 } \mbox{from store B} = \vec{3  \\ 2 }$$

- Putting the _contributions_ each in its own **row**:

$$\begin{bmatrix}1 & 0 & \mbox{apples}\\0 & 1 & \mbox{bananas}\end{bmatrix} \times \vec{3_{\tiny\vec{1\\0}} \mbox{ from store A}  \\ 2_{\tiny\vec{0\\1}} \mbox{ from store B} } = \begin{bmatrix}3 & \mbox{apples} \\ 2 & \mbox{bananas}\end{bmatrix}$$

- $\begin{bmatrix}1 & 0 \\0 & 1 \end{bmatrix}$ -> Stores; $\vec{3 \\ 2}$ -> Contributions:

$$\begin{bmatrix}1 & 0 \\0 & 1 \end{bmatrix} \times \vec{3 \\ 2} = \begin{bmatrix}3 & \mbox{apples} \\ 2 & \mbox{bananas}\end{bmatrix}$$

- Matrix multiplication discarding our connection to the real world:

$$\vec{1 \\ 0} \times 3 + \vec{0 \\ 1} \times 2 = \begin{bmatrix}1 & 0 \\0 & 1 \end{bmatrix} \times \vec{3 \\ 2} = \begin{bmatrix}3 \\ 2 \end{bmatrix}$$

---

## Power of matrices

- Collapsing of operations - displacement vs distance
- Structure of matrix - fast fourier transform
- Checking invertibility
- Eigenvalues - signal and noise
- Absorbing the constant - homogeneous coordinates
