<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Student Login — Bahria Central Library</title>

  <!-- Materialize CSS -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>

  <style>
    :root{ --brand:#0b4f83; }
    html,body{height:100%;margin:0;font-family:Roboto,system-ui;color:#fff}
    body{ min-height:100vh; display:flex; align-items:center; justify-content:center;
           background: url('https://library.nust.edu.pk/wp-content/uploads/2020/05/IMG_7057-EDIT.jpg') center/cover fixed no-repeat;
         }
    .card { width:100%; max-width:420px; padding:26px; border-radius:12px; background: rgba(255,255,255,0.96); color:#1b2330; box-shadow:0 8px 30px rgba(0,0,0,0.25); position:relative; }
    .card h5 { margin:0 0 8px; color:var(--brand); font-weight:700; }
    .muted { color:#6b7280; font-size:0.95rem; margin-bottom:12px; }
    .btn-custom { width:100%; background:#37474f; color:#fff; border-radius:8px; height:48px; font-weight:700; }
    .loader-overlay { display:none; position:absolute; inset:0; background: rgba(255,255,255,0.85); border-radius:12px; align-items:center; justify-content:center; }
    footer { width:100%; max-width:420px; margin-top:14px; text-align:center; color:#fff; font-weight:600 }
  </style>
</head>
<body>
  <div>
    <div class="card">
      <h5>Student Login</h5>
      <div class="muted">Authorized staff only — sign in with your admin credentials</div>

      <form id="adminLoginForm" action="${pageContext.request.contextPath}/StudentLogin" method="post" autocomplete="on" novalidate>
        <div class="input-field">
          <i class="material-icons prefix">person_outline</i>
          <input id="username" name="username" type="email" required maxlength="40" />
          <label for="username">Username</label>
        </div>

        <div class="input-field">
          <i class="material-icons prefix">lock</i>
          <input id="adminPassword" name="password" type="password" required minlength="6" />
          <label for="adminPassword">Password</label>
        </div>

    
        <div style="margin-top:14px">
          <button id="adminSubmitBtn" class="btn btn-custom" type="submit">
            <i class="material-icons left">admin_panel_settings</i> Login
          </button>
        </div>
      </form>

      <div class="loader-overlay" id="adminLoader">
        <div class="preloader-wrapper big active">
          <div class="spinner-layer spinner-blue-only">
            <div class="circle-clipper left"><div class="circle"></div></div>
            <div class="gap-patch"><div class="circle"></div></div>
            <div class="circle-clipper right"><div class="circle"></div></div>
          </div>
        </div>
      </div>
    </div>

    
  </div>

  <!-- Materialize JS -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>

  <script>
    document.getElementById('adminLoginForm').addEventListener('submit', function(e) {
      if (!this.username.value.trim() || !this.password.value.trim()) return;
      e.preventDefault();
      document.getElementById('adminLoader').style.display = 'flex';
      document.getElementById('adminSubmitBtn').disabled = true;
      setTimeout(() => this.submit(), 3000);
    });
  </script>
</body>
</html>
