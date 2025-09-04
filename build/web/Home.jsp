<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Home- Bahria Central Library — Welcome</title>

  <!-- Material Icons -->
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

  <style>
    :root{
      --brand:#0b4f83;
      --muted:#7b8a93;
    }
    html,body{height:100%;margin:0;font-family:system-ui,Segoe UI,Roboto,Arial;color:#fff}
    body{min-height:100vh;display:flex;flex-direction:column;overflow:hidden;}

    /* Background */
    .slideshow-wrap {
      position:fixed;
      inset:0;
      z-index:0;
      pointer-events:none;
      overflow:hidden;
    }
    .slide {
      position:absolute;
      inset:0;
      background-size:cover;
      background-position:center center;
      background-repeat:no-repeat;
      opacity:1;
      filter: brightness(0.55);
    }

    /* Header */
    header{
      z-index:5;
      position:relative;
      padding:18px 28px;
      display:flex;
      justify-content:space-between;
      align-items:center;
      background: linear-gradient(90deg, rgba(0,0,0,0.16), rgba(0,0,0,0.08));
    }
    .brand { display:flex; align-items:center; gap:12px; font-weight:700; color:#fff; text-decoration:none; }
    .brand img { height:36px; border-radius:6px; display:inline-block; }
    nav { display:flex; gap:12px; align-items:center; z-index:5; }
    nav a { color:rgba(255,255,255,0.95); text-decoration:none; font-weight:600; padding:6px 10px; border-radius:6px; }

    /* keep header items aligned nicely */
    .nav-right { display:flex; align-items:center; gap:12px; }

    /* Create Account button style (small & official) */
    .create-account-btn{
      background: var(--brand);
      color: #fff;
      border: none;
      padding: 8px 14px;
      border-radius: 8px;
      font-weight: 600;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 6px 16px rgba(11,79,131,0.18);
      text-decoration: none;
      font-size: 0.95rem;
    }
    .create-account-btn:hover { background: #093c64; }

    /* Main hero (moved up) */
    main {
      z-index:5;
      flex:1 0 auto;
      display:flex;
      align-items:flex-start;   /* push hero towards top */
      justify-content:center;
      padding:70px 20px 40px;   /* top padding controls vertical position */
    }
    .hero {
      width:100%;
      max-width:920px;
      text-align:center;
      background: rgba(0,0,0,0.24);
      border-radius:12px;
      padding:36px 28px;
      backdrop-filter: blur(4px);
      box-shadow: 0 18px 50px rgba(2,6,23,0.6);
    }
    .hero h1 { margin:0 0 12px; font-size:2.1rem; line-height:1.05; color:#fff; font-weight:700; }
    .cta { display:flex; gap:14px; justify-content:center; flex-wrap:wrap; margin-top:20px; }
    .btn { display:inline-flex; align-items:center; gap:10px; padding:12px 22px; border-radius:10px; border:0; cursor:pointer; font-weight:700; color:#fff; text-decoration:none; box-shadow:0 8px 20px rgba(0,0,0,0.25); }
    .btn.blue { background: var(--brand); }
    .btn.grey { background: #37474f; }

    /* Footer */
    footer { z-index:5; padding:14px 20px; text-align:center; background: rgba(255,255,255,0.96); color:#0b2b3a; font-weight:600; }

    @media (max-width:720px){
      .hero { padding:20px; }
      .hero h1 { font-size:1.45rem; }
      nav{display:none}
    }
  </style>
</head>
<body>

  <!-- Static Background -->
  <div class="slideshow-wrap" aria-hidden="true">
    <div class="slide"
         style="background-image:url('https://library.nust.edu.pk/wp-content/uploads/2020/05/IMG_7057-EDIT.jpg');"></div>
  </div>

  <!-- Header -->
  <header>
    <a class="brand" href="${pageContext.request.contextPath}/">
      <img src="${pageContext.request.contextPath}/assets/logo.png" alt="Bahria Library" onerror="this.style.display='none'">
      Bahria Central Library
    </a>

    <nav>
      <a href="${pageContext.request.contextPath}/insert.jsp">About</a>
      <a href="${pageContext.request.contextPath}/src/java/com/user/AllBooks.java">Services</a>
      <a href="${pageContext.request.contextPath}/contact">Contact</a>

      <div class="nav-right">
        <!-- Create Account button added in header (opens signup page) -->
        <form action="${pageContext.request.contextPath}/Signup.jsp" method="get" style="margin:0">
          <button type="submit" class="create-account-btn" title="Create Account">
            <span class="material-icons" aria-hidden="true" style="font-size:18px;">person_add</span>
            Create Account
          </button>
        </form>
      </div>
    </nav>
  </header>

  <!-- Hero -->
  <main>
    <div class="hero" role="main" aria-labelledby="welcome-title">
      <h1 id="welcome-title">Welcome to Bahria University Library</h1>
      <div class="cta" role="navigation" aria-label="Primary actions">
        <form action="${pageContext.request.contextPath}/StudentLogin.jsp" method="get" style="margin:0">
          <button type="submit" class="btn blue" title="Student login">
            <span class="material-icons" aria-hidden="true">school</span>
            Student Login
          </button>
        </form>

        <form action="${pageContext.request.contextPath}/AdminLogin.jsp" method="get" style="margin:0">
          <button type="submit" class="btn grey" title="Admin login">
            <span class="material-icons" aria-hidden="true">admin_panel_settings</span>
            Admin Login
          </button>
        </form>
      </div>
    </div>
  </main>

  <!-- Footer -->
  <footer>
    © 2025 Bahria University Library — All rights reserved
  </footer>
</body>
</html>
