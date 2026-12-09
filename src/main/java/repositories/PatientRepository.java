package repositories;

import org.springframework.data.jpa.repository.JpaRepository;

import models.Patient;

public interface PatientRepository extends JpaRepository<Patient, Integer> {


}
