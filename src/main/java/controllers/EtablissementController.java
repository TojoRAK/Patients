package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.Etablissement;
import org.springframework.context.ApplicationContext;
import org.springframework.dao.DataIntegrityViolationException;
import services.EtablissementService;

@Controller
public class EtablissementController {

    @Url(url = "/etablissements")
    public ModelAndView liste(String erreur, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("etablissements/liste");
        mav.addObject("items", ctx.getBean(EtablissementService.class).findAll());
        mav.addObject("erreur", erreur);
        return mav;
    }

    @Url(url = "/etablissements/form")
    public ModelAndView form(String id, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("etablissements/saisie");
        if (id != null) {
            mav.addObject("item", ctx.getBean(EtablissementService.class).findById(id));
        }
        return mav;
    }

    @Url(url = "/etablissements/save", method = "POST")
    public Redirect save(Etablissement etablissement, ApplicationContext ctx) {
        ctx.getBean(EtablissementService.class).save(etablissement);
        return new Redirect("/etablissements", null, null);
    }

    @Url(url = "/etablissements/delete", method = "POST")
    public Redirect delete(String id, ApplicationContext ctx) {
        try {
            ctx.getBean(EtablissementService.class).delete(id);
        } catch (DataIntegrityViolationException e) {
            // La ligne est référencée par une autre table
            return new Redirect("/etablissements?erreur=utilise", null, null);
        }
        return new Redirect("/etablissements", null, null);
    }
}
