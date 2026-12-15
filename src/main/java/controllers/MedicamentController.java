package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.ModelAndView;
import framework.utils.Redirect;
import models.Medicament;
import org.springframework.context.ApplicationContext;
import org.springframework.dao.DataIntegrityViolationException;
import services.MedicamentService;
import services.TypeMedicamentService;

@Controller
public class MedicamentController {

    @Url(url = "/medicaments")
    public ModelAndView liste(String erreur, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("medicaments/liste");
        mav.addObject("items", ctx.getBean(MedicamentService.class).findAll());
        mav.addObject("erreur", erreur);
        return mav;
    }

    @Url(url = "/medicaments/form")
    public ModelAndView form(String id, ApplicationContext ctx) {
        ModelAndView mav = new ModelAndView();
        mav.setView("medicaments/saisie");
        if (id != null) {
            mav.addObject("item", ctx.getBean(MedicamentService.class).findById(id));
        }
        mav.addObject("typeMedicamentList", ctx.getBean(TypeMedicamentService.class).findAll());
        return mav;
    }

    @Url(url = "/medicaments/save", method = "POST")
    public Redirect save(Medicament medicament, ApplicationContext ctx) {
        ctx.getBean(MedicamentService.class).save(medicament);
        return new Redirect("/medicaments", null, null);
    }

    @Url(url = "/medicaments/delete", method = "POST")
    public Redirect delete(String id, ApplicationContext ctx) {
        try {
            ctx.getBean(MedicamentService.class).delete(id);
        } catch (DataIntegrityViolationException e) {
            // La ligne est référencée par une autre table
            return new Redirect("/medicaments?erreur=utilise", null, null);
        }
        return new Redirect("/medicaments", null, null);
    }
}
