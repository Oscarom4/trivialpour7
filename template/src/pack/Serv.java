package pack;

import java.io.IOException;
import java.util.Date;
import java.util.List;
import n7.facade.entities.GamePlayer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.jboss.resteasy.client.jaxrs.ResteasyClient;
import org.jboss.resteasy.client.jaxrs.ResteasyClientBuilder;
import org.jboss.resteasy.client.jaxrs.ResteasyWebTarget;

import n7.facade.entities.Game;
import n7.facade.entities.Question;

@WebServlet("/Controller")
public class Serv extends HttpServlet {

    private GameFacadeProxy gameProxy;
    private QuestionFacadeProxy questionProxy;

    @Override
    public void init() throws ServletException {
        ResteasyClient client = new ResteasyClientBuilder().build();
        
        // URL du Backend (adaptée au nom de l'artefact Maven)
        ResteasyWebTarget target = client.target("http://localhost:8080/facade-0.0.1-SNAPSHOT");
        
        this.gameProxy = target.proxy(GameFacadeProxy.class);
        this.questionProxy = target.proxy(QuestionFacadeProxy.class);
    }
 
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("lobby".equals(action)) {
            String gameId = (String) request.getSession().getAttribute("gameId");
            if (gameId != null) {
                List<GamePlayer> players = gameProxy.getPlayers(Long.parseLong(gameId));
                System.out.println("[LOBBY] Players found for game " + gameId + ": " + (players != null ? players.size() : 0));
                request.setAttribute("players", players);
                
                // Vérifier si la partie a démarré
                Game g = gameProxy.getGameById(Long.parseLong(gameId));
                if (g != null && g.getStatus() == n7.facade.entities.GameStatus.IN_PROGRESS) {
                    request.getSession().setAttribute("currentGame", g);
                    // Récupérer la première question
                    Question q = questionProxy.getRandomQuestion(null);
                    request.getSession().setAttribute("currentQuestion", q);
                    request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
                    return;
                }
            }
            request.getRequestDispatcher("/WEB-INF/jsp/lobby.jsp").forward(request, response);
        } else if ("getGameState".equals(action)) {
            String gameId = (String) request.getSession().getAttribute("gameId");
            if (gameId != null) {
                Game g = gameProxy.getGameById(Long.parseLong(gameId));
                request.getSession().setAttribute("currentGame", g);
                
                if (g != null && g.getStatus() == n7.facade.entities.GameStatus.FINISHED) {
                    List<GamePlayer> players = gameProxy.getPlayers(g.getId());
                    request.setAttribute("players", players);
                    request.getRequestDispatcher("/WEB-INF/jsp/lobby.jsp").forward(request, response);
                    return;
                }
                
                request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
            }
        } else {
            request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println("[SERV] doPost called with action: " + action);
        
        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            username = request.getParameter("username");
        }

        if ("createGame".equals(action)) {
            Game newGame = gameProxy.createGame();
            Game g = gameProxy.joinGame(newGame.getCode(), username, true);

            request.getSession().setAttribute("username", username);
            request.getSession().setAttribute("gameCode", g.getCode());
            request.getSession().setAttribute("gameId", String.valueOf(g.getId()));
            request.getSession().setAttribute("isHost", "true");
            request.getSession().setAttribute("score", "0");
            request.getSession().setAttribute("round", "1");

            List<GamePlayer> players = gameProxy.getPlayers(g.getId());
            request.setAttribute("players", players);
            request.getRequestDispatcher("/WEB-INF/jsp/lobby.jsp").forward(request, response);

        } else if ("joinGame".equals(action)) {
            String code = request.getParameter("code");
            Game g = gameProxy.joinGame(code, username, false);
            
            if (g != null) {
                request.getSession().setAttribute("username", username);
                request.getSession().setAttribute("gameCode", g.getCode());
                request.getSession().setAttribute("gameId", String.valueOf(g.getId()));
                request.getSession().setAttribute("isHost", "false");
                request.getSession().setAttribute("score", "0");
                request.getSession().setAttribute("round", "1");
                
                List<GamePlayer> players = gameProxy.getPlayers(g.getId());
                request.setAttribute("players", players);
                
                request.getRequestDispatcher("/WEB-INF/jsp/lobby.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Partie non trouvée.");
                request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
            }
        } else if ("startGame".equals(action)) {
            String gameId = (String) request.getSession().getAttribute("gameId");
            System.out.println("Starting game ID: " + gameId);
            
            if (gameId == null) {
                System.out.println("[ERROR] Session lost or gameId missing. Redirecting to home.");
                response.sendRedirect(request.getContextPath() + "/Controller?action=home");
                return;
            }
            
            gameProxy.updateGameStatus(Long.parseLong(gameId), n7.facade.entities.GameStatus.IN_PROGRESS);
            
            // Récupérer l'état de la partie
            Game g = gameProxy.getGameById(Long.parseLong(gameId));
            request.getSession().setAttribute("currentGame", g);
            
            // Récupérer la première question
            Question q = questionProxy.getRandomQuestion(null);
            System.out.println("Retrieved question: " + (q != null ? q.getText() : "NULL"));
            
            if (q == null) {
                System.out.println("Error: No questions found in database!");
            }
            
            request.getSession().setAttribute("currentQuestion", q);
            request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
            
        } else if ("rollDice".equals(action)) {
            Game g = (Game) request.getSession().getAttribute("currentGame");
            
            if (request.getSession().getAttribute("diceRolled") != null) {
                request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
                return;
            }
            
            int die = (int)(Math.random() * 6) + 1;
            List<GamePlayer> players = g.getPlayers();
            GamePlayer cp = players.get(g.getCurrentPlayerIndex() % players.size());
            
            int newPos = (cp.getPosition() + die) % 24;
            
            // Appeler le Backend pour sauver la position
            gameProxy.movePlayer(g.getId(), username, newPos);
            
            // Mettre à jour l'objet local pour que la vue s'actualise immédiatement
            cp.setPosition(newPos);
            g.setTimerEnd(new java.util.Date(System.currentTimeMillis() + 30000));
            
            // Déterminer la catégorie (index 1 à 5)
            Long catId = (long) (newPos % 5) + 1; 
            Question q = questionProxy.getRandomQuestion(catId);
            
            request.getSession().setAttribute("currentQuestion", q);
            request.getSession().setAttribute("diceRolled", "true");
            request.getSession().setAttribute("currentGame", g);
            
            request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);

        } else if ("answer".equals(action)) {
            String chosenIndex = request.getParameter("chosenIndex");
            Question currentQ = (Question) request.getSession().getAttribute("currentQuestion");
            Game g = (Game) request.getSession().getAttribute("currentGame");
            
            int score = Integer.parseInt((String) request.getSession().getAttribute("score"));
            
            // Si la question n'est plus en session, c'est un double-clic (déjà répondu)
            if (currentQ == null) {
                request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
                return;
            }
            
            // Si chosenIndex == -1, c'est que le temps est écoulé
            if (!"-1".equals(chosenIndex) && currentQ != null) {
                boolean isCorrect = chosenIndex.equals(String.valueOf(currentQ.getCorrectOptionIndex()));
                if (isCorrect) {
                    score += 10;
                    gameProxy.updateScore(g.getId(), username, 10);
                }
                request.setAttribute("lastAnswerCorrect", isCorrect);
            } else {
                request.setAttribute("lastAnswerCorrect", false);
            }
            
            Game updatedGame;
            if (score >= 100) {
                updatedGame = gameProxy.updateGameStatus(g.getId(), n7.facade.entities.GameStatus.FINISHED);
            } else {
                // Passer au joueur suivant sur le Backend
                updatedGame = gameProxy.nextTurn(g.getId());
            }
            
            request.getSession().setAttribute("score", String.valueOf(score));
            request.getSession().setAttribute("currentGame", updatedGame);
            request.getSession().removeAttribute("diceRolled");
            request.getSession().removeAttribute("currentQuestion");
            
            if (score >= 100) {
                List<GamePlayer> players = gameProxy.getPlayers(updatedGame.getId());
                request.setAttribute("players", players);
                request.getRequestDispatcher("/WEB-INF/jsp/lobby.jsp").forward(request, response);
                return;
            }
            
            request.getRequestDispatcher("/WEB-INF/jsp/game.jsp").forward(request, response);
        }
    }
}