# Campus navigation workflow

Use this for maps or indoor/outdoor wayfinding. A visually polished map is not proof that the routes, locations, or accessibility details are correct.

1. **Define the task:** campuses, user groups, supported devices, indoor/outdoor scope, walking or accessible routes, offline needs, languages, and update owner.
2. **Audit data:** collect official building/entrance names, coordinates, floor/room identifiers, paths, closures, accessibility attributes, and source/update date. Record license and attribution. Remove personal or sensitive location traces.
3. **Validate geography:** confirm CRS, coordinate order, geometry validity, scale, duplicate features, entrances, connected path network, and known constraints with a campus source owner.
4. **Choose a map stack:** compare the actual product requirements with a verified map renderer, tile source, geocoder, routing engine, privacy policy, and usage terms. MapLibre documentation is a reference, not a configured service.
5. **Design flows:** map browse, search, place details, current location permission, route preview, accessible route selection, rerouting/closure states, and no-location fallback.
6. **Implement and inspect:** verify label density, contrast, touch targets, keyboard/screen reader behavior, orientation, zoom, latency, and low-connectivity behavior on target devices.
7. **Test routes:** use campus-verified origin/destination pairs; check path connectivity, accessible alternatives, stairs/closures, travel mode, and displayed instructions with people familiar with the campus.
8. **Operate:** document data steward, update cadence, map/provider terms, attribution, correction path, incident process, and location-data retention.

## Relevant skills

`geopandas`, `geomaster`, `remotion-maps`, `accessibility`, and MapLibre/OpenStreetMap primary documentation. GIS dependencies and service credentials are not installed or configured by this library.
