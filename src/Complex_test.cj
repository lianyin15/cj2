package cj2

import std.math.*

let EPSILON = 0.000001

func assertClose(actual: Float64, expected: Float64) {
    var diff = actual - expected
    if (diff < 0.0) {
        diff = -diff
    }

    if (diff > EPSILON) {
        throw IllegalArgumentException("expected ${expected}, got ${actual}")
    }
}

func assertComplexClose(actual: Complex, expectedReal: Float64, expectedImag: Float64) {
    assertClose(actual.real, expectedReal)
    assertClose(actual.imag, expectedImag)
}

@Test
func testAddAndSubtract() {
    let z1 = Complex(3.0, 4.0)
    let z2 = Complex(1.0, -2.0)

    assertComplexClose(z1.add(z2), 4.0, 2.0)
    assertComplexClose(z1.subtract(z2), 2.0, 6.0)
}

@Test
func testMultiply() {
    let z1 = Complex(3.0, 4.0)
    let z2 = Complex(1.0, -2.0)

    assertComplexClose(z1.multiply(z2), 11.0, -2.0)
}

@Test
func testReciprocalAndDivide() {
    let z1 = Complex(3.0, 4.0)
    let z2 = Complex(1.0, -2.0)

    assertComplexClose(z2.reciprocal(), 0.2, 0.4)
    assertComplexClose(z1.divide(z2), -1.0, 2.0)
}

@Test
func testConjugate() {
    let z = Complex(3.0, 4.0)

    assertComplexClose(z.conjugate(), 3.0, -4.0)
}

@Test
func testAbsolute() {
    let z = Complex(3.0, 4.0)

    assertClose(z.absolute(), 5.0)
}

@Test
func testExp() {
    let z = Complex(1.0, 0.0)

    assertComplexClose(z.exp(), exp(1.0), 0.0)
}

@Test
func testToString() {
    let positive = Complex(3.0, 4.0)
    let negative = Complex(1.0, -2.0)

    if (positive.toString() != "3.000000 + 4.000000i") {
        throw IllegalArgumentException("unexpected positive string: ${positive}")
    }
    if (negative.toString() != "1.000000 - 2.000000i") {
        throw IllegalArgumentException("unexpected negative string: ${negative}")
    }
}
