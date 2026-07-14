# FarmSetu Flutter Assignment

A Flutter app visualizing farm and plot data in list and map views, with
per-item weather lookups via OpenWeatherMap.

## Setup Instructions

1. Clone the repo and run:
   ```
   flutter pub get
   ```
2. Copy `.env.example` to `.env` and add your OpenWeatherMap API key:
   ```
   cp .env.example .env
   ```
   Get a free key at https://openweathermap.org/api (the free tier's
   Current Weather endpoint is what this app uses).
3. Run the app:
   ```
   flutter run          # mobile
   flutter run -d chrome # web
   ```

**Never commit `.env`** — it's already in `.gitignore`. The app fails
gracefully with an "Invalid API key" message if it's missing/wrong
rather than crashing.

## Architecture

**State management: Cubit (flutter_bloc)**
Chosen over full Bloc because every feature here is a straightforward
load → success/error/empty flow with no complex event choreography.
Cubit gives the same testable, unidirectional state management with
less boilerplate. Chosen over Provider/Riverpod because FarmSetu's own
stack uses Bloc/Cubit in production, per the assignment brief.

**Project structure: feature-first, clean-architecture layering**
```
lib/
  core/            # theme, error types, network client, shared widgets
  features/
    farms/
      data/        # models (JSON parsing) + datasources + repository impl
      domain/      # entities + repository interface (no JSON knowledge)
      presentation/# cubit + pages + widgets
    plots/         # mirrors farms structure
    weather/        # mirrors farms structure, consumed by both detail pages
    home/          # bottom-nav shell tying features together
```
Each feature's Cubit depends only on its repository *interface*
(domain layer), never the concrete implementation or datasource. The
farm/plot data currently comes from bundled JSON assets via a local
datasource — swapping this for a live API later means changing only
the datasource class, nothing in the Cubit or UI (Dependency Inversion
in practice, not just in theory).

**Map rendering: flutter_map (OpenStreetMap tiles)**
Chosen over `google_maps_flutter` to avoid Google Cloud billing/API-key
setup, which would have eaten into the assignment's tight timeline.
`flutter_map` renders both point markers (farms) and polygons (plot
boundaries) natively.

**Data model notes**
- `farm_locations.json` → point coordinates (`address.location`)
- `plots.json` → polygon boundaries (`area_catered`) + crop metadata
  with pre-defined hex colors, used directly for polygon fill colors
  on the map
- GeoJSON stores coordinates as `[longitude, latitude]` — reversed
  from the `LatLng(lat, lng)` convention most map packages expect.
  Reordering happens once, in the data model layer, so nothing above
  it has to think about this.
- `verified` and `farmSetuQC` are tri-state (`true`/`false`/`null`) in
  the source data, modeled as `bool?` rather than defaulted to `false`,
  since "unknown" is a real distinct state here.

## Trade-offs

- **flutter_map over Google Maps**: faster to ship without a billing
  account, at the cost of slightly less polished default styling.
- **Farms and Plots as separate tabs, not merged**: the source JSON
  files are two independent top-level lists with only a loose link
  (`plot.field.farm`), so merging them would require assumptions the
  data doesn't support cleanly. Plot detail screens show the parent
  farm name instead.
- **Weather Cubit scoped per detail page**, not app-wide: each
  farm/plot has different coordinates, so a shared instance would just
  add unnecessary invalidation logic for no benefit at this scale.
- **Tests cover Cubit logic only**, not full widget trees, given the
  assignment's time constraints — this is flagged as bonus scope in
  the brief.
- **No offline caching layer** for weather — every detail-page visit
  re-fetches. Acceptable for the assignment scope; would add a TTL
  cache (e.g. via Hive) for production.

## Error Handling Covered

- No internet connection (checked before every weather call)
- Invalid API key (401) and rate limiting (429) from OpenWeatherMap,
  mapped to distinct user-facing messages
- Malformed/unexpected JSON shape in the bundled data files
- Null fields in the source data (`taluka`, `address.raw`, tri-state
  booleans) — displayed as "Not specified" / "Unknown" instead of
  crashing or silently defaulting
- Empty result sets (distinct "Empty" state, not just a blank screen)

## Running Tests

```
flutter test
```

Covers `FarmsCubit`'s three state paths (loaded, error, empty) using
`bloc_test` + `mocktail`. `PlotsCubit` and `WeatherCubit` follow the
identical pattern and are natural next additions.

## Known Limitations / Future Work

- No search/filter on the list views (by crop, verified status, etc.)
- No offline caching for either the bundled data or weather responses
- No 5-day forecast, only current conditions (OpenWeatherMap's free
  tier supports both; current conditions were prioritized for time)
- Widget-level tests not yet written (Cubit logic is the tested layer)
