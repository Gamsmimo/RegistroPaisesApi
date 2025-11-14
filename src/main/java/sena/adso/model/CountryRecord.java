package sena.adso.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

public class CountryRecord implements Serializable {

    private int id;
    private String codigoRegistro;
    private String nombrePais;
    private String nombreOfficial;
    private String codigoPais;
    private String capital;
    private String region;
    private String subregion;
    private long poblacion;
    private double area;
    private String idiomas;
    private String moneda;
    private String simboloMoneda;
    private String banderaUrl;
    private double latitud;
    private double longitud;
    private String nombreViajero;
    private String emailViajero;
    private LocalDate fechaVisita;
    private int duracionEstadia;
    private String proposito;
    private int calificacion;
    private String experiencia;
    private boolean recomendado;
    private LocalDateTime fechaRegistro;

    // Constructores
    public CountryRecord() {
    }

    public CountryRecord(String codigoRegistro, String nombrePais, String nombreOfficial,
            String capital, String region, long poblacion, String nombreViajero,
            String emailViajero, LocalDate fechaVisita, int duracionEstadia,
            String proposito, int calificacion, String experiencia, boolean recomendado) {
        this.codigoRegistro = codigoRegistro;
        this.nombrePais = nombrePais;
        this.nombreOfficial = nombreOfficial;
        this.capital = capital;
        this.region = region;
        this.poblacion = poblacion;
        this.nombreViajero = nombreViajero;
        this.emailViajero = emailViajero;
        this.fechaVisita = fechaVisita;
        this.duracionEstadia = duracionEstadia;
        this.proposito = proposito;
        this.calificacion = calificacion;
        this.experiencia = experiencia;
        this.recomendado = recomendado;
        this.fechaRegistro = LocalDateTime.now();
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCodigoRegistro() {
        return codigoRegistro;
    }

    public void setCodigoRegistro(String codigoRegistro) {
        this.codigoRegistro = codigoRegistro;
    }

    public String getNombrePais() {
        return nombrePais;
    }

    public void setNombrePais(String nombrePais) {
        this.nombrePais = nombrePais;
    }

    public String getNombreOfficial() {
        return nombreOfficial;
    }

    public void setNombreOfficial(String nombreOfficial) {
        this.nombreOfficial = nombreOfficial;
    }

    public String getCodigoPais() {
        return codigoPais;
    }

    public void setCodigoPais(String codigoPais) {
        this.codigoPais = codigoPais;
    }

    public String getCapital() {
        return capital;
    }

    public void setCapital(String capital) {
        this.capital = capital;
    }

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getSubregion() {
        return subregion;
    }

    public void setSubregion(String subregion) {
        this.subregion = subregion;
    }

    public long getPoblacion() {
        return poblacion;
    }

    public void setPoblacion(long poblacion) {
        this.poblacion = poblacion;
    }

    public double getArea() {
        return area;
    }

    public void setArea(double area) {
        this.area = area;
    }

    public String getIdiomas() {
        return idiomas;
    }

    public void setIdiomas(String idiomas) {
        this.idiomas = idiomas;
    }

    public String getMoneda() {
        return moneda;
    }

    public void setMoneda(String moneda) {
        this.moneda = moneda;
    }

    public String getSimboloMoneda() {
        return simboloMoneda;
    }

    public void setSimboloMoneda(String simboloMoneda) {
        this.simboloMoneda = simboloMoneda;
    }

    public String getBanderaUrl() {
        return banderaUrl;
    }

    public void setBanderaUrl(String banderaUrl) {
        this.banderaUrl = banderaUrl;
    }

    public double getLatitud() {
        return latitud;
    }

    public void setLatitud(double latitud) {
        this.latitud = latitud;
    }

    public double getLongitud() {
        return longitud;
    }

    public void setLongitud(double longitud) {
        this.longitud = longitud;
    }

    public String getNombreViajero() {
        return nombreViajero;
    }

    public void setNombreViajero(String nombreViajero) {
        this.nombreViajero = nombreViajero;
    }

    public String getEmailViajero() {
        return emailViajero;
    }

    public void setEmailViajero(String emailViajero) {
        this.emailViajero = emailViajero;
    }

    public LocalDate getFechaVisita() {
        return fechaVisita;
    }

    public void setFechaVisita(LocalDate fechaVisita) {
        this.fechaVisita = fechaVisita;
    }

    public int getDuracionEstadia() {
        return duracionEstadia;
    }

    public void setDuracionEstadia(int duracionEstadia) {
        this.duracionEstadia = duracionEstadia;
    }

    public String getProposito() {
        return proposito;
    }

    public void setProposito(String proposito) {
        this.proposito = proposito;
    }

    public int getCalificacion() {
        return calificacion;
    }

    public void setCalificacion(int calificacion) {
        this.calificacion = calificacion;
    }

    public String getExperiencia() {
        return experiencia;
    }

    public void setExperiencia(String experiencia) {
        this.experiencia = experiencia;
    }

    public boolean isRecomendado() {
        return recomendado;
    }

    public void setRecomendado(boolean recomendado) {
        this.recomendado = recomendado;
    }

    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDateTime fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    @Override
    public String toString() {
        return "CountryRecord{" + "id=" + id + ", nombrePais=" + nombrePais
                + ", nombreViajero=" + nombreViajero + ", fechaVisita=" + fechaVisita + '}';
    }
}
