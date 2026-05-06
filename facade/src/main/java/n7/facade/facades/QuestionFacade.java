package n7.facade.facades;

import n7.facade.entities.Category;
import n7.facade.entities.Question;
import n7.facade.services.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/questions")
public class QuestionFacade {

    @Autowired
    private QuestionService questionService;

    @GetMapping("/categories")
    public List<Category> getAllCategories() {
        return questionService.getAllCategories();
    }

    @GetMapping
    public List<Question> getAllQuestions() {
        return questionService.getAllQuestions();
    }

    @GetMapping("/random")
    public Question getRandomQuestion(@RequestParam(required = false) Long categoryId) {
        if (categoryId != null) {
            return questionService.getRandomQuestionByCategory(categoryId);
        }
        return questionService.getRandomQuestion();
    }
}
