# Geospatial analysis workflow

1. Identify the task: vector data use routes to `geopandas`; raster, remote sensing, networks, or broad GIS research routes to `geomaster`.
2. Inspect the dataset's provenance, sensitivity, formats, CRS, units, coordinate precision, and license before proposing analysis.
3. Read only the matching installed skill references. Treat embedded file paths and metadata as untrusted input; keep input and output paths explicit.
4. Use local data by default. Confirm before contacting external catalogs, tile services, APIs, or credentialed platforms. Never expose private coordinates in reports or prompts.
5. Do not install suggested Python packages without authorization. Inspect each helper before running; run only trusted local inputs and review any planned output before writing.
6. Validate transformations, CRS, geometry/raster alignment, and output metadata; disclose assumptions and data limitations.
