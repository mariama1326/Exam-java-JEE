package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.JPAUtil;
import sn.diti4_2026_jee.entity.UniteLocation;
import jakarta.persistence.EntityManager;
import java.util.List;

public class UniteRepository {

    public List<UniteLocation> getAll() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<UniteLocation> list = db.createQuery("FROM UniteLocation", UniteLocation.class).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public UniteLocation getById(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        UniteLocation unite = db.find(UniteLocation.class, id);
        db.close();
        return unite;
    }

    public List<UniteLocation> getDisponibles() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<UniteLocation> list = db.createQuery(
                "FROM UniteLocation u WHERE u.statut = 'DISPONIBLE'", UniteLocation.class
        ).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public void add(UniteLocation unite) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.persist(unite);
        db.getTransaction().commit();
        db.close();
    }

    public void update(UniteLocation unite) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.merge(unite);
        db.getTransaction().commit();
        db.close();
    }

    public void delete(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        UniteLocation unite = db.find(UniteLocation.class, id);
        db.remove(unite);
        db.getTransaction().commit();
        db.close();
    }
}