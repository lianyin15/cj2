package cj2

import std.math.*

public struct Complex <: ToString {
    public let real: Float64
    public let imag: Float64

    public init(real: Float64, imag: Float64) {
        this.real = real
        this.imag = imag
    }

    public func add(other: Complex): Complex {
        return Complex(real + other.real, imag + other.imag)
    }

    public func subtract(other: Complex): Complex {
        return Complex(real - other.real, imag - other.imag)
    }

    public func multiply(other: Complex): Complex {
        let a = real
        let b = imag
        let c = other.real
        let d = other.imag
        return Complex(a * c - b * d, b * c + a * d)
    }

    public func reciprocal(): Complex {
        let denominator = real * real + imag * imag
        if (denominator == 0.0) {
            throw IllegalArgumentException("division by zero complex number")
        }

        return Complex(real / denominator, -imag / denominator)
    }

    public func divide(other: Complex): Complex {
        return this.multiply(other.reciprocal())
    }

    public func conjugate(): Complex {
        return Complex(real, -imag)
    }

    public func absolute(): Float64 {
        return sqrt(real * real + imag * imag)
    }

    public func exp(): Complex {
        let expReal = exp(real)
        return Complex(expReal * cos(imag), expReal * sin(imag))
    }

    public func toString(): String {
        if (imag < 0.0) {
            return "${real} - ${-imag}i"
        }
        return "${real} + ${imag}i"
    }
}
