package pack;

import java.util.List;
import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import n7.facade.entities.Game;
import n7.facade.entities.GamePlayer;
import n7.facade.entities.GameStatus;

@Path("/api/games")
public interface GameFacadeProxy {

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    List<Game> getAllGames();

    @GET
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    Game getGameById(@PathParam("id") Long id);

    @GET
    @Path("/code/{code}")
    @Produces(MediaType.APPLICATION_JSON)
    Game getGameByCode(@PathParam("code") String code);

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    Game createGame();

    @POST
    @Path("/{code}/join")
    @Produces(MediaType.APPLICATION_JSON)
    Game joinGame(@PathParam("code") String code, @QueryParam("username") String username, @QueryParam("isHost") boolean isHost);

    @GET
    @Path("/{id}/players")
    @Produces(MediaType.APPLICATION_JSON)
    List<GamePlayer> getPlayers(@PathParam("id") Long id);

    @POST
    @Path("/{id}/status")
    @Produces(MediaType.APPLICATION_JSON)
    Game updateGameStatus(@PathParam("id") Long id, @QueryParam("status") GameStatus status);

    @POST
    @Path("/{id}/move")
    void movePlayer(@PathParam("id") Long id, @QueryParam("username") String username, @QueryParam("position") int position);

    @POST
    @Path("/{id}/next")
    @Produces(MediaType.APPLICATION_JSON)
    Game nextTurn(@PathParam("id") Long id);

    @POST
    @Path("/{id}/score")
    void updateScore(@PathParam("id") Long id, @QueryParam("username") String username, @QueryParam("increment") int increment);
}