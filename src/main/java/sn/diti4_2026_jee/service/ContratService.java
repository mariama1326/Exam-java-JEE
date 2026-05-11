package sn.diti4_2026_jee.service;

import sn.diti4_2026_jee.dao.ContratRepository;
import sn.diti4_2026_jee.entity.ContratLocation;
import java.util.List;

public class ContratService {

    private ContratRepository repository;

    public ContratService() {
        repository = new ContratRepository();
    }

    public List<ContratLocation> getAll() {
        return repository.getAll();
    }
    public ContratLocation getById(Long id) {
        return repository.getById(id);
    }
    public List<ContratLocation> getActifs() {
        return repository.getActifs();
    }
    public void add(ContratLocation contrat) {
        repository.add(contrat);
    }
    public void update(ContratLocation contrat) {
        repository.update(contrat);
    }
    public void delete(Long id) {
        repository.delete(id);
    }
}