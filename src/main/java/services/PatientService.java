package services;

import dto.PatientDto;
import models.Patient;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import repositories.PatientRepository;

import java.util.ArrayList;
import java.util.List;

@Service 
public class PatientService {
    
    private final PatientRepository patientRepository;

    public PatientService(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }

    @Transactional
    public PatientDto create(Patient p){
        Patient created = this.patientRepository.save(p);
        return new PatientDto(created);
    }

    public void delete(String id){
        this.patientRepository.deleteById(Integer.parseInt(id));

    }
    @Transactional(readOnly = true)
    public PatientDto findById(String id){
        Patient p = this.patientRepository.findById(Integer.parseInt(id)).orElse(null);

        return new PatientDto(p);
    }
    @Transactional(readOnly = true)
    public List<PatientDto> findAll(){
        List<Patient> patients = this.patientRepository.findAll();
        List<PatientDto> retour = new ArrayList<>();

        for(Patient p : patients){
            retour.add(new PatientDto(p));
        }

        return retour;
    }

}
