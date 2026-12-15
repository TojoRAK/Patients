package controllers.apis;

import dto.PatientDto;
import framework.annotation.Controller;
import framework.annotation.Json;
import framework.annotation.Url;
import models.Patient;
import org.springframework.beans.factory.annotation.Autowired;
import services.PatientService;

import java.util.List;

@Controller
public class PatientApi {

    @Autowired
    private PatientService patientService;

    @Url(url = "/api/patients")
    @Json
    public List<PatientDto> listApi(){
        return this.patientService.findAll();
    }


}
