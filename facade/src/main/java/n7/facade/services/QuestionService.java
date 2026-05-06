package n7.facade.services;

import n7.facade.entities.Category;
import n7.facade.entities.Question;
import n7.facade.repositories.CategoryRepository;
import n7.facade.repositories.QuestionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Random;

@Service
public class QuestionService {

    private final Random random = new Random();

    @Autowired
    private QuestionRepository questionRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    public List<Question> getAllQuestions() {
        return questionRepository.findAll();
    }

    public Question getRandomQuestionByCategory(Long categoryId) {
        List<Question> questions = questionRepository.findByCategoryId(categoryId);
        if (questions.isEmpty()) return null;
        return questions.get(random.nextInt(questions.size()));
    }

    public Question getRandomQuestion() {
        List<Question> questions = questionRepository.findAll();
        if (questions.isEmpty()) return null;
        return questions.get(random.nextInt(questions.size()));
    }
}
