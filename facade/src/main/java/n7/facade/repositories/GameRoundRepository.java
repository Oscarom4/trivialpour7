package n7.facade.repositories;

import n7.facade.entities.GameRound;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface GameRoundRepository extends JpaRepository<GameRound, Long> {

    List<GameRound> findByGameIdOrderByRoundNumber(Long gameId);

    GameRound findTopByGameIdOrderByRoundNumberDesc(Long gameId);
}