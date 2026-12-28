package com.loja.veloz.pagamentos.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(PagamentosController.class)
class PagamentosControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void ping_deveRetornarOk() throws Exception {
        mockMvc.perform(get("/pagamentos/ping"))
                .andExpect(status().isOk())
                .andExpect(content().string("pagamentos:ok"));
    }

    @Test
    void pay_deveRetornarStatusPaid() throws Exception {
        mockMvc.perform(post("/pagamentos/pay")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"pedidoId\":\"123\",\"valor\":99.90}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("PAID"))
                .andExpect(jsonPath("$.pedidoId").value("123"));
    }
}
