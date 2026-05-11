package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.Immeuble;
import sn.diti4_2026_jee.entity.JPAUtil;
import jakarta.persistence.EntityManager;
import java.util.ArrayList;
import java.util.List;

public class ImmeubleRepository {

    public List<Immeuble> getAll() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<Immeuble> resultat = db.createQuery("FROM Immeuble", Immeuble.class).getResultList();
        db.getTransaction().commit();
        db.close();
        return resultat;
    }

    public Immeuble getById(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        Immeuble immeuble = db.find(Immeuble.class, id);
        db.close();
        return immeuble;
    }

    public void add(Immeuble immeuble) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.persist(immeuble);
        db.getTransaction().commit();
        db.close();
    }

    public void update(Immeuble immeuble) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        db.merge(immeuble);
        db.getTransaction().commit();
        db.close();
    }

    public void delete(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        Immeuble immeuble = db.find(Immeuble.class, id);
        db.remove(immeuble);
        db.getTransaction().commit();
        db.close();
    }
}