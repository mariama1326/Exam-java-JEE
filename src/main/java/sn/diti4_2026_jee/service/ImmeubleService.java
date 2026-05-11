package sn.diti4_2026_jee.service;

import sn.diti4_2026_jee.dao.ImmeubleRepository;
import sn.diti4_2026_jee.entity.Immeuble;
import java.util.List;


public class ImmeubleService {

    private ImmeubleRepository repository;

    public ImmeubleService() {
        repository = new ImmeubleRepository();
    }

    public List<Immeuble> getAll() {
        return repository.getAll();
    }
    public Immeuble getById(Long id) {
        return repository.getById(id);
    }
    public void add(Immeuble immeuble) {
        repository.add(immeuble);
    }
    public void update(Immeuble immeuble) {
        repository.update(immeuble);
    }
    public void delete(Long id) {
        repository.delete(id);
    }
}