package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.Patient;
import org.springframework.beans.factory.annotation.Autowired;
import services.PatientService;
import services.SexeService;

@Controller
public class PatientController {

    @Autowired
    private PatientService patientService;

    @Autowired
    private SexeService sexeService;

    @Url(url = "/patients/form")
    public ModelAndView showForm(){
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/saisie");
        mav.addObject("sexes", this.sexeService.findAll());
        return mav;
    }
    @Url(url="/patients/create", method = "POST")
    public Redirect create(Patient patient){
        this.patientService.create(patient);
        return new Redirect("/patients", null, null);
    }
    @Url(url = "/patients/delete", method = "POST")
    public Redirect delete(String id){
        this.patientService.delete(id);
        return new Redirect("/patients","success","Patient supprimé");
    }

    @Url(url = "/patients")
    public ModelAndView liste(){
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/liste");
        mav.addObject("patients", this.patientService.findAll());
        return mav;
    }

    @Url(url = "/patients/fiche")
    public ModelAndView fiche(String id){
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/fiche");
        mav.addObject("patient" , this.patientService.findById(id));
        return mav;
    }



}
