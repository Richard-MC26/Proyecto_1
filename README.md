# 🚀 Karate API Automation Framework

Framework de automatización de APIs desarrollado con enfoque profesional usando:

- ✅ Java 17
- ✅ Karate DSL
- ✅ JUnit 5
- ✅ Maven
- ✅ BDD (Gherkin)

---

## 🚀 Objetivo

Proporcionar un framework escalable, mantenible y robusto para pruebas automatizadas de APIs, siguiendo estándares enterprise y preparado para integración con CI/CD.

---

## 🧱 Arquitectura

El framework está diseñado en capas para mejorar mantenibilidad, reutilización y escalabilidad:

- 🔹 Config Layer → Manejo de entornos (`karate-config.js`)
- 🔹 Feature Layer → Escenarios BDD organizados por dominio
- 🔹 Payload Layer → Datos de entrada en JSON
- 🔹 Schema Layer → Validación de contratos
- 🔹 Utils Layer → Lógica reusable en Java
- 🔹 Runner Layer → Ejecución de pruebas
- 🔹 Hooks Layer → Setup y teardown de pruebas

---

## 📂 Estructura del proyecto

```
karate-api-framework/
│
├── pom.xml
├── karate-config.js
├── README.md
├── .gitignore
│
├── src/
│   └── test/
│       ├── java/
│       │   ├── runners/
│       │   │   ├── TestRunner.java
│       │   │   ├── SmokeRunner.java
│       │   │   └── RegressionRunner.java
│       │   │
│       │   └── utils/
│       │       ├── DataGenerator.java
│       │       ├── DBUtils.java
│       │       └── AuthUtils.java
│       │
│       └── resources/
│           ├── features/
│           │   ├── auth/
│           │   │   ├── login.feature
│           │   │   └── token.feature
│           │   │
│           │   ├── users/
│           │   │   ├── create-user.feature
│           │   │   ├── get-user.feature
│           │   │   ├── update-user.feature
│           │   │   └── delete-user.feature
│           │   │
│           │   ├── common/
│           │   │   ├── headers.feature
│           │   │   ├── auth.feature
│           │   │   └── setup.feature
│           │   │
│           │   └── hooks/
│           │       ├── before.feature
│           │       └── after.feature
│           │
│           ├── payloads/
│           │   ├── users/
│           │   │   ├── createUser.json
│           │   │   └── updateUser.json
│           │   │
│           │   └── auth/
│           │       └── login.json
│           │
│           ├── data/
│           │   ├── users.csv
│           │   └── test-data.json
│           │
│           ├── schemas/
│           │   ├── userSchema.json
│           │   └── errorSchema.json
│           │
│           └── config/
│               ├── dev.json
│               ├── qa.json
│               └── prod.json
│
├── target/
│   └── karate-reports/
```

---

## ⚙️ Configuración

### ✅ Requisitos

- Java 17
- Maven 3.9+
- VS Code / IntelliJ

---

### ✅ Variables de entorno (sin permisos admin)

```powershell
$env:JAVA_HOME="C:\Users\xt8498\OpenJDK17U-jdk_x64_windows_hotspot_17.0.19_10\jdk-17.0.19+10"
$env:MAVEN_HOME="C:\apache-maven-3.9.16"
$env:PATH="$env:MAVEN_HOME\bin;$env:JAVA_HOME\bin;$env:PATH"
```

---

## ▶️ Ejecución de pruebas

### ✅ Ejecución completa

```
mvn clean test
```

---

### ✅ Ejecutar por módulo

```
mvn test -Dkarate.options="classpath:features/users"
```

---

### ✅ Ejecutar por tag

```
mvn test -Dkarate.options="--tags @smoke"
```

---

### ✅ Ejecutar por entorno

```
mvn test -Dkarate.env=qa
```

---

## 🧪 Ejemplo BDD (Karate)

```
Feature: User API

Background:
  * url baseUrl

Scenario: Crear usuario
  Given path 'users'
  And request read('classpath:payloads/users/createUser.json')
  When method POST
  Then status 201
  And match response.name == 'morpheus'
```

---

## 🔄 Flujo de ejecución

1. Karate lee los archivos `.feature`
2. Ejecuta escenarios BDD
3. Realiza peticiones HTTP
4. Valida respuestas
5. Genera reportes automáticos

---

## 🧰 Componentes clave

### ✅ karate-config.js
- Manejo de ambientes dinámicos
- Configuración central

---

### ✅ Runner

```java
@Karate.Test
Karate testAll() {
    return Karate.run("classpath:features");
}
```

---

### ✅ Payloads
- Separación de datos JSON
- Mejora mantenimiento

---

### ✅ Schemas
- Validación de contratos (contract testing)

---

### ✅ Hooks
- Setup y teardown de escenarios

---

### ✅ Utils
- Generación de datos
- Lógica reusable

---

## 📊 Reportes

```
target/karate-reports/karate-summary.html
```

Abrir:

```
start target\karate-reports\karate-summary.html
```

---

## 🧠 Buenas prácticas implementadas

- ✅ BDD con Karate
- ✅ Separación por capas
- ✅ Modularidad por dominio
- ✅ Reutilización de features
- ✅ Validación de response y schemas
- ✅ Manejo de datos externos
- ✅ Preparado para escalabilidad

---

## 🧪 Tipos de testing soportados

- ✅ Functional Testing
- ✅ Integration Testing
- ✅ Contract Testing
- ✅ Data-driven Testing

---

## 📦 Git

### Inicializar repositorio

```
git init
git add .
git commit -m "Initial commit"
```

---

### Subir a GitHub

```
git remote add origin https://github.com/TU_USUARIO/karate-api-framework.git
git branch -M main
git push -u origin main
```

---

## 🚫 Archivos ignorados

Configurados en `.gitignore`:

- target/
- reportes
- logs
- archivos temporales
- credenciales

---

## 🔥 Roadmap (nivel enterprise)

- [ ] Allure Reports
- [ ] Ejecución paralela
- [ ] CI/CD (Jenkins / GitHub Actions)
- [ ] Integración con base de datos
- [ ] Autenticación JWT
- [ ] Dockerización del entorno

---

## 🏗️ Preparado para CI/CD

Compatible con:

- Jenkins
- GitHub Actions
- Azure DevOps

---

## 👨‍💻 Autor

**Richard Oshualdo Morales Calhua**  
QA Automation Engineer  

---

## ⭐ Valor del proyecto

Este framework demuestra:

- Arquitectura profesional de automatización API
- Uso avanzado de Karate DSL
- Diseño escalable (enterprise ready)
- Implementación de BDD real
- Preparación para rol SDET

---
