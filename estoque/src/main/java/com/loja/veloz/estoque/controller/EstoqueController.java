package com.loja.veloz.estoque.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/estoque")
public class EstoqueController {

    @GetMapping("/ping")
    public String ping() {
        return "estoque:ok";
    }

    @GetMapping("/item/{id}")
    public String getItem(@PathVariable String id) {
        return "item-" + id + ":available";
    }
}
