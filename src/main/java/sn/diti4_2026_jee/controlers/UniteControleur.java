package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.Immeuble;
import sn.diti4_2026_jee.entity.UniteLocation;
import sn.diti4_2026_jee.service.ImmeubleService;
import sn.diti4_2026_jee.service.UniteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/unite")
public class UniteControleur extends HttpServlet {

    private UniteService uniteService;
    private ImmeubleService immeubleService;

    @Override
    public void init() {
        uniteService = new UniteService();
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
                request.setAttribute("immeubles", immeubleService.getAll());
                request.getRequestDispatcher("/WEB-INF/UniteLocation/FormUnite.jsp")
                        .forward(request, response);
                break;
            case "modifier":
                Long id = Long.parseLong(request.getParameter("id"));
                request.setAttribute("unite", uniteService.getById(id));
                request.setAttribute("immeubles", immeubleService.getAll());
                request.getRequestDispatcher("/WEB-INF/UniteLocation/FormUnite.jsp")
                        .forward(request, response);
                break;
            case "supprimer":
                uniteService.delete(Long.parseLong(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/unite");
                break;
            default:
                request.setAttribute("unites", uniteService.getAll());
                request.getRequestDispatcher("/WEB-INF/UniteLocation/Liste.jsp")
                        .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        UniteLocation unite = new UniteLocation();
        unite.setNombre_pieces(Integer.parseInt(request.getParameter("nombre_pieces")));
        unite.setSuperficie(Double.parseDouble(request.getParameter("superficie")));
        unite.setLoyer_mensuel(Double.parseDouble(request.getParameter("loyer_mensuel")));
        unite.setStatut(request.getParameter("statut"));

        Immeuble immeuble = new Immeuble();
        immeuble.setId(Long.parseLong(request.getParameter("immeubleId")));
        unite.setImmeuble(immeuble);

        if ("mettre-a-jour".equals(action)) {
            unite.setId(Long.parseLong(request.getParameter("id")));
            uniteService.update(unite);
        } else {
            uniteService.add(unite);
        }

        response.sendRedirect(request.getContextPath() + "/unite");
    }
}