namespace Kata {
    import Std.Math.Complex;
    function ComplexDic(x: Complex, y: Complex) : Complex {
        let (a, b) = (x.Real, x.Imag);
        let (c, d) = (y.Real, y.Imag);
        let denominator = c * c + d * d;

        let real = (a * c + b * d) / denominator;
        let imag = (-a * d + b * c) / denominator;
        
        return Complex(real, imag);
    }
}