package com.enlatadosmg.services;

import com.enlatadosmg.model.Repartidor;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class RepartidorServiceTest {

    @Test
    void crearRepartidor() {

        RepartidorService service = new RepartidorService();

        Repartidor repartidor = new Repartidor(
                1,
                "Pedro",
                "5555", null, null
        );

        String respuesta = service.crear(repartidor);

        assertNotNull(respuesta);
    }

    @Test
    void listarRepartidores() {

        RepartidorService service = new RepartidorService();

        assertNotNull(service.listar());
    }
}