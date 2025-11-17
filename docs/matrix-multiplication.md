# Matrix Multiplication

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

## Concrete Examples

## Power of matrices

- Collapsing of operations - displacement vs distance
- Structure of matrix - fast fourier transform
- Checking invertibility
- Eigenvalues - signal and noise
- Absorbing the constant - homogeneous coordinates
