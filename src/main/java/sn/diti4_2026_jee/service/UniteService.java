package sn.diti4_2026_jee.service;

import sn.diti4_2026_jee.dao.UniteRepository;
import sn.diti4_2026_jee.entity.UniteLocation;
import java.util.List;

public class UniteService {

    private UniteRepository repository;

    public UniteService() {
        repository = new UniteRepository();
    }

    public List<UniteLocation> getAll() {
        return repository.getAll();
    }
    public UniteLocation getById(Long id) {
        return repository.getById(id);
    }
    public List<UniteLocation> getDisponibles() {
        return repository.getDisponibles();
    }
    public void add(UniteLocation unite) {
        repository.add(unite);
    }
    public void update(UniteLocation unite) {
        repository.update(unite);
    }
    public void delete(Long id) {
        repository.delete(id);
    }
}