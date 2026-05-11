package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.JPAUtil;
import sn.diti4_2026_jee.entity.Utilisateur;
import jakarta.persistence.EntityManager;
import java.util.List;

public class UtilisateurRepository {

    public Utilisateur login(String username, String password) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();

        List<Utilisateur> list = db.createQuery(
                        "FROM Utilisateur u WHERE u.username=:username AND u.password=:password",
                        Utilisateur.class)
                .setParameter("username", username)
                .setParameter("password", password)
                .getResultList();

        db.getTransaction().commit();
        db.close();

        return list.isEmpty() ? null : list.get(0);
    }
}