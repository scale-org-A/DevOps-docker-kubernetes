package com.loja.veloz.pagamentos.controller;

import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/pagamentos")
public class PagamentosController {

    @GetMapping("/ping")
    public String ping() {
        return "pagamentos:ok";
    }

    @PostMapping("/pay")
    public Map<String, Object> pay(@RequestBody Map<String, Object> payload) {
        payload.put("status", "PAID");
        return payload;
    }
}
