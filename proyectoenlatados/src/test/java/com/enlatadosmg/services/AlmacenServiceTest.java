package com.enlatadosmg.services;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class AlmacenServiceTest {

    @Test
    void listarCajas() {

        AlmacenService service = new AlmacenService();

        assertNotNull(service.listar());
    }
}