package com.enlatadosmg.services;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class ReporteTest {

    @Test
    void generarReporteClientes() {

        ClienteService service = new ClienteService();

        String dot = service.generarReporte();

        assertNotNull(dot);
    }

    @Test
    void generarReportePedidos() {

        PedidoService service = new PedidoService();

        String dot = service.generarDot();

        assertNotNull(dot);
    }
}