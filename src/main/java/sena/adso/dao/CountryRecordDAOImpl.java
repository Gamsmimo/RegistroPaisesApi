package sena.adso.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import sena.adso.model.CountryRecord;
import sena.adso.util.DatabaseConnection;

public class CountryRecordDAOImpl implements CountryRecordDAO {

    @Override
    public List<CountryRecord> getAll() {
        List<CountryRecord> countries = new ArrayList<>();
        String sql = "SELECT * FROM country_record ORDER BY fecha_registro DESC";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                countries.add(mapResultSetToCountry(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return countries;
    }

    @Override
    public CountryRecord getById(int id) {
        String sql = "SELECT * FROM country_record WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToCountry(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean create(CountryRecord country) {
        String sql = "INSERT INTO country_record (codigo_registro, nombre_pais, nombre_official, "
                + "codigo_pais, capital, region, subregion, poblacion, area, idiomas, "
                + "moneda, simbolo_moneda, bandera_url, latitud, longitud, nombre_viajero, "
                + "email_viajero, fecha_visita, duracion_estadia, proposito, calificacion, "
                + "experiencia, recomendado) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            setCountryParameters(stmt, country);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Métodos auxiliares para mapear ResultSet
    private CountryRecord mapResultSetToCountry(ResultSet rs) throws SQLException {
        CountryRecord country = new CountryRecord();
        country.setId(rs.getInt("id"));
        country.setCodigoRegistro(rs.getString("codigo_registro"));
        country.setNombrePais(rs.getString("nombre_pais"));
        country.setNombreOfficial(rs.getString("nombre_official"));
        country.setCodigoPais(rs.getString("codigo_pais"));
        country.setCapital(rs.getString("capital"));
        country.setRegion(rs.getString("region"));
        country.setSubregion(rs.getString("subregion"));
        country.setPoblacion(rs.getLong("poblacion"));
        country.setArea(rs.getDouble("area"));
        country.setIdiomas(rs.getString("idiomas"));
        country.setMoneda(rs.getString("moneda"));
        country.setSimboloMoneda(rs.getString("simbolo_moneda"));
        country.setBanderaUrl(rs.getString("bandera_url"));
        country.setLatitud(rs.getDouble("latitud"));
        country.setLongitud(rs.getDouble("longitud"));
        country.setNombreViajero(rs.getString("nombre_viajero"));
        country.setEmailViajero(rs.getString("email_viajero"));
        country.setFechaVisita(rs.getDate("fecha_visita").toLocalDate());
        country.setDuracionEstadia(rs.getInt("duracion_estadia"));
        country.setProposito(rs.getString("proposito"));
        country.setCalificacion(rs.getInt("calificacion"));
        country.setExperiencia(rs.getString("experiencia"));
        country.setRecomendado(rs.getBoolean("recomendado"));
        country.setFechaRegistro(rs.getTimestamp("fecha_registro").toLocalDateTime());

        return country;
    }

    private void setCountryParameters(PreparedStatement stmt, CountryRecord country) throws SQLException {
        stmt.setString(1, country.getCodigoRegistro());
        stmt.setString(2, country.getNombrePais());
        stmt.setString(3, country.getNombreOfficial());
        stmt.setString(4, country.getCodigoPais());
        stmt.setString(5, country.getCapital());
        stmt.setString(6, country.getRegion());
        stmt.setString(7, country.getSubregion());
        stmt.setLong(8, country.getPoblacion());
        stmt.setDouble(9, country.getArea());
        stmt.setString(10, country.getIdiomas());
        stmt.setString(11, country.getMoneda());
        stmt.setString(12, country.getSimboloMoneda());
        stmt.setString(13, country.getBanderaUrl());
        stmt.setDouble(14, country.getLatitud());
        stmt.setDouble(15, country.getLongitud());
        stmt.setString(16, country.getNombreViajero());
        stmt.setString(17, country.getEmailViajero());
        stmt.setDate(18, Date.valueOf(country.getFechaVisita()));
        stmt.setInt(19, country.getDuracionEstadia());
        stmt.setString(20, country.getProposito());
        stmt.setInt(21, country.getCalificacion());
        stmt.setString(22, country.getExperiencia());
        stmt.setBoolean(23, country.isRecomendado());
    }

    @Override
    public boolean update(CountryRecord country) {
        String sql = "UPDATE country_record SET codigo_registro=?, nombre_pais=?, nombre_official=?, "
                + "codigo_pais=?, capital=?, region=?, subregion=?, poblacion=?, area=?, idiomas=?, "
                + "moneda=?, simbolo_moneda=?, bandera_url=?, latitud=?, longitud=?, nombre_viajero=?, "
                + "email_viajero=?, fecha_visita=?, duracion_estadia=?, proposito=?, calificacion=?, "
                + "experiencia=?, recomendado=? WHERE id=?";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            setCountryParameters(stmt, country);
            stmt.setInt(24, country.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM country_record WHERE id = ?";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<CountryRecord> search(String query) {
        List<CountryRecord> countries = new ArrayList<>();
        String sql = "SELECT * FROM country_record WHERE nombre_pais LIKE ? OR region LIKE ? OR nombre_viajero LIKE ? ORDER BY fecha_registro DESC";

        try (Connection conn = DatabaseConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            String searchTerm = "%" + query + "%";
            stmt.setString(1, searchTerm);
            stmt.setString(2, searchTerm);
            stmt.setString(3, searchTerm);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    countries.add(mapResultSetToCountry(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return countries;
    }
}
