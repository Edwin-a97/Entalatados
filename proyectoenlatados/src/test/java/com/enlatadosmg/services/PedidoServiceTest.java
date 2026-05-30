package com.enlatadosmg.services;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class PedidoServiceTest {

    @Test
    void listarPedidos() {

        PedidoService service = new PedidoService();

        assertNotNull(service.listar());
    }

    @Test
    void crearPedidoNoDebeFallar() {

        PedidoService service = new PedidoService();

        try {

            service.crearPedido(
                    1,
                    "Guatemala",
                    "Peten",
                    1
            );

            assertTrue(true);

        } catch (Exception e) {

            fail("El método lanzó excepción");
        }
    }
}