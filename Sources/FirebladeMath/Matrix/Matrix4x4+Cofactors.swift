#if FRB_MATH_USE_SIMD
import simd
#endif

/// Computes the adjugate and the determinant of a 4x4 matrix in one pass.
///
/// Uses the Laplace expansion by 2x2 minors: the six 2x2 sub-determinants of the first two rows
/// (`s0...s5`) and of the last two rows (`c0...c5`) are computed once and shared by all sixteen
/// cofactors and the determinant, instead of re-deriving each 3x3 minor from scratch.
///
/// Written once per scalar type: unoptimized builds do not specialize a generic version, so each of its operations would
/// be an indirect call.
///
/// - Parameter matrix: The matrix.
/// - Returns: The adjugate (transposed cofactor matrix) and the determinant of `matrix`.
@inlinable
func adjugateAndDeterminant(_ matrix: Mat4x4f) -> (adjugate: Mat4x4f, determinant: Float) { // swiftlint:disable:this explicit_top_level_acl
    // Every intermediate is explicitly typed and kept short: older compilers (Swift 6.1/6.2)
    // otherwise fail to type-check these expressions in reasonable time.

    // Row-major names: aRC is the element in row R, column C.
    let (col0, col1, col2, col3) = matrix.columns
    let a00: Float = col0.x, a10: Float = col0.y, a20: Float = col0.z, a30: Float = col0.w
    let a01: Float = col1.x, a11: Float = col1.y, a21: Float = col1.z, a31: Float = col1.w
    let a02: Float = col2.x, a12: Float = col2.y, a22: Float = col2.z, a32: Float = col2.w
    let a03: Float = col3.x, a13: Float = col3.y, a23: Float = col3.z, a33: Float = col3.w

    let s0: Float = a00 * a11 - a10 * a01
    let s1: Float = a00 * a12 - a10 * a02
    let s2: Float = a00 * a13 - a10 * a03
    let s3: Float = a01 * a12 - a11 * a02
    let s4: Float = a01 * a13 - a11 * a03
    let s5: Float = a02 * a13 - a12 * a03

    let c5: Float = a22 * a33 - a32 * a23
    let c4: Float = a21 * a33 - a31 * a23
    let c3: Float = a21 * a32 - a31 * a22
    let c2: Float = a20 * a33 - a30 * a23
    let c1: Float = a20 * a32 - a30 * a22
    let c0: Float = a20 * a31 - a30 * a21

    let determinant01: Float = s0 * c5 - s1 * c4
    let determinant23: Float = s2 * c3 + s3 * c2
    let determinant45: Float = s5 * c0 - s4 * c1
    let determinant: Float = determinant01 + determinant23 + determinant45

    // bRC is the adjugate element in row R, column C; the matrix is built from its columns.
    let b00: Float = a11 * c5 - a12 * c4 + a13 * c3
    let b10: Float = -a10 * c5 + a12 * c2 - a13 * c1
    let b20: Float = a10 * c4 - a11 * c2 + a13 * c0
    let b30: Float = -a10 * c3 + a11 * c1 - a12 * c0

    let b01: Float = -a01 * c5 + a02 * c4 - a03 * c3
    let b11: Float = a00 * c5 - a02 * c2 + a03 * c1
    let b21: Float = -a00 * c4 + a01 * c2 - a03 * c0
    let b31: Float = a00 * c3 - a01 * c1 + a02 * c0

    let b02: Float = a31 * s5 - a32 * s4 + a33 * s3
    let b12: Float = -a30 * s5 + a32 * s2 - a33 * s1
    let b22: Float = a30 * s4 - a31 * s2 + a33 * s0
    let b32: Float = -a30 * s3 + a31 * s1 - a32 * s0

    let b03: Float = -a21 * s5 + a22 * s4 - a23 * s3
    let b13: Float = a20 * s5 - a22 * s2 + a23 * s1
    let b23: Float = -a20 * s4 + a21 * s2 - a23 * s0
    let b33: Float = a20 * s3 - a21 * s1 + a22 * s0

    let adjugate = Mat4x4f(
        Vec4f(b00, b10, b20, b30),
        Vec4f(b01, b11, b21, b31),
        Vec4f(b02, b12, b22, b32),
        Vec4f(b03, b13, b23, b33)
    )
    return (adjugate, determinant)
}

