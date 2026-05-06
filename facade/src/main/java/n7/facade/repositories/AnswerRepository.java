package n7.facade.repositories;

import n7.facade.entities.Answer;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;


public interface AnswerRepository extends JpaRepository<Answer, Long> {

    List<Answer> findByGameRoundId(Long gameRoundId);

    boolean existsByGameRoundIdAndGamePlayerId(Long roundId, Long playerId);
}