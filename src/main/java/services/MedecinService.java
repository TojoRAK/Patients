package services;

import models.Medecin;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import repositories.MedecinRepository;

import java.util.List;

@Service
public class MedecinService {

    private final MedecinRepository medecinRepository;

    public MedecinService(MedecinRepository medecinRepository) {
        this.medecinRepository = medecinRepository;
    }

    public List<Medecin> findAll() {
        return this.medecinRepository.findAll(Sort.by("id"));
    }

    public Medecin findById(String id) {
        return this.medecinRepository.findById(Integer.parseInt(id)).orElse(null);
    }

    // Création si l'id est vide, modification sinon
    public Medecin save(Medecin medecin) {
        return this.medecinRepository.save(medecin);
    }

    public void delete(String id) {
        this.medecinRepository.deleteById(Integer.parseInt(id));
    }
}
