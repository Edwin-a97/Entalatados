package com.enlatadosmg.services;

import com.enlatadosmg.model.Usuario;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class UsuarioServiceTest {

    @Test
    void crearUsuario() {

        UsuarioService service = new UsuarioService();

        Usuario usuario = new Usuario(
                1,
                "Edwin",
                "1234",
                "Admin"
        );

        String respuesta = service.crear(usuario);

        assertNotNull(respuesta);
    }

    @Test
    void loginCorrecto() {

        UsuarioService service = new UsuarioService();

        Usuario usuario = new Usuario(
                2,
                "Carlos",
                "1234",
                "Empleado"
        );

        service.crear(usuario);

        Usuario login = service.login(2, "1234");

        assertNotNull(login);
    }

    @Test
    void loginIncorrecto() {

        UsuarioService service = new UsuarioService();

        Usuario login = service.login(999, "malo");

        assertNull(login);
    }
}