package n7.facade.repositories;

import n7.facade.entities.ChatMessage;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {

    List<ChatMessage> findByGameIdOrderBySentAtAsc(Long gameId);
}