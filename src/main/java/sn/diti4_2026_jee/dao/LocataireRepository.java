package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.JPAUtil;
import sn.diti4_2026_jee.entity.Locataire;
import jakarta.persistence.EntityManager;
import java.util.List;

public class LocataireRepository {

    public List<Locataire> getAll() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<Locataire> list = db.createQuery("FROM Locataire", Locataire.class).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public Locataire getById(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        Locataire locataire = db.find(Locataire.class, id);
        db.close();
        return locataire;
    }

    public void add(Locataire locataire) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.persist(locataire);
        db.getTransaction().commit();
        db.close();
    }

    public void update(Locataire locataire) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.merge(locataire);
        db.getTransaction().commit();
        db.close();
    }

    public void delete(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        Locataire locataire = db.find(Locataire.class, id);
        db.remove(locataire);
        db.getTransaction().commit();
        db.close();
    }
}