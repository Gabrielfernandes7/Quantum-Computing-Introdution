namespace Kata {
    open Microsoft.Quantum.Diagnostics;

    // Função para somar duas matrizes
    function AdditionMatrix(matrix1 : Double[][], matrix2 : Double[][]) : Double[][] {
        // Verifica se as matrizes têm as mesmas dimensões
        let rows1 = Length(matrix1);
        let cols1 = Length(matrix1[0]);
        let rows2 = Length(matrix2);
        let cols2 = Length(matrix2[0]);
        
        if (rows1 != rows2 or cols1 != cols2) {
            fail "As matrizes devem ter as mesmas dimensões para a soma.";
        }

        // Inicializa a matriz resultante
        mutable result = [[0.0, size=cols1], size=rows1];
        
        // Soma elemento por elemento
        for i in 0 .. rows1 - 1 {
            for j in 0 .. cols1 - 1 {
                set result w/= i <- result[i] w/ j <- matrix1[i][j] + matrix2[i][j];
            }
        }
        
        return result;
    }

    @EntryPoint()
    function TestAdditionMatrix() : Unit {
        // Define as duas matrizes a serem somadas
        let matrix1 = [[6.0, 8.0], [10.0, 12.0]];
        let matrix2 = [[12.0, 14.0], [10.0, 12.0]];
        
        // Chama a função de soma
        let result = AdditionMatrix(matrix1, matrix2);
        
        // Exibe o resultado
        Message($"Matriz 1: {matrix1}");
        Message($"Matriz 2: {matrix2}");
        Message($"Soma das matrizes: {result}");
    }
}