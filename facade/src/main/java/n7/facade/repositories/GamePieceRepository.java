package n7.facade.repositories;

import n7.facade.entities.GamePiece;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface GamePieceRepository extends JpaRepository<GamePiece, Long> {

    List<GamePiece> findByGamePlayerId(Long gamePlayerId);

    List<GamePiece> findByGamePlayerIdAndCategoryId(Long gamePlayerId, Long categoryId);
}