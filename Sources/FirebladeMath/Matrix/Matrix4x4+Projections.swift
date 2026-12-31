#if FRB_MATH_USE_SIMD
import func simd.simd_matrix4x4
#endif

// MARK: - Float

extension Mat4x4f {
    /// Perspective projection matrix in right-handed coordinates.
    /// - Parameters:
    ///   - fovyRad: The field of view in radians.
    ///   - aspect: The aspect ratio.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The perspective projection matrix.
    @inlinable
    public static func perspectiveRH(fovy fovyRad: Float, aspect: Float, zNear: Float, zFar: Float) -> Self {
        let yScale: Float = 1.0 / FirebladeMath.tan(fovyRad * 0.5)
        let xScale: Float = yScale / aspect

        let m00: Float = xScale
        let m11: Float = yScale
        let m22: Float = zFar / (zNear - zFar)
        let m23: Float = -1.0
        let m32: Float = (zNear * zFar) / (zNear - zFar)
        let m33: Float = 0.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, m23)
        let S = Vector(0.0, 0.0, m32, m33)

        return Self(P, Q, R, S)
    }

    /// Perspective projection matrix in left-handed coordinates.
    /// - Parameters:
    ///   - fovyRad: The field of view in radians.
    ///   - aspect: The aspect ratio.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The perspective projection matrix.
    @inlinable
    public static func perspectiveLH(fovy fovyRad: Float, aspect: Float, zNear: Float, zFar: Float) -> Self {
        let yScale: Float = 1.0 / FirebladeMath.tan(fovyRad * 0.5)
        let xScale: Float = yScale / aspect

        let m00: Float = xScale
        let m11: Float = yScale
        let m22: Float = zFar / (zFar - zNear)
        let m23: Float = 1.0
        let m32: Float = -(zNear * zFar) / (zFar - zNear)
        let m33: Float = 0.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, m23)
        let S = Vector(0.0, 0.0, m32, m33)

        return Self(P, Q, R, S)
    }

    /// Orthographic projection matrix in right-handed coordinates.
    /// - Parameters:
    ///   - left: The left boundary.
    ///   - right: The right boundary.
    ///   - top: The top boundary.
    ///   - bottom: The bottom boundary.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The orthographic projection matrix.
    @inlinable
    public static func orthographicRH(left: Float, right: Float, top: Float, bottom: Float, zNear: Float, zFar: Float) -> Self { // swiftlint:disable:this function_parameter_count
        let m00: Float = 2.0 / (right - left)
        let m03: Float = (left + right) / (left - right)
        let m11: Float = 2.0 / (top - bottom)
        let m13: Float = (top + bottom) / (bottom - top)
        let m22: Float = 1.0 / (zNear - zFar)
        let m23: Float = zNear / (zNear - zFar)
        let m33: Float = 1.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, 0.0)
        let S = Vector(m03, m13, m23, m33)

        return Self(P, Q, R, S)
    }

    /// Orthographic projection matrix in left-handed coordinates.
    /// - Parameters:
    ///   - left: The left boundary.
    ///   - right: The right boundary.
    ///   - top: The top boundary.
    ///   - bottom: The bottom boundary.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The orthographic projection matrix.
    @inlinable
    public static func orthographicLH(left: Float, right: Float, top: Float, bottom: Float, zNear: Float, zFar: Float) -> Self { // swiftlint:disable:this function_parameter_count
        let m00: Float = 2.0 / (right - left)
        let m03: Float = (left + right) / (left - right)
        let m11: Float = 2.0 / (top - bottom)
        let m13: Float = (top + bottom) / (bottom - top)
        let m22: Float = 1.0 / (zFar - zNear)
        let m23: Float = -zNear / (zFar - zNear)
        let m33: Float = 1.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, 0.0)
        let S = Vector(m03, m13, m23, m33)

        return Self(P, Q, R, S)
    }

    /// Perspective projection matrix in right-handed coordinates with reversed depth.
    ///
    /// Maps the near plane to depth 1 and the far plane to depth 0, where ``perspectiveRH(fovy:aspect:zNear:zFar:)``
    /// maps them to 0 and 1. On a floating-point depth buffer this spreads depth precision evenly over distance,
    /// which keeps far surfaces apart. Use it with a depth buffer cleared to 0 and a greater-than depth compare.
    /// - Parameters:
    ///   - fovyRad: The field of view in radians.
    ///   - aspect: The aspect ratio.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The perspective projection matrix.
    @inlinable
    public static func perspectiveReversedDepthRH(fovy fovyRad: Float, aspect: Float, zNear: Float, zFar: Float) -> Self {
        let yScale: Float = 1.0 / FirebladeMath.tan(fovyRad * 0.5)
        let xScale: Float = yScale / aspect

        let m00: Float = xScale
        let m11: Float = yScale
        let m22: Float = zNear / (zFar - zNear)
        let m23: Float = -1.0
        let m32: Float = (zNear * zFar) / (zFar - zNear)
        let m33: Float = 0.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, m23)
        let S = Vector(0.0, 0.0, m32, m33)

        return Self(P, Q, R, S)
    }

    /// Orthographic projection matrix in right-handed coordinates with reversed depth.
    ///
    /// Maps the near plane to depth 1 and the far plane to depth 0, where
    /// ``orthographicRH(left:right:top:bottom:zNear:zFar:)`` maps them to 0 and 1, so that an orthographic camera
    /// can draw into the same depth buffer as ``perspectiveReversedDepthRH(fovy:aspect:zNear:zFar:)``.
    /// - Parameters:
    ///   - left: The left boundary.
    ///   - right: The right boundary.
    ///   - top: The top boundary.
    ///   - bottom: The bottom boundary.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The orthographic projection matrix.
    @inlinable
    public static func orthographicReversedDepthRH(left: Float, right: Float, top: Float, bottom: Float, zNear: Float, zFar: Float) -> Self { // swiftlint:disable:this function_parameter_count
        let m00: Float = 2.0 / (right - left)
        let m03: Float = (left + right) / (left - right)
        let m11: Float = 2.0 / (top - bottom)
        let m13: Float = (top + bottom) / (bottom - top)
        let m22: Float = 1.0 / (zFar - zNear)
        let m23: Float = zFar / (zFar - zNear)
        let m33: Float = 1.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, 0.0)
        let S = Vector(m03, m13, m23, m33)

        return Self(P, Q, R, S)
    }
}

