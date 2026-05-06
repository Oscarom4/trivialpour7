package n7.facade.repositories;

import n7.facade.entities.Question;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface QuestionRepository extends JpaRepository<Question, Long> {

    List<Question> findByCategoryId(Long categoryId);

    List<Question> findByCategoryIdAndDifficulty(Long categoryId, String difficulty);
}