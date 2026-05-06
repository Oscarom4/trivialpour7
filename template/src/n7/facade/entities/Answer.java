package n7.facade.entities;

import org.codehaus.jackson.annotate.JsonIgnore;
import org.codehaus.jackson.annotate.JsonIgnoreProperties;
import javax.persistence.*;

@Entity
@JsonIgnoreProperties(ignoreUnknown = true)
public class Answer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private int chosenOptionIndex;
    private boolean isCorrect;

    @JsonIgnore
    @ManyToOne
    @JoinColumn(name = "game_round_id")
    private GameRound gameRound;

    @JsonIgnore
    @ManyToOne
    @JoinColumn(name = "game_player_id")
    private GamePlayer gamePlayer;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public int getChosenOptionIndex() { return chosenOptionIndex; }
    public void setChosenOptionIndex(int chosenOptionIndex) { this.chosenOptionIndex = chosenOptionIndex; }

    public boolean isCorrect() { return isCorrect; }
    public void setCorrect(boolean correct) { isCorrect = correct; }

    public GameRound getGameRound() { return gameRound; }
    public void setGameRound(GameRound gameRound) { this.gameRound = gameRound; }

    public GamePlayer getGamePlayer() { return gamePlayer; }
    public void setGamePlayer(GamePlayer gamePlayer) { this.gamePlayer = gamePlayer; }
}