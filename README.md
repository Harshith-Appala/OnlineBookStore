# BookNest — Week 1

BookNest is an online bookstore web application for the Advanced Server Side Programming project.

## Week 1 pages

This week's submission contains two standalone pages:

1. **Home** (`/`) — introduces the bookstore and highlights selected books.
2. **Book Catalog** (`/catalog`) — shows the book collection and supports search by title, author, or genre.

The header and footer are shared JSP fragments; they are not additional standalone pages. The catalog currently uses sample data. Database features will be added in later weekly stages.

## Technologies

- Java 17 and Spring Boot 2.7.18
- JSP and JSTL for server-rendered web pages
- Embedded Apache Tomcat 9
- HTML, CSS, JavaScript, and Maven

## Run locally

Requirements: JDK 17+ and Maven 3.6+.

```sh
mvn spring-boot:run
```

Run the command above to start this Week 1 app on your computer. To build a WAR for Tomcat 9:

```sh
mvn -DskipTests package
```

The WAR is created at `target/booknest-week-01.war`.

## Weekly plan

- Week 1: Home and Catalog pages
- Week 2: Book Details and Registration; connect MySQL and save accounts
- Week 3: Login and Cart; add password checks and session cart
- Week 4: Checkout and Orders; save order data in the database
- Week 5: Admin Login and Inventory; add create, edit, and delete operations
