#if FRB_MATH_USE_SIMD
import func simd.simd_normalize
#endif

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD2<Double>) -> SIMD2<Double> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale = 1.0 / length(x)
    return SIMD2<Double>(x.x * scale, x.y * scale)
    #endif
}

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD2<Float>) -> SIMD2<Float> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale: Float = 1.0 / length(x)
    return SIMD2<Float>(x.x * scale, x.y * scale)
    #endif
}

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD3<Double>) -> SIMD3<Double> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale = 1.0 / length(x)
    return SIMD3<Double>(x.x * scale, x.y * scale, x.z * scale)
    #endif
}

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD3<Float>) -> SIMD3<Float> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale: Float = 1.0 / length(x)
    return SIMD3<Float>(x.x * scale, x.y * scale, x.z * scale)
    #endif
}

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD4<Double>) -> SIMD4<Double> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale = 1.0 / length(x)
    return SIMD4<Double>(x.x * scale, x.y * scale, x.z * scale, x.w * scale)
    #endif
}

/// Returns a normalized copy of the vector.
/// - Parameter x: The vector to normalize.
/// - Returns: A vector with the same direction as x but with a length of 1.0.
@inlinable
@_disfavoredOverload
public func normalize(_ x: SIMD4<Float>) -> SIMD4<Float> {
    #if FRB_MATH_USE_SIMD
    return simd_normalize(x)
    #else
    let scale: Float = 1.0 / length(x)
    return SIMD4<Float>(x.x * scale, x.y * scale, x.z * scale, x.w * scale)
    #endif
}

/// Returns a normalized copy of the quaternion.
/// - Parameter x: The quaternion to normalize.
/// - Returns: A quaternion with the same orientation as x but with a length of 1.0,
///   or the identity quaternion if x has zero length.
@inlinable
@_disfavoredOverload
public func normalize(_ x: Quat4f) -> Quat4f {
    #if FRB_MATH_USE_SIMD
    return Quat4f(storage: simd.simd_normalize(x.storage))
    #else
    // Like Apple's simd, a quaternion whose squared length is zero normalizes to the identity.
    let v = x.storage.storage
    let lengthSquared: Float = v.x * v.x + v.y * v.y + v.z * v.z + v.w * v.w
    guard lengthSquared != 0 else {
        return Quat4f()
    }
    let scale: Float = 1.0 / lengthSquared.squareRoot()
    return Quat4f(v.x * scale, v.y * scale, v.z * scale, v.w * scale)
    #endif
}

/// Returns a normalized copy of the quaternion.
/// - Parameter x: The quaternion to normalize.
/// - Returns: A quaternion with the same orientation as x but with a length of 1.0,
///   or the identity quaternion if x has zero length.
@inlinable
@_disfavoredOverload
public func normalize(_ x: Quat4d) -> Quat4d {
    #if FRB_MATH_USE_SIMD
    return Quat4d(storage: simd.simd_normalize(x.storage))
    #else
    // Like Apple's simd, a quaternion whose squared length is zero normalizes to the identity.
    let v = x.storage.storage
    let lengthSquared: Double = v.x * v.x + v.y * v.y + v.z * v.z + v.w * v.w
    guard lengthSquared != 0 else {
        return Quat4d()
    }
    let scale: Double = 1.0 / lengthSquared.squareRoot()
    return Quat4d(v.x * scale, v.y * scale, v.z * scale, v.w * scale)
    #endif
}
