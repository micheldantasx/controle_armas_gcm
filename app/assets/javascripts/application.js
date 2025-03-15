// Função para fechar alertas
document.addEventListener('DOMContentLoaded', function() {
  const alerts = document.querySelectorAll('.alert');
  alerts.forEach(alert => {
    setTimeout(() => {
      alert.style.opacity = '0';
      setTimeout(() => alert.remove(), 300);
    }, 5000);
  });
});

// Função para confirmar ações destrutivas
document.addEventListener('DOMContentLoaded', function() {
  const destructiveActions = document.querySelectorAll('[data-confirm]');
  destructiveActions.forEach(element => {
    element.addEventListener('click', function(e) {
      if (!confirm(this.dataset.confirm)) {
        e.preventDefault();
      }
    });
  });
});

// Função para formatar campos de data
document.addEventListener('DOMContentLoaded', function() {
  const dateInputs = document.querySelectorAll('input[type="date"]');
  dateInputs.forEach(input => {
    if (!input.value) {
      input.value = new Date().toISOString().split('T')[0];
    }
  });
});

// Função para validar formulários
document.addEventListener('DOMContentLoaded', function() {
  const forms = document.querySelectorAll('form');
  forms.forEach(form => {
    form.addEventListener('submit', function(e) {
      const requiredFields = form.querySelectorAll('[required]');
      let valid = true;
      
      requiredFields.forEach(field => {
        if (!field.value.trim()) {
          valid = false;
          field.classList.add('error');
          
          // Adiciona mensagem de erro se não existir
          if (!field.nextElementSibling?.classList.contains('error-message')) {
            const errorMessage = document.createElement('span');
            errorMessage.classList.add('error-message');
            errorMessage.style.color = 'var(--danger-color)';
            errorMessage.style.fontSize = '0.875rem';
            errorMessage.textContent = 'Este campo é obrigatório';
            field.parentNode.insertBefore(errorMessage, field.nextSibling);
          }
        }
      });
      
      if (!valid) {
        e.preventDefault();
      }
    });
  });
});
