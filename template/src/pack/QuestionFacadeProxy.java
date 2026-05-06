package pack;

import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import java.util.List;
import n7.facade.entities.Category;
import n7.facade.entities.Question;

@Path("/api/questions")
public interface QuestionFacadeProxy {

    @GET
    @Path("/categories")
    @Produces(MediaType.APPLICATION_JSON)
    List<Category> getCategories();

    @GET
    @Path("/random")
    @Produces(MediaType.APPLICATION_JSON)
    Question getRandomQuestion(@QueryParam("categoryId") Long categoryId);
}
