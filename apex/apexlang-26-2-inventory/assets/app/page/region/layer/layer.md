# layer

- componentType: `layer`
- identifierRequired: true
- identifierProperty: `staticId`
- appliesWhen: `region[identification.type] = map`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a descriptive name for this component. Use the Label attribute, if HTML or substitutions are required for label display on the map region.; Yes; —; —; maxLength=255; —;
- `layerType` — `<STRING>`; —; Yes; `points`; `<enum:[points:"Points", lines:"Lines", polygons:"Polygons", heatMap:"Heat Map", extrudedPolygons:"Extruded Polygons"]>`; —; —;

### label

- `label` — `<STRING>`; Override Label to use for search result display. If not specified, the label of the search configuration will be used.; No; —; —; maxLength=4000; —;

### layout

- `sequence` — `<NUMBER>`; Enter the display sequence for this layer. The sequence setting determines the order in which map layers are displayed on top of each other. Layers with higher numbers are displayed on top of layers with lower numbers. Note: If two map layers have the same sequence value then they may be displayed in a different order when the application is exported and imported into another environment, such as a test or production environment. To ensure consistency, Oracle recommends you specify unique sequence numbers for every layer, or at least for those within the same map region.; Yes; —; —; —; —;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", regionSource:"Region Source", sampleData:"Sample Data"]>`; —; —;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `layer[source.location] = restEnabledSql [explicit]`;
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `layer[source.location] = sampleData [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph"]>`; —; `layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`;
- `tableOwner` — `<STRING>`; —; No; —; —; —; `layer[source.type] = tableView [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `layer[source.type] = tableView [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `includeRowidColumn` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[source.location] = restEnabledSql [explicit]` and `layer[source.type] = tableView [explicit]` or `?`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`) and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = propertyGraph [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `layer[source.type] = propertyGraph [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `layer[source.type] = propertyGraph [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `layer[source.type] = propertyGraph [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `layer[source.type] = propertyGraph [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`) and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = propertyGraph [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `layer[source.type] = sqlQuery [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `layer[source.type] = functionBody [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `layer[source.type] = functionBody [explicit]` and `layer[source.language] = plsql [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `layer[source.type] = functionBody [explicit]` and `layer[source.language] = javaScript-mle [explicit]` and (`layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `layer[source.location] = restSource [explicit]`;
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `layer[source.location] = jsonDualityView [explicit]`;
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `layer[source.location] = jsonSource [explicit]`;
- `pageItemsToSubmit` — `<STRING>`; Enter a comma separated list of page items on the current page to be set into session state when the map data is fetched with a separate request.; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `layer[source.location] != regionSource [explicit]`;
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; `layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]` or `layer[source.location] = restSource [explicit]` or `layer[source.location] = jsonDualityView [explicit]` or `layer[source.location] = jsonSource [explicit]`;
- `useSpatialIndex` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[source.location] = localDatabase [explicit]` or `layer[source.location] = restEnabledSql [explicit]` or `layer[source.location] = regionSource [explicit]`;
- `useVectorTiles` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`);

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `layer[source.location] = restSource [explicit]` or `layer[source.location] = jsonDualityView [explicit]` or `layer[source.location] = jsonSource [explicit]`;

### restSynchronization

- `useLocalTable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[source.location] = restSource [explicit]`;

### externalFilterAndOrderBy

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` and (`layer[restSynchronization.useLocalTable] = false` or `layer[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` and `layer[externalFilterAndOrderBy.enabled] = true [explicit]` and (`layer[restSynchronization.useLocalTable] = false` or `layer[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` and `layer[externalFilterAndOrderBy.enabled] = true [explicit]` and (`layer[restSynchronization.useLocalTable] = false` or `layer[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; `layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `layer[localPostProcessing.type] = whereOrderByClause` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; `layer[localPostProcessing.type] = whereOrderByClause` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `layer[localPostProcessing.type] = sqlQuery` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `layer[localPostProcessing.type] = plsqlFunctionBody` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `layer[localPostProcessing.type] = plsqlFunctionBody` and `layer[localPostProcessing.language] = plsql [explicit]` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `layer[localPostProcessing.type] = plsqlFunctionBody` and `layer[localPostProcessing.language] = javaScript-mle [explicit]` and (`layer[source.location] = restSource [explicit]` and `layer[source.restSource] is present` or `layer[source.location] = jsonDualityView [explicit]` and `layer[source.jsonDualityView] is present` or `layer[source.location] = jsonSource [explicit]` and `layer[source.jsonSource] is present`);

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `layer[source.location] = restEnabledSql [explicit]`;
- `timeout` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `layer[source.location] = restEnabledSql [explicit]` and `layer[remoteCache.caching] is present`;

### rowAssignment

- `column` — `<STRING>`; —; No; —; —; —; `layer[source.location] = regionSource [explicit]`;
- `valueForThisLayer` — `<STRING>`; —; Yes; —; —; —; `layer[source.location] = regionSource [explicit]` and `layer[rowAssignment.column] is present`;

### columnMapping

- `geometryColumnDataType` — `<STRING>`; —; Yes; `sdoGeometry`; `<enum:[sdoGeometry:"SDO_GEOMETRY", geojson:"GeoJSON", longitudeLatitude:"Longitude/Latitude"]>`; —; `layer[source.location] != restEnabledSql [explicit]`;
- `geometryColumnDataType` — `<STRING>`; —; Yes; —; `<enum:[geojson:"GeoJSON", longitudeLatitude:"Longitude/Latitude"]>`; —; `layer[source.location] = restEnabledSql [explicit]`;
- `geometryColumn` — `<STRING>`; —; Yes; —; —; —; `layer[source.location] != restEnabledSql [explicit]` and `layer[columnMapping.geometryColumnDataType] = sdoGeometry [explicit]`;
- `geojsonColumn` — `<STRING>`; —; Yes; —; —; —; `layer[source.location] != restEnabledSql [explicit]` and `layer[columnMapping.geometryColumnDataType] = geojson` and `layer[source.location] = restEnabledSql [explicit]` or `?`;
- `longitudeColumn` — `<STRING>`; —; Yes; —; —; —; `layer[source.location] != restEnabledSql [explicit]` and `layer[columnMapping.geometryColumnDataType] = longitudeLatitude` and `layer[source.location] = restEnabledSql [explicit]` or `?`;
- `latitudeColumn` — `<STRING>`; —; Yes; —; —; —; `layer[source.location] != restEnabledSql [explicit]` and `layer[columnMapping.geometryColumnDataType] = longitudeLatitude` and `layer[source.location] = restEnabledSql [explicit]` or `?`;
- `primaryKeyColumn` — `<STRING>`; —; No; —; —; —; `layer[source.location] is present [explicit]`;

### pointObjects

- `style` — `<STRING>`; —; Yes; `svg`; `<enum:[svg:"SVG", icon:"Icon"]>`; —; `layer[identification.layerType] = points [explicit]`;
- `iconSource` — `<STRING>`; —; Yes; —; `<enum:[iconClass:"Icon Class", iconClassColumn:"Icon Class Column", imageUrl:"Image URL"]>`; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]`;
- `iconColumn` — `<STRING>`; —; Yes; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[pointObjects.iconSource] = iconClassColumn`;
- `imageUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[pointObjects.iconSource] = imageUrl`;
- `iconCssClasses` — `<STRING>`; —; Yes; —; —; maxLength=255; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[pointObjects.iconSource] = iconClass`;
- `shape` — `<STRING>`; —; Yes; `Default`; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = svg [explicit]`;
- `shapeScale` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = svg [explicit]`;

### appearance

- `useColorScheme` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`;
- `colorScheme` — `<STRING>`; —; No; —; `<enum:[sequential:"Sequential", diverging:"Diverging", qualitative:"Qualitative"]>`; —; (`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and `layer[appearance.useColorScheme] = true [explicit]` or `layer[identification.layerType] = heatMap [explicit]`;
- `schemeName` — `<STRING>`; —; Yes; `burgundy`; `<enum:[burgundy:"Burgundy", burgundyToYellow:"Burgundy to Yellow", redToOrange:"Red to Orange", orangeToYellow:"Orange to Yellow", peach:"Peach", pinkToYellow:"Pink to Yellow", mint:"Mint", blueToGreen:"Blue to Green", darkMint:"Dark Mint", emerald:"Emerald", blueToYellow:"Blue to Yellow", teal:"Teal", tealToGreen:"Teal to Green", purple:"Purple", purpleToOrange:"Purple to Orange", sunset:"Sunset", magenta:"Magenta", darkSunset:"Dark Sunset", brownToYellow:"Brown to Yellow"]>`; —; `layer[appearance.colorScheme] = sequential` and ((`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and `layer[appearance.useColorScheme] = true [explicit]` or `layer[identification.layerType] = heatMap [explicit]`);
- `schemeName` — `<STRING>`; —; Yes; `earthColors`; `<enum:[armyToRose:""Army" to Rose", fallColors:"Fall Colors", geyser:"Geyser", temps:"Temps", tealToRose:"Teal to Rose", tropicColors:"Tropic Colors", earthColors:"Earth Colors"]>`; —; `layer[appearance.colorScheme] = diverging` and ((`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and `layer[appearance.useColorScheme] = true [explicit]` or `layer[identification.layerType] = heatMap [explicit]`);
- `schemeName` — `<STRING>`; —; Yes; `safe`; `<enum:[antique:"Antique", bold:"Bold", pastel:"Pastel", prism:"Prism", safe:"Safe", vivid:"Vivid"]>`; —; `layer[appearance.colorScheme] = qualitative` and ((`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and `layer[appearance.useColorScheme] = true [explicit]` or `layer[identification.layerType] = heatMap [explicit]`);
- `customColorList` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none; `layer[appearance.colorScheme] is absent` and (`layer[identification.layerType] = heatMap [explicit]` or (`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and `layer[appearance.useColorScheme] = true [explicit]`);
- `fillColor` — `<STRING>`; —; No; —; —; maxLength=255; (`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`) and (`layer[appearance.useColorScheme] = false` or `layer[appearance.useColorScheme] = unresolved metadata value $NULL$`) or `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and (`layer[pointObjects.iconSource] = $NULL$` or `layer[pointObjects.iconSource] = iconClass` or `layer[pointObjects.iconSource] = iconClassColumn`) or `?`;
- `valueColumn` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] = heatMap [explicit]`;
- `colorValueColumn` — `<STRING>`; —; Yes; —; —; —; `layer[appearance.useColorScheme] = true [explicit]` and (`layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]`);
- `extrusionValueColumn` — `<STRING>`; —; Yes; —; —; —; `layer[identification.layerType] = extrudedPolygons [explicit]`;
- `unit` — `<STRING>`; —; Yes; `meter`; `<enum:[meter:"Meter", kilometer:"Kilometer", foot:"Foot", mile:"Mile"]>`; —; `layer[identification.layerType] = extrudedPolygons [explicit]` and `layer[appearance.extrusionValueColumn] is present`;
- `fillOpacity` — `<STRING>`; —; No; —; —; maxLength=128; `layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = extrudedPolygons [explicit]` or `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and (`layer[pointObjects.iconSource] = $NULL$` or `layer[pointObjects.iconSource] = iconClass` or `layer[pointObjects.iconSource] = iconClassColumn`) or `?`;
- `strokeStyle` — `<STRING>`; —; Yes; `solid`; —; maxLength=128; `layer[identification.layerType] = lines [explicit]`;
- `strokeColor` — `<STRING>`; —; No; —; —; maxLength=255; `layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = lines [explicit]` or `?`;
- `strokeWidth` — `<STRING>`; —; No; —; —; maxLength=128; `layer[identification.layerType] = polygons [explicit]` or `layer[identification.layerType] = lines [explicit]` or `?`;

### pointClustering

- `enable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[identification.layerType] = points [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `clusteringRadius` — `<INTEGER>`; —; Yes; `80`; —; —; `layer[identification.layerType] = points [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `iconUrl` — `<STRING>`; —; Yes; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[pointObjects.iconSource] = imageUrl` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `iconCssClasses` — `<STRING>`; —; Yes; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[pointObjects.iconSource] = iconClass` or `layer[pointObjects.iconSource] = iconClassColumn`) and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `shape` — `<STRING>`; —; Yes; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = svg [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `fillColor` — `<STRING>`; —; No; —; —; maxLength=255; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = icon [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) and (`layer[pointObjects.iconSource] = $NULL$` or `layer[pointObjects.iconSource] = iconClass` or `layer[pointObjects.iconSource] = iconClassColumn`) or `?`;
- `shapeScale` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] = points [explicit]` and `layer[pointObjects.style] = svg [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;
- `tooltip` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `layer[identification.layerType] = points [explicit]` and `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[pointClustering.enable] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$`) or `?`;

### tooltip

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[identification.layerType] != heatMap [explicit]`;
- `column` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] != heatMap [explicit]` and `layer[tooltip.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `layer[identification.layerType] != heatMap [explicit]` and `layer[tooltip.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `layer[identification.layerType] != heatMap [explicit]` and `layer[tooltip.advancedFormatting] = true [explicit]`;

### link

- `type` — `<STRING>`; Select the action to be performed when an object on the map is clicked.; No; —; `<enum:[redirectThisApp:"Redirect to Page in this Application", redirectOtherApp:"Redirect to Page in a different Application", redirectUrl:"Redirect to URL", redirectUrlReturnedByFirstCol:"Redirect to URL returned by First Column"]>`; deprecatedValues=redirectUrlReturnedByFirstCol; `layer[identification.layerType] != heatMap [explicit]`;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={page:STRING [optional, maxLength=80], items:KEY-VALUES<STRING,STRING> [optional], clearCache:STRING [optional, maxLength=80, multiValueDelimiter=,], action:STRING [optional, values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional, maxLength=275], anchor:STRING [optional, maxLength=80], session:STRING [required, default=&SESSION., maxLength=80], debug:STRING [required, default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required, default=false], otherArgs:STRING [optional, maxLength=4000]}; `layer[identification.layerType] != heatMap [explicit]` and (`layer[link.type] = redirectThisApp` or `layer[link.type] = redirectOtherApp`);
- `targetUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] = redirectUrl`;

### infoWindow

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] is absent`;
- `titleColumn` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] is absent` and `layer[infoWindow.advancedFormatting] = false [explicit]`;
- `bodyColumn` — `<STRING>`; —; No; —; —; —; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] is absent` and `layer[infoWindow.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] is absent` and `layer[infoWindow.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `layer[identification.layerType] != heatMap [explicit]` and `layer[link.type] is absent` and `layer[infoWindow.advancedFormatting] = true [explicit]`;

### zoomLevels

- `min` — `<STRING>`; —; No; —; —; maxLength=128; —;
- `max` — `<STRING>`; —; No; —; —; maxLength=128; —;

### legend

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; `layer[legend.show] = true [explicit]`;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `layer[legend.show] = true [explicit]` and `layer[legend.advancedFormatting] = true [explicit]`;
- `enableToHide` — `<BOOLEAN>`; —; Yes; `true`; —; —; `layer[legend.show] = true [explicit]` and `layer[legend.advancedFormatting] = false [explicit]`;
- `iconCssClasses` — `<STRING>`; —; No; —; —; —; `layer[legend.show] = true [explicit]` and `layer[legend.advancedFormatting] = false [explicit]`;

### messages

- `whenNoDataFound` — `<STRING>`; Enter the text message that displays in the Messages area, when the layer query does not return any rows.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `noDataFoundIcon` — `<STRING>`; —; No; —; —; maxLength=4000; `layer[messages.whenNoDataFound] is present`;
- `whenMoreDataFound` — `<STRING>`; Enter the text message that displays in the Messages area, when the Maximum Rows to Process limit is exceeded for the layer. Use the #MAX_ROW_COUNT# substitution for the amount of rows actually fetched.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### performance

- `maxRowsToProcess` — `<INTEGER>`; Enter the maximum number of rows which can be processed for this layer. This can be used as a measure against too many spatial objects being downloaded and displayed on the map.; No; —; —; —; `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`) and (`layer[source.useVectorTiles] = false [explicit]` or `layer[source.useVectorTiles] = unresolved metadata value $NULL$ [explicit]`);

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `maxObjectsPerTile` — `<INTEGER>`; —; No; —; —; —; `layer[source.location] = localDatabase [explicit]` and `attributes[performance.lazyLoading] = true [explicit]` and `layer[source.useVectorTiles] = true [explicit]` and (`layer[source.type] = tableView [explicit]` or `layer[source.type] = sqlQuery [explicit]`);

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `layer[serverSideCondition.type] = rowsReturned` or `layer[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `layer[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `layer[serverSideCondition.type] = expression` and `layer[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `layer[serverSideCondition.type] = expression` and `layer[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `layer[serverSideCondition.type] = expression` and `layer[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `layer[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `layer[serverSideCondition.type] = functionBody` and `layer[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `layer[serverSideCondition.type] = functionBody` and `layer[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `layer[serverSideCondition.type] = request=Value` or `layer[serverSideCondition.type] = request!=Value` or `layer[serverSideCondition.type] = requestIsContainedInValue` or `layer[serverSideCondition.type] = requestIsNotContainedInValue` or `layer[serverSideCondition.type] = currentLanguageIsContainedInValue` or `layer[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `layer[serverSideCondition.type] = currentLanguage!=value` or `layer[serverSideCondition.type] = currentLanguage=value` or `layer[serverSideCondition.type] = cgiEnvDadName=value` or `layer[serverSideCondition.type] = cgiEnvDadName!=value` or `layer[serverSideCondition.type] = cgiEnvServerName=value` or `layer[serverSideCondition.type] = cgiEnvServerName!=value` or `layer[serverSideCondition.type] = cgiEnvHttpHost=value` or `layer[serverSideCondition.type] = cgiEnvHttpHost!=value` or `layer[serverSideCondition.type] = item=value` or `layer[serverSideCondition.type] = item!=value` or `layer[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `layer[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `layer[serverSideCondition.type] = textIsContainedInValue` or `layer[serverSideCondition.type] = textIsNotContainedInValue` or `layer[serverSideCondition.type] = text=value` or `layer[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `layer[serverSideCondition.type] = item=value` or `layer[serverSideCondition.type] = item!=value` or `layer[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `layer[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `layer[serverSideCondition.type] = itemIsNull` or `layer[serverSideCondition.type] = itemIsNotNull` or `layer[serverSideCondition.type] = itemIsZero` or `layer[serverSideCondition.type] = itemIsNotZero` or `layer[serverSideCondition.type] = itemIsNullOrZero` or `layer[serverSideCondition.type] = itemIsNotNullAndNotZero` or `layer[serverSideCondition.type] = itemContainsNoSpaces` or `layer[serverSideCondition.type] = itemIsNumeric` or `layer[serverSideCondition.type] = itemIsNotNumeric` or `layer[serverSideCondition.type] = itemIsAlphanumeric` or `layer[serverSideCondition.type] = itemIsInColonDelimitedList` or `layer[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `layer[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `layer[serverSideCondition.type] = userPreference=value` or `layer[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `layer[serverSideCondition.type] = currentPage=page` or `layer[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `layer[serverSideCondition.type] = currentPageInList` or `layer[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `layer[serverSideCondition.type] = textIsContainedInItem` or `layer[serverSideCondition.type] = textIsContainedInValue` or `layer[serverSideCondition.type] = textIsNotContainedInValue` or `layer[serverSideCondition.type] = text=value` or `layer[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `layer[serverSideCondition.type] = itemIsInColonDelimitedList` or `layer[serverSideCondition.type] = itemIsNotInColonDelimitedList`;
- `executeCondition` — `<STRING>`; Select how many times this layer condition is executed. If you refer to Columns in your condition, you must specify For Each Row in order for the condition to be evaluated for each row of the layer query. Otherwise, set to Once to evaluate the validations one time for the region.; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `layer[serverSideCondition.type] is present` and `layer[serverSideCondition.type] != never`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
