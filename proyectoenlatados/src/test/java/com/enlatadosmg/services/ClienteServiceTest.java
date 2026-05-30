package com.enlatadosmg.services;

import com.enlatadosmg.model.Cliente;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class ClienteServiceTest {

    @Test
    void crearCliente() {

        ClienteService service = new ClienteService();

        Cliente cliente = new Cliente(
                123456789,
                "Juan",
                "Guatemala", null, null
        );

        String respuesta = service.crear(cliente);

        assertNotNull(respuesta);
    }

    @Test
    void listarClientes() {

        ClienteService service = new ClienteService();

        assertNotNull(service.listar());
    }
}