package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.Locataire;
import sn.diti4_2026_jee.service.LocataireService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/locataire")
public class LocataireControleur extends HttpServlet {

    private LocataireService locataireService;

    @Override
    public void init() {
        locataireService = new LocataireService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {

            case "nouveau":
                request.getRequestDispatcher("/WEB-INF/Locataire/FormLocataire.jsp")
                        .forward(request, response);
                break;

            case "modifier":
                Long id = Long.parseLong(request.getParameter("id"));
                request.setAttribute("locataire", locataireService.getById(id));
                request.getRequestDispatcher("/WEB-INF/Locataire/FormLocataire.jsp")
                        .forward(request, response);
                break;

            case "supprimer":
                locataireService.delete(Long.parseLong(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/locataire");
                break;

            default:
                request.setAttribute("locataires", locataireService.getAll());
                request.getRequestDispatcher("/WEB-INF/Locataire/Liste.jsp")
                        .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        Locataire locataire = new Locataire();
        locataire.setNom(request.getParameter("nom"));
        locataire.setPrenom(request.getParameter("prenom"));
        locataire.setEmail(request.getParameter("email"));
        locataire.setTelephone(request.getParameter("telephone"));

        if ("mettre-a-jour".equals(action)) {
            locataire.setId(Long.parseLong(request.getParameter("id")));
            locataireService.update(locataire);
        } else {
            locataireService.add(locataire);
        }

        response.sendRedirect(request.getContextPath() + "/locataire");
    }
}