/// Computes the adjugate and the determinant of a 4x4 matrix in one pass.
///
/// Uses the Laplace expansion by 2x2 minors: the six 2x2 sub-determinants of the first two rows
/// (`s0...s5`) and of the last two rows (`c0...c5`) are computed once and shared by all sixteen
/// cofactors and the determinant, instead of re-deriving each 3x3 minor from scratch.
///
/// Written once per scalar type: unoptimized builds do not specialize a generic version, so each of its operations would
/// be an indirect call.
///
/// - Parameter matrix: The matrix.
/// - Returns: The adjugate (transposed cofactor matrix) and the determinant of `matrix`.
@inlinable
func adjugateAndDeterminant(_ matrix: Mat4x4d) -> (adjugate: Mat4x4d, determinant: Double) { // swiftlint:disable:this explicit_top_level_acl
    // Every intermediate is explicitly typed and kept short: older compilers (Swift 6.1/6.2)
    // otherwise fail to type-check these expressions in reasonable time.

    // Row-major names: aRC is the element in row R, column C.
    let (col0, col1, col2, col3) = matrix.columns
    let a00: Double = col0.x, a10: Double = col0.y, a20: Double = col0.z, a30: Double = col0.w
    let a01: Double = col1.x, a11: Double = col1.y, a21: Double = col1.z, a31: Double = col1.w
    let a02: Double = col2.x, a12: Double = col2.y, a22: Double = col2.z, a32: Double = col2.w
    let a03: Double = col3.x, a13: Double = col3.y, a23: Double = col3.z, a33: Double = col3.w

    let s0: Double = a00 * a11 - a10 * a01
    let s1: Double = a00 * a12 - a10 * a02
    let s2: Double = a00 * a13 - a10 * a03
    let s3: Double = a01 * a12 - a11 * a02
    let s4: Double = a01 * a13 - a11 * a03
    let s5: Double = a02 * a13 - a12 * a03

    let c5: Double = a22 * a33 - a32 * a23
    let c4: Double = a21 * a33 - a31 * a23
    let c3: Double = a21 * a32 - a31 * a22
    let c2: Double = a20 * a33 - a30 * a23
    let c1: Double = a20 * a32 - a30 * a22
    let c0: Double = a20 * a31 - a30 * a21

    let determinant01: Double = s0 * c5 - s1 * c4
    let determinant23: Double = s2 * c3 + s3 * c2
    let determinant45: Double = s5 * c0 - s4 * c1
    let determinant: Double = determinant01 + determinant23 + determinant45

    // bRC is the adjugate element in row R, column C; the matrix is built from its columns.
    let b00: Double = a11 * c5 - a12 * c4 + a13 * c3
    let b10: Double = -a10 * c5 + a12 * c2 - a13 * c1
    let b20: Double = a10 * c4 - a11 * c2 + a13 * c0
    let b30: Double = -a10 * c3 + a11 * c1 - a12 * c0

    let b01: Double = -a01 * c5 + a02 * c4 - a03 * c3
    let b11: Double = a00 * c5 - a02 * c2 + a03 * c1
    let b21: Double = -a00 * c4 + a01 * c2 - a03 * c0
    let b31: Double = a00 * c3 - a01 * c1 + a02 * c0

    let b02: Double = a31 * s5 - a32 * s4 + a33 * s3
    let b12: Double = -a30 * s5 + a32 * s2 - a33 * s1
    let b22: Double = a30 * s4 - a31 * s2 + a33 * s0
    let b32: Double = -a30 * s3 + a31 * s1 - a32 * s0

    let b03: Double = -a21 * s5 + a22 * s4 - a23 * s3
    let b13: Double = a20 * s5 - a22 * s2 + a23 * s1
    let b23: Double = -a20 * s4 + a21 * s2 - a23 * s0
    let b33: Double = a20 * s3 - a21 * s1 + a22 * s0

    let adjugate = Mat4x4d(
        Vec4d(b00, b10, b20, b30),
        Vec4d(b01, b11, b21, b31),
        Vec4d(b02, b12, b22, b32),
        Vec4d(b03, b13, b23, b33)
    )
    return (adjugate, determinant)
}
