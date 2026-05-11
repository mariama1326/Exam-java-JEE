package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.entity.ContratLocation;
import sn.diti4_2026_jee.entity.Paiement;
import sn.diti4_2026_jee.service.ContratService;
import sn.diti4_2026_jee.service.PaiementService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/paiement")
public class PaiementControleur extends HttpServlet {

    private PaiementService paiementService;
    private ContratService contratService;

    @Override
    public void init() {
        paiementService = new PaiementService();
        contratService = new ContratService();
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
                request.setAttribute("contratsActifs", contratService.getActifs());
                request.getRequestDispatcher("/WEB-INF/Paiement/paiement.jsp")
                        .forward(request, response);
                break;

            case "recu":
                Long id = Long.parseLong(request.getParameter("id"));
                request.setAttribute("paiement", paiementService.getById(id));
                request.getRequestDispatcher("/WEB-INF/Paiement/RecuPaiement.jsp")
                        .forward(request, response);
                break;

            case "valider":
                Paiement p = paiementService.getById(Long.parseLong(request.getParameter("id")));
                p.setStatut("PAYE");
                paiementService.update(p);
                response.sendRedirect(request.getContextPath() + "/paiement");
                break;

            case "supprimer":
                paiementService.delete(Long.parseLong(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/paiement");
                break;

            default:
                request.setAttribute("paiements", paiementService.getAll());
                request.getRequestDispatcher("/WEB-INF/Paiement/Liste.jsp")
                        .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            Paiement paiement = new Paiement();
            paiement.setMontant(Double.parseDouble(request.getParameter("montant")));
            paiement.setStatut(request.getParameter("statut"));

            String datePaiement = request.getParameter("datePaiement");
            if (datePaiement != null && !datePaiement.isEmpty()) {
                paiement.setDatePaiement(sdf.parse(datePaiement));
            }

            ContratLocation contrat = new ContratLocation();
            contrat.setId(Long.parseLong(request.getParameter("contratId")));
            paiement.setContrat(contrat);

            paiementService.add(paiement);
            response.sendRedirect(request.getContextPath() + "/paiement");

        } catch (Exception e) {
            request.setAttribute("erreur", "Erreur : " + e.getMessage());
            request.setAttribute("contratsActifs", contratService.getActifs());
            request.getRequestDispatcher("/WEB-INF/Paiement/paiement.jsp").forward(request, response);
        }
    }
}