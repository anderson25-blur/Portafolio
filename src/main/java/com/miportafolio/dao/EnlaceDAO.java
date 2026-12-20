package com.miportafolio.dao;

import com.miportafolio.config.HttpClientProvider;
import com.miportafolio.config.SupabaseConfig;
import com.miportafolio.model.Enlace;
import okhttp3.HttpUrl;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class EnlaceDAO {

    private static final MediaType JSON = MediaType.parse("application/json; charset=utf-8");
    private static final String TABLA = "/enlace";

    private final SupabaseConfig config;
    private final OkHttpClient http;

    public EnlaceDAO() {
        this.config = SupabaseConfig.get();
        this.http = HttpClientProvider.client();
    }

    public Enlace insertar(Enlace e) throws ArchivoDAO.DAOException {
        JSONObject body = new JSONObject();
        body.put("unidad", e.getUnidad());
        body.put("semana", e.getSemana());
        body.put("titulo", e.getTitulo());
        body.put("url", e.getUrl());
        body.put("descripcion", e.getDescripcion() == null ? "" : e.getDescripcion());
        body.put("creado_por", e.getCreadoPor());

        Request request = new Request.Builder()
                .url(config.restEndpoint(TABLA))
                .addHeader("apikey", config.getServiceRoleKey())
                .addHeader("Authorization", "Bearer " + config.getServiceRoleKey())
                .addHeader("Content-Type", "application/json")
                .addHeader("Prefer", "return=representation")
                .post(RequestBody.create(body.toString(), JSON))
                .build();

        try (Response response = http.newCall(request).execute()) {
            String raw = response.body() != null ? response.body().string() : "[]";
            if (!response.isSuccessful()) {
                throw new ArchivoDAO.DAOException("No se pudo guardar el enlace: " + raw);
            }
            JSONArray arr = new JSONArray(raw);
            if (arr.isEmpty()) throw new ArchivoDAO.DAOException("Supabase no devolvió el registro insertado.");
            return Enlace.desdeJson(arr.getJSONObject(0));
        } catch (IOException ex) {
            throw new ArchivoDAO.DAOException("Error de red guardando el enlace: " + ex.getMessage());
        }
    }

    public List<Enlace> listarPorUnidadSemana(int unidad, int semana) throws ArchivoDAO.DAOException {
        HttpUrl url = HttpUrl.parse(config.restEndpoint(TABLA)).newBuilder()
                .addQueryParameter("select", "*")
                .addQueryParameter("unidad", "eq." + unidad)
                .addQueryParameter("semana", "eq." + semana)
                .addQueryParameter("order", "creado_en.asc")
                .build();
        return listar(url);
    }

    public List<Enlace> listarTodos() throws ArchivoDAO.DAOException {
        HttpUrl url = HttpUrl.parse(config.restEndpoint(TABLA)).newBuilder()
                .addQueryParameter("select", "*")
                .addQueryParameter("order", "unidad.asc,semana.asc,creado_en.asc")
                .build();
        return listar(url);
    }

    public Enlace buscarPorId(String id) throws ArchivoDAO.DAOException {
        HttpUrl url = HttpUrl.parse(config.restEndpoint(TABLA)).newBuilder()
                .addQueryParameter("select", "*")
                .addQueryParameter("id", "eq." + id)
                .build();
        List<Enlace> r = listar(url);
        return r.isEmpty() ? null : r.get(0);
    }

    public void eliminar(String id) throws ArchivoDAO.DAOException {
        HttpUrl url = HttpUrl.parse(config.restEndpoint(TABLA)).newBuilder()
                .addQueryParameter("id", "eq." + id)
                .build();

        Request request = new Request.Builder()
                .url(url)
                .addHeader("apikey", config.getServiceRoleKey())
                .addHeader("Authorization", "Bearer " + config.getServiceRoleKey())
                .delete()
                .build();

        try (Response response = http.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                String raw = response.body() != null ? response.body().string() : "";
                throw new ArchivoDAO.DAOException("No se pudo eliminar el enlace: " + raw);
            }
        } catch (IOException ex) {
            throw new ArchivoDAO.DAOException("Error de red eliminando el enlace: " + ex.getMessage());
        }
    }

    private List<Enlace> listar(HttpUrl url) throws ArchivoDAO.DAOException {
        Request request = new Request.Builder()
                .url(url)
                .addHeader("apikey", config.getServiceRoleKey())
                .addHeader("Authorization", "Bearer " + config.getServiceRoleKey())
                .get()
                .build();

        try (Response response = http.newCall(request).execute()) {
            String raw = response.body() != null ? response.body().string() : "[]";
            if (!response.isSuccessful()) {
                throw new ArchivoDAO.DAOException("Error consultando enlaces: " + raw);
            }
            JSONArray arr = new JSONArray(raw);
            List<Enlace> out = new ArrayList<>();
            for (int i = 0; i < arr.length(); i++) {
                out.add(Enlace.desdeJson(arr.getJSONObject(i)));
            }
            return out;
        } catch (IOException ex) {
            throw new ArchivoDAO.DAOException("Error de red consultando enlaces: " + ex.getMessage());
        }
    }
}
