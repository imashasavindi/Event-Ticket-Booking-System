# Event Ticket Booking System

An academic group project developed at SLIIT to support event discovery, ticket reservations and event administration. The application follows a Spring MVC controller–service–DAO architecture with local text-file persistence.

## My individual contribution — User Management

- User registration with username and email availability checks.
- Login and logout with session-based authentication.
- User profile viewing and updating.
- Password confirmation, BCrypt password hashing and password changes.
- Integration of user-facing JSP pages with controllers, services and file-based persistence.

## Group project features

- Event listing, details, creation and approval.
- Ticket booking and booking history.
- Simulated payment processing and payment records (no real payment gateway).
- Event reviews and administrative management.

## Technologies

Java 17, Spring Boot 2.7.0, Spring MVC, JSP, JSTL, Bootstrap, HTML/CSS, Maven, BCrypt and text-file storage. No external database is required by the supplied configuration.

## Project structure

```text
src/main/java/com/eventmanagement/
  controller/    MVC request handling
  service/       Business logic
  dao/           Text-file persistence
  model/         Domain objects
  config/        Application configuration
  util/          Supporting utilities
src/main/resources/           Application properties
src/main/webapp/WEB-INF/jsp/   JSP views
pom.xml                       Maven configuration
```

## Local development

Prerequisites: JDK 17 and Maven (or the included Maven wrapper). Open `pom.xml` in an IDE and run `EventTicketBookingSystemApplication`, or from the project root try:

```shell
mvn spring-boot:run
```

The configured context path is `/eventbooking`; the expected local URL is `http://localhost:8080/eventbooking/` when the default port is available. The DAOs create missing local data files automatically. Register a new test user using fictional details. Original records and the development-only test controller have been excluded from this portfolio copy, so no preconfigured administrator is provided. JSP execution may depend on the IDE or packaging configuration.

## Portfolio notes

This is a university group project; the individual contribution above refers to the User Management module rather than ownership of the entire system. This publication copy excludes original local data, IDE settings, generated build files and development-only test endpoints containing a default administrator credential. Runtime data is ignored by Git. The copied application has not been built or run as part of this cleanup. It is an academic demonstration, not a production-ready or security-audited service. Use fictional data only; do not deploy publicly or process real payments without further review.
