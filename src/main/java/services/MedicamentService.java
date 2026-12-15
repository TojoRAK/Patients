package services;

import models.Medicament;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import repositories.MedicamentRepository;

import java.util.List;

@Service
public class MedicamentService {

    private final MedicamentRepository medicamentRepository;

    public MedicamentService(MedicamentRepository medicamentRepository) {
        this.medicamentRepository = medicamentRepository;
    }

    public List<Medicament> findAll() {
        return this.medicamentRepository.findAll(Sort.by("id"));
    }

    public Medicament findById(String id) {
        return this.medicamentRepository.findById(Integer.parseInt(id)).orElse(null);
    }

    // Création si l'id est vide, modification sinon
    public Medicament save(Medicament medicament) {
        return this.medicamentRepository.save(medicament);
    }

    public void delete(String id) {
        this.medicamentRepository.deleteById(Integer.parseInt(id));
    }
}
