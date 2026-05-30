package com.enlatadosmg.services;

import com.enlatadosmg.model.Vehiculo;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class VehiculoServiceTest {

    @Test
    void crearVehiculo() {

        VehiculoService service = new VehiculoService();

        Vehiculo vehiculo = new Vehiculo(
                "P123ABC",
                "Camion",
                "Disponible", null, 0
        );

        String respuesta = service.crear(vehiculo);

        assertNotNull(respuesta);
    }

    @Test
    void listarVehiculos() {

        VehiculoService service = new VehiculoService();

        assertNotNull(service.listar());
    }
}