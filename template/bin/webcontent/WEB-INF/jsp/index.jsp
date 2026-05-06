<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trivial Pursuit – Accueil</title>

    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: sans-serif;
            min-height: 100vh;
            background: #0a0a1a;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        /* Animated background blobs */
        body::before, body::after {
            content: '';
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.35;
            animation: float 8s ease-in-out infinite alternate;
        }
        body::before {
            width: 600px; height: 600px;
            background: radial-gradient(circle, #7c3aed, #2563eb);
            top: -200px; left: -200px;
        }
        body::after {
            width: 500px; height: 500px;
            background: radial-gradient(circle, #db2777, #f59e0b);
            bottom: -150px; right: -150px;
            animation-delay: -4s;
        }
        @keyframes float {
            from { transform: translate(0, 0) scale(1); }
            to   { transform: translate(40px, 30px) scale(1.08); }
        }

        .container {
            position: relative;
            z-index: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 2rem;
            width: 100%;
            max-width: 960px;
            padding: 2rem;
        }

        /* Logo / Title */
        .logo h1 {
            font-size: clamp(2.5rem, 6vw, 4.5rem);
            font-weight: 900;
            letter-spacing: -2px;
            background: linear-gradient(135deg, #a78bfa, #60a5fa, #f472b6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
            filter: drop-shadow(0 0 30px rgba(167,139,250,0.4));
        }
        .logo p {
            text-align: center;
            color: rgba(255,255,255,0.5);
            font-size: 1.1rem;
            margin-top: 0.4rem;
            font-weight: 300;
            letter-spacing: 1px;
        }

        /* Pie decoration */
        .pie-deco {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: 0.5rem;
        }
        .pie-slice {
            width: 18px; height: 18px;
            border-radius: 50%;
            animation: pulse-dot 2s ease-in-out infinite;
        }
        .pie-slice:nth-child(1) { background: #f59e0b; animation-delay: 0s; }
        .pie-slice:nth-child(2) { background: #fb923c; animation-delay: .2s; }
        .pie-slice:nth-child(3) { background: #f472b6; animation-delay: .4s; }
        .pie-slice:nth-child(4) { background: #a78bfa; animation-delay: .6s; }
        .pie-slice:nth-child(5) { background: #34d399; animation-delay: .8s; }
        .pie-slice:nth-child(6) { background: #60a5fa; animation-delay: 1s; }
        @keyframes pulse-dot {
            0%,100% { transform: scale(1); }
            50%      { transform: scale(1.35); }
        }

        /* Cards row */
        .cards {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
            width: 100%;
        }
        @media (max-width: 600px) { .cards { grid-template-columns: 1fr; } }

        .card {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 2rem;
            backdrop-filter: blur(12px);
            transition: transform .25s, box-shadow .25s;
        }
        .card:hover { transform: translateY(-4px); box-shadow: 0 20px 60px rgba(0,0,0,0.4); }

        .card h2 {
            font-size: 1.3rem;
            font-weight: 700;
            color: #fff;
            margin-bottom: 1.2rem;
            display: flex;
            align-items: center;
            gap: .5rem;
        }
        .card h2 .icon { font-size: 1.4rem; }

        /* Inputs */
        .field { display: flex; flex-direction: column; gap: .4rem; margin-bottom: 1rem; }
        .field label { color: rgba(255,255,255,0.6); font-size: .85rem; font-weight: 600; letter-spacing: .5px; }
        .field input {
            background: rgba(255,255,255,0.07);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 10px;
            padding: .75rem 1rem;
            color: #fff;
            font-family: sans-serif;
            font-size: .95rem;
            outline: none;
            transition: border-color .2s, background .2s;
        }
        .field input::placeholder { color: rgba(255,255,255,0.3); }
        .field input:focus {
            border-color: rgba(167,139,250,0.7);
            background: rgba(167,139,250,0.08);
        }

        /* Buttons */
        .btn {
            width: 100%;
            padding: .85rem 1.5rem;
            border: none;
            border-radius: 12px;
            font-family: sans-serif;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            letter-spacing: .5px;
            transition: transform .15s, box-shadow .15s, filter .15s;
        }
        .btn:hover { transform: translateY(-2px); filter: brightness(1.1); }
        .btn:active { transform: translateY(0); }

        .btn-create {
            background: linear-gradient(135deg, #7c3aed, #4f46e5);
            color: #fff;
            box-shadow: 0 8px 30px rgba(124,58,237,0.4);
        }
        .btn-join {
            background: linear-gradient(135deg, #db2777, #f59e0b);
            color: #fff;
            box-shadow: 0 8px 30px rgba(219,39,119,0.4);
        }

        /* Error */
        .error-banner {
            background: rgba(239,68,68,0.15);
            border: 1px solid rgba(239,68,68,0.4);
            border-radius: 12px;
            padding: .75rem 1.2rem;
            color: #fca5a5;
            font-size: .9rem;
            width: 100%;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="logo">
        <h1>Trivial Pursuit</h1>
        <p>Le jeu de questions ultime — jouez entre amis !</p>
        <div class="pie-deco">
            <div class="pie-slice"></div>
            <div class="pie-slice"></div>
            <div class="pie-slice"></div>
            <div class="pie-slice"></div>
            <div class="pie-slice"></div>
            <div class="pie-slice"></div>
        </div>
    </div>

    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
    <div class="error-banner">⚠️ <%= error %></div>
    <% } %>

    <div class="cards">
        <!-- Create Game -->
        <div class="card">
            <h2><span class="icon">🎲</span> Créer une partie</h2>
            <form action="<%= request.getContextPath() %>/Controller" method="post">
                <input type="hidden" name="action" value="createGame">
                <div class="field">
                    <label for="usernameCreate">Votre pseudo</label>
                    <input type="text" id="usernameCreate" name="username" placeholder="ex: Alice" maxlength="30" required>
                </div>
                <button type="submit" class="btn btn-create">✨ Créer &amp; héberger</button>
            </form>
        </div>

        <!-- Join Game -->
        <div class="card">
            <h2><span class="icon">🔗</span> Rejoindre une partie</h2>
            <form action="<%= request.getContextPath() %>/Controller" method="post">
                <input type="hidden" name="action" value="joinGame">
                <div class="field">
                    <label for="usernameJoin">Votre pseudo</label>
                    <input type="text" id="usernameJoin" name="username" placeholder="ex: Bob" maxlength="30" required>
                </div>
                <div class="field">
                    <label for="code">Code de la partie</label>
                    <input type="text" id="code" name="code" placeholder="ex: 482910" maxlength="10" required>
                </div>
                <button type="submit" class="btn btn-join">🚀 Rejoindre</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>
