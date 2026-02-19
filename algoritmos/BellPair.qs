open Microsoft.Quantum.Intrinsic;
open Microsoft.Quantum.Measurement;
open Microsoft.Quantum.Canon;

// Este algoritmo cria um estado de entralaçamento de dois qubits
operation BellPair() : (Result, Result) {
    use qubits = Qubit[2]; // Aloca um array de 2 qubits

    H(qubits[0]); // Aplica Hadamard no primeiro qubit (superposição)
    CNOT(qubits[0], qubits[1]); // Aplica entralaçamento nos dois qubits

    let result1 = M(qubits[0]); // Mede o primeiro qubit
    let result2 = M(qubits[1]); // Mede o segundo qubit

    ResetAll(qubits);

    return (result1, result2)
}