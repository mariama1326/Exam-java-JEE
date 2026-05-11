package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.Immeuble;
import sn.diti4_2026_jee.service.ImmeubleService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/immeuble")
public class ImmeubleControleur extends HttpServlet {

    private ImmeubleService immeubleService;

    @Override
    public void init() {
        immeubleService = new ImmeubleService();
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
                request.getRequestDispatcher("/WEB-INF/Immeuble/FormImmeuble.jsp")
                        .forward(request, response);
                break;
            case "modifier":
                Long id = Long.parseLong(request.getParameter("id"));
                request.setAttribute("immeuble", immeubleService.getById(id));
                request.getRequestDispatcher("/WEB-INF/Immeuble/FormImmeuble.jsp")
                        .forward(request, response);
                break;
            case "supprimer":
                immeubleService.delete(Long.parseLong(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/immeuble");
                break;
            default:
                request.setAttribute("immeubles", immeubleService.getAll());
                request.getRequestDispatcher("/WEB-INF/Immeuble/Liste.jsp")
                        .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        Immeuble immeuble = new Immeuble();
        immeuble.setNom(request.getParameter("nom"));
        immeuble.setAdresse(request.getParameter("adresse"));
        immeuble.setNombre_unites(Integer.parseInt(request.getParameter("nombre_unites")));
        immeuble.setEquipements(request.getParameter("equipements"));

        if ("mettre-a-jour".equals(action)) {
            immeuble.setId(Long.parseLong(request.getParameter("id")));
            immeubleService.update(immeuble);
        } else {
            immeubleService.add(immeuble);
        }

        response.sendRedirect(request.getContextPath() + "/immeuble");
    }
}