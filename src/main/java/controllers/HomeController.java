package controllers;

import framework.annotation.Controller;
import framework.annotation.Url;
import framework.utils.Redirect;

@Controller
public class HomeController {

    @Url(url = "/")
    public Redirect index(){
        return new Redirect("/patients","","");
    }

}
