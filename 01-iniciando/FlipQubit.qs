namespace Kata {
    operation FlipQubit(q: Qubit): Unit is Adj + Ctl {
        // Inverte o estado do qubit
        // Antes: |0⟩ depois: |1⟩
        // Antes: |1⟩ depois: |0⟩
        X(q); // Porta Pauli-X
    }
}