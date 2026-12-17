# Jakarta EE template

A blank, reusable Maven multi-module template for Java 21, Jakarta EE 10 and Dockerized WildFly.

## Quick start

Install JDK 21 and Docker with Compose v2. Import the root `pom.xml` into your IDE.

```sh
./mvnw verify
docker compose up --build --wait
```

On Windows use `mvnw.cmd` instead. The empty WAR is deployed at `/server`; no HTTP endpoint or client main class exists until you implement one.

## Modules

- `api`: shared contracts and DTOs (JAR).
- `server`: Jakarta EE application (WAR), depends on `api`.
- `client`: standalone Java application (JAR), depends on `api` and WildFly client libraries for remote EJB. Remove the latter if not needed.

Change the placeholder `com.example` group ID in all four POMs to your own namespace before publishing your application. Create your own Java packages and classes.

## Dependencies

Each module POM contains independently commented Jakarta EE 10 API dependencies. Uncomment the full platform, web profile, core profile, or only the individual APIs you need. Avoid combining overlapping profiles and individual API jars. Server dependencies use `provided` because WildFly supplies the implementations. API and client dependencies use normal compile scope; standalone clients may also require compatible implementations (for example JSON-B or REST). An API dependency alone does not provide a runtime implementation.

For remote EJB, enable Enterprise Beans in the shared API if you use `@Remote`, and in the server for bean annotations. A typical lookup is `ejb:/server//BeanName!your.package.RemoteInterface` for the standalone EJB client namespace. Configure your own client entry point; run it through your IDE or `./mvnw -pl client exec:java -Dexec.mainClass=your.package.Main` after `./mvnw -pl client -am install`.

For JPA, enable Persistence in the server POM and rename `server/src/main/resources/META-INF/persistence.xml.example` to `persistence.xml`. The example uses WildFly's development H2 datasource and disables automatic schema changes. Replace it for production.

## Local development

| Action | Command |
|---|---|
| Rebuild and deploy | `docker compose up --build --wait` |
| Logs | `docker compose logs -f wildfly` |
| Stop | `docker compose down` |
| Build and test | `./mvnw verify` |

Copy `.env.example` to `.env` to override local defaults. Docker publishes only a loopback port. Credentials are development-only; never expose this setup publicly. Compose does not export `.env` values into a locally launched Java client; configure its environment and authentication separately.

CI verifies the Maven reactor and checks deployment of the empty WAR. Add application-level integration tests once you implement services.

References: https://jakarta.ee/specifications/platform/10/ and https://docs.wildfly.org/wildfly-container/.
