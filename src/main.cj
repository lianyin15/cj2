package cj2

main(): Int64 {
    let z1 = Complex(3.0, 4.0)
    let z2 = Complex(1.0, -2.0)

    let sum = z1.add(z2)
    let diff = z1.subtract(z2)
    let prod = z1.multiply(z2)
    let quot = z1.divide(z2)
    let conj = z1.conjugate()
    let absVal = z1.absolute()
    let expVal = z1.exp()

    println("z1 = ${z1}")
    println("z2 = ${z2}")
    println("z1 + z2 = ${sum}")
    println("z1 - z2 = ${diff}")
    println("z1 * z2 = ${prod}")
    println("z1 / z2 = ${quot}")
    println("conjugate(z1) = ${conj}")
    println("|z1| = ${absVal}")
    println("exp(z1) = ${expVal}")
    return 0
}
