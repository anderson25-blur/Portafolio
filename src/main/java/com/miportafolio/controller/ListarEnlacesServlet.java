package com.miportafolio.controller;

import com.miportafolio.dao.ArchivoDAO;
import com.miportafolio.dao.EnlaceDAO;
import com.miportafolio.model.Enlace;
import com.miportafolio.util.JsonRespuesta;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.IOException;
import java.util.List;

/**
 * GET /api/enlaces
 * GET /api/enlaces?unidad=1&semana=2
 * Lectura pública.
 */
@WebServlet("/api/enlaces")
public class ListarEnlacesServlet extends HttpServlet {

    private final EnlaceDAO enlaceDAO = new EnlaceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String unidadParam = req.getParameter("unidad");
        String semanaParam = req.getParameter("semana");

        try {
            List<Enlace> resultado;
            if (unidadParam != null && semanaParam != null) {
                int unidad = Integer.parseInt(unidadParam);
                int semana = Integer.parseInt(semanaParam);
                resultado = enlaceDAO.listarPorUnidadSemana(unidad, semana);
            } else {
                resultado = enlaceDAO.listarTodos();
            }

            JSONArray arr = new JSONArray();
            for (Enlace e : resultado) arr.put(e.aJsonPublico());

            JSONObject data = new JSONObject();
            data.put("ok", true);
            data.put("enlaces", arr);
            JsonRespuesta.ok(resp, data);

        } catch (NumberFormatException e) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_REQUEST, "unidad y semana deben ser números.");
        } catch (ArchivoDAO.DAOException e) {
            JsonRespuesta.error(resp, HttpServletResponse.SC_BAD_GATEWAY, e.getMessage());
        }
    }
}
