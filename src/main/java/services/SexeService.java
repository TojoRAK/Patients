package services;

import models.Sexe;
import org.springframework.stereotype.Service;
import repositories.SexeRepository;

import java.util.List;

@Service
public class SexeService {

    private final SexeRepository sexeRepository;

    public SexeService(SexeRepository sexeRepository) {
        this.sexeRepository = sexeRepository;
    }
    public List<Sexe> findAll(){
        return this.sexeRepository.findAll();
    }
}
