// swiftlint:disable file_length
#if FRB_MATH_USE_SIMD
import func simd.simd_mul
#endif

// MARK: - Mat4x4d

/// Multiplies two 4x4 double matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat4x4d, _ rhs: Mat4x4d) -> Mat4x4d {
    #if FRB_MATH_USE_SIMD
    return Mat4x4d(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    // Each result column is the left matrix's columns weighted by one right column. Column by column, optimized builds
    // compute whole vectors; reading elements through the subscript would cost unoptimized builds a call per element.
    let left = lhs.storage
    let right = rhs.storage
    return Mat4x4d(
        combineColumns(of: left, weights: right.column0),
        combineColumns(of: left, weights: right.column1),
        combineColumns(of: left, weights: right.column2),
        combineColumns(of: left, weights: right.column3)
    )
    #endif
}

/// Multiplies a 4x4 double matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Double, _ rhs: Mat4x4d) -> Mat4x4d {
    #if FRB_MATH_USE_SIMD
    return Mat4x4d(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat4x4d(
        scale(rhs.storage.column0, by: lhs),
        scale(rhs.storage.column1, by: lhs),
        scale(rhs.storage.column2, by: lhs),
        scale(rhs.storage.column3, by: lhs)
    )
    #endif
}

/// Multiplies a 4D double vector by a 4x4 double matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec4d, _ rhs: Mat4x4d) -> Vec4d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec4d(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1] + lhs.z * rhs[0, 2] + lhs.w * rhs[0, 3],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1] + lhs.z * rhs[1, 2] + lhs.w * rhs[1, 3],
        lhs.x * rhs[2, 0] + lhs.y * rhs[2, 1] + lhs.z * rhs[2, 2] + lhs.w * rhs[2, 3],
        lhs.x * rhs[3, 0] + lhs.y * rhs[3, 1] + lhs.z * rhs[3, 2] + lhs.w * rhs[3, 3]
    )
    #endif
}

/// Multiplies a 4x4 double matrix by a 4D double vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat4x4d, _ rhs: Vec4d) -> Vec4d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let (col0, col1, col2, col3) = lhs.storage.columns
    let x = rhs.x, y = rhs.y, z = rhs.z, w = rhs.w
    return Vec4d(
        col0.x * x + col1.x * y + col2.x * z + col3.x * w,
        col0.y * x + col1.y * y + col2.y * z + col3.y * w,
        col0.z * x + col1.z * y + col2.z * z + col3.z * w,
        col0.w * x + col1.w * y + col2.w * z + col3.w * w
    )
    #endif
}

// MARK: - Mat4x4f

/// Multiplies two 4x4 float matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat4x4f, _ rhs: Mat4x4f) -> Mat4x4f {
    #if FRB_MATH_USE_SIMD
    return Mat4x4f(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    // Each result column is the left matrix's columns weighted by one right column. Column by column, optimized builds
    // compute whole vectors; reading elements through the subscript would cost unoptimized builds a call per element.
    let left = lhs.storage
    let right = rhs.storage
    return Mat4x4f(
        combineColumns(of: left, weights: right.column0),
        combineColumns(of: left, weights: right.column1),
        combineColumns(of: left, weights: right.column2),
        combineColumns(of: left, weights: right.column3)
    )
    #endif
}

/// Multiplies a 4x4 float matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Float, _ rhs: Mat4x4f) -> Mat4x4f {
    #if FRB_MATH_USE_SIMD
    return Mat4x4f(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat4x4f(
        scale(rhs.storage.column0, by: lhs),
        scale(rhs.storage.column1, by: lhs),
        scale(rhs.storage.column2, by: lhs),
        scale(rhs.storage.column3, by: lhs)
    )
    #endif
}

