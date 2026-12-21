# APEX_SPATIAL

Source: `core/wwv_flow_spatial_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_SPATIAL_API`.

The `APEX_SPATIAL` package enables you to use Oracle Locator and the Spatial Option within Oracle APEX.

Full package contracts: [APEX_SPATIAL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_SPATIAL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `change_geom_metadata (procedure)`

```plsql
procedure change_geom_metadata (
    p_table_name      in varchar2,
    p_column_name     in varchar2,
    p_new_table_name  in varchar2 default null,
    p_new_column_name in varchar2 default null,
    p_diminfo         in mdsys.sdo_dim_array,
    p_srid            in t_srid );
```

This procedure modifies a spatial metadata record.

**Parameters**

- `p_table_name`: Name of a feature table.
- `p_column_name`: Name of the column of type `MDSYS.SDO_GEOMETRY`.
- `p_new_table_name`: New name of a feature table (or `NULL`, to keep the current value).
- `p_new_column_name`: New name of the column of type `MDSYS.SDO_GEOMETRY` (or `NULL`, to keep the current value).
- `p_diminfo`: `SDO_DIM_ELEMENT` array, ordered by dimension, with one entry for each dimension.
- `p_srid`: `SRID` value for the coordinate system for all geometries in the column.

### `circle_polygon (function)`

```plsql
function circle_polygon (
    p_lon           in number,
    p_lat           in number,
    p_radius        in number,
    p_arc_tolerance in number default 20,
    p_srid          in t_srid default c_wgs_84 )
    return mdsys.sdo_geometry;
```

This function creates a polygon that approximates a circle at (`p_lon`, `p_lat`) with radius of `p_radius`. See `MDSYS.SDO_UTIL.CIRCLE_POLYGON` for details.

**Parameters**

- `p_lon`: Longitude of center point.
- `p_lat`: Latitude of center point.
- `p_radius`: Radius of the circle in meters.
- `p_arc_tolerance`: Arc tolerance (default `20`).
- `p_srid`: Reference system (default `c_wgs_84`).

**Returns:** Returns the geometry for the polygon which approximates the circle.

### `delete_geom_metadata (procedure)`

```plsql
procedure delete_geom_metadata (
    p_table_name  in varchar2,
    p_column_name in varchar2,
    p_drop_index  in boolean default false );
```

This procedure deletes a spatial metadata record.

**Parameters**

- `p_table_name`: Name of a feature table.
- `p_column_name`: Name of the column of type `MDSYS.SDO_GEOMETRY`.
- `p_drop_index`: If `TRUE` (default is `FALSE`), drop the spatial index on the column.

### `insert_geom_metadata (procedure)`

```plsql
procedure insert_geom_metadata (
    p_table_name        in varchar2,
    p_column_name       in varchar2,
    p_diminfo           in mdsys.sdo_dim_array,
    p_srid              in t_srid,
    p_create_index_name in varchar2 default null );
```

This procedure inserts a spatial metadata record and, optionally, creates a spatial index.

**Parameters**

- `p_table_name`: Name of a feature table.
- `p_column_name`: Name of the column of type `MDSYS.SDO_GEOMETRY`.
- `p_diminfo`: `SDO_DIM_ELEMENT` array, ordered by dimension, with one entry for each dimension.
- `p_srid`: `SRID` value for the coordinate system for all geometries in the column.
- `p_create_index_name`: If not `NULL`, a spatial index on the column will be created with this name. Only simple column names are supported, function based indexes or indexes on object attributes will cause an error. For more complex…

### `insert_geom_metadata_lonlat (procedure)`

```plsql
procedure insert_geom_metadata_lonlat (
    p_table_name        in varchar2,
    p_column_name       in varchar2,
    p_tolerance         in number default 1,
    p_create_index_name in varchar2 default null );
```

This procedure inserts a spatial metadata record that is suitable for longitude/latitude and, optionally, creates a spatial index.

**Parameters**

- `p_table_name`: Name of a feature table.
- `p_column_name`: Name of the column of type `MDSYS.SDO_GEOMETRY`.
- `p_tolerance`: Tolerance value in each dimension, in meters (default `1`).
- `p_create_index_name`: If not `NULL`, a spatial index on the column will be created with this name. Only simple column names are supported, function based indexes or indexes on object attributes will cause an error. For more complex…

### `point (function)`

```plsql
function point (
    p_lon    in number,
    p_lat    in number,
    p_srid in t_srid default c_wgs_84 )
    return mdsys.sdo_geometry;
```

This function creates a point at (`p_lon`, `p_lat`).

**Parameters**

- `p_lon`: Longitude position.
- `p_lat`: Latitude position.
- `p_srid`: Reference system (default `c_wgs_84`).

**Returns:** Returns the geometry for the point.

### `rectangle (function)`

```plsql
function rectangle (
    p_lon1   in number,
    p_lat1   in number,
    p_lon2   in number,
    p_lat2   in number,
    p_srid in t_srid default c_wgs_84 )
    return mdsys.sdo_geometry;
```

This function creates a rectangle from (`p_lon1`, `p_lat1`) to (`p_lon2`, `p_lat2`).

**Parameters**

- `p_lon1`: Longitude of the lower left point.
- `p_lat1`: Latitude of the lower left point.
- `p_lon2`: Longitude of the upper right point.
- `p_lat2`: Latitude of the upper right point.
- `p_srid`: Reference system (default `c_wgs_84`).

**Returns:** Returns the geometry for the rectangle (p_lon1, p_lon2, p_lon2, p_lat2).

### `spatial_is_available (function)`

```plsql
function spatial_is_available
    return boolean;
```

This function returns whether spatial is available in the database.

**Returns:** Returns `TRUE` when spatial (`SDO_GEOMETRY`) is available in the database, otherwise returns `FALSE`.
