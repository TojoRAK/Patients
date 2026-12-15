package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.Medecin;
import org.springframework.context.ApplicationContext;
import org.springframework.dao.DataIntegrityViolationException;
import services.MedecinService;
import services.SexeService;

@Controller
public class MedecinController {

    @Url(url = "/medecins")
    public ModelAndView liste(String erreur, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("medecins/liste");
        mav.addObject("items", ctx.getBean(MedecinService.class).findAll());
        mav.addObject("erreur", erreur);
        return mav;
    }

    @Url(url = "/medecins/form")
    public ModelAndView form(String id, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("medecins/saisie");
        if (id != null) {
            mav.addObject("item", ctx.getBean(MedecinService.class).findById(id));
        }
        mav.addObject("sexeList", ctx.getBean(SexeService.class).findAll());
        return mav;
    }

    @Url(url = "/medecins/save", method = "POST")
    public Redirect save(Medecin medecin, ApplicationContext ctx) {
        ctx.getBean(MedecinService.class).save(medecin);
        return new Redirect("/medecins", null, null);
    }

    @Url(url = "/medecins/delete", method = "POST")
    public Redirect delete(String id, ApplicationContext ctx) {
        try {
            ctx.getBean(MedecinService.class).delete(id);
        } catch (DataIntegrityViolationException e) {
            // La ligne est référencée par une autre table
            return new Redirect("/medecins?erreur=utilise", null, null);
        }
        return new Redirect("/medecins", null, null);
    }
}
