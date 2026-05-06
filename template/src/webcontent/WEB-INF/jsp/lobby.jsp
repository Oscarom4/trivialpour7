<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="n7.facade.entities.GamePlayer" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trivial Pursuit – Salon d'attente</title>

    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: sans-serif;
            min-height: 100vh;
            background: #0a0a1a;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 2rem;
            padding: 2rem;
            position: relative;
            overflow-x: hidden;
            overflow-y: auto;
        }
        body::before {
            content: '';
            position: fixed;
            width: 700px; height: 700px;
            background: radial-gradient(circle, #1d4ed8 0%, transparent 70%);
            top: -300px; left: 50%;
            transform: translateX(-50%);
            border-radius: 50%;
            filter: blur(60px);
            opacity: .4;
            animation: pulse-bg 6s ease-in-out infinite alternate;
        }
        @keyframes pulse-bg { from { opacity: .3; } to { opacity: .5; } }

        h1 {
            font-size: clamp(2rem, 5vw, 3.5rem);
            font-weight: 900;
            background: linear-gradient(135deg, #60a5fa, #a78bfa);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .code-badge {
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 16px;
            padding: 1.5rem 2.5rem;
            text-align: center;
            backdrop-filter: blur(10px);
        }
        .code-badge p { color: rgba(255,255,255,0.5); font-size: .9rem; margin-bottom: .5rem; }
        .code-badge .code {
            font-size: 3rem;
            font-weight: 900;
            letter-spacing: 8px;
            color: #f59e0b;
            text-shadow: 0 0 30px rgba(245,158,11,.6);
        }
        .code-badge small { color: rgba(255,255,255,0.4); font-size: .8rem; }

        .players-container {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 1.5rem 2rem;
            width: 100%;
            max-width: 480px;
            backdrop-filter: blur(10px);
        }
        .players-container h2 {
            color: rgba(255,255,255,0.7);
            font-size: 1rem;
            font-weight: 600;
            margin-bottom: 1rem;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .player-list { list-style: none; display: flex; flex-direction: column; gap: .6rem; }
        .player-item {
            display: flex;
            align-items: center;
            gap: .8rem;
            padding: .6rem 1rem;
            background: rgba(255,255,255,0.04);
            border-radius: 10px;
            color: #fff;
            font-size: .95rem;
        }
        .player-avatar {
            width: 34px; height: 34px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-weight: 700;
            font-size: .9rem;
            flex-shrink: 0;
        }
        .player-host-badge {
            margin-left: auto;
            background: rgba(245,158,11,0.2);
            border: 1px solid rgba(245,158,11,0.4);
            border-radius: 6px;
            padding: 2px 8px;
            font-size: .7rem;
            color: #f59e0b;
            font-weight: 700;
        }

        /* Me in the players list */
        .player-me { color: #a78bfa; }

        .waiting-dots {
            display: flex;
            gap: 6px;
            align-items: center;
            color: rgba(255,255,255,0.4);
            font-size: .9rem;
        }
        .waiting-dots span {
            width: 8px; height: 8px;
            background: rgba(255,255,255,0.3);
            border-radius: 50%;
            animation: blink 1.5s infinite;
        }
        .waiting-dots span:nth-child(2) { animation-delay: .3s; }
        .waiting-dots span:nth-child(3) { animation-delay: .6s; }
        @keyframes blink { 0%,80%,100% { opacity:.2; } 40% { opacity:1; } }

        .btn-start {
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: #fff;
            border: none;
            border-radius: 14px;
            padding: 1rem 3rem;
            font-family: sans-serif;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 30px rgba(34,197,94,0.4);
            transition: transform .15s, filter .15s;
        }
        .btn-start:hover { transform: translateY(-3px); filter: brightness(1.1); }
        .btn-start:active { transform: translateY(0); }

        .btn-leave {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 10px;
            padding: .55rem 1.5rem;
            color: rgba(255,255,255,0.5);
            font-family: sans-serif;
            font-size: .9rem;
            cursor: pointer;
            transition: color .15s, border-color .15s;
        }
        .btn-leave:hover { color: #fff; border-color: rgba(255,255,255,0.5); }

        .auto-refresh { color: rgba(255,255,255,0.25); font-size: .75rem; }
    </style>
    <%-- Auto-refresh every 5 s for everyone in the lobby --%>
    <meta http-equiv="refresh" content="5;url=<%= request.getContextPath() %>/Controller?action=lobby">
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    String gameCode  = (String) session.getAttribute("gameCode");
    String gameId    = (String) session.getAttribute("gameId");
    boolean host     = "true".equals(session.getAttribute("isHost"));
    java.util.List<n7.facade.entities.GamePlayer> players = (java.util.List<n7.facade.entities.GamePlayer>) request.getAttribute("players");

    if (username == null || gameCode == null) {
        response.sendRedirect(request.getContextPath() + "/Controller?action=home");
        return;
    }

    // Avatar colours
    String[] avatarColors = { "#7c3aed","#2563eb","#db2777","#d97706","#16a34a","#0891b2" };
%>

<h1>🎮 Salon d'attente</h1>

<div class="code-badge">
    <p>Code de la partie</p>
    <div class="code"><%= gameCode %></div>
    <small>Partagez ce code à vos amis !</small>
</div>

<div class="players-container">
    <h2>👥 Joueurs connectés</h2>
    
    <% if (players != null) { 
        boolean isFinished = false;
        String winner = null;
        for (n7.facade.entities.GamePlayer p : players) {
            if (p.getScore() >= 100) {
                isFinished = true;
                winner = p.getUser().getUsername();
            }
        }
        if (isFinished) {
    %>
        <div style="background: rgba(34,197,94,0.2); border: 1px solid #22c55e; padding: 1rem; border-radius: 12px; color: #4ade80; text-align: center; margin-bottom: 1rem;">
            🎉 La partie est terminée ! Le gagnant est <strong><%= winner %></strong> ! 🎉
        </div>
    <%  }
    } %>
    
    <ul class="player-list">
        <% if (players != null) { %>
            <% for (n7.facade.entities.GamePlayer p : players) { 
                String pName = p.getUser().getUsername();
                int colorIdx = Math.abs(pName.hashCode()) % avatarColors.length;
                boolean isMe = pName.equals(username);
            %>
            <li class="player-item">
                <div class="player-avatar" style="background:<%= avatarColors[colorIdx] %>22; border: 2px solid <%= avatarColors[colorIdx] %>; color:<%= avatarColors[colorIdx] %>;">
                    <%= pName.charAt(0) %>
                </div>
                <span class="<%= isMe ? "player-me" : "" %>">
                    <%= pName %> <%= isMe ? "(vous)" : "" %>
                </span>
                <% if (p.isHost()) { %><span class="player-host-badge">HOST</span><% } %>
            </li>
            <% } %>
        <% } %>
    </ul>
    <% if (!host) { %>
    <div class="waiting-dots" style="margin-top:1rem;">
        En attente que l'hôte démarre&nbsp;<span></span><span></span><span></span>
    </div>
    <% } %>
</div>

<% if (host) { %>
<form action="<%= request.getContextPath() %>/Controller" method="post">
    <input type="hidden" name="action" value="startGame">
    <button type="submit" class="btn-start">▶ Démarrer la partie</button>
</form>
<% } %>

<form action="<%= request.getContextPath() %>/Controller" method="get" style="margin-top:.5rem;">
    <input type="hidden" name="action" value="home">
    <button type="submit" class="btn-leave">← Quitter le salon</button>
</form>

<% if (!host) { %>
<p class="auto-refresh">Actualisation automatique toutes les 5 secondes…</p>
<% } %>

</body>
</html>
