package com.miportafolio.controller;

import com.miportafolio.dao.ArchivoDAO;
import com.miportafolio.dao.EnlaceDAO;
import com.miportafolio.model.Enlace;
import com.miportafolio.model.Usuario;
import com.miportafolio.util.JsonRespuesta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;

/**
 * POST /api/enlaces  (admin only, enforced by AdminFilter)
 * Body JSON: { "unidad":1, "semana":1, "titulo":"...", "url":"https://...", "descripcion":"..." }
 */
@WebServlet("/api/enlaces/crear")
public class CrearEnlaceServlet extends HttpServlet {

    private final EnlaceDAO enlaceDAO = new EnlaceDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = session == null ? null : (Usuario) session.getAttribute("usuario");
        if (usuario == null || !usuario.esAdmin()) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_UNAUTHORIZED, "No autorizado.");
            return;
        }

        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = req.getReader()) {
            String line;
            while ((line = br.readLine()) != null) sb.append(line);
        }

        JSONObject body;
        try {
            body = new JSONObject(sb.toString());
        } catch (Exception e) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "JSON inválido.");
            return;
        }

        int unidad;
        int semana;
        String titulo = body.optString("titulo", "").trim();
        String url = body.optString("url", "").trim();
        String descripcion = body.optString("descripcion", "").trim();

        try {
            unidad = body.getInt("unidad");
            semana = body.getInt("semana");
        } catch (Exception e) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "unidad y semana son obligatorios.");
            return;
        }

        if (unidad < 1 || unidad > 4) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "La unidad debe estar entre 1 y 4.");
            return;
        }
        if (semana < 1 || semana > 16) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "La semana debe estar entre 1 y 16.");
            return;
        }
        if (titulo.isEmpty() || titulo.length() > 120) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "El título es obligatorio (máx. 120 caracteres).");
            return;
        }
        if (descripcion.length() > 200) {
            descripcion = descripcion.substring(0, 200);
        }
        if (!urlValida(url)) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "La URL debe ser válida y empezar con http:// o https://");
            return;
        }

        Enlace e = new Enlace();
        e.setUnidad(unidad);
        e.setSemana(semana);
        e.setTitulo(titulo);
        e.setUrl(url);
        e.setDescripcion(descripcion);
        e.setCreadoPor(usuario.getEmail());

        try {
            Enlace creado = enlaceDAO.insertar(e);
            JSONObject out = new JSONObject();
            out.put("ok", true);
            out.put("enlace", creado.aJsonPublico());
            JsonRespuesta.ok(resp, out);
        } catch (ArchivoDAO.DAOException ex) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_GATEWAY, ex.getMessage());
        }
    }

    private boolean urlValida(String url) {
        if (url == null || url.isBlank()) return false;
        if (url.length() > 1500) return false;
        try {
            URI u = new URI(url);
            String scheme = u.getScheme();
            if (scheme == null) return false;
            scheme = scheme.toLowerCase();
            if (!scheme.equals("http") && !scheme.equals("https")) return false;
            return u.getHost() != null && !u.getHost().isBlank();
        } catch (URISyntaxException ex) {
            return false;
        }
    }
}
