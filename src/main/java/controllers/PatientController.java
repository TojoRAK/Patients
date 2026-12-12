package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.Patient;
import org.springframework.context.ApplicationContext;

import config.RabbitMQ;
import dto.PatientDto;
import services.PatientService;
import services.SexeService;

@Controller
public class PatientController {


    @Url(url = "/patients/form")
    public ModelAndView showForm(ApplicationContext ctx){
        SexeService sexeService = ctx.getBean(SexeService.class);
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/saisie");
        mav.addObject("sexes", sexeService.findAll());
        return mav;
    }
    @Url(url="/patients/create", method = "POST")
    public Redirect create(Patient patient, ApplicationContext ctx) throws Exception{
        PatientService patientService = ctx.getBean(PatientService.class);
        PatientDto created = patientService.create(patient);
        RabbitMQ.envoyerMessage(String.valueOf(created.getId()));
        return new Redirect("/patients", null, null);
    }
    @Url(url = "/patients/delete", method = "POST")
    public Redirect delete(String id, ApplicationContext ctx){
        PatientService patientService = ctx.getBean(PatientService.class);
        
        patientService.delete(id);
        return new Redirect("/patients","success","Patient supprimé");
    }

    @Url(url = "/patients")
    public ModelAndView liste(ApplicationContext ctx){
        PatientService patientService = ctx.getBean(PatientService.class);
        
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/liste");
        mav.addObject("patients", patientService.findAll());
        return mav;
    }

    @Url(url = "/patients/fiche")
    public ModelAndView fiche(String id, ApplicationContext ctx){
        PatientService patientService = ctx.getBean(PatientService.class);
        ModelAndView mav = new ModelAndView();
        mav.setView("patients/fiche");
        mav.addObject("patient" , patientService.findById(id));
        return mav;
    }



}
