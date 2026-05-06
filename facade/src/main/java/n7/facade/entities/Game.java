package n7.facade.entities;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import java.util.Date;
import java.util.List;

@Entity
public class Game {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String code;
    
    @Temporal(TemporalType.TIMESTAMP)
    private Date startedAt;
    
    @Enumerated(EnumType.STRING)
    private GameStatus status;

    private int currentPlayerIndex = 0;
    
    @Temporal(TemporalType.TIMESTAMP)
    private Date timerEnd;

    @OneToMany(mappedBy = "game", fetch = FetchType.EAGER)
    @OrderBy("id ASC")
    private List<GamePlayer> players;

    @JsonIgnore
    @OneToMany(mappedBy = "game")
    private List<GameRound> rounds;

    @JsonIgnore
    @OneToMany(mappedBy = "game")
    private List<ChatMessage> messages;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public Date getStartedAt() { return startedAt; }
    public void setStartedAt(Date startedAt) { this.startedAt = startedAt; }

    public GameStatus getStatus() { return status; }
    public void setStatus(GameStatus status) { this.status = status; }

    public int getCurrentPlayerIndex() { return currentPlayerIndex; }
    public void setCurrentPlayerIndex(int currentPlayerIndex) { this.currentPlayerIndex = currentPlayerIndex; }

    public Date getTimerEnd() { return timerEnd; }
    public void setTimerEnd(Date timerEnd) { this.timerEnd = timerEnd; }

    public List<GamePlayer> getPlayers() { return players; }
    public void setPlayers(List<GamePlayer> players) { this.players = players; }

    public List<GameRound> getRounds() { return rounds; }
    public void setRounds(List<GameRound> rounds) { this.rounds = rounds; }

    public List<ChatMessage> getMessages() { return messages; }
    public void setMessages(List<ChatMessage> messages) { this.messages = messages; }
}