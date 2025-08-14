namespace Kata {
    import Std.Math.*;

    function ComplexAdd(x: Complex, y: Complex): Complex {
        let (a, b) = (x.Real, x.Imag);
        return Complex(x.Real + y.Real, x.Imag + y.Imag);
    }
}