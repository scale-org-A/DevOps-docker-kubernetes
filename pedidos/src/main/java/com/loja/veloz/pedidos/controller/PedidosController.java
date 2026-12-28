package com.loja.veloz.pedidos.controller;

import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/pedidos")
public class PedidosController {

    private final AtomicLong counter = new AtomicLong();

    @GetMapping("/ping")
    public String ping() {
        return "pedidos:ok";
    }

    @PostMapping
    public Map<String, Object> create(@RequestBody Map<String, Object> payload) {
        long id = counter.incrementAndGet();
        payload.put("id", id);
        payload.put("status", "CREATED");
        return payload;
    }
}
