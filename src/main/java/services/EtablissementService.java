package services;

import models.Etablissement;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import repositories.EtablissementRepository;

import java.util.List;

@Service
public class EtablissementService {

    private final EtablissementRepository etablissementRepository;

    public EtablissementService(EtablissementRepository etablissementRepository) {
        this.etablissementRepository = etablissementRepository;
    }

    public List<Etablissement> findAll() {
        return this.etablissementRepository.findAll(Sort.by("id"));
    }

    public Etablissement findById(String id) {
        return this.etablissementRepository.findById(Integer.parseInt(id)).orElse(null);
    }

    // Création si l'id est vide, modification sinon
    public Etablissement save(Etablissement etablissement) {
        return this.etablissementRepository.save(etablissement);
    }

    public void delete(String id) {
        this.etablissementRepository.deleteById(Integer.parseInt(id));
    }
}
