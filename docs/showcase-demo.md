# Local portfolio showcase

The `showcase` Spring profile uses a disposable in-memory H2 database. It is separate from `airline_db` and contains only fictional people, flights, promotions, bookings, and payments. Flight and offer dates are calculated relative to startup time. The SQL seed is repeat-safe.

After a Java 17 Maven build, start the demo with `SPRING_PROFILES_ACTIVE=showcase` in the current process environment, then run `java -jar target/SkyLink-0.0.1-SNAPSHOT.jar`. Open `http://localhost:18081`. No MySQL credentials are needed. Stopping the app discards all demo changes.

Fictional H2 login accounts share the demo-only password `PortfolioDemo2026!`:

| Username | Role |
| --- | --- |
| `showcase.traveler` | Traveler |
| `showcase.finance` | Finance Executive |
| `showcase.marketing` | Marketing Executive |
| `showcase.reservations` | Reservation Manager |
| `showcase.support` | Customer Support Officer |
| `showcase.engineer` | IT System Engineer |

The fixture includes eight scheduled flights, two general offers, one targeted offer linked to the traveler, an unpaid booking, a pending payment, and a historical approved payment. A new eZ Cash submission remains **PENDING** until an authorized finance action approves it. The historical completed record is illustrative fixture data; the walkthrough does not claim that its newly submitted payment was approved.

Use only fictional payment inputs. The local `showcase/` directory is ignored by Git for generated recordings and screenshots. Media sources and license details are in [showcase-media-credits.md](showcase-media-credits.md).
