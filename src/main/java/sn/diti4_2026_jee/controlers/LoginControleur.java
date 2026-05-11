package sn.diti4_2026_jee.controlers;

import sn.diti4_2026_jee.dao.UtilisateurRepository;
import sn.diti4_2026_jee.entity.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginControleur extends HttpServlet {

    private UtilisateurRepository utilisateurRepository;

    @Override
    public void init() {
        utilisateurRepository = new UtilisateurRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Si déjà connecté, rediriger directement
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            Utilisateur user = (Utilisateur) session.getAttribute("user");
            redirigerSelonRole(user, request, response);
            return;
        }

        request.getRequestDispatcher("/Login.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Utilisateur user = utilisateurRepository.login(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            redirigerSelonRole(user, request, response);
        } else {
            request.setAttribute("error", "Nom d'utilisateur ou mot de passe incorrect.");
            request.getRequestDispatcher("/Login.jsp")
                    .forward(request, response);
        }
    }

    private void redirigerSelonRole(Utilisateur user, HttpServletRequest request,
                                    HttpServletResponse response) throws IOException {
        if (user.getRole() == Utilisateur.Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/offres");
        }
    }
}