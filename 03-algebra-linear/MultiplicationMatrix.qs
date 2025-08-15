namespace Kata {
    open Microsoft.Quantum.Diagnostics;

    // Função para multiplicação de matrizes
    function Multiplication(matrix1 : Double[][], matrix2 : Double[][]) : Double[][] {
        // Obtém as dimensões das matrizes
        let rows1 = Length(matrix1);
        let cols1 = Length(matrix1[0]);
        let rows2 = Length(matrix2);
        let cols2 = Length(matrix2[0]);

        // Verifica se as dimensões são compatíveis para multiplicação
        if (cols1 != rows2) {
            fail "O número de colunas da primeira matriz deve ser igual ao número de linhas da segunda matriz.";
        }

        // Inicializa a matriz resultante com dimensões rows1 x cols2
        mutable result = [[0.0, size=cols2], size=rows1];

        // Realiza a multiplicação de matrizes
        for i in 0 .. rows1 - 1 {
            for j in 0 .. cols2 - 1 {
                mutable sum = 0.0;
                for k in 0 .. cols1 - 1 {
                    set sum += matrix1[i][k] * matrix2[k][j];
                }
                set result w/= i <- result[i] w/ j <- sum;
            }
        }

        return result;
    }

    @EntryPoint()
    function TestMultiplication() : Unit {
        // Define as matrizes de entrada
        let matrix1 = [[1.0, 2.0], [3.0, 4.0]];
        let matrix2 = [[5.0, 6.0], [7.0, 8.0]];

        // Chama a função de multiplicação
        let result = Multiplication(matrix1, matrix2);

        // Exibe o resultado
        Message($"Matriz 1: {matrix1}");
        Message($"Matriz 2: {matrix2}");
        Message($"Produto das matrizes: {result}");
    }
}