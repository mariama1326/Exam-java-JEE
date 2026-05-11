package sn.diti4_2026_jee.dao;

import sn.diti4_2026_jee.entity.ContratLocation;
import sn.diti4_2026_jee.entity.Locataire;
import sn.diti4_2026_jee.entity.UniteLocation;
import sn.diti4_2026_jee.entity.JPAUtil;
import jakarta.persistence.EntityManager;
import java.util.List;

public class ContratRepository {

    public List<ContratLocation> getAll() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<ContratLocation> list = db.createQuery("FROM ContratLocation", ContratLocation.class).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public ContratLocation getById(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        ContratLocation c = db.find(ContratLocation.class, id);
        db.close();
        return c;
    }

    public List<ContratLocation> getActifs() {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        List<ContratLocation> list = db.createQuery(
                "FROM ContratLocation c WHERE c.statut = 'ACTIF'", ContratLocation.class
        ).getResultList();
        db.getTransaction().commit();
        db.close();
        return list;
    }

    public void add(ContratLocation contrat) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        if (contrat.getLocataire() != null && contrat.getLocataire().getId() != null) {
            contrat.setLocataire(db.find(Locataire.class, contrat.getLocataire().getId()));
        }
        if (contrat.getUnite() != null && contrat.getUnite().getId() != null) {
            contrat.setUnite(db.find(UniteLocation.class, contrat.getUnite().getId()));
        }
        db.persist(contrat);
        db.getTransaction().commit();
        db.close();
    }

    public void update(ContratLocation contrat) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        if (contrat.getLocataire() != null && contrat.getLocataire().getId() != null) {
            contrat.setLocataire(db.find(Locataire.class, contrat.getLocataire().getId()));
        }
        if (contrat.getUnite() != null && contrat.getUnite().getId() != null) {
            contrat.setUnite(db.find(UniteLocation.class, contrat.getUnite().getId()));
        }
        db.merge(contrat);
        db.getTransaction().commit();
        db.close();
    }

    public void delete(Long id) {
        EntityManager db = JPAUtil.getEntityManagerFactory().createEntityManager();
        db.getTransaction().begin();
        ContratLocation c = db.find(ContratLocation.class, id);
        db.remove(c);
        db.getTransaction().commit();
        db.close();
    }
}