// MARK: - Double

extension Mat4x4d {
    /// Perspective projection matrix in right-handed coordinates.
    /// - Parameters:
    ///   - fovyRad: The field of view in radians.
    ///   - aspect: The aspect ratio.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The perspective projection matrix.
    @inlinable
    public static func perspectiveRH(fovy fovyRad: Double, aspect: Double, zNear: Double, zFar: Double) -> Self {
        let yScale: Double = 1.0 / FirebladeMath.tan(fovyRad * 0.5)
        let xScale: Double = yScale / aspect

        let m00: Double = xScale
        let m11: Double = yScale
        let m22: Double = zFar / (zNear - zFar)
        let m23: Double = -1.0
        let m32: Double = (zNear * zFar) / (zNear - zFar)
        let m33: Double = 0.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, m23)
        let S = Vector(0.0, 0.0, m32, m33)

        return Self(P, Q, R, S)
    }

    /// Perspective projection matrix in left-handed coordinates.
    /// - Parameters:
    ///   - fovyRad: The field of view in radians.
    ///   - aspect: The aspect ratio.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The perspective projection matrix.
    @inlinable
    public static func perspectiveLH(fovy fovyRad: Double, aspect: Double, zNear: Double, zFar: Double) -> Self {
        let yScale: Double = 1.0 / FirebladeMath.tan(fovyRad * 0.5)
        let xScale: Double = yScale / aspect

        let m00: Double = xScale
        let m11: Double = yScale
        let m22: Double = zFar / (zFar - zNear)
        let m23: Double = 1.0
        let m32: Double = -(zNear * zFar) / (zFar - zNear)
        let m33: Double = 0.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, m23)
        let S = Vector(0.0, 0.0, m32, m33)

        return Self(P, Q, R, S)
    }

    /// Orthographic projection matrix in right-handed coordinates.
    /// - Parameters:
    ///   - left: The left boundary.
    ///   - right: The right boundary.
    ///   - top: The top boundary.
    ///   - bottom: The bottom boundary.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The orthographic projection matrix.
    @inlinable
    public static func orthographicRH(left: Double, right: Double, top: Double, bottom: Double, zNear: Double, zFar: Double) -> Self { // swiftlint:disable:this function_parameter_count
        let m00: Double = 2.0 / (right - left)
        let m03: Double = (left + right) / (left - right)
        let m11: Double = 2.0 / (top - bottom)
        let m13: Double = (top + bottom) / (bottom - top)
        let m22: Double = 1.0 / (zNear - zFar)
        let m23: Double = zNear / (zNear - zFar)
        let m33: Double = 1.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, 0.0)
        let S = Vector(m03, m13, m23, m33)

        return Self(P, Q, R, S)
    }

    /// Orthographic projection matrix in left-handed coordinates.
    /// - Parameters:
    ///   - left: The left boundary.
    ///   - right: The right boundary.
    ///   - top: The top boundary.
    ///   - bottom: The bottom boundary.
    ///   - zNear: The distance to the near clipping plane.
    ///   - zFar: The distance to the far clipping plane.
    /// - Returns: The orthographic projection matrix.
    @inlinable
    public static func orthographicLH(left: Double, right: Double, top: Double, bottom: Double, zNear: Double, zFar: Double) -> Self { // swiftlint:disable:this function_parameter_count
        let m00: Double = 2.0 / (right - left)
        let m03: Double = (left + right) / (left - right)
        let m11: Double = 2.0 / (top - bottom)
        let m13: Double = (top + bottom) / (bottom - top)
        let m22: Double = 1.0 / (zFar - zNear)
        let m23: Double = -zNear / (zFar - zNear)
        let m33: Double = 1.0

        let P = Vector(m00, 0.0, 0.0, 0.0)
        let Q = Vector(0.0, m11, 0.0, 0.0)
        let R = Vector(0.0, 0.0, m22, 0.0)
        let S = Vector(m03, m13, m23, m33)

        return Self(P, Q, R, S)
    }
}
