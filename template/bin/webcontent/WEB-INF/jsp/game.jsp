<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="n7.facade.entities.Question" %>
<%@ page import="n7.facade.entities.Category" %>
<%@ page import="n7.facade.entities.Game" %>
<%@ page import="n7.facade.entities.GamePlayer" %>
<%@ page import="n7.facade.entities.User" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trivial Pursuit – En jeu</title>

    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: sans-serif;
            min-height: 100vh;
            background: #080816;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 2rem 1rem;
            gap: 1.5rem;
            color: #fff;
            position: relative;
            overflow-x: hidden;
        }

        /* Top bar */
        .topbar {
            width: 100%;
            max-width: 760px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 14px;
            padding: .75rem 1.25rem;
            backdrop-filter: blur(10px);
        }
        .topbar .brand {
            font-size: 1.1rem;
            font-weight: 900;
            background: linear-gradient(90deg, #a78bfa, #60a5fa);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .topbar .score-tag {
            font-size: .9rem;
            font-weight: 700;
            color: #f59e0b;
        }

        /* Category chip */
        .category-chip {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            padding: .35rem 1rem;
            border-radius: 999px;
            font-size: .8rem;
            font-weight: 700;
            letter-spacing: .5px;
            text-transform: uppercase;
        }

        /* Question card */
        .question-card {
            width: 100%;
            max-width: 760px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 24px;
            padding: 2rem 2.5rem;
            backdrop-filter: blur(14px);
        }
        .question-card .q-text {
            font-size: clamp(1.1rem, 2.5vw, 1.4rem);
            font-weight: 600;
            line-height: 1.5;
            color: #f1f5f9;
            margin-top: .75rem;
        }

        /* Answer options */
        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            width: 100%;
            max-width: 760px;
        }
        @media (max-width: 560px) { .options-grid { grid-template-columns: 1fr; } }

        .option-btn {
            background: rgba(255,255,255,0.05);
            border: 1.5px solid rgba(255,255,255,0.12);
            border-radius: 14px;
            padding: 1rem 1.25rem;
            color: #e2e8f0;
            font-family: sans-serif;
            font-size: .95rem;
            text-align: left;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: .75rem;
            transition: background .2s, border-color .2s, transform .15s;
        }
        .option-btn:hover:not(:disabled) {
            background: rgba(167,139,250,0.12);
            border-color: rgba(167,139,250,0.4);
            transform: translateY(-2px);
        }
        .option-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        .option-letter {
            width: 28px; height: 28px;
            border-radius: 8px;
            background: rgba(255,255,255,0.08);
            display: flex; align-items: center; justify-content: center;
            font-weight: 700;
            font-size: .8rem;
            flex-shrink: 0;
        }

        /* BOARD STYLES */
        .board-container {
            width: 100%;
            max-width: 500px;
            aspect-ratio: 1/1;
            margin: 0 auto;
            position: relative;
        }
        .board-svg {
            width: 100%;
            height: 100%;
            transform: rotate(-90deg);
        }
        .tile {
            stroke: rgba(255,255,255,0.1);
            stroke-width: 2;
        }
        .player-pawn {
            transition: all 0.6s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        .dice-roll-container {
            text-align: center;
            padding: 2rem;
            background: rgba(255,255,255,0.05);
            border-radius: 20px;
            border: 1px solid rgba(255,255,255,0.1);
            width: 100%;
            max-width: 760px;
        }
        .btn-dice {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            border: none;
            padding: 1rem 2rem;
            font-size: 1.2rem;
            font-weight: 800;
            border-radius: 12px;
            cursor: pointer;
            box-shadow: 0 0 20px rgba(245, 158, 11, 0.3);
            transition: transform 0.2s;
        }
        .btn-dice:hover { transform: scale(1.05); }

        .turn-indicator {
            font-size: 1.1rem;
            font-weight: 700;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }
        .my-turn { background: rgba(34,197,94,0.2); color: #4ade80; border: 1px solid #4ade80; }
        .others-turn { background: rgba(255,255,255,0.05); color: rgba(255,255,255,0.6); }

        /* WAITING DOTS ANIMATION */
        .waiting-dots { display: flex; gap: 4px; justify-content: center; margin-top: 1rem; }
        .waiting-dots span {
            width: 6px; height: 6px;
            background: rgba(255,255,255,0.3);
            border-radius: 50%;
            animation: bounce 1.4s infinite ease-in-out both;
        }
        .waiting-dots span:nth-child(1) { animation-delay: -0.32s; }
        .waiting-dots span:nth-child(2) { animation-delay: -0.16s; }
        @keyframes bounce {
            0%, 80%, 100% { transform: scale(0); }
            40% { transform: scale(1.0); }
        }

        /* TIMER STYLES */
        .timer-container {
            width: 100%;
            max-width: 760px;
            height: 4px;
            background: rgba(255,255,255,0.1);
            border-radius: 2px;
            margin-bottom: 1rem;
            overflow: hidden;
        }
        .timer-bar {
            height: 100%;
            background: #ef4444;
            width: 100%;
            transition: width 1s linear;
        }
        .times-up {
            position: fixed;
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(0,0,0,0.9);
            padding: 3rem;
            border-radius: 20px;
            border: 2px solid #ef4444;
            color: #ef4444;
            font-size: 2rem;
            font-weight: 900;
            z-index: 1000;
            display: none;
            text-align: center;
        }
    </style>
    <script>
        function startTimer(durationMs) {
            const bar = document.querySelector('.timer-bar');
            if (!bar) return;
            const endTime = Date.now() + durationMs;
            const interval = setInterval(() => {
                const remaining = endTime - Date.now();
                const pct = (remaining / durationMs) * 100;
                if (remaining <= 0) {
                    bar.style.width = '0%';
                    clearInterval(interval);
                    const modal = document.querySelector('.times-up');
                    if (modal) modal.style.display = 'block';
                    setTimeout(() => {
                        window.location.href = '<%= request.getContextPath() %>/Controller?action=answer&chosenIndex=-1';
                    }, 2000);
                } else {
                    bar.style.width = pct + '%';
                }
            }, 100);
        }
    </script>
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    String gameCode  = (String) session.getAttribute("gameCode");
    Game game = (Game) session.getAttribute("currentGame");
    Question currentQ = (Question) session.getAttribute("currentQuestion");

    if (username == null || gameCode == null || game == null) {
        response.sendRedirect(request.getContextPath() + "/Controller?action=home");
        return;
    }

    List<GamePlayer> players = game.getPlayers();
    int currentPlayerIndex = game.getCurrentPlayerIndex();
    GamePlayer currentPlayer = players.get(currentPlayerIndex % players.size());
    boolean isMyTurn = currentPlayer.getUser().getUsername().equals(username);

    Category cat = (currentQ != null) ? currentQ.getCategory() : null;
    String catName = (cat != null) ? cat.getName() : "Général";
    String catColor = (cat != null && cat.getColor() != null) ? cat.getColor() : "#7c3aed";
    String catEmoji = (cat != null && cat.getEmoji() != null) ? cat.getEmoji() : "❓";
    List<String> options = (currentQ != null) ? currentQ.getOptions() : null;
%>

<div class="topbar">
    <span class="brand">Trivial Pursuit</span>
    <div class="turn-indicator <%= isMyTurn ? "my-turn" : "others-turn" %>">
        <%= isMyTurn ? "✨ C'est votre tour !" : "⏳ Tour de " + currentPlayer.getUser().getUsername() %>
    </div>
    <div style="display: flex; gap: 1rem;">
        <% for (GamePlayer p : players) { %>
            <span class="score-tag" style="font-size: 0.8rem; <%= p.getUser().getUsername().equals(username) ? "text-decoration: underline;" : "" %>">
                <%= p.getUser().getUsername() %>: <%= p.getScore() %>
            </span>
        <% } %>
    </div>
</div>

<% if (currentQ != null && game.getTimerEnd() != null && isMyTurn) { 
    long remaining = game.getTimerEnd().getTime() - System.currentTimeMillis();
    if (remaining > 0) {
%>
    <div class="timer-container">
        <div class="timer-bar"></div>
    </div>
    <script>startTimer(<%= remaining %>);</script>
<% } } %>

<div class="times-up">⏰ TEMPS ÉCOULÉ !</div>

<div class="board-container">
    <svg class="board-svg" viewBox="0 0 100 100">
        <circle cx="50" cy="50" r="45" fill="none" stroke="rgba(255,255,255,0.03)" stroke-width="8" />
        <% 
           String[] colors = {"#3b82f6", "#10b981", "#f59e0b", "#ef4444", "#8b5cf6"};
           for (int i = 0; i < 24; i++) { 
               double angle = (i * 360.0 / 24.0) * Math.PI / 180.0;
               double x = 50 + 40 * Math.cos(angle);
               double y = 50 + 40 * Math.sin(angle);
               String color = colors[i % colors.length];
        %>
            <circle class="tile" cx="<%= x %>" cy="<%= y %>" r="3.5" fill="<%= color %>" />
        <% } %>
        <% 
           String[] pColors = {"#7c3aed","#2563eb","#db2777","#d97706","#16a34a","#0891b2"};
           for (int j = 0; j < players.size(); j++) {
               GamePlayer p = players.get(j);
               double pAngle = (p.getPosition() * 360.0 / 24.0) * Math.PI / 180.0;
               double px = 50 + (40 + (j % 2 == 0 ? 2 : -2)) * Math.cos(pAngle);
               double py = 50 + (40 + (j % 2 == 0 ? 2 : -2)) * Math.sin(pAngle);
        %>
            <circle class="player-pawn" cx="<%= px %>" cy="<%= py %>" r="2.2" fill="<%= pColors[j % pColors.length] %>" stroke="white" stroke-width="0.5">
                <title><%= p.getUser().getUsername() %></title>
            </circle>
        <% } %>
    </svg>
</div>

<div style="width: 100%; max-width: 760px; display: flex; flex-direction: column; gap: 1rem; align-items: center;">
    <% if (isMyTurn) { %>
        <% if (session.getAttribute("diceRolled") == null) { %>
            <div class="dice-roll-container">
                <p style="margin-bottom: 1rem; color: rgba(255,255,255,0.7);">Lancez le dé pour avancer !</p>
                <form action="<%= request.getContextPath() %>/Controller" method="post">
                    <input type="hidden" name="action" value="rollDice">
                    <button type="submit" class="btn-dice">🎲 Lancer le dé</button>
                </form>
            </div>
        <% } else if (currentQ != null) { %>
            <div class="question-card">
                <span class="category-chip" style="background:<%= catColor %>22; border:1px solid <%= catColor %>55; color:<%= catColor %>;">
                    <%= catEmoji %> <%= catName %>
                </span>
                <p class="q-text"><%= currentQ.getText() %></p>
            </div>
            <form action="<%= request.getContextPath() %>/Controller" method="post" style="width:100%;">
                <input type="hidden" name="action" value="answer">
                <div class="options-grid">
                    <% String[] letters = {"A","B","C","D"}; %>
                    <% if (options != null) { for (int i = 0; i < options.size() && i < 4; i++) { %>
                        <button type="submit" name="chosenIndex" value="<%= i %>" class="option-btn">
                            <span class="option-letter"><%= letters[i] %></span>
                            <%= options.get(i) %>
                        </button>
                    <% } } %>
                </div>
            </form>
        <% } %>
    <% } else { %>
        <div class="dice-roll-container">
            <p>Attendez votre tour... <strong><%= currentPlayer.getUser().getUsername() %></strong> joue.</p>
            <div class="waiting-dots"><span></span><span></span><span></span></div>
        </div>
    <% } %>
</div>

<% if (!isMyTurn) { %>
    <meta http-equiv="refresh" content="3;url=<%= request.getContextPath() %>/Controller?action=getGameState">
<% } %>

</body>
</html>
