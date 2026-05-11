package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.ContratLocation;
import sn.diti4_2026_jee.entity.Locataire;
import sn.diti4_2026_jee.entity.UniteLocation;
import sn.diti4_2026_jee.service.ContratService;
import sn.diti4_2026_jee.service.LocataireService;
import sn.diti4_2026_jee.service.UniteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/demande")
public class DemandeControleur extends HttpServlet {

    private UniteService uniteService;
    private ContratService contratService;
    private LocataireService locataireService;

    @Override
    public void init() {
        uniteService = new UniteService();
        contratService = new ContratService();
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

        Long uniteId = Long.parseLong(request.getParameter("uniteId"));
        request.setAttribute("unite", uniteService.getById(uniteId));
        request.getRequestDispatcher("/WEB-INF/Locataire/DemandeLocation.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            // Retrouver le locataire par email
            String email = request.getParameter("email");
            Locataire locataire = locataireService.getAll().stream()
                    .filter(l -> l.getEmail().equals(email))
                    .findFirst().orElse(null);

            if (locataire == null) {
                request.setAttribute("erreur", "Aucun locataire trouvé avec cet email.");
                request.setAttribute("unite", uniteService.getById(Long.parseLong(request.getParameter("uniteId"))));
                request.getRequestDispatcher("/WEB-INF/Locataire/DemandeLocation.jsp")
                        .forward(request, response);
                return;
            }

            ContratLocation contrat = new ContratLocation();
            contrat.setDateDebut(sdf.parse(request.getParameter("dateDebut")));
            String dateFin = request.getParameter("dateFin");
            if (dateFin != null && !dateFin.isEmpty()) {
                contrat.setDateFin(sdf.parse(dateFin));
            }
            contrat.setMontant(Double.parseDouble(request.getParameter("montant")));
            contrat.setStatut("ACTIF");
            contrat.setLocataire(locataire);

            UniteLocation unite = uniteService.getById(Long.parseLong(request.getParameter("uniteId")));
            contrat.setUnite(unite);
            contratService.add(contrat);

            // Marquer l'unité comme louée
            unite.setStatut("LOUE");
            uniteService.update(unite);

            response.sendRedirect(request.getContextPath() + "/offres");

        } catch (Exception e) {
            request.setAttribute("erreur", "Erreur : " + e.getMessage());
            request.setAttribute("unite", uniteService.getById(Long.parseLong(request.getParameter("uniteId"))));
            request.getRequestDispatcher("/WEB-INF/Locataire/DemandeLocation.jsp")
                    .forward(request, response);
        }
    }
}