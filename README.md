# 🌎 RegistroPaisesApi  
Aplicación web desarrollada en **Jakarta EE 11** que permite registrar, consultar y gestionar información de países mediante un módulo basado en Servlets, DAO y conexión a base de datos.  
El proyecto se empaqueta como **WAR** y está diseñado para ejecutarse en un servidor compatible con Jakarta EE.

## 🚀 Tecnologías utilizadas
- Java 25
- Jakarta EE 11
- Servlets
- JDBC / MySQL
- DAO Pattern
- Maven
- NetBeans IDE 27

## 📁 Estructura del proyecto
src/main/java/
├─ com.sena.registropaisesapi/
│  ├─ JakartaRestConfiguration.java
│  └─ resources/JakartaEE11Resource.java
├─ sena.adso.dao/
│  ├─ CountryRecordDAO.java
│  └─ CountryRecordDAOImpl.java
├─ sena.adso.model/
│  └─ CountryRecord.java
├─ sena.adso.servlet/
│  └─ CountryRecordServlet.java
└─ sena.adso.util/
   ├─ DatabaseConnection.java
   ├─ LocalDateAdapter.java
   └─ LocalDateTimeAdapter.java

## ⚙️ Configuración del proyecto
Configura tu base de datos en:
sena/adso/util/DatabaseConnection.java

## ▶️ Ejecución
mvn clean install  
Despliega el WAR en tu servidor Jakarta EE.

## 🌐 Endpoints
Servlet principal: /CountryRecordServlet

