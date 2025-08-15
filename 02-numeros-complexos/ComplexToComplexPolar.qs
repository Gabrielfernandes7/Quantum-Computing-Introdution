namespace Kata {
    import Std.Math.ArcTan2;
    import Std.Math.Sqrt;
    import Std.Math.ComplexPolar;
    import Std.Math.Complex;
    function ComplexToComplexPolar(x: Complex) : ComplexPolar {
        let (a, b) =  (x.Real, x.Imag);
        return ComplexPolar(Sqrt(a*a + b*b), ArcTan2(b, a));
    }
}