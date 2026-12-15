package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.TypeMedicament;
import org.springframework.context.ApplicationContext;
import org.springframework.dao.DataIntegrityViolationException;
import services.TypeMedicamentService;

@Controller
public class TypeMedicamentController {

    @Url(url = "/types-medicament")
    public ModelAndView liste(String erreur, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("types-medicament/liste");
        mav.addObject("items", ctx.getBean(TypeMedicamentService.class).findAll());
        mav.addObject("erreur", erreur);
        return mav;
    }

    @Url(url = "/types-medicament/form")
    public ModelAndView form(String id, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("types-medicament/saisie");
        if (id != null) {
            mav.addObject("item", ctx.getBean(TypeMedicamentService.class).findById(id));
        }
        return mav;
    }

    @Url(url = "/types-medicament/save", method = "POST")
    public Redirect save(TypeMedicament typeMedicament, ApplicationContext ctx) {
        ctx.getBean(TypeMedicamentService.class).save(typeMedicament);
        return new Redirect("/types-medicament", null, null);
    }

    @Url(url = "/types-medicament/delete", method = "POST")
    public Redirect delete(String id, ApplicationContext ctx) {
        try {
            ctx.getBean(TypeMedicamentService.class).delete(id);
        } catch (DataIntegrityViolationException e) {
            // La ligne est référencée par une autre table
            return new Redirect("/types-medicament?erreur=utilise", null, null);
        }
        return new Redirect("/types-medicament", null, null);
    }
}
