package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.ContratLocation;
import sn.diti4_2026_jee.entity.Paiement;
import sn.diti4_2026_jee.entity.JPAUtil;
import jakarta.persistence.EntityManager;
import java.util.List;

public class PaiementRepository {

    public List<Paiement> getAll() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<Paiement> list = db.createQuery("FROM Paiement", Paiement.class).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public Paiement getById(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        Paiement p = db.find(Paiement.class, id);
        db.close();
        return p;
    }

    public List<Paiement> getEnAttente() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<Paiement> list = db.createQuery(
                "FROM Paiement p WHERE p.statut = 'EN_ATTENTE' OR p.statut = 'EN_RETARD'", Paiement.class
        ).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public void add(Paiement paiement) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        if (paiement.getContrat() != null && paiement.getContrat().getId() != null) {
            paiement.setContrat(db.find(ContratLocation.class, paiement.getContrat().getId()));
        }
        db.persist(paiement);
        db.getTransaction().commit();
        db.close();
    }

    public void update(Paiement paiement) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        Paiement p = db.find(Paiement.class, paiement.getId());
        p.setDatePaiement(paiement.getDatePaiement());
        p.setMontant(paiement.getMontant());
        p.setStatut(paiement.getStatut());
        db.getTransaction().commit();
        db.close();
    }

    public void delete(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        Paiement paiement = db.find(Paiement.class, id);
        db.remove(paiement);
        db.getTransaction().commit();
        db.close();
    }
}