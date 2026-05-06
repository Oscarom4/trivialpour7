package n7.facade.entities;

import jakarta.persistence.*;

@Entity
public class GameSettings {

    @Id
    private Long id;

    private int maxPlayers;
    private int timePerQuestionSeconds;
    private int questionsPerCategory;

    @OneToOne
    @MapsId
    @JoinColumn(name = "id")
    private Game game;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public int getMaxPlayers() { return maxPlayers; }
    public void setMaxPlayers(int maxPlayers) { this.maxPlayers = maxPlayers; }

    public int getTimePerQuestionSeconds() { return timePerQuestionSeconds; }
    public void setTimePerQuestionSeconds(int timePerQuestionSeconds) { this.timePerQuestionSeconds = timePerQuestionSeconds; }

    public int getQuestionsPerCategory() { return questionsPerCategory; }
    public void setQuestionsPerCategory(int questionsPerCategory) { this.questionsPerCategory = questionsPerCategory; }

    public Game getGame() { return game; }
    public void setGame(Game game) { this.game = game; }
}