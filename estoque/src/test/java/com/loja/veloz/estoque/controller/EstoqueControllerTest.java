package com.loja.veloz.estoque.controller;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(EstoqueController.class)
class EstoqueControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void ping_deveRetornarOk() throws Exception {
        mockMvc.perform(get("/estoque/ping"))
                .andExpect(status().isOk())
                .andExpect(content().string("estoque:ok"));
    }

    @Test
    void getItem_deveRetornarDisponivel() throws Exception {
        mockMvc.perform(get("/estoque/item/42"))
                .andExpect(status().isOk())
                .andExpect(content().string("item-42:available"));
    }
}
