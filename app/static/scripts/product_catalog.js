// Função para destacar a linha quando o checkbox é marcado
function toggleHighlight(checkbox) {
    const row = checkbox.closest("tr");
    if (checkbox.checked) {
      row.classList.add("highlight-bg");
    } else {
      row.classList.remove("highlight-bg");
    }
  }
  
  // Função para selecionar todos os checkboxes e aplicar o destaque
  function toggleAllCheckboxes(mainCheckbox) {
    const checkboxes = document.querySelectorAll("tbody .form-checkbox");
    checkboxes.forEach((checkbox) => {
      checkbox.checked = mainCheckbox.checked;
      toggleHighlight(checkbox); // Atualizar destaque ao selecionar todos
    });
  }

  