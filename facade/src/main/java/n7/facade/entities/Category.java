package n7.facade.entities;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import java.util.List;

@Entity
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String color;
    private String emoji;

    @JsonIgnore
    @OneToMany(mappedBy = "category")
    private List<Question> questions;

    @JsonIgnore
    @OneToMany(mappedBy = "category")
    private List<GamePiece> gamePieces;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }

    public String getEmoji() { return emoji; }
    public void setEmoji(String emoji) { this.emoji = emoji; }

    public List<Question> getQuestions() { return questions; }
    public void setQuestions(List<Question> questions) { this.questions = questions; }

    public List<GamePiece> getGamePieces() { return gamePieces; }
    public void setGamePieces(List<GamePiece> gamePieces) { this.gamePieces = gamePieces; }
}