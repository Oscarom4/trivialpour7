package n7.facade.repositories;

import n7.facade.entities.Game;
import n7.facade.entities.GameStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface GameRepository extends JpaRepository<Game, Long> {

    Game findByCode(String code);

    List<Game> findByStatus(GameStatus status);
}