package n7.facade.entities;

import javax.persistence.*;

@Entity
public class GameSettings {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private int maxPlayers;
    private int roundsToWin;
    private int turnTimeLimitSeconds;

    @OneToOne
    @JoinColumn(name = "game_id")
    private Game game;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public int getMaxPlayers() { return maxPlayers; }
    public void setMaxPlayers(int maxPlayers) { this.maxPlayers = maxPlayers; }

    public int getRoundsToWin() { return roundsToWin; }
    public void setRoundsToWin(int roundsToWin) { this.roundsToWin = roundsToWin; }

    public int getTurnTimeLimitSeconds() { return turnTimeLimitSeconds; }
    public void setTurnTimeLimitSeconds(int turnTimeLimitSeconds) { this.turnTimeLimitSeconds = turnTimeLimitSeconds; }

    public Game getGame() { return game; }
    public void setGame(Game game) { this.game = game; }
}