package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.service.ImmeubleService;
import sn.diti4_2026_jee.service.UniteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/offres")
public class OffresControleur extends HttpServlet {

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

        request.setAttribute("unitesDisponibles", uniteService.getDisponibles());
        request.setAttribute("immeubles", immeubleService.getAll());

        request.getRequestDispatcher("/WEB-INF/Locataire/OffreLocataire.jsp")
                .forward(request, response);
    }
}