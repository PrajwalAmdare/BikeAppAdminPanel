<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>My Bikes</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <style>
    :root{
      --primary:#1c37d9;          /* blue */
      --primary-600:#1530c7;
      --primary-100:#e9edff;
      --text:#121826;
      --muted:#6b7280;
      --border:#e5e7eb;
      --card:#ffffff;
      --shadow:0 10px 30px rgba(0,0,0,0.08);
    }
    body{
      margin:0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background:#f6f7fa;
      color:var(--text);
    }
    .page-wrap{
      max-width:1100px;
      margin:90px auto 40px;
      padding:0 16px;
    }

    .toggle-card{
      background:var(--card);
      border:1px solid var(--border);
      border-radius:16px;
      box-shadow:var(--shadow);
      padding:22px 22px 26px;
    }
    .toggle-title{
      margin:0 0 16px 0;
      font-weight:800;
      font-size:1.35rem;
      color:var(--text);
      letter-spacing:.2px;
    }

    /* Enhanced Toggle */
    .toggle-wrap{
      display:flex;
      align-items:center;
      gap:12px;
      flex-wrap:wrap;
    }
    .toggle-group{
      position:relative;
      display:inline-grid;
      grid-auto-flow:column;
      grid-auto-columns:1fr;
      width:320px;                 /* fixed pill width for clean animation */
      background:var(--primary-100);
      border:1px solid var(--border);
      border-radius:999px;
      padding:4px;
      box-shadow: inset 0 1px 0 rgba(255,255,255,.7);
    }
    .toggle-indicator{
      position:absolute;
      top:4px;
      bottom:4px;
      width:calc(50% - 4px);
      background:var(--primary);
      border-radius:999px;
      transition: transform .28s cubic-bezier(.22,.61,.36,1);
      box-shadow:0 6px 14px rgba(28,55,217,.25), inset 0 0 0 1px rgba(255,255,255,.25);
      pointer-events:none;
    }
    .indicator-left{ transform: translateX(4px); }
    .indicator-right{ transform: translateX(calc(100% + 4px)); }

    .toggle-btn{
      position:relative;
      z-index:1;
      appearance:none;
      background:transparent;
      border:0;
      padding:10px 18px;
      font-weight:700;
      letter-spacing:.2px;
      color:var(--primary);
      cursor:pointer;
      border-radius:999px;
      transition: color .2s ease;
      text-transform:uppercase;
    }
    .toggle-btn[aria-selected="true"]{
      color:#fff;
    }
    .toggle-btn:focus-visible{
      outline:2px solid var(--primary);
      outline-offset:2px;
      border-radius:10px;
    }

    .content-card{
      margin-top:20px;
      background:#fff;
      border:1px solid var(--border);
      border-radius:16px;
      padding:60px 16px;
      min-height:260px;
      display:flex;
      align-items:center;
      justify-content:center;
      text-align:center;
      box-shadow:var(--shadow);
    }
    .empty-state{
      color:var(--muted);
      font-size:1.07rem;
      font-weight:700;
      letter-spacing:.25px;
    }

    /* Optional subtle labels */
    .toggle-label{
      font-size:.92rem;
      color:var(--muted);
      font-weight:600;
    }

    /* Responsive */
    @media (max-width:480px){
      .toggle-group{ width:100%; }
    }
  </style>
</head>
<body>


  <div class="page-wrap">
    <div class="toggle-card">
      <h2 class="toggle-title">My Bikes</h2>

      <div class="toggle-wrap" role="tablist" aria-label="Buy or Sell">
        <span class="toggle-label">Mode</span>
        <div class="toggle-group">
          <div class="toggle-indicator indicator-left" id="toggleIndicator"></div>
          <button class="toggle-btn" id="btnBuy" type="button" aria-selected="true" aria-controls="panelBuy">Buy</button>
          <button class="toggle-btn" id="btnSell" type="button" aria-selected="false" aria-controls="panelSell">Sell</button>
        </div>
      </div>

      <div class="content-card" id="contentCard" role="region" aria-live="polite">
        <div class="empty-state" id="emptyStateText">No record found</div>
      </div>
    </div>
  </div>

  <script>
    const btnBuy = document.getElementById('btnBuy');
    const btnSell = document.getElementById('btnSell');
    const indicator = document.getElementById('toggleIndicator');
    const emptyStateText = document.getElementById('emptyStateText');

    function setActive(mode){
      if(mode === 'buy'){
        btnBuy.setAttribute('aria-selected','true');
        btnSell.setAttribute('aria-selected','false');
        indicator.classList.remove('indicator-right');
        indicator.classList.add('indicator-left');
        emptyStateText.textContent = 'No record found';
      }else{
        btnSell.setAttribute('aria-selected','true');
        btnBuy.setAttribute('aria-selected','false');
        indicator.classList.remove('indicator-left');
        indicator.classList.add('indicator-right');
        emptyStateText.textContent = 'No record found';
      }
    }

    btnBuy.addEventListener('click', ()=> setActive('buy'));
    btnSell.addEventListener('click', ()=> setActive('sell'));

    // Initialize
    setActive('buy');
  </script>

</body>
</html>
