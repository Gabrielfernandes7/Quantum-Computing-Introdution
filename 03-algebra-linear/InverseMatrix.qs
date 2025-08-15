namespace Kata {
    open Microsoft.Quantum.Diagnostics;
    open Microsoft.Quantum.Math;

    // Função para calcular o determinante de uma matriz 2x2
    function Determinant(matrix : Double[][]) : Double {
        if (Length(matrix) != 2 or Length(matrix[0]) != 2) {
            fail "A matriz deve ser 2x2.";
        }
        return matrix[0][0] * matrix[1][1] - matrix[0][1] * matrix[1][0];
    }

    // Função para calcular a inversa de uma matriz 2x2
    function MatrixInverse(matrix : Double[][]) : Double[][] {
        // Verifica se a matriz é 2x2
        if (Length(matrix) != 2 or Length(matrix[0]) != 2) {
            fail "A matriz deve ser 2x2.";
        }

        // Calcula o determinante
        let det = Determinant(matrix);
        if (AbsD(det) < 1e-10) { // Verifica se o determinante é praticamente zero
            fail "A matriz não é invertível (determinante é zero).";
        }

        // Calcula a inversa: (1/det) * [[d, -b], [-c, a]]
        let a = matrix[0][0];
        let b = matrix[0][1];
        let c = matrix[1][0];
        let d = matrix[1][1];
        let invDet = 1.0 / det;

        return [[invDet * d, invDet * (-b)],
                [invDet * (-c), invDet * a]];
    }

    @EntryPoint()
    function TestMatrixInverse() : Unit {
        // Define a matriz de entrada
        let matrix = [[1.0, 2.0], [3.0, 4.0]];

        // Chama a função para calcular a inversa
        let inverse = MatrixInverse(matrix);

        // Exibe o resultado
        Message($"Matriz original: {matrix}");
        Message($"Matriz inversa: {inverse}");

        // Verifica se A * A^-1 = I (opcional, para validação)
        let identity = Multiplication(matrix, inverse);
        Message($"Produto A * A^-1 (deve ser a identidade): {identity}");
    }

    // Função auxiliar para multiplicação de matrizes (reutilizada do código anterior)
    function Multiplication(matrix1 : Double[][], matrix2 : Double[][]) : Double[][] {
        let rows1 = Length(matrix1);
        let cols1 = Length(matrix1[0]);
        let rows2 = Length(matrix2);
        let cols2 = Length(matrix2[0]);

        if (cols1 != rows2) {
            fail "O número de colunas da primeira matriz deve ser igual ao número de linhas da segunda matriz.";
        }

        mutable result = [[0.0, size=cols2], size=rows1];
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
}