/// Multiplies a 4D float vector by a 4x4 float matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec4f, _ rhs: Mat4x4f) -> Vec4f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec4f(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1] + lhs.z * rhs[0, 2] + lhs.w * rhs[0, 3],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1] + lhs.z * rhs[1, 2] + lhs.w * rhs[1, 3],
        lhs.x * rhs[2, 0] + lhs.y * rhs[2, 1] + lhs.z * rhs[2, 2] + lhs.w * rhs[2, 3],
        lhs.x * rhs[3, 0] + lhs.y * rhs[3, 1] + lhs.z * rhs[3, 2] + lhs.w * rhs[3, 3]
    )
    #endif
}

/// Multiplies a 4x4 float matrix by a 4D float vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat4x4f, _ rhs: Vec4f) -> Vec4f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let (col0, col1, col2, col3) = lhs.storage.columns
    let x = rhs.x, y = rhs.y, z = rhs.z, w = rhs.w
    return Vec4f(
        col0.x * x + col1.x * y + col2.x * z + col3.x * w,
        col0.y * x + col1.y * y + col2.y * z + col3.y * w,
        col0.z * x + col1.z * y + col2.z * z + col3.z * w,
        col0.w * x + col1.w * y + col2.w * z + col3.w * w
    )
    #endif
}

// MARK: - Mat3x3d

/// Multiplies two 3x3 double matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat3x3d, _ rhs: Mat3x3d) -> Mat3x3d {
    #if FRB_MATH_USE_SIMD
    return Mat3x3d(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    let c00: Double = lhs[0, 0] * rhs[0, 0] + lhs[1, 0] * rhs[0, 1] + lhs[2, 0] * rhs[0, 2]
    let c01: Double = lhs[0, 1] * rhs[0, 0] + lhs[1, 1] * rhs[0, 1] + lhs[2, 1] * rhs[0, 2]
    let c02: Double = lhs[0, 2] * rhs[0, 0] + lhs[1, 2] * rhs[0, 1] + lhs[2, 2] * rhs[0, 2]

    let c10: Double = lhs[0, 0] * rhs[1, 0] + lhs[1, 0] * rhs[1, 1] + lhs[2, 0] * rhs[1, 2]
    let c11: Double = lhs[0, 1] * rhs[1, 0] + lhs[1, 1] * rhs[1, 1] + lhs[2, 1] * rhs[1, 2]
    let c12: Double = lhs[0, 2] * rhs[1, 0] + lhs[1, 2] * rhs[1, 1] + lhs[2, 2] * rhs[1, 2]

    let c20: Double = lhs[0, 0] * rhs[2, 0] + lhs[1, 0] * rhs[2, 1] + lhs[2, 0] * rhs[2, 2]
    let c21: Double = lhs[0, 1] * rhs[2, 0] + lhs[1, 1] * rhs[2, 1] + lhs[2, 1] * rhs[2, 2]
    let c22: Double = lhs[0, 2] * rhs[2, 0] + lhs[1, 2] * rhs[2, 1] + lhs[2, 2] * rhs[2, 2]

    return Mat3x3d(
        Vec3d(c00, c01, c02),
        Vec3d(c10, c11, c12),
        Vec3d(c20, c21, c22)
    )
    #endif
}

/// Multiplies a 3x3 double matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Double, _ rhs: Mat3x3d) -> Mat3x3d {
    #if FRB_MATH_USE_SIMD
    return Mat3x3d(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat3x3d(lhs * rhs.storage.column0,
                   lhs * rhs.storage.column1,
                   lhs * rhs.storage.column2)
    #endif
}

/// Multiplies a 3D double vector by a 3x3 double matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec3d, _ rhs: Mat3x3d) -> Vec3d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec3d(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1] + lhs.z * rhs[0, 2],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1] + lhs.z * rhs[1, 2],
        lhs.x * rhs[2, 0] + lhs.y * rhs[2, 1] + lhs.z * rhs[2, 2]
    )
    #endif
}

/// Multiplies a 3x3 double matrix by a 3D double vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat3x3d, _ rhs: Vec3d) -> Vec3d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let Q = lhs[0, 0] * rhs[0] + lhs[1, 0] * rhs[1] + lhs[2, 0] * rhs[2]
    let R = lhs[0, 1] * rhs[0] + lhs[1, 1] * rhs[1] + lhs[2, 1] * rhs[2]
    let S = lhs[0, 2] * rhs[0] + lhs[1, 2] * rhs[1] + lhs[2, 2] * rhs[2]
    return SIMD3<Double>(Q, R, S)
    #endif
}

// MARK: - Mat3x3f

/// Multiplies two 3x3 float matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat3x3f, _ rhs: Mat3x3f) -> Mat3x3f {
    #if FRB_MATH_USE_SIMD
    return Mat3x3f(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    let c00: Float = lhs[0, 0] * rhs[0, 0] + lhs[1, 0] * rhs[0, 1] + lhs[2, 0] * rhs[0, 2]
    let c01: Float = lhs[0, 1] * rhs[0, 0] + lhs[1, 1] * rhs[0, 1] + lhs[2, 1] * rhs[0, 2]
    let c02: Float = lhs[0, 2] * rhs[0, 0] + lhs[1, 2] * rhs[0, 1] + lhs[2, 2] * rhs[0, 2]

    let c10: Float = lhs[0, 0] * rhs[1, 0] + lhs[1, 0] * rhs[1, 1] + lhs[2, 0] * rhs[1, 2]
    let c11: Float = lhs[0, 1] * rhs[1, 0] + lhs[1, 1] * rhs[1, 1] + lhs[2, 1] * rhs[1, 2]
    let c12: Float = lhs[0, 2] * rhs[1, 0] + lhs[1, 2] * rhs[1, 1] + lhs[2, 2] * rhs[1, 2]

    let c20: Float = lhs[0, 0] * rhs[2, 0] + lhs[1, 0] * rhs[2, 1] + lhs[2, 0] * rhs[2, 2]
    let c21: Float = lhs[0, 1] * rhs[2, 0] + lhs[1, 1] * rhs[2, 1] + lhs[2, 1] * rhs[2, 2]
    let c22: Float = lhs[0, 2] * rhs[2, 0] + lhs[1, 2] * rhs[2, 1] + lhs[2, 2] * rhs[2, 2]

    return Mat3x3f(
        Vec3f(c00, c01, c02),
        Vec3f(c10, c11, c12),
        Vec3f(c20, c21, c22)
    )
    #endif
}

/// Multiplies a 3x3 float matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Float, _ rhs: Mat3x3f) -> Mat3x3f {
    #if FRB_MATH_USE_SIMD
    return Mat3x3f(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat3x3f(lhs * rhs.storage.column0,
                   lhs * rhs.storage.column1,
                   lhs * rhs.storage.column2)
    #endif
}

/// Multiplies a 3D float vector by a 3x3 float matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec3f, _ rhs: Mat3x3f) -> Vec3f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec3f(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1] + lhs.z * rhs[0, 2],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1] + lhs.z * rhs[1, 2],
        lhs.x * rhs[2, 0] + lhs.y * rhs[2, 1] + lhs.z * rhs[2, 2]
    )
    #endif
}

/// Multiplies a 3x3 float matrix by a 3D float vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat3x3f, _ rhs: Vec3f) -> Vec3f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let Q = lhs[0, 0] * rhs[0] + lhs[1, 0] * rhs[1] + lhs[2, 0] * rhs[2]
    let R = lhs[0, 1] * rhs[0] + lhs[1, 1] * rhs[1] + lhs[2, 1] * rhs[2]
    let S = lhs[0, 2] * rhs[0] + lhs[1, 2] * rhs[1] + lhs[2, 2] * rhs[2]
    return SIMD3<Float>(Q, R, S)
    #endif
}

// MARK: - Mat2x2d

/// Multiplies two 2x2 double matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat2x2d, _ rhs: Mat2x2d) -> Mat2x2d {
    #if FRB_MATH_USE_SIMD
    return Mat2x2d(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    let c00: Double = lhs[0, 0] * rhs[0, 0] + lhs[1, 0] * rhs[0, 1]
    let c01: Double = lhs[0, 1] * rhs[0, 0] + lhs[1, 1] * rhs[0, 1]

    let c10: Double = lhs[0, 0] * rhs[1, 0] + lhs[1, 0] * rhs[1, 1]
    let c11: Double = lhs[0, 1] * rhs[1, 0] + lhs[1, 1] * rhs[1, 1]

    return Mat2x2d(
        Vec2d(c00, c01),
        Vec2d(c10, c11)
    )
    #endif
}

/// Multiplies a 2x2 double matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Double, _ rhs: Mat2x2d) -> Mat2x2d {
    #if FRB_MATH_USE_SIMD
    return Mat2x2d(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat2x2d(lhs * rhs.storage.column0,
                   lhs * rhs.storage.column1)
    #endif
}

/// Multiplies a 2D double vector by a 2x2 double matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec2d, _ rhs: Mat2x2d) -> Vec2d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec2d(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1]
    )
    #endif
}

/// Multiplies a 2x2 double matrix by a 2D double vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat2x2d, _ rhs: Vec2d) -> Vec2d {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let Q = lhs[0, 0] * rhs[0] + lhs[1, 0] * rhs[1]
    let R = lhs[0, 1] * rhs[0] + lhs[1, 1] * rhs[1]
    return SIMD2<Double>(Q, R)
    #endif
}

// MARK: - Mat2x2f

/// Multiplies two 2x2 float matrices.
/// - Parameters:
///   - lhs: The left-hand side matrix.
///   - rhs: The right-hand side matrix.
/// - Returns: The product of the two matrices.
@inlinable
public func multiply(_ lhs: Mat2x2f, _ rhs: Mat2x2f) -> Mat2x2f {
    #if FRB_MATH_USE_SIMD
    return Mat2x2f(storage: simd_mul(lhs.storage, rhs.storage))
    #else
    let c00: Float = lhs[0, 0] * rhs[0, 0] + lhs[1, 0] * rhs[0, 1]
    let c01: Float = lhs[0, 1] * rhs[0, 0] + lhs[1, 1] * rhs[0, 1]

    let c10: Float = lhs[0, 0] * rhs[1, 0] + lhs[1, 0] * rhs[1, 1]
    let c11: Float = lhs[0, 1] * rhs[1, 0] + lhs[1, 1] * rhs[1, 1]

    return Mat2x2f(
        Vec2f(c00, c01),
        Vec2f(c10, c11)
    )
    #endif
}

/// Multiplies a 2x2 float matrix by a scalar.
/// - Parameters:
///   - lhs: The scalar value.
///   - rhs: The matrix.
/// - Returns: The resulting matrix.
@inlinable
public func multiply(_ lhs: Float, _ rhs: Mat2x2f) -> Mat2x2f {
    #if FRB_MATH_USE_SIMD
    return Mat2x2f(storage: simd_mul(lhs, rhs.storage))
    #else
    return Mat2x2f(lhs * rhs.storage.column0,
                   lhs * rhs.storage.column1)
    #endif
}

/// Multiplies a 2D float vector by a 2x2 float matrix.
/// - Parameters:
///   - lhs: The vector.
///   - rhs: The matrix.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Vec2f, _ rhs: Mat2x2f) -> Vec2f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs, rhs.storage)
    #else
    return Vec2f(
        lhs.x * rhs[0, 0] + lhs.y * rhs[0, 1],
        lhs.x * rhs[1, 0] + lhs.y * rhs[1, 1]
    )
    #endif
}

/// Multiplies a 2x2 float matrix by a 2D float vector.
/// - Parameters:
///   - lhs: The matrix.
///   - rhs: The vector.
/// - Returns: The resulting vector.
@inlinable
public func multiply(_ lhs: Mat2x2f, _ rhs: Vec2f) -> Vec2f {
    #if FRB_MATH_USE_SIMD
    return simd_mul(lhs.storage, rhs)
    #else
    let Q = lhs[0, 0] * rhs[0] + lhs[1, 0] * rhs[1]
    let R = lhs[0, 1] * rhs[0] + lhs[1, 1] * rhs[1]
    return SIMD2<Float>(Q, R)
    #endif
}
