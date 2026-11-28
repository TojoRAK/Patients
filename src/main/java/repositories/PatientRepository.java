package repositories;

import java.util.List;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import models.Patient;

public interface PatientRepository extends JpaRepository<Patient, Integer> {


}
