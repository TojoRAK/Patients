package services;

import models.TypeMedicament;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import repositories.TypeMedicamentRepository;

import java.util.List;

@Service
public class TypeMedicamentService {

    private final TypeMedicamentRepository typeMedicamentRepository;

    public TypeMedicamentService(TypeMedicamentRepository typeMedicamentRepository) {
        this.typeMedicamentRepository = typeMedicamentRepository;
    }

    public List<TypeMedicament> findAll() {
        return this.typeMedicamentRepository.findAll(Sort.by("id"));
    }

    public TypeMedicament findById(String id) {
        return this.typeMedicamentRepository.findById(Integer.parseInt(id)).orElse(null);
    }

    // Création si l'id est vide, modification sinon
    public TypeMedicament save(TypeMedicament typeMedicament) {
        return this.typeMedicamentRepository.save(typeMedicament);
    }

    public void delete(String id) {
        this.typeMedicamentRepository.deleteById(Integer.parseInt(id));
    }
}
