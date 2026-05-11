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

@WebServlet("/contrat")
public class ContratControleur extends HttpServlet {

    private ContratService contratService;
    private LocataireService locataireService;
    private UniteService uniteService;

    @Override
    public void init() {
        contratService = new ContratService();
        locataireService = new LocataireService();
        uniteService = new UniteService();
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
                request.setAttribute("locataires", locataireService.getAll());
                request.setAttribute("unitesDisponibles", uniteService.getDisponibles());
                request.getRequestDispatcher("/WEB-INF/Contrat/FormContrat.jsp")
                        .forward(request, response);
                break;

            case "modifier":
                Long id = Long.parseLong(request.getParameter("id"));
                request.setAttribute("contrat", contratService.getById(id));
                request.setAttribute("locataires", locataireService.getAll());
                request.setAttribute("unitesDisponibles", uniteService.getAll());
                request.getRequestDispatcher("/WEB-INF/Contrat/FormContrat.jsp")
                        .forward(request, response);
                break;

            case "supprimer":
                contratService.delete(Long.parseLong(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/contrat");
                break;

            default:
                request.setAttribute("contrats", contratService.getAll());
                request.getRequestDispatcher("/WEB-INF/Contrat/Liste.jsp")
                        .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            ContratLocation contrat = new ContratLocation();
            contrat.setDateDebut(sdf.parse(request.getParameter("dateDebut")));
            String dateFin = request.getParameter("dateFin");
            if (dateFin != null && !dateFin.isEmpty()) {
                contrat.setDateFin(sdf.parse(dateFin));
            }
            contrat.setMontant(Double.parseDouble(request.getParameter("montant")));
            contrat.setStatut(request.getParameter("statut"));

            Locataire locataire = new Locataire();
            locataire.setId(Long.parseLong(request.getParameter("locataireId")));
            contrat.setLocataire(locataire);

            UniteLocation unite = new UniteLocation();
            unite.setId(Long.parseLong(request.getParameter("uniteId")));
            contrat.setUnite(unite);

            if ("mettre-a-jour".equals(action)) {
                contrat.setId(Long.parseLong(request.getParameter("id")));
                contratService.update(contrat);
            } else {
                contratService.add(contrat);
            }

            response.sendRedirect(request.getContextPath() + "/contrat");

        } catch (Exception e) {
            request.setAttribute("erreur", "Erreur : " + e.getMessage());
            request.setAttribute("locataires", locataireService.getAll());
            request.setAttribute("unitesDisponibles", uniteService.getDisponibles());
            request.getRequestDispatcher("/WEB-INF/Contrat/FormContrat.jsp").forward(request, response);
        }
    }
}