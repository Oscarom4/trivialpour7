package n7.facade.services;

import n7.facade.entities.Game;
import n7.facade.entities.GamePlayer;
import n7.facade.entities.GameStatus;
import n7.facade.entities.User;
import n7.facade.repositories.GamePlayerRepository;
import n7.facade.repositories.GameRepository;
import n7.facade.repositories.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Random;

@Service
public class GameService {

    private final Random random = new Random();

    @Autowired
    private GameRepository gameRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private GamePlayerRepository gamePlayerRepository;

    public List<Game> getAllGames() {
        return gameRepository.findAll();
    }

    public Game getGameById(Long id) {
        return gameRepository.findById(id).orElse(null);
    }

    public Game getGameByCode(String code) {
        return gameRepository.findByCode(code);
    }

    public Game createGame() {
        Game game = new Game();
        long code = 100000L + (long)(random.nextDouble() * 900000L);
        game.setCode(String.valueOf(code));
        game.setStatus(GameStatus.WAITING);
        game.setStartedAt(new Date());
        return gameRepository.save(game);
    }

    public Game joinGame(String code, String username, boolean isHost) {
        Game game = gameRepository.findByCode(code);
        if (game == null) return null;

        User user = userRepository.findByUsername(username);
        if (user == null) {
            user = new User();
            user.setUsername(username);
            user.setCreatedAt(new Date());
            user = userRepository.save(user);
        }

        GamePlayer player = gamePlayerRepository.findByGameIdAndUserId(game.getId(), user.getId());
        if (player == null) {
            System.out.println("[BACKEND] Creating new player " + username + " for game " + code);
            player = new GamePlayer();
            player.setGame(game);
            player.setUser(user);
            player.setHost(isHost);
            player.setScore(0);
            gamePlayerRepository.save(player);
        } else {
            System.out.println("[BACKEND] Player " + username + " already in game " + code);
        }

        return game;
    }

    public List<GamePlayer> getPlayers(Long gameId) {
        return gamePlayerRepository.findByGameId(gameId);
    }

    public Game updateGameStatus(Long id, GameStatus status) {
        Game game = gameRepository.findById(id).orElse(null);
        if (game != null) {
            game.setStatus(status);
            return gameRepository.save(game);
        }
        return null;
    }

    public void movePlayer(Long gameId, String username, int newPosition) {
        Game game = gameRepository.findById(gameId).orElse(null);
        if (game != null) {
            for (GamePlayer p : game.getPlayers()) {
                if (p.getUser().getUsername().equals(username)) {
                    p.setPosition(newPosition);
                    gamePlayerRepository.save(p);
                    break;
                }
            }
            // Démarrer le timer (30 secondes)
            game.setTimerEnd(new Date(System.currentTimeMillis() + 30000));
            gameRepository.save(game);
        }
    }

    public Game nextTurn(Long gameId) {
        Game game = gameRepository.findById(gameId).orElse(null);
        if (game != null) {
            game.setCurrentPlayerIndex(game.getCurrentPlayerIndex() + 1);
            return gameRepository.save(game);
        }
        return null;
    }

    public void updateScore(Long gameId, String username, int increment) {
        Game game = gameRepository.findById(gameId).orElse(null);
        if (game != null) {
            for (GamePlayer p : game.getPlayers()) {
                if (p.getUser().getUsername().equals(username)) {
                    p.setScore(p.getScore() + increment);
                    gamePlayerRepository.save(p);
                    break;
                }
            }
        }
    }
}