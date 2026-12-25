#if !FRB_MATH_USE_SIMD

// swiftlint:disable explicit_top_level_acl

// Matrix arithmetic with every vector element written out.
//
// Swift's `+` and `*` on SIMD vectors are generic loops over the elements. Optimized builds turn them into vector
// instructions, but unoptimized builds run the loops, which made a matrix product almost four times slower there. Optimized
// builds turn the functions below into the same vector instructions.

/// The sum of the matrix columns, each scaled by the matching element of `weights`.
@inlinable
@inline(__always)
func combineColumns(of matrix: Storage4x4<Float>, weights: SIMD4<Float>) -> SIMD4<Float> {
    let first = add(scale(matrix.column0, by: weights.x), scale(matrix.column1, by: weights.y))
    return add(add(first, scale(matrix.column2, by: weights.z)), scale(matrix.column3, by: weights.w))
}

/// The product of every element of `vector` and `factor`.
@inlinable
@inline(__always)
func scale(_ vector: SIMD4<Float>, by factor: Float) -> SIMD4<Float> {
    SIMD4(vector.x * factor, vector.y * factor, vector.z * factor, vector.w * factor)
}

/// The elementwise sum of `lhs` and `rhs`.
@inlinable
@inline(__always)
func add(_ lhs: SIMD4<Float>, _ rhs: SIMD4<Float>) -> SIMD4<Float> {
    SIMD4(lhs.x + rhs.x, lhs.y + rhs.y, lhs.z + rhs.z, lhs.w + rhs.w)
}

/// The sum of the matrix columns, each scaled by the matching element of `weights`.
@inlinable
@inline(__always)
func combineColumns(of matrix: Storage4x4<Double>, weights: SIMD4<Double>) -> SIMD4<Double> {
    let first = add(scale(matrix.column0, by: weights.x), scale(matrix.column1, by: weights.y))
    return add(add(first, scale(matrix.column2, by: weights.z)), scale(matrix.column3, by: weights.w))
}

/// The product of every element of `vector` and `factor`.
@inlinable
@inline(__always)
func scale(_ vector: SIMD4<Double>, by factor: Double) -> SIMD4<Double> {
    SIMD4(vector.x * factor, vector.y * factor, vector.z * factor, vector.w * factor)
}

/// The elementwise sum of `lhs` and `rhs`.
@inlinable
@inline(__always)
func add(_ lhs: SIMD4<Double>, _ rhs: SIMD4<Double>) -> SIMD4<Double> {
    SIMD4(lhs.x + rhs.x, lhs.y + rhs.y, lhs.z + rhs.z, lhs.w + rhs.w)
}

// swiftlint:enable explicit_top_level_acl

#endif
