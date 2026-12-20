package com.miportafolio.model;

import org.json.JSONObject;

import java.io.Serializable;

/**
 * Representa un enlace (video, repositorio, demo, etc.) asociado a una unidad y semana.
 * Se guarda en la tabla `enlace` de Supabase.
 */
public class Enlace implements Serializable {

    private String id;
    private Integer unidad;
    private Integer semana;
    private String titulo;
    private String url;
    private String descripcion;
    private String creadoPor;
    private String creadoEn;

    public Enlace() {}

    public static Enlace desdeJson(JSONObject json) {
        Enlace e = new Enlace();
        e.id = json.optString("id", null);
        e.unidad = json.isNull("unidad") ? null : json.optInt("unidad");
        e.semana = json.isNull("semana") ? null : json.optInt("semana");
        e.titulo = json.optString("titulo", null);
        e.url = json.optString("url", null);
        e.descripcion = json.optString("descripcion", null);
        e.creadoPor = json.optString("creado_por", null);
        e.creadoEn = json.optString("creado_en", null);
        return e;
    }

    public JSONObject aJsonPublico() {
        JSONObject o = new JSONObject();
        o.put("id", id);
        o.put("unidad", unidad);
        o.put("semana", semana);
        o.put("titulo", titulo);
        o.put("url", url);
        o.put("descripcion", descripcion == null ? "" : descripcion);
        o.put("creadoEn", creadoEn);
        return o;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public Integer getUnidad() { return unidad; }
    public void setUnidad(Integer unidad) { this.unidad = unidad; }
    public Integer getSemana() { return semana; }
    public void setSemana(Integer semana) { this.semana = semana; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getUrl() { return url; }
    public void setUrl(String url) { this.url = url; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getCreadoPor() { return creadoPor; }
    public void setCreadoPor(String creadoPor) { this.creadoPor = creadoPor; }
    public String getCreadoEn() { return creadoEn; }
    public void setCreadoEn(String creadoEn) { this.creadoEn = creadoEn; }
}
