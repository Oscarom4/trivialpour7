package n7.facade.facades;

import n7.facade.entities.Game;
import n7.facade.entities.GamePlayer;
import n7.facade.entities.GameStatus;
import n7.facade.services.GameService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/games")
public class GameFacade {

    @Autowired
    private GameService gameService;

    @GetMapping
    public List<Game> getAllGames() {
        return gameService.getAllGames();
    }

    @GetMapping("/{id}")
    public Game getGameById(@PathVariable Long id) {
        return gameService.getGameById(id);
    }

    @GetMapping("/code/{code}")
    public Game getGameByCode(@PathVariable String code) {
        return gameService.getGameByCode(code);
    }

    @PostMapping
    public Game createGame() {
        return gameService.createGame();
    }

    @PostMapping("/{code}/join")
    public Game joinGame(@PathVariable String code, @RequestParam String username, @RequestParam(defaultValue = "false") boolean isHost) {
        return gameService.joinGame(code, username, isHost);
    }

    @GetMapping("/{id}/players")
    public List<GamePlayer> getPlayers(@PathVariable Long id) {
        return gameService.getPlayers(id);
    }

    @PostMapping("/{id}/status")
    public Game updateGameStatus(@PathVariable Long id, @RequestParam GameStatus status) {
        return gameService.updateGameStatus(id, status);
    }

    @PostMapping("/{id}/move")
    public void movePlayer(@PathVariable Long id, @RequestParam String username, @RequestParam int position) {
        gameService.movePlayer(id, username, position);
    }

    @PostMapping("/{id}/next")
    public Game nextTurn(@PathVariable Long id) {
        return gameService.nextTurn(id);
    }

    @PostMapping("/{id}/score")
    public void updateScore(@PathVariable Long id, @RequestParam String username, @RequestParam int increment) {
        gameService.updateScore(id, username, increment);
    }
}