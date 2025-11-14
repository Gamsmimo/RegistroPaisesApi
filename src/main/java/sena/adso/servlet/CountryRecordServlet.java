package sena.adso.servlet;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import sena.adso.dao.CountryRecordDAO;
import sena.adso.dao.CountryRecordDAOImpl;
import sena.adso.model.CountryRecord;
import sena.adso.util.LocalDateAdapter;
import sena.adso.util.LocalDateTimeAdapter;

@WebServlet(name = "CountryRecordServlet", urlPatterns = {"/country", "/api/country"})
public class CountryRecordServlet extends HttpServlet {

    private CountryRecordDAO countryDAO;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        countryDAO = new CountryRecordDAOImpl();
        gson = new GsonBuilder()
                .registerTypeAdapter(LocalDate.class, new LocalDateAdapter())
                .registerTypeAdapter(LocalDateTime.class, new LocalDateTimeAdapter())
                .create();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // CORS Headers
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();

        String action = request.getParameter("action");

        try {
            if (action == null) {
                sendError(response, out, "Parámetro 'action' requerido");
                return;
            }

            switch (action) {
                case "getAll":
                    List<CountryRecord> countries = countryDAO.getAll();
                    out.write(gson.toJson(countries));
                    break;

                case "getById":
                    String idParam = request.getParameter("id");
                    if (idParam == null) {
                        sendError(response, out, "ID requerido");
                        return;
                    }
                    int id = Integer.parseInt(idParam);
                    CountryRecord country = countryDAO.getById(id);
                    if (country != null) {
                        out.write(gson.toJson(country));
                    } else {
                        sendError(response, out, "Registro no encontrado");
                    }
                    break;

                case "search":
                    String query = request.getParameter("query");
                    if (query == null) {
                        query = "";
                    }
                    out.write(gson.toJson(countryDAO.search(query)));
                    break;

                case "getExternal":
                    getCountryFromAPI(request, response, out);
                    break;

                default:
                    sendError(response, out, "Acción no válida: " + action);
            }
        } catch (NumberFormatException e) {
            sendError(response, out, "ID inválido");
        } catch (Exception e) {
            sendError(response, out, "Error del servidor: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();

        String action = request.getParameter("action");

        try {
            if (action == null) {
                sendError(response, out, "Parámetro 'action' requerido");
                return;
            }

            switch (action) {
                case "create":
                    createRecord(request, response, out);
                    break;

                case "update":
                    updateRecord(request, response, out);
                    break;

                default:
                    sendError(response, out, "Acción no válida: " + action);
            }
        } catch (Exception e) {
            sendError(response, out, "Error: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();

        try {
            String idParam = request.getParameter("id");
            if (idParam == null) {
                sendError(response, out, "ID requerido");
                return;
            }

            int id = Integer.parseInt(idParam);
            boolean success = countryDAO.delete(id);

            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", success ? "Registro eliminado exitosamente" : "Error al eliminar registro");

            out.write(gson.toJson(result));
        } catch (NumberFormatException e) {
            sendError(response, out, "ID inválido");
        } catch (Exception e) {
            sendError(response, out, "Error al eliminar: " + e.getMessage());
        }
    }

    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        response.setStatus(HttpServletResponse.SC_OK);
    }

    private void getCountryFromAPI(HttpServletRequest request, HttpServletResponse response, PrintWriter out) throws IOException {
        String countryName = request.getParameter("country");

        if (countryName == null || countryName.trim().isEmpty()) {
            sendError(response, out, "Nombre de país requerido");
            return;
        }

        String apiUrl = "https://restcountries.com/v3.1/name/" + URLEncoder.encode(countryName, "UTF-8");

        try {
            URL url = new URL(apiUrl);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Accept", "application/json");
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);

            int responseCode = conn.getResponseCode();

            if (responseCode == 200) {
                BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                StringBuilder apiResponse = new StringBuilder();
                String line;
                while ((line = br.readLine()) != null) {
                    apiResponse.append(line);
                }
                br.close();

                out.write(apiResponse.toString());
            } else if (responseCode == 404) {
                sendError(response, out, "País no encontrado: " + countryName);
            } else {
                sendError(response, out, "Error en API externa. Código: " + responseCode);
            }
        } catch (IOException e) {
            sendError(response, out, "Error de conexión con la API: " + e.getMessage());
        }
    }

    private void createRecord(HttpServletRequest request, HttpServletResponse response, PrintWriter out) {
        try {
            CountryRecord country = mapRequestToCountry(request);
            country.setCodigoRegistro(generateCodigoRegistro());
            country.setFechaRegistro(LocalDateTime.now());

            boolean success = countryDAO.create(country);

            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", success ? "Registro creado exitosamente" : "Error al crear registro");
            result.put("codigoRegistro", country.getCodigoRegistro());

            out.write(gson.toJson(result));
        } catch (Exception e) {
            sendError(response, out, "Error al crear registro: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void updateRecord(HttpServletRequest request, HttpServletResponse response, PrintWriter out) {
        try {
            CountryRecord country = mapRequestToCountry(request);
            String idParam = request.getParameter("id");
            if (idParam == null) {
                sendError(response, out, "ID requerido");
                return;
            }
            country.setId(Integer.parseInt(idParam));

            boolean success = countryDAO.update(country);

            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", success ? "Registro actualizado exitosamente" : "Error al actualizar registro");

            out.write(gson.toJson(result));
        } catch (Exception e) {
            sendError(response, out, "Error al actualizar: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private CountryRecord mapRequestToCountry(HttpServletRequest request) {
        CountryRecord country = new CountryRecord();

        country.setNombrePais(getParameter(request, "nombrePais"));
        country.setNombreOfficial(getParameter(request, "nombreOfficial"));
        country.setCodigoPais(getParameter(request, "codigoPais"));
        country.setCapital(getParameter(request, "capital"));
        country.setRegion(getParameter(request, "region"));
        country.setSubregion(getParameter(request, "subregion"));

        String poblacionStr = getParameter(request, "poblacion");
        if (poblacionStr != null && !poblacionStr.isEmpty()) {
            try {
                country.setPoblacion(Long.parseLong(poblacionStr));
            } catch (NumberFormatException e) {
                country.setPoblacion(0L);
            }
        }

        String areaStr = getParameter(request, "area");
        if (areaStr != null && !areaStr.isEmpty()) {
            try {
                country.setArea(Double.parseDouble(areaStr));
            } catch (NumberFormatException e) {
                country.setArea(0.0);
            }
        }

        country.setIdiomas(getParameter(request, "idiomas"));
        country.setMoneda(getParameter(request, "moneda"));
        country.setSimboloMoneda(getParameter(request, "simboloMoneda"));
        country.setBanderaUrl(getParameter(request, "banderaUrl"));

        String latitudStr = getParameter(request, "latitud");
        if (latitudStr != null && !latitudStr.isEmpty()) {
            try {
                country.setLatitud(Double.parseDouble(latitudStr));
            } catch (NumberFormatException e) {
                country.setLatitud(0.0);
            }
        }

        String longitudStr = getParameter(request, "longitud");
        if (longitudStr != null && !longitudStr.isEmpty()) {
            try {
                country.setLongitud(Double.parseDouble(longitudStr));
            } catch (NumberFormatException e) {
                country.setLongitud(0.0);
            }
        }

        country.setNombreViajero(getParameter(request, "nombreViajero"));
        country.setEmailViajero(getParameter(request, "emailViajero"));

        String fechaVisitaStr = getParameter(request, "fechaVisita");
        if (fechaVisitaStr != null && !fechaVisitaStr.isEmpty()) {
            try {
                country.setFechaVisita(LocalDate.parse(fechaVisitaStr));
            } catch (Exception e) {
                country.setFechaVisita(LocalDate.now());
            }
        }

        String duracionStr = getParameter(request, "duracionEstadia");
        if (duracionStr != null && !duracionStr.isEmpty()) {
            try {
                country.setDuracionEstadia(Integer.parseInt(duracionStr));
            } catch (NumberFormatException e) {
                country.setDuracionEstadia(0);
            }
        }

        country.setProposito(getParameter(request, "proposito"));

        String calificacionStr = getParameter(request, "calificacion");
        if (calificacionStr != null && !calificacionStr.isEmpty()) {
            try {
                int calificacion = Integer.parseInt(calificacionStr);
                country.setCalificacion(calificacion >= 1 && calificacion <= 10 ? calificacion : 5);
            } catch (NumberFormatException e) {
                country.setCalificacion(5);
            }
        }

        country.setExperiencia(getParameter(request, "experiencia"));

        String recomendadoStr = getParameter(request, "recomendado");
        country.setRecomendado("true".equalsIgnoreCase(recomendadoStr) || "1".equals(recomendadoStr));

        return country;
    }

    private String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return (value != null && !value.trim().isEmpty()) ? value.trim() : null;
    }

    private String generateCodigoRegistro() {
        return "VIAJE-" + System.currentTimeMillis();
    }

    private void sendError(HttpServletResponse response, PrintWriter out, String message) {
        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", message);
        out.write(gson.toJson(error));
    }
}
