function toggleLocalDestino() {
    const tipoField = document.getElementById("tipoField");
    const localDestinoContainer = document.getElementById("localDestinoContainer");
    const localDestinoField = document.getElementById("localDestinoField");

    if (tipoField.value === "transferencia") {
        localDestinoContainer.style.display = ""; // Exibe o campo
        localDestinoField.setAttribute("required", "required"); // Torna obrigatório
    } else {
        localDestinoContainer.style.display = "none"; // Oculta o campo
        localDestinoField.removeAttribute("required"); // Remove a obrigatoriedade
        localDestinoField.value = ""; // Reseta o valor
    }
}

// Garante que o JavaScript está sendo chamado ao carregar a página
document.addEventListener("DOMContentLoaded", function () {
    const tipoField = document.getElementById("tipoField");
    tipoField.addEventListener("change", toggleLocalDestino); // Aciona a função ao alterar o tipo
    toggleLocalDestino(); // Garante o estado inicial
});
