package n7.facade.repositories;

import n7.facade.entities.GamePlayer;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface GamePlayerRepository extends JpaRepository<GamePlayer, Long> {

    List<GamePlayer> findByGameId(Long gameId);

    GamePlayer findByGameIdAndUserId(Long gameId, Long userId);
}