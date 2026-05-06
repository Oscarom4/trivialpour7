<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trivial Pursuit – Résultats</title>

    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: sans-serif;
            min-height: 100vh;
            background: #080816;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 2rem;
            padding: 2rem;
            color: #fff;
            position: relative;
            overflow: hidden;
        }

        /* Confetti-like blobs */
        body::before, body::after {
            content: '';
            position: fixed;
            border-radius: 50%;
            filter: blur(70px);
            opacity: .35;
            animation: sway 7s ease-in-out infinite alternate;
        }
        body::before {
            width: 500px; height: 500px;
            background: radial-gradient(circle, #f59e0b, #db2777);
            top: -200px; left: -150px;
        }
        body::after {
            width: 400px; height: 400px;
            background: radial-gradient(circle, #7c3aed, #2563eb);
            bottom: -150px; right: -100px;
            animation-delay: -3s;
        }
        @keyframes sway { from { transform: translate(0,0); } to { transform: translate(30px,20px); } }

        .trophy {
            font-size: 5rem;
            animation: bounceIn .6s cubic-bezier(0.34,1.56,0.64,1);
        }
        @keyframes bounceIn {
            from { transform: scale(0) rotate(-15deg); opacity: 0; }
            to   { transform: scale(1) rotate(0deg);   opacity: 1; }
        }

        h1 {
            font-size: clamp(2rem, 5vw, 3.5rem);
            font-weight: 900;
            background: linear-gradient(135deg, #f59e0b, #f472b6, #a78bfa);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
        }

        .score-card {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 24px;
            padding: 2.5rem 3rem;
            text-align: center;
            backdrop-filter: blur(14px);
            min-width: 280px;
        }
        .score-card .label { color: rgba(255,255,255,0.5); font-size: .9rem; margin-bottom: .5rem; }
        .score-card .big-score {
            font-size: 5rem;
            font-weight: 900;
            background: linear-gradient(135deg, #f59e0b, #fb923c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1;
        }
        .score-card .out-of { color: rgba(255,255,255,0.4); font-size: 1rem; margin-top: .4rem; }

        .rank-msg {
            font-size: 1.3rem;
            font-weight: 600;
            text-align: center;
        }

        .stars {
            display: flex;
            gap: .3rem;
            justify-content: center;
            font-size: 1.8rem;
        }

        .actions {
            display: flex;
            flex-direction: column;
            gap: .8rem;
            width: 100%;
            max-width: 360px;
        }
        .btn {
            width: 100%;
            padding: 1rem;
            border: none;
            border-radius: 14px;
            font-family: sans-serif;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: transform .15s, filter .15s;
        }
        .btn:hover  { transform: translateY(-2px); filter: brightness(1.1); }
        .btn:active { transform: translateY(0); }

        .btn-home {
            background: linear-gradient(135deg, #7c3aed, #4f46e5);
            color: #fff;
            box-shadow: 0 8px 30px rgba(124,58,237,.4);
        }
        .btn-outline {
            background: transparent;
            border: 1.5px solid rgba(255,255,255,0.2);
            color: rgba(255,255,255,0.6);
        }
        .btn-outline:hover { border-color: rgba(255,255,255,.5); color: #fff; }

        .player-tag { color: rgba(255,255,255,0.5); font-size: .9rem; }
    </style>
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    String scoreStr  = (String) session.getAttribute("score");
    int score = (scoreStr != null) ? Integer.parseInt(scoreStr) : 0;

    // Star rating out of 3
    int stars = score >= 90 ? 3 : score >= 50 ? 2 : score >= 20 ? 1 : 0;
    String rankMsg;
    if (score >= 90)      rankMsg = "🏆 Parfait ! Tu es un génie du Trivial Pursuit !";
    else if (score >= 70) rankMsg = "🎉 Excellent ! Tu t'en sors très bien !";
    else if (score >= 50) rankMsg = "👍 Bien joué ! Continue comme ça !";
    else if (score >= 20) rankMsg = "📚 Pas mal ! Tu peux encore progresser !";
    else                  rankMsg = "😅 Reviens bientôt pour faire mieux !";

    // Clear game session (not username)
    session.removeAttribute("gameCode");
    session.removeAttribute("gameId");
    session.removeAttribute("isHost");
    session.removeAttribute("round");
    session.removeAttribute("score");
%>

<div class="trophy">🏆</div>

<h1>Résultats finaux</h1>
<p class="player-tag">Joueur : <strong><%= username != null ? username : "Invité" %></strong></p>

<div class="score-card">
    <p class="label">Votre score</p>
    <div class="big-score"><%= score %></div>
    <p class="out-of">sur 100 points (10 questions × 10 pts)</p>
</div>

<div class="stars">
    <% for (int i = 0; i < 3; i++) { %>
        <span><%= i < stars ? "⭐" : "☆" %></span>
    <% } %>
</div>

<p class="rank-msg"><%= rankMsg %></p>

<div class="actions">
    <form action="<%= request.getContextPath() %>/Serv" method="get">
        <input type="hidden" name="action" value="home">
        <button type="submit" class="btn btn-home">🏠 Retour à l'accueil</button>
    </form>
    <form action="<%= request.getContextPath() %>/Serv" method="post">
        <input type="hidden" name="action"    value="createGame">
        <input type="hidden" name="username" value="<%= username != null ? username : "" %>">
        <button type="submit" class="btn btn-outline">🔄 Rejouer</button>
    </form>
</div>

</body>
</html>
