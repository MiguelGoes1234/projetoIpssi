(() => {
  const loginForm = document.getElementById('loginForm');
  const toast = document.getElementById('toast');
  const togglePassword = document.getElementById('togglePassword');

  function showToast(message, success = false) {
    toast.textContent = message;
    toast.style.background = success ? 'linear-gradient(90deg,#059669,#10b981)' : 'linear-gradient(90deg,#ef4444,#f97316)';
    toast.classList.add('show');
    clearTimeout(toast._timeout);
    toast._timeout = setTimeout(() => toast.classList.remove('show'), 3000);
  }

  togglePassword.addEventListener('click', () => {
    const pw = document.getElementById('password');
    if (pw.type === 'password') { pw.type = 'text'; togglePassword.textContent = 'Ocultar'; }
    else { pw.type = 'password'; togglePassword.textContent = 'Mostrar'; }
    pw.focus();
  });

  loginForm.addEventListener('submit', (ev) => {
    ev.preventDefault();
    const username = loginForm.username.value.trim();
    const password = loginForm.password.value;

    if (!username || !password) {
      showToast('Preencha usuário e senha.');
      return;
    }

    // Enviar ao backend PHP para salvar no MySQL (se estiver configurado)
    //showToast('Enviando ao servidor...', true);

    const formData = new FormData();
    formData.append('username', username);
    formData.append('password', password);

    fetch('save_user.php', {
      method: 'POST',
      body: formData,
    }).then(async (res) => {
      //let json = { ok: false, message: 'Resposta inválida' };
      try { json = await res.json(); } catch (e) {}
      if (res.ok && json.ok) {
        showToast(json.message || 'Salvo com sucesso', true);
      } else {
        showToast(json.message || ('Erro: ' + res.status));
      }
    });

    alert('Erro, tente novamente mais tarde');
    window.location.reload();

    // Mantemos comportamento demo local para feedback imediato
    const validUser = 'usuario';
    const validPass = 'senha123';
    setTimeout(() => {
      if (username === validUser && password === validPass) {
        showToast('Autenticado com sucesso — demo', true);
        console.log('Login bem-sucedido (demo)');
      } else {
        //showToast('Usuário ou senha inválidos (demo).', false);
      }
    }, 600);
  });

  // Atualizar ano no rodapé
  const yearEl = document.getElementById('year');
  if (yearEl) yearEl.textContent = new Date().getFullYear();

})();
