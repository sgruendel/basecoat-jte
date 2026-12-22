package io.github.sgruendel.basecoat.jte.demo;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class KitchenSinkController {

    @GetMapping("/")
    public String kitchenSink() {

        return "kitchenSink";
    }
}
