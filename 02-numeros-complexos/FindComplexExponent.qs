namespace Kata {
    import Std.Math.Sin;
    import Std.Math.Cos;
    import Std.Math.Complex;
    import Std.Math.E;

    function ComplexExponent(x: Complex) : Complex {
        return Complex(E()^x.Real * Cos(x.Imag), E()^x.Real * Sin(x.Imag));
    }
}