package sn.diti4_2026_jee.service;

import sn.diti4_2026_jee.dao.PaiementRepository;
import sn.diti4_2026_jee.entity.Paiement;
import java.util.List;

public class PaiementService {

    private PaiementRepository repository;

    public PaiementService() {
        repository = new PaiementRepository();
    }

    public List<Paiement> getAll() {
        return repository.getAll();
    }
    public Paiement getById(Long id) {
        return repository.getById(id);
    }
    public List<Paiement> getEnAttente() {
        return repository.getEnAttente();
    }
    public void add(Paiement paiement) {
        repository.add(paiement);
    }
    public void update(Paiement paiement) {
        repository.update(paiement);
    }
    public void delete(Long id) {
        repository.delete(id);
    }
}