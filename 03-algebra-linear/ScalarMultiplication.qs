namespace Kata {
    open Microsoft.Quantum.Diagnostics;

    // Função para realizar multiplicação escalar
    function ScalarMultiplication(scalar : Double, matrix : Double[][]) : Double[][] {
        // Obtém as dimensões da matriz
        let rows = Length(matrix);
        let cols = Length(matrix[0]);
        
        // Inicializa a matriz resultante
        mutable result = [[0.0, size=cols], size=rows];
        
        // Multiplica cada elemento da matriz pelo escalar
        for i in 0 .. rows - 1 {
            for j in 0 .. cols - 1 {
                set result w/= i <- result[i] w/ j <- scalar * matrix[i][j];
            }
        }
        
        return result;
    }

    function TestScalarMultiplication() : Unit {
        // Define o escalar e a matriz de entrada
        let scalar = 2.0;
        let matrix = [[0.5, 1.0], [1.5, 2.0]];
        
        // Chama a função de multiplicação escalar
        let result = ScalarMultiplication(scalar, matrix);
        
        // Exibe o resultado
        Message($"Escalar: {scalar}");
        Message($"Matriz original: {matrix}");
        Message($"Matriz após multiplicação escalar: {result}");
    }
}