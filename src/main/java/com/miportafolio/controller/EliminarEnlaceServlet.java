package com.miportafolio.controller;

import com.miportafolio.dao.ArchivoDAO;
import com.miportafolio.dao.EnlaceDAO;
import com.miportafolio.model.Usuario;
import com.miportafolio.util.JsonRespuesta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * POST /api/enlaces/eliminar?id=...
 * Admin only (AdminFilter).
 */
@WebServlet("/api/enlaces/eliminar")
public class EliminarEnlaceServlet extends HttpServlet {

    private final EnlaceDAO enlaceDAO = new EnlaceDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = session == null ? null : (Usuario) session.getAttribute("usuario");
        if (usuario == null || !usuario.esAdmin()) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_UNAUTHORIZED, "No autorizado.");
            return;
        }

        String id = req.getParameter("id");
        if (id == null || id.isBlank()) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "Falta el id del enlace.");
            return;
        }

        try {
            if (enlaceDAO.buscarPorId(id) == null) {
                JsonRespuesta.error(resp, HttpServletResponse.SC_NOT_FOUND, "El enlace no existe.");
                return;
            }
            enlaceDAO.eliminar(id);
            JsonRespuesta.ok(resp);
        } catch (ArchivoDAO.DAOException e) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_GATEWAY, e.getMessage());
        }
    }
}
