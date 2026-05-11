package sn.diti4_2026_jee.service;

import sn.diti4_2026_jee.dao.LocataireRepository;
import sn.diti4_2026_jee.entity.Locataire;
import java.util.List;

public class LocataireService {

    private LocataireRepository repository;

    public LocataireService() {
        repository = new LocataireRepository();
    }

    public List<Locataire> getAll() {
        return repository.getAll();
    }
    public Locataire getById(Long id) {
        return repository.getById(id);
    }
    public void add(Locataire locataire) {
        repository.add(locataire);
    }
    public void update(Locataire locataire) {
        repository.update(locataire);
    }
    public void delete(Long id) {
        repository.delete(id);
    }
}