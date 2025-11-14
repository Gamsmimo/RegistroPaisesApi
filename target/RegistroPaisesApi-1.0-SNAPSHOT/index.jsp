<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sistema de Registro de Países</title>

        <!-- Bootstrap 5 CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <!-- DataTables CSS -->
        <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">

        <style>
            :root {
                --primary-color: #667eea;
                --secondary-color: #764ba2;
                --success-color: #28a745;
                --warning-color: #ffc107;
                --danger-color: #dc3545;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                padding: 20px;
            }

            .glass-card {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(10px);
                border-radius: 15px;
                box-shadow: 0 8px 32px rgba(0,0,0,0.1);
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .header-gradient {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                color: white;
            }

            .country-flag {
                width: 60px;
                height: 40px;
                object-fit: cover;
                border-radius: 4px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            }

            .stat-card {
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: white;
                border-radius: 10px;
                padding: 15px;
                text-align: center;
            }

            .stat-number {
                font-size: 2rem;
                font-weight: bold;
                margin-bottom: 0;
            }

            .stat-label {
                font-size: 0.9rem;
                opacity: 0.9;
            }

            .btn-gradient {
                background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                border: none;
                color: white;
                transition: all 0.3s ease;
            }

            .btn-gradient:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
                color: white;
            }

            .table-hover tbody tr:hover {
                background-color: rgba(102, 126, 234, 0.1);
            }

            .loading-spinner {
                display: none;
                text-align: center;
                padding: 20px;
            }

            .fade-in {
                animation: fadeIn 0.5s ease-in;
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .search-suggestions {
                position: absolute;
                background: white;
                border: 1px solid #ddd;
                border-radius: 5px;
                max-height: 200px;
                overflow-y: auto;
                z-index: 1000;
                width: calc(100% - 30px);
                display: none;
            }

            .suggestion-item {
                padding: 10px;
                cursor: pointer;
                border-bottom: 1px solid #eee;
            }

            .suggestion-item:hover {
                background-color: #f8f9fa;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <!-- Header -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="glass-card p-4 header-gradient text-center">
                        <div class="d-flex align-items-center justify-content-center mb-3">
                            <i class="fas fa-globe-americas fa-3x me-3"></i>
                            <div>
                                <h1 class="mb-2">Sistema de Registro de Países</h1>
                                <p class="mb-0">Gestiona tu diario de viajes y explora información mundial</p>
                            </div>
                        </div>

                        <!-- Estadísticas -->
                        <div class="row mt-4">
                            <div class="col-md-3">
                                <div class="stat-card">
                                    <h3 class="stat-number" id="totalVisits">0</h3>
                                    <p class="stat-label">Total Visitas</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card">
                                    <h3 class="stat-number" id="avgRating">0</h3>
                                    <p class="stat-label">Rating Promedio</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card">
                                    <h3 class="stat-number" id="recommended">0%</h3>
                                    <p class="stat-label">Países Recomendados</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card">
                                    <h3 class="stat-number" id="totalCountries">0</h3>
                                    <p class="stat-label">Países Visitados</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <!-- Columna Izquierda: Búsqueda y Formulario -->
                <div class="col-lg-6">
                    <!-- Búsqueda de País -->
                    <div class="glass-card p-4 mb-4">
                        <h3 class="mb-4">
                            <i class="fas fa-search me-2"></i>Buscar País
                        </h3>

                        <div class="mb-3 position-relative">
                            <label class="form-label">Nombre del País:</label>
                            <input type="text" id="searchCountry" class="form-control form-control-lg" 
                                   placeholder="Ejemplo: Colombia, España, Argentina...">
                            <div id="searchSuggestions" class="search-suggestions"></div>
                        </div>

                        <button class="btn btn-gradient w-100 btn-lg" onclick="searchCountry()">
                            <i class="fas fa-search me-2"></i>Buscar Información
                        </button>

                        <div id="countryResult" class="mt-4"></div>
                    </div>

                    <!-- Formulario de Registro -->
                    <div class="glass-card p-4">
                        <h3 class="mb-4">
                            <i class="fas fa-plane me-2"></i>Registrar Visita
                        </h3>

                        <form id="visitForm">
                            <input type="hidden" id="recordId">
                            <input type="hidden" id="codigoRegistro">

                            <!-- Campos ocultos para datos de la API -->
                            <input type="hidden" id="nombreOfficial">
                            <input type="hidden" id="codigoPais">
                            <input type="hidden" id="capital">
                            <input type="hidden" id="region">
                            <input type="hidden" id="subregion">
                            <input type="hidden" id="poblacion">
                            <input type="hidden" id="area">
                            <input type="hidden" id="idiomas">
                            <input type="hidden" id="moneda">
                            <input type="hidden" id="simboloMoneda">
                            <input type="hidden" id="banderaUrl">
                            <input type="hidden" id="latitud">
                            <input type="hidden" id="longitud">

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">País Visitado *</label>
                                    <input type="text" id="nombrePais" class="form-control" required readonly>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Tu Nombre *</label>
                                    <input type="text" id="nombreViajero" class="form-control" required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Email *</label>
                                    <input type="email" id="emailViajero" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Fecha de Visita *</label>
                                    <input type="date" id="fechaVisita" class="form-control" required>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Duración (días) *</label>
                                    <input type="number" id="duracionEstadia" class="form-control" min="1" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Propósito *</label>
                                    <select id="proposito" class="form-select" required>
                                        <option value="">Seleccionar...</option>
                                        <option value="Turismo">Turismo</option>
                                        <option value="Negocios">Negocios</option>
                                        <option value="Estudio">Estudio</option>
                                        <option value="Otro">Otro</option>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Calificación (1-10) *</label>
                                    <input type="number" id="calificacion" class="form-control" min="1" max="10" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">¿Recomendado? *</label>
                                    <select id="recomendado" class="form-select" required>
                                        <option value="">Seleccionar...</option>
                                        <option value="true">Sí</option>
                                        <option value="false">No</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Tu Experiencia</label>
                                <textarea id="experiencia" class="form-control" rows="3" 
                                          placeholder="Comparte tu experiencia de viaje..."></textarea>
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-gradient btn-lg">
                                    <i class="fas fa-save me-2"></i>Guardar Registro
                                </button>
                                <button type="button" class="btn btn-outline-secondary" onclick="clearForm()" id="cancelBtn" style="display: none;">
                                    <i class="fas fa-times me-2"></i>Cancelar
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Columna Derecha: Lista de Viajes -->
                <div class="col-lg-6">
                    <div class="glass-card p-4 h-100">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h3 class="mb-0">
                                <i class="fas fa-list me-2"></i>Mis Viajes Registrados
                            </h3>
                            <button class="btn btn-outline-primary btn-sm" onclick="loadVisits()">
                                <i class="fas fa-sync-alt me-1"></i>Actualizar
                            </button>
                        </div>

                        <div class="loading-spinner" id="tableLoading">
                            <div class="spinner-border text-primary" role="status">
                                <span class="visually-hidden">Cargando...</span>
                            </div>
                            <p class="mt-2">Cargando registros...</p>
                        </div>

                        <div class="table-responsive">
                            <table id="visitsTable" class="table table-hover" style="width:100%">
                                <thead>
                                    <tr>
                                        <th>País</th>
                                        <th>Fecha</th>
                                        <th>Duración</th>
                                        <th>Rating</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody></tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal para Confirmar Eliminación -->
        <div class="modal fade" id="deleteModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Confirmar Eliminación</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        ¿Estás seguro de que deseas eliminar este registro de viaje?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="button" class="btn btn-danger" id="confirmDelete">Eliminar</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Scripts -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>

        <script>
                                // Variables globales
                                let currentCountryData = null;
                                let dataTable = null;
                                let deleteId = null;

                                // Inicializar cuando el documento esté listo
                                $(document).ready(function () {
                                    initializeDataTable();
                                    loadVisits();
                                    setupEventListeners();
                                });

                                function setupEventListeners() {
                                    // Búsqueda con Enter
                                    $('#searchCountry').on('keypress', function (e) {
                                        if (e.key === 'Enter') {
                                            searchCountry();
                                        }
                                    });

                                    // Auto-sugerencias
                                    $('#searchCountry').on('input', function () {
                                        showSuggestions($(this).val());
                                    });

                                    // Submit del formulario
                                    $('#visitForm').on('submit', function (e) {
                                        e.preventDefault();
                                        saveVisit();
                                    });
                                }

                                function initializeDataTable() {
                                    dataTable = $('#visitsTable').DataTable({
                                        language: {
                                            url: '//cdn.datatables.net/plug-ins/1.13.4/i18n/es-ES.json'
                                        },
                                        columns: [
                                            {
                                                data: 'nombrePais',
                                                render: function (data, type, row) {
                                                    var flagHtml = '';
                                                    if (row.banderaUrl) {
                                                        flagHtml = '<img src="' + row.banderaUrl + '" class="country-flag me-2" alt="Bandera">';
                                                    }
                                                    return '<div class="d-flex align-items-center">' + flagHtml + '<span>' + data + '</span></div>';
                                                }
                                            },
                                            {
                                                data: 'fechaVisita',
                                                render: function (data) {
                                                    return new Date(data).toLocaleDateString('es-ES');
                                                }
                                            },
                                            {
                                                data: 'duracionEstadia',
                                                render: function (data) {
                                                    return data + ' días';
                                                }
                                            },
                                            {
                                                data: 'calificacion',
                                                render: function (data) {
                                                    return '<span class="badge bg-warning">' + data + '/10 ⭐</span>';
                                                }
                                            },
                                            {
                                                data: 'id',
                                                render: function (data, type, row) {
                                                    return '<div class="btn-group btn-group-sm">' +
                                                            '<button class="btn btn-outline-primary" onclick="editVisit(' + data + ')" title="Editar">' +
                                                            '<i class="fas fa-edit"></i></button>' +
                                                            '<button class="btn btn-outline-danger" onclick="confirmDelete(' + data + ')" title="Eliminar">' +
                                                            '<i class="fas fa-trash"></i></button></div>';
                                                },
                                                orderable: false
                                            }
                                        ]
                                    });
                                }

                                async function searchCountry() {
                                    const countryName = $('#searchCountry').val().trim();
                                    const resultDiv = $('#countryResult');

                                    if (!countryName) {
                                        showAlert('Por favor ingrese un nombre de país', 'warning');
                                        return;
                                    }

                                    resultDiv.html('<div class="text-center">' +
                                            '<div class="spinner-border text-primary" role="status">' +
                                            '<span class="visually-hidden">Buscando...</span></div>' +
                                            '<p class="mt-2">Buscando información del país...</p></div>').addClass('fade-in');

                                    try {
                                        const response = await fetch('https://restcountries.com/v3.1/name/' + encodeURIComponent(countryName));

                                        if (!response.ok) {
                                            throw new Error('País no encontrado');
                                        }

                                        const data = await response.json();
                                        currentCountryData = data[0];
                                        displayCountryInfo(currentCountryData);

                                    } catch (error) {
                                        resultDiv.html('<div class="alert alert-danger">' +
                                                '<i class="fas fa-exclamation-triangle me-2"></i>' +
                                                'No se pudo encontrar información del país "' + countryName + '". ' +
                                                'Verifica el nombre e intenta nuevamente.</div>');
                                    }
                                }

                                function displayCountryInfo(country) {
                                    const currencies = getCurrencies(country.currencies);
                                    const languages = getLanguages(country.languages);

                                    var flagHtml = '';
                                    if (country.flags && country.flags.png) {
                                        flagHtml = '<img src="' + country.flags.png + '" class="country-flag me-3" alt="Bandera">';
                                    }

                                    var capital = 'N/A';
                                    if (country.capital && country.capital[0]) {
                                        capital = country.capital[0];
                                    }

                                    $('#countryResult').html('<div class="fade-in">' +
                                            '<div class="d-flex align-items-center mb-3">' + flagHtml +
                                            '<div><h4 class="mb-1">' + (country.flag || '🌍') + ' ' + country.name.common + '</h4>' +
                                            '<p class="text-muted mb-0">' + (country.name.official || '') + '</p></div></div>' +
                                            '<div class="row"><div class="col-md-6">' +
                                            '<div class="mb-2"><strong>Capital:</strong> ' + capital + '</div>' +
                                            '<div class="mb-2"><strong>Región:</strong> ' + (country.region || 'N/A') + '</div>' +
                                            '<div class="mb-2"><strong>Subregión:</strong> ' + (country.subregion || 'N/A') + '</div>' +
                                            '<div class="mb-2"><strong>Población:</strong> ' + (country.population ? country.population.toLocaleString() : 'N/A') + '</div>' +
                                            '</div><div class="col-md-6">' +
                                            '<div class="mb-2"><strong>Área:</strong> ' + (country.area ? country.area.toLocaleString() + ' km²' : 'N/A') + '</div>' +
                                            '<div class="mb-2"><strong>Idiomas:</strong> ' + languages + '</div>' +
                                            '<div class="mb-2"><strong>Moneda:</strong> ' + currencies + '</div>' +
                                            '<div class="mb-2"><strong>Código:</strong> ' + (country.cca3 || 'N/A') + '</div>' +
                                            '</div></div>' +
                                            '<button class="btn btn-success mt-3" onclick="fillFormWithCountryData()">' +
                                            '<i class="fas fa-plus me-2"></i>Usar este país para registro</button></div>');

                                    // Llenar campos ocultos con datos de la API
                                    $('#nombrePais').val(country.name.common);
                                    $('#nombreOfficial').val(country.name.official);
                                    $('#codigoPais').val(country.cca3);
                                    $('#capital').val(capital);
                                    $('#region').val(country.region || '');
                                    $('#subregion').val(country.subregion || '');
                                    $('#poblacion').val(country.population || '');
                                    $('#area').val(country.area || '');
                                    $('#idiomas').val(languages);
                                    $('#moneda').val(currencies);
                                    $('#banderaUrl').val(country.flags ? country.flags.png : '');
                                    $('#latitud').val(country.latlng ? country.latlng[0] : '');
                                    $('#longitud').val(country.latlng ? country.latlng[1] : '');
                                }

                                async function saveVisit() {
                                    const formData = {
                                        id: $('#recordId').val() || 0,
                                        codigoRegistro: $('#codigoRegistro').val() || generateCode(),
                                        nombrePais: $('#nombrePais').val(),
                                        nombreOfficial: $('#nombreOfficial').val(),
                                        codigoPais: $('#codigoPais').val(),
                                        capital: $('#capital').val(),
                                        region: $('#region').val(),
                                        subregion: $('#subregion').val(),
                                        poblacion: $('#poblacion').val(),
                                        area: $('#area').val(),
                                        idiomas: $('#idiomas').val(),
                                        moneda: $('#moneda').val(),
                                        simboloMoneda: $('#simboloMoneda').val(),
                                        banderaUrl: $('#banderaUrl').val(),
                                        latitud: $('#latitud').val(),
                                        longitud: $('#longitud').val(),
                                        nombreViajero: $('#nombreViajero').val(),
                                        emailViajero: $('#emailViajero').val(),
                                        fechaVisita: $('#fechaVisita').val(),
                                        duracionEstadia: $('#duracionEstadia').val(),
                                        proposito: $('#proposito').val(),
                                        calificacion: $('#calificacion').val(),
                                        experiencia: $('#experiencia').val(),
                                        recomendado: $('#recomendado').val()
                                    };

                                    try {
                                        const action = formData.id ? 'update' : 'create';
                                        const url = 'country?action=' + action + (formData.id ? '&id=' + formData.id : '');

                                        const response = await fetch(url, {
                                            method: 'POST',
                                            headers: {
                                                'Content-Type': 'application/x-www-form-urlencoded',
                                            },
                                            body: new URLSearchParams(formData)
                                        });

                                        const result = await response.json();

                                        if (result.success) {
                                            showAlert('¡Registro guardado exitosamente!', 'success');
                                            clearForm();
                                            loadVisits();
                                        } else {
                                            showAlert('Error al guardar: ' + result.message, 'danger');
                                        }
                                    } catch (error) {
                                        showAlert('Error de conexión: ' + error.message, 'danger');
                                    }
                                }

                                async function loadVisits() {
                                    $('#tableLoading').show();

                                    try {
                                        const response = await fetch('country?action=getAll');
                                        const visits = await response.json();

                                        dataTable.clear();
                                        if (visits && visits.length > 0) {
                                            dataTable.rows.add(visits).draw();
                                            updateStatistics(visits);
                                        } else {
                                            dataTable.draw();
                                        }
                                    } catch (error) {
                                        showAlert('Error al cargar los registros', 'danger');
                                    } finally {
                                        $('#tableLoading').hide();
                                    }
                                }

                                function updateStatistics(visits) {
                                    $('#totalVisits').text(visits.length);

                                    const avgRating = visits.reduce(function (sum, visit) {
                                        return sum + visit.calificacion;
                                    }, 0) / visits.length;
                                    $('#avgRating').text(avgRating.toFixed(1));

                                    const recommended = visits.filter(function (visit) {
                                        return visit.recomendado;
                                    }).length;
                                    const recommendedPercent = visits.length > 0 ? ((recommended / visits.length) * 100).toFixed(0) : 0;
                                    $('#recommended').text(recommendedPercent + '%');

                                    const uniqueCountries = new Set(visits.map(function (visit) {
                                        return visit.nombrePais;
                                    })).size;
                                    $('#totalCountries').text(uniqueCountries);
                                }

                                async function editVisit(id) {
                                    try {
                                        const response = await fetch('country?action=getById&id=' + id);
                                        const visit = await response.json();

                                        if (visit) {
                                            // Llenar formulario con datos existentes
                                            Object.keys(visit).forEach(function (key) {
                                                const element = $('#' + key);
                                                if (element.length) {
                                                    element.val(visit[key]);
                                                }
                                            });

                                            $('#recordId').val(visit.id);
                                            $('#cancelBtn').show();

                                            // Scroll al formulario
                                            $('html, body').animate({
                                                scrollTop: $('#visitForm').offset().top - 100
                                            }, 500);
                                        }
                                    } catch (error) {
                                        showAlert('Error al cargar el registro', 'danger');
                                    }
                                }

                                function confirmDelete(id) {
                                    deleteId = id;
                                    $('#deleteModal').modal('show');
                                }

                                async function deleteVisit() {
                                    try {
                                        const response = await fetch('country?id=' + deleteId, {
                                            method: 'DELETE'
                                        });

                                        const result = await response.json();

                                        if (result.success) {
                                            showAlert('Registro eliminado exitosamente', 'success');
                                            loadVisits();
                                        } else {
                                            showAlert('Error al eliminar: ' + result.message, 'danger');
                                        }
                                    } catch (error) {
                                        showAlert('Error de conexión', 'danger');
                                    } finally {
                                        $('#deleteModal').modal('hide');
                                    }
                                }

                                function clearForm() {
                                    $('#visitForm')[0].reset();
                                    $('#recordId').val('');
                                    $('#codigoRegistro').val('');
                                    $('#cancelBtn').hide();
                                    $('#nombrePais').prop('readonly', false);
                                }

                                function fillFormWithCountryData() {
                                    $('#nombrePais').prop('readonly', true);
                                    $('html, body').animate({
                                        scrollTop: $('#visitForm').offset().top - 100
                                    }, 500);
                                }

                                function generateCode() {
                                    return 'VIAJE-' + Date.now();
                                }

                                function getCurrencies(currencies) {
                                    if (!currencies)
                                        return 'N/A';
                                    var currencyArray = [];
                                    for (var key in currencies) {
                                        if (currencies.hasOwnProperty(key)) {
                                            currencyArray.push(currencies[key].name + ' (' + currencies[key].symbol + ')');
                                        }
                                    }
                                    return currencyArray.join(', ');
                                }

                                function getLanguages(languages) {
                                    if (!languages)
                                        return 'N/A';
                                    var languageArray = [];
                                    for (var key in languages) {
                                        if (languages.hasOwnProperty(key)) {
                                            languageArray.push(languages[key]);
                                        }
                                    }
                                    return languageArray.join(', ');
                                }

                                function showAlert(message, type) {
                                    const alert = $('<div class="alert alert-' + type + ' alert-dismissible fade show" role="alert">' +
                                            message +
                                            '<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>');

                                    $('.container').prepend(alert);

                                    setTimeout(function () {
                                        alert.alert('close');
                                    }, 5000);
                                }

                                // Configurar eliminación cuando se confirma en el modal
                                $('#confirmDelete').on('click', deleteVisit);

                                // Lista de países para sugerencias
                                const commonCountries = [
                                    'Colombia', 'Argentina', 'Brasil', 'México', 'España', 'Francia',
                                    'Italia', 'Alemania', 'Reino Unido', 'Estados Unidos', 'Canadá',
                                    'Chile', 'Perú', 'Ecuador', 'Venezuela', 'Uruguay', 'Paraguay',
                                    'Bolivia', 'Costa Rica', 'Panamá', 'Portugal', 'Países Bajos',
                                    'Bélgica', 'Suiza', 'Austria', 'Japón', 'China', 'Corea del Sur',
                                    'Australia', 'Nueva Zelanda', 'India', 'Tailandia', 'Vietnam'
                                ];

                                function showSuggestions(query) {
                                    if (!query) {
                                        $('#searchSuggestions').hide();
                                        return;
                                    }

                                    const suggestions = commonCountries.filter(function (country) {
                                        return country.toLowerCase().includes(query.toLowerCase());
                                    }).slice(0, 5);

                                    const suggestionsHtml = suggestions.map(function (country) {
                                        return '<div class="suggestion-item" onclick="selectSuggestion(\'' + country + '\')">' + country + '</div>';
                                    }).join('');

                                    if (suggestions.length > 0) {
                                        $('#searchSuggestions').html(suggestionsHtml).show();
                                    } else {
                                        $('#searchSuggestions').hide();
                                    }
                                }

                                function selectSuggestion(country) {
                                    $('#searchCountry').val(country);
                                    $('#searchSuggestions').hide();
                                    searchCountry();
                                }

                                // Ocultar sugerencias al hacer clic fuera
                                $(document).on('click', function (e) {
                                    if (!$(e.target).closest('#searchCountry').length) {
                                        $('#searchSuggestions').hide();
                                    }
                                });
        </script>
    </body>
</html>