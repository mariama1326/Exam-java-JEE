package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.Utilisateur;
import sn.diti4_2026_jee.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardControleur extends HttpServlet {

    private ImmeubleService immeubleService;
    private UniteService uniteService;
    private LocataireService locataireService;
    private ContratService contratService;
    private PaiementService paiementService;

    @Override
    public void init() {
        immeubleService = new ImmeubleService();
        uniteService = new UniteService();
        locataireService = new LocataireService();
        contratService = new ContratService();
        paiementService = new PaiementService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("nbImmeubles", immeubleService.getAll().size());
        request.setAttribute("nbUnites", uniteService.getAll().size());
        request.setAttribute("nbLocataires", locataireService.getAll().size());
        request.setAttribute("nbPaiementsEnAttente", paiementService.getEnAttente().size());
        request.setAttribute("contratsRecents", contratService.getAll());
        request.setAttribute("paiementsEnAttente", paiementService.getEnAttente());

        request.getRequestDispatcher("/WEB-INF/admin/dashboard.jsp")
                .forward(request, response);
    }
}