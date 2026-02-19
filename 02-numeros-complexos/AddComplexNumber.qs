namespace Kata {
    import Std.Math.*;

    function Main(): Unit {
        let z1 = Complex(3.0, -4.0);
        let z2 = Complex(1.0, 2.0);

        let soma = ComplexAdd(z1, z2);
        Message($"Soma = {soma.Real} + {soma.Imag}i");
    }

    function ComplexAdd(x: Complex, y: Complex): Complex {
        let (a, b) = (x.Real, x.Imag);
        return Complex(x.Real + y.Real, x.Imag + y.Imag);
    }
}