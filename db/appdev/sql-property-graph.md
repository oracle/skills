# SQL Property Graphs in Oracle Database

## Overview

Oracle SQL Property Graph lets you model and query graph data — vertices (nodes) and edges (relationships) — directly on top of existing relational tables, views, materialized views, or external tables. No data is copied; the graph definition stores only metadata, and queries operate against current table data.

The core components are:

- **`CREATE PROPERTY GRAPH`** — defines which tables are vertices and edges, their keys, labels, and properties
- **`GRAPH_TABLE` operator** — queries the graph using a pattern-matching syntax (`MATCH`) inside regular SQL `SELECT` statements

This guide covers SQL property graphs only, also called operational property graphs, and SQL/PGQ, the pattern-matching query syntax used inside `GRAPH_TABLE`. PGQL and PGQL property graphs are covered by a separate skill.

> Note: SQL property graphs (`CREATE PROPERTY GRAPH`, `GRAPH_TABLE`) require Oracle Database 23ai or Oracle AI Database 26ai. They are not available in Oracle 19c. Several features need a later Release Update; for example, using database views requires 23.26.1. See [Oracle Version Notes](#oracle-version-notes-19c-vs-26ai).

---

## Underlying Table Setup

A property graph is built on top of ordinary database objects (tables, views, materialized views, external tables, and supported synonyms). In practice, keys should uniquely identify vertices and edges; in `ENFORCED MODE`, Oracle validates this strictly via key/constraint rules.

```sql
-- Vertex table: one row = one person vertex
CREATE TABLE persons (
    person_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR2(100) NOT NULL,
    birthdate  DATE,
    height     FLOAT DEFAULT ON NULL 0,
    hr_data    JSON
);

-- Vertex table: one row = one university vertex
CREATE TABLE university (
    id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name  VARCHAR2(100)
);

-- Edge table: person_a is friends with person_b
CREATE TABLE friends (
    friendship_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    person_a       NUMBER REFERENCES persons(person_id),
    person_b       NUMBER REFERENCES persons(person_id),
    meeting_date   DATE,
    distance       NUMBER DEFAULT 1 NOT NULL   -- edge weight used by Bellman-Ford
);

-- Edge table: person is a student of a university
CREATE TABLE student_of (
    s_id         NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    s_person_id  NUMBER REFERENCES persons(person_id),
    s_univ_id    NUMBER REFERENCES university(id),
    subject      VARCHAR2(100)
);
```

### Sample Data

The examples in this guide use the following rows. Load them into newly created, empty tables, because the foreign key values assume that the generated IDs start at 1.

```sql
INSERT INTO university (name) VALUES ('ABC');
INSERT INTO university (name) VALUES ('XYZ');

INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('John', 1.80, TO_DATE('13/06/1963', 'DD/MM/YYYY'), '{"department":"IT","role":"Software Developer"}');
INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('Amara', 1.65, TO_DATE('25/09/1982', 'DD/MM/YYYY'), '{"department":"HR","role":"HR Manager"}');
INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('Kenji', 1.75, TO_DATE('11/03/1966', 'DD/MM/YYYY'), '{"department":"IT","role":"Technical Consultant"}');
INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('Ingrid', 1.70, TO_DATE('01/02/1987', 'DD/MM/YYYY'), '{"department":"HR","role":"HR Assistant"}');
-- Priya and Mateo know only each other, so they form a separate component (see the WCC example)
INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('Priya', 1.68, TO_DATE('22/04/1975', 'DD/MM/YYYY'), '{"department":"Sales","role":"Account Manager"}');
INSERT INTO persons (name, height, birthdate, hr_data)
  VALUES ('Mateo', 1.82, TO_DATE('08/11/1978', 'DD/MM/YYYY'), '{"department":"Sales","role":"Sales Consultant"}');

INSERT INTO student_of (s_univ_id, s_person_id, subject) VALUES (1, 1, 'Arts');
INSERT INTO student_of (s_univ_id, s_person_id, subject) VALUES (1, 3, 'Music');
INSERT INTO student_of (s_univ_id, s_person_id, subject) VALUES (2, 2, 'Math');
INSERT INTO student_of (s_univ_id, s_person_id, subject) VALUES (2, 4, 'Science');

INSERT INTO friends (person_a, person_b, meeting_date) VALUES (1, 3, TO_DATE('01/09/2000', 'DD/MM/YYYY'));
INSERT INTO friends (person_a, person_b, meeting_date) VALUES (2, 4, TO_DATE('19/09/2000', 'DD/MM/YYYY'));
INSERT INTO friends (person_a, person_b, meeting_date) VALUES (2, 1, TO_DATE('19/09/2000', 'DD/MM/YYYY'));
INSERT INTO friends (person_a, person_b, meeting_date) VALUES (3, 2, TO_DATE('10/07/2001', 'DD/MM/YYYY'));
INSERT INTO friends (person_a, person_b, meeting_date) VALUES (5, 6, TO_DATE('15/05/2003', 'DD/MM/YYYY'));

COMMIT;
```

---

## Creating a Property Graph

```sql
-- Use OR REPLACE or IF NOT EXISTS, not both (ORA-11541). EDGE TABLES is optional.
-- DEFAULT LABEL adds a label named after the table alongside explicit labels.
CREATE [OR REPLACE] PROPERTY GRAPH [IF NOT EXISTS] <graph_name>
  VERTEX TABLES (
    <table_name> [AS <alias>] [KEY (<columns>)]
      [DEFAULT LABEL | LABEL <label_name> [PROPERTIES <property_spec>]]
      ...
  )
  EDGE TABLES (
    <table_name> [AS <alias>] [KEY (<columns>)]
      SOURCE KEY (<col>) REFERENCES <vertex_table>(<col>)
      DESTINATION KEY (<col>) REFERENCES <vertex_table>(<col>)
      [LABEL <label_name> [PROPERTIES <property_spec>]]
      ...
  )
  [OPTIONS (<option_spec>)];
```

### Complete Example

```sql
CREATE OR REPLACE PROPERTY GRAPH students_graph
  VERTEX TABLES (
    -- KEY inferred from PRIMARY KEY constraint when one exists
    persons KEY (person_id)
      LABEL person
        PROPERTIES (person_id, name, birthdate AS dob)
      LABEL person_ht
        PROPERTIES (height),
    university KEY (id)
      -- No explicit LABEL: defaults to label named "university" with all columns
  )
  EDGE TABLES (
    friends
      KEY (friendship_id)
      SOURCE      KEY (person_a) REFERENCES persons(person_id)
      DESTINATION KEY (person_b) REFERENCES persons(person_id)
      PROPERTIES (friendship_id, meeting_date, distance),
    student_of
      KEY (s_id)
      SOURCE      KEY (s_person_id) REFERENCES persons(person_id)
      DESTINATION KEY (s_univ_id)   REFERENCES university(id)
      PROPERTIES (subject)
  );
```

### Key Auto-Inference Rules

The graph engine automatically infers keys from constraints:

| Situation | Behavior |
|-----------|----------|
| Single `PRIMARY KEY` | Used automatically as the element key |
| Both `PRIMARY KEY` and `UNIQUE` | `PRIMARY KEY` takes precedence |
| Inferred from `UNIQUE` | Columns must also be `NOT NULL` |
| No unique constraint | `KEY (...)` must be declared explicitly |
| Single `FOREIGN KEY` on edge table | SOURCE/DESTINATION keys inferred automatically |
| No or multiple `FOREIGN KEY` constraints to the vertex table | Must declare `SOURCE KEY` and `DESTINATION KEY` explicitly |
| View or materialized view | `KEY (...)` must be declared explicitly |
| Edge and vertex objects are materialized views or external tables | Must declare `SOURCE KEY` and `DESTINATION KEY` explicitly |

---

## PROPERTIES Clause Options

```sql
-- Expose all columns as properties (default when no label/properties clause given)
PROPERTIES ARE ALL COLUMNS

-- Expose all columns except specified ones
PROPERTIES ARE ALL COLUMNS EXCEPT (internal_col, audit_col)

-- Expose specific columns
PROPERTIES (person_id, name, birthdate)

-- Rename a column as a property
PROPERTIES (person_id, birthdate AS dob)

-- Expose a column expression as a property
PROPERTIES (height * 100 AS height_cm)

-- Expose no properties
NO PROPERTIES
```

**Supported property types:** All Oracle built-in types including `VARCHAR2`, `NUMBER`, `DATE`, `TIMESTAMP`, `CLOB`, `BLOB`, `JSON`, virtual columns, and SQL/XML value expressions returning a supported type.

**Not supported directly as properties:** `XMLType` and `SDO_GEOMETRY` columns, `ANYTYPE`, user-defined object types, pseudocolumns, and expressions or virtual columns that call PL/SQL functions. SQL/XML expressions over `XMLType` and `SDO_GEOMETRY` built-in functions are allowed when they return a supported type. For pseudocolumns and PL/SQL functions, use a view. `ANYTYPE` columns are not supported even through a view.

**Not supported as graph element tables:** object tables, `XMLType` tables (or views on them), `V$`/`GV$` views, and analytic views. Hybrid partitioned tables and database links work only through a view. SQL property graphs are not editionable and cannot be created in a shard catalog.

---

## OPTIONS Clause

```sql
-- Enforced: key and foreign key constraints validated at graph creation time
OPTIONS (ENFORCED MODE)

-- Trusted (default): no constraint validation; incorrect data causes incorrect results
OPTIONS (TRUSTED MODE)

-- Allow properties with same name but different types across labels
OPTIONS (ALLOW MIXED PROPERTY TYPES)

-- Reject mixed types across labels (default)
OPTIONS (DISALLOW MIXED PROPERTY TYPES)

-- Combine options
OPTIONS (ENFORCED MODE, ALLOW MIXED PROPERTY TYPES)
```

`ENFORCED MODE` guarantees unique `VERTEX_ID`/`EDGE_ID` values and errors early if constraints are missing. It is **not supported** when graph element tables are views.

---

## Querying with GRAPH_TABLE

`GRAPH_TABLE` is a table operator used in the `FROM` clause of any SQL `SELECT`. It returns a relational result set from a graph pattern match.

```sql
SELECT <columns>
FROM GRAPH_TABLE (
    <graph_name>
  MATCH
    <path_pattern> [, <path_pattern>, ...]
  [WHERE <condition>]
  [ONE ROW PER MATCH | ONE ROW PER VERTEX (v) | ONE ROW PER STEP (v1, e, v2)]
  COLUMNS (<output_columns>)
);
```

### Basic Path Query

```sql
-- Find all direct friendships
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (
    a.name         AS person_a,
    b.name         AS person_b,
    e.meeting_date AS met_on
  )
);
```

### Edge Direction Patterns

| Pattern | Meaning |
|---------|---------|
| `(a) -[e]-> (b)` | Directed: a to b |
| `(a) <-[e]- (b)` | Directed: b to a |
| `(a) -[e]- (b)` or `(a) <-[e]-> (b)` | Any direction (matches edges in either direction) |
| `(a) -> (b)` | Directed, anonymous edge |
| `(a) - (b)` | Any direction, anonymous edge |

### Label Expressions

```sql
-- Single label
(a IS person)

-- Label disjunction (any of)
(a IS person|university)

-- Label conjunction (all of): repeat the variable
(a IS person), (a IS person_ht)

-- Vertex with any label
(a)

-- Anonymous edge (any label)
-[]-

-- Edge with label disjunction
-[e IS friends|student_of]->
```

### Inline WHERE Filter on Elements

```sql
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH
    (a IS person WHERE a.name = 'John')
    -[e IS student_of WHERE e.subject = 'Arts']->
    (b IS university)
  COLUMNS (a.name AS student, b.name AS university, e.subject)
);
```

### WHERE Clause on Full Match

```sql
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  WHERE a.dob > DATE '1980-01-01'
    AND b.name != a.name
  COLUMNS (a.name AS from_person, b.name AS to_person, e.meeting_date)
);
```

### Multiple Path Patterns (JOIN Semantics)

```sql
-- Shared variable 'a' acts as a natural join between patterns
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH
    (a IS person WHERE a.name = 'John') -[e1 IS friends]->  (b IS person),
    (a IS person WHERE a.name = 'John') -[e2 IS student_of]-> (c IS university)
  COLUMNS (
    a.name AS student,
    b.name AS friend,
    c.name AS school
  )
);
-- Patterns with no shared variables produce a cross product
```

---

## Variable-Length (Quantified) Path Patterns

Quantifiers match repeated edge hops without spelling out each hop explicitly.

```sql
-- Exactly 2 hops
(a IS person) -[IS friends]->{2} (b IS person)

-- Between 1 and 3 hops
(a IS person) -[IS friends]->{1,3} (b IS person)

-- Up to 4 hops (0 to 4)
(a IS person) -[IS friends]->{,4} (b IS person)
```

### Aggregating Over Variable-Length Paths

```sql
-- One row per path of 1-3 hops from John, with the names visited along that path
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person WHERE a.name = 'John') (-[e IS friends]-> (b IS person)){1,3}
  COLUMNS (
    a.name                AS source,
    LISTAGG(b.name, '->') AS reached_names,
    COUNT(EDGE_ID(e))     AS hop_count
  )
);
```

An aggregate inside `GRAPH_TABLE` must reference exactly one *group variable*, meaning a variable declared inside the quantified pattern. In `(a) -[e]->{1,3} (b)` only `e` qualifies. To aggregate over vertices as well, put the edge and vertex in parentheses and quantify the group, as above. Use `COUNT(EDGE_ID(e))` or `COUNT(e.some_property)`; `COUNT(e)` is not allowed.

### Query Limitations

As of the 26.4 guide, `GRAPH_TABLE` does not support:

- Unbounded quantifiers. Always give an upper bound.
- Path-finding goals such as `ANY`, `ALL`, `ALL SHORTEST`, or `ANY CHEAPEST`, or the `COST` and `TOTAL_COST` clauses. For weighted shortest distances, use Bellman-Ford (see [Graph Algorithms](#graph-algorithms)).
- Inline subqueries, `LATERAL` inline views, and SQL macros.

---

## ONE ROW PER Clause

Controls granularity of output rows when iterating over matched paths.

```sql
-- Default: one row per complete matched path
ONE ROW PER MATCH

-- One row per vertex traversed in path (iterator variable v)
ONE ROW PER VERTEX (v)

-- One row per edge (step) traversed in path (iterator variables v1, e, v2)
ONE ROW PER STEP (v1, e, v2)

-- Position within the current traversed path
ELEMENT_NUMBER(v)  -- vertices are odd (1, 3, 5), edges are even (2, 4, 6)
```

```sql
-- Emit one row per hop in a variable-length traversal
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person WHERE a.name = 'John') -[e IS friends]->{1,3} (b IS person)
  ONE ROW PER STEP (v1, k, v2)
  COLUMNS (
    ELEMENT_NUMBER(k) / 2 AS hop_num,
    v1.name               AS from_node,
    v2.name               AS to_node
  )
);
```

### Path Variables, IN, PATH_NAME, and MATCHNUM

With several path patterns, name each path. `IN` then selects which paths to iterate over (all of them if omitted), `PATH_NAME()` returns the current path, and `MATCHNUM()` identifies the match that each row belongs to. Path variables, `IN`, and `PATH_NAME` require RU 23.9. `MATCHNUM` requires RU 23.8.

```sql
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH path1 = (p1 IS person WHERE p1.name = 'John') -[IS friends]->{1,2} (p2 IS person),
        path2 = (p2) -[IS student_of]-> (u IS university)
  ONE ROW PER VERTEX (v) IN (path1)
  COLUMNS (
    MATCHNUM()        AS match_num,
    PATH_NAME()       AS path_name,
    ELEMENT_NUMBER(v) AS element_num,
    v.name            AS vertex_name
  )
)
ORDER BY match_num, element_num;
```

- Path, iterator, and element variables must all have different names.
- Iterator variables can be used only in `COLUMNS`, not in `MATCH` or `WHERE`.
- `MATCHNUM()` values are unique per match but can have gaps.

---

## Vertex and Edge Identity Functions

```sql
-- VERTEX_ID and EDGE_ID return a JSON object uniquely identifying an element
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (
    VERTEX_ID(a) AS a_id,   -- {"GRAPH_OWNER":"GRAPHUSER","GRAPH_NAME":"STUDENTS_GRAPH","ELEM_TABLE":"PERSONS","KEY_VALUE":{"PERSON_ID":1}}
    EDGE_ID(e)   AS e_id,
    VERTEX_ID(b) AS b_id
  )
);

-- Test equality of two element variables
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[]-> (b IS person) -[]-> (c IS person)
  WHERE NOT VERTEX_EQUAL(a, c)   -- exclude cycles back to start
  COLUMNS (a.name AS a_name, b.name AS b_name, c.name AS c_name)
);
```

Use `EDGE_EQUAL(e1, e2)` to compare edges in the same way. To request identifiers, you need `READ` or `SELECT` on the graph and either key columns that are exposed as properties or `READ`/`SELECT` on the underlying table. `VERTEX_ID`/`EDGE_ID` return `NULL` if the variable is not bound. In `TRUSTED MODE`, duplicate identifiers are possible if key columns lack a unique constraint.

---

## Other Predicates and Functions

```sql
-- Label membership test
WHERE n IS LABELED person
WHERE n IS NOT LABELED university

-- Property existence test
WHERE PROPERTY_EXISTS(n, dob)

-- Edge direction test (useful with any-directed patterns); IS DESTINATION OF also exists
COLUMNS (
  CASE WHEN a IS SOURCE OF e THEN 'outbound' ELSE 'inbound' END AS direction
)

-- Select all properties from a vertex or edge
COLUMNS (a.*, e.*)

-- Count bindings to a variable in quantified patterns
COLUMNS (binding_count(v) AS times_visited)
```

---

## JSON Properties

JSON columns are fully supported as properties. Use Oracle dot-notation or `JSON_VALUE` to expose nested JSON fields.

```sql
CREATE PROPERTY GRAPH hr_graph
  VERTEX TABLES (
    persons AS p
      KEY (person_id)
      LABEL person
        PROPERTIES (
          person_id,
          name,
          -- dot-notation with type conversion method
          p.hr_data.department.string()  AS department,
          -- JSON_VALUE expression
          JSON_VALUE(hr_data, '$.role') AS role
        )
  )
  EDGE TABLES (
    friends
      KEY (friendship_id)
      SOURCE      KEY (person_a) REFERENCES p(person_id)
      DESTINATION KEY (person_b) REFERENCES p(person_id)
      PROPERTIES (meeting_date)
  );

-- Query with JSON filter
SELECT *
FROM GRAPH_TABLE (
  hr_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  WHERE a.department = 'IT'
  COLUMNS (a.name, a.role, b.name AS friend)
);
```

**Supported scalar type conversion methods:** `.string()`, `.number()`, `.float()`, `.double()`, `.date()`, `.timestamp()`, `.binary()`

---

## Temporal Queries

```sql
-- Step 1: get a valid SCN from your own database
SELECT TIMESTAMP_TO_SCN(SYSDATE) AS scn FROM DUAL;

-- Step 2: query the graph as it existed at that SCN (replace <scn> with the value from step 1)
SELECT *
FROM GRAPH_TABLE (
  students_graph AS OF SCN <scn>
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (a.name AS a, b.name AS b, e.meeting_date AS met_on)
);

-- Query as of a specific timestamp
SELECT *
FROM GRAPH_TABLE (
  students_graph AS OF TIMESTAMP SYSTIMESTAMP - INTERVAL '5' MINUTE
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (a.name AS a, b.name AS b)
);
```

> Note: The SCN or timestamp must be later than the creation of the underlying tables and still within the database's undo retention. Otherwise, the query can fail.

---

## Bind Variables

```sql
-- Bind variable in GRAPH_TABLE WHERE clause
-- Value pairs that return a row with the sample data (:source_name, :target_name):
--   John, Kenji
--   Kenji, Amara
--   Amara, John
--   Amara, Ingrid
--   Priya, Mateo
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person WHERE b.name = :target_name)
  WHERE a.name = :source_name
  COLUMNS (a.name AS person_a, b.name AS person_b, e.meeting_date AS met_on)
);
```

---

## Graph Algorithms

In-database graph algorithms are provided by the `DBMS_OGA` PL/SQL package and are called inside `GRAPH_TABLE`. This requires Release Update 23.26.2 or later. No graph server (PGX) is involved.

Implemented algorithms are:

- **PageRank**, including the variants **Personalized PageRank** and **Personalized PageRank Set**
- **Bellman-Ford**
- **Weakly Connected Components** (WCC)

### Arguments

| Argument | Used by | Meaning |
|----------|---------|---------|
| `PROPERTY(VERTEX OUTPUT <name>)` | All | Name for the result. It must not match an existing property in the graph |
| `PROPERTY(EDGE INPUT <name> DEFAULT ON NULL <value>)` | Bellman-Ford | Edge weight. A default is required if any edge table lacks the property or its column is nullable |
| Start or input vertex | Bellman-Ford, Personalized PageRank variants | JSON in the format returned by `VERTEX_ID`; a JSON array for the `_SET` variant |
| `max_iter` | PageRank variants | Maximum number of iterations (`10` in the first example) |
| `tolerance` | PageRank variants | Stops when the total rank change between iterations falls below this value |
| `damping_factor` | PageRank variants | Commonly `0.85` |
| `normalize` | PageRank variants | `TRUE` normalizes the ranks so that they sum to 1 |

In the examples below, replace `GRAPHUSER` with the schema that owns the graph.

### Limitations

- Only one algorithm can run in each `GRAPH_TABLE` operator. User-defined algorithms are not supported.
- Results exist only for the duration of the query. To keep them, insert the query result into a table.
- An algorithm cannot run while an open transaction has uncommitted changes that could affect the graph.
- Graphs whose tables have a row-level security policy, or that use a redacted column as an input property, are not supported.
- Plan for undo space of at least roughly the size of the graph.
- On RAC, an algorithm runs on a single instance.
- `EXPLAIN PLAN` shows the algorithm as a `GRAPH ALGORITHM` operation.

### PageRank example

PageRank measures how important each vertex is. A vertex ranks high when many edges point to it, and higher still when those edges come from vertices that are important themselves. Use it to find influential people, key accounts, or central pages.

The algorithm recalculates the ranks repeatedly and stops when they barely change (`tolerance`) or when `max_iter` is reached. It runs on the whole graph. The `MATCH` clause only selects which vertices appear in the result.

```sql
SELECT *
FROM GRAPH_TABLE(
  DBMS_OGA.pagerank(
    students_graph,
    PROPERTY(VERTEX OUTPUT rank),
    10, 1.0, 0.85d, FALSE
  )
  MATCH (a IS person)
  COLUMNS (a.name, a.rank)
)
ORDER BY rank DESC
FETCH FIRST 5 ROWS ONLY;
```

### Personalized PageRank example

Personalized PageRank measures how important each vertex is from the point of view of one chosen vertex. That vertex starts with rank 1 and all others with 0, so vertices that are easy to reach from it score higher. Use it for recommendations or to find the vertices most relevant to one person or account.

The example ranks all persons relative to John (`PERSON_ID` 1).

```sql
SELECT *
FROM GRAPH_TABLE (
  DBMS_OGA.PERSONALIZED_PAGERANK(
    students_graph,
    PROPERTY(VERTEX OUTPUT rank),
    JSON('{
      "GRAPH_OWNER": "GRAPHUSER",
      "GRAPH_NAME": "STUDENTS_GRAPH",
      "ELEM_TABLE": "PERSONS",
      "KEY_VALUE": { "PERSON_ID":1 }
    }'),
    50, 0.5, 0.85d, FALSE
  )
  MATCH (a IS person)
  COLUMNS (a.person_id, a.name, a.rank)
)
ORDER BY rank DESC
FETCH FIRST 5 ROWS ONLY;
```

### Personalized PageRank Set example

This variant works like Personalized PageRank, but starts from a set of vertices instead of one. The starting rank is shared equally, so each of three input vertices starts with 1/3. Use it to find what is most relevant to a group, such as a team or a list of known suspicious accounts.

The example first collects the identifiers of three persons, then passes them to the algorithm as a JSON array.

```sql
-- Step 1: Construct a set of vertices and return it as JSON
SELECT JSON_ARRAYAGG (s_json)
FROM GRAPH_TABLE(
  students_graph
  MATCH (a IS person)
  WHERE a.person_id IN (1, 2, 3)
  COLUMNS(VERTEX_ID(a) AS s_json)
);

-- Step 2: Run the algorithm using the returned JSON
SELECT *
FROM GRAPH_TABLE (
  DBMS_OGA.PERSONALIZED_PAGERANK_SET(
    students_graph,
    PROPERTY(VERTEX OUTPUT rank),
    JSON('[
      {"GRAPH_OWNER":"GRAPHUSER","GRAPH_NAME":"STUDENTS_GRAPH","ELEM_TABLE":"PERSONS","KEY_VALUE":{"PERSON_ID":1}},
      {"GRAPH_OWNER":"GRAPHUSER","GRAPH_NAME":"STUDENTS_GRAPH","ELEM_TABLE":"PERSONS","KEY_VALUE":{"PERSON_ID":2}},
      {"GRAPH_OWNER":"GRAPHUSER","GRAPH_NAME":"STUDENTS_GRAPH","ELEM_TABLE":"PERSONS","KEY_VALUE":{"PERSON_ID":3}}
    ]'),
    50, 0.5, 0.85d, FALSE
  )
  MATCH (a IS person)
  COLUMNS (a.person_id, a.name, a.rank)
)
ORDER BY rank DESC
FETCH FIRST 5 ROWS ONLY;
```

### Bellman-Ford example

Bellman-Ford finds the shortest distance from one start vertex to every other vertex, following the direction of the edges. The length of a path is the sum of its edge weights, so a path with more hops can be shorter than a direct edge. Use it for the cheapest route, the lowest total cost, or the degree of separation when all weights are 1.

The edge input property is the weight and must not be negative. Unreachable vertices get positive infinity. With the sample data, every weight is 1, so the distances from John are Kenji 1, Amara 2, and Ingrid 3. Priya and Mateo cannot be reached from John, so their distance is infinity.

```sql
-- `distance` is the edge weight (input); `dist` is the computed result (output).
-- DEFAULT ON NULL is required because student_of edges have no `distance` property.
-- A `dist` value of Infinity means that no directed path leads from the start vertex to that
-- vertex. Here, Priya and Mateo cannot be reached from John.
SELECT *
FROM GRAPH_TABLE(
  DBMS_OGA.BELLMAN_FORD(
    students_graph,
    JSON(
      '{
        "GRAPH_OWNER": "GRAPHUSER",
        "GRAPH_NAME": "STUDENTS_GRAPH",
        "ELEM_TABLE": "PERSONS",
        "KEY_VALUE" : {"PERSON_ID" : 1}
       }'
    ),
    PROPERTY(EDGE INPUT distance DEFAULT ON NULL 1),
    PROPERTY(VERTEX OUTPUT dist)
  )
  MATCH (a IS person)
  COLUMNS (a.person_id, a.name, a.dist)
)
ORDER BY dist, person_id;
```

### WCC example

Weakly Connected Components (WCC) finds the separate groups in a graph. Two vertices belong to the same component if a path connects them, ignoring the direction of the edges. Use it to find isolated groups, or accounts and records that are linked to each other.

Vertices with the same `comp_id` are in the same component. The ID values have no meaning of their own and can differ between runs. With the sample data, the result has two components: John, Amara, Kenji, and Ingrid in one, and Priya and Mateo in the other.

```sql
SELECT *
FROM GRAPH_TABLE (
  DBMS_OGA.WCC (
    students_graph,
    PROPERTY(VERTEX OUTPUT comp_id))
  MATCH (a IS person)
  COLUMNS (a.person_id, a.name, a.comp_id)
)
ORDER BY comp_id, person_id;
```

---

## DDL Management

### IF EXISTS and IF NOT EXISTS

Use these options to make scripts repeatable:

| Statement | Effect of the option |
|-----------|----------------------|
| `CREATE PROPERTY GRAPH IF NOT EXISTS <graph_name> ...` | Creates the graph only if it does not exist. An existing graph stays unchanged, even if the new definition is different |
| `ALTER PROPERTY GRAPH IF EXISTS <graph_name> COMPILE` | Revalidates the graph only if it exists |
| `DROP PROPERTY GRAPH IF EXISTS <graph_name>` | Drops the graph only if it exists |
| `CREATE TABLE IF NOT EXISTS <table_name> ...` | Creates an underlying table only if it does not exist. It does not add missing columns to an existing table |

To change the definition of an existing graph, use `CREATE OR REPLACE PROPERTY GRAPH`. `OR REPLACE` and `IF NOT EXISTS` cannot be combined.

### Drop and Rename

```sql
-- Drop the graph object only; underlying tables are NOT affected
DROP PROPERTY GRAPH students_graph;

-- Option: no error if the graph does not exist
DROP PROPERTY GRAPH IF EXISTS students_graph;

-- Rename (does not support IF EXISTS)
RENAME students_graph TO students;
```

### Revalidate After Schema Changes

```sql
-- After adding or dropping a column on an underlying table:
ALTER PROPERTY GRAPH students_graph COMPILE;

-- Option: no error if the graph does not exist
ALTER PROPERTY GRAPH IF EXISTS students_graph COMPILE;
```

### Comment

```sql
COMMENT ON PROPERTY GRAPH students_graph IS 'Student social network graph';
```

### Retrieve DDL

```sql
SELECT DBMS_METADATA.GET_DDL('PROPERTY_GRAPH', 'STUDENTS_GRAPH') FROM DUAL;
```

---

## Data Dictionary Views

All views have `USER_`, `ALL_`, and `DBA_` prefixes:

| View | Contents |
|------|----------|
| `USER_PROPERTY_GRAPHS` | Graph definitions |
| `USER_PG_ELEMENTS` | Vertex and edge table entries |
| `USER_PG_EDGE_RELATIONSHIPS` | Source/destination key columns |
| `USER_PG_KEYS` | Key column definitions |
| `USER_PG_LABELS` | Label definitions |
| `USER_PG_LABEL_PROPERTIES` | Label-to-property mapping |
| `USER_PG_PROP_DEFINITIONS` | Column expressions backing properties |
| `USER_PG_ELEMENT_LABELS` | Graph element table to label mapping |
| `USER_PG_COMMENTS` | Graph comments |

---

## Privileges

```sql
-- Grant system privileges
GRANT CREATE PROPERTY GRAPH     TO app_developer;
GRANT CREATE ANY PROPERTY GRAPH TO graph_admin;
GRANT ALTER ANY PROPERTY GRAPH  TO graph_admin;
GRANT DROP ANY PROPERTY GRAPH   TO graph_admin;
GRANT COMMENT ANY PROPERTY GRAPH TO graph_admin;
-- READ ANY PROPERTY GRAPH exists, but prefer the object-level grant below

-- Grant object-level read on a specific graph (SELECT behaves exactly like READ)
GRANT READ ON PROPERTY GRAPH students_graph TO reporting_user;

-- The grantee then qualifies the graph with its owner
SELECT *
FROM GRAPH_TABLE (
  graphuser.students_graph
  MATCH (a IS person)
  COLUMNS (a.name)
);
```

Graph algorithm functions also need `EXECUTE` on `DBMS_OGA` and `DBMS_GAF`, which is granted to `PUBLIC` by default.

---

## Performance and EXPLAIN PLAN

`GRAPH_TABLE` queries are translated internally to SQL, so standard Oracle query tuning applies:

```sql
-- EXPLAIN PLAN works directly on GRAPH_TABLE queries
EXPLAIN PLAN FOR
SELECT *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (a.name AS a, b.name AS b)
);
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(format => 'ALL'));

-- SQL hints are supported both inside and outside GRAPH_TABLE
SELECT /*+ PARALLEL(4) */  *
FROM GRAPH_TABLE (
  students_graph
  MATCH (a IS person) -[e IS friends]-> (b IS person)
  COLUMNS (a.name AS a, b.name AS b)
);
```

**Recommendation:** Create indexes on key and frequently filtered columns in the underlying tables. Because `GRAPH_TABLE` translates to SQL joins, standard B-tree indexes on foreign key and primary key columns can improve performance.

---

## Using Views as Graph Element Tables

Views can substitute for tables in any position (vertex or edge). This requires Release Update 23.26.1 or later. This is the standard workaround for source objects that are not directly supported:

| Scenario | Workaround |
|----------|------------|
| `XMLType` columns as properties | Convert with a SQL/XML expression in `PROPERTIES`, or create a view |
| PL/SQL function virtual columns | Create a regular view |
| Hybrid partitioned tables | Create a view |
| Database links | Create a view over the remote table |
| Pseudocolumns as keys or properties | Create a view that materializes them |

```sql
-- Workaround for a PL/SQL function virtual column
CREATE VIEW persons_v AS
SELECT person_id, name, birthdate, compute_age(birthdate) AS age
FROM persons;

CREATE PROPERTY GRAPH age_graph
  VERTEX TABLES (persons_v KEY (person_id) LABEL person PROPERTIES ARE ALL COLUMNS)
  ...;
```

> Note: `ENFORCED MODE` is not supported when using views as graph element tables. Use `TRUSTED MODE` (the default) and ensure uniqueness manually.

---

## Best Practices

- **Build on constrained tables.** Define `PRIMARY KEY` on vertex tables and `FOREIGN KEY` on edge tables; the graph engine auto-infers keys, removing the need for explicit `KEY` declarations and enabling `ENFORCED MODE`.
- **Use `ENFORCED MODE` for new graphs on tables.** It validates constraints at creation time and guarantees unique `VERTEX_ID`/`EDGE_ID` values, which prevents silent data correctness issues.
- **Use `OR REPLACE` when iterating on the graph schema.** Property graph definitions are immutable after creation; `OR REPLACE` is the only way to change them without dropping first, and it preserves previously granted privileges. It marks dependent materialized views `UNUSABLE` until a full refresh.
- **Call `ALTER PROPERTY GRAPH ... COMPILE` after any schema change** to the underlying tables, otherwise stale metadata may cause query errors.
- **Index key and join columns.** The `GRAPH_TABLE` operator translates to SQL; indexes on `SOURCE KEY`, `DESTINATION KEY`, and vertex `KEY` columns can improve performance.
- **Prefer inline element-pattern filters** (`(a IS person WHERE a.name = 'John')`) over graph-level `WHERE` for single-element conditions. They keep each condition next to the element it filters. Check the execution plan rather than assuming one form is faster.
- **Use `TRUSTED MODE` with views** since `ENFORCED MODE` is not available for views; validate uniqueness of key columns in the view output independently.

---

## Common Mistakes

### Mistake 1: Expecting Data to Be Copied

A property graph stores only metadata. It reads from the live underlying tables at query time. Dropping or truncating an underlying table affects all graph queries that use it.

### Mistake 2: Using ENFORCED MODE Without Key Constraints

```sql
-- WRONG: t1 has no PRIMARY KEY or UNIQUE constraint
CREATE TABLE t1 (id NUMBER, name VARCHAR2(10));
CREATE PROPERTY GRAPH g VERTEX TABLES (t1 KEY (id) LABEL t PROPERTIES ARE ALL COLUMNS)
  OPTIONS (ENFORCED MODE);
-- ORA-42434: Columns used to define a graph element table key must be NOT NULL in ENFORCED MODE
```

```sql
-- RIGHT: add a key constraint before using ENFORCED MODE (PRIMARY KEY, or UNIQUE on NOT NULL columns)
ALTER TABLE t1 MODIFY id NOT NULL;
ALTER TABLE t1 ADD CONSTRAINT t1_pk PRIMARY KEY (id);
```

### Mistake 3: Forgetting to Recompile After a Schema Change

```sql
-- After: ALTER TABLE persons ADD email VARCHAR2(200)
-- the graph can become invalid; revalidate it
ALTER PROPERTY GRAPH students_graph COMPILE;
```

Revalidating does not add the new column as a property, even with `PROPERTIES ARE ALL COLUMNS`, because the column list is fixed when the graph is created. To expose `email`, or if `COMPILE` fails, redefine the graph with `CREATE OR REPLACE PROPERTY GRAPH`.

### Mistake 4: Using `TIMESTAMP WITH TIME ZONE` as a Key Column

`TIMESTAMP WITH TIME ZONE` is not supported as a key data type. Use `TIMESTAMP` (without timezone) or convert at the view level.

### Mistake 5: Applying a Cross-Product Instead of a Join

Two path patterns with no shared variables produce a cross product, not a join:

```sql
-- This is a CROSS PRODUCT (no shared variable)
MATCH (a IS person), (b IS university)

-- This is a JOIN (shared variable 'a')
MATCH (a IS person) -[IS student_of]-> (c IS university),
      (a IS person) -[IS friends]-> (b IS person)
```

### Mistake 6: Assuming Every SQL Graph Feature Is Available in Every RU

SQL graph query support has evolved across 23ai and 26ai release updates. Check the release-specific "Supported Features and Limitations When Querying a SQL Property Graph" page before relying on advanced clauses.

### Mistake 7: Passing a Non-Numeric Edge Property to a Graph Algorithm

`DBMS_OGA` algorithms read input properties as `BINARY_DOUBLE`. A text property such as a `VARCHAR2` description is accepted, because Oracle converts it implicitly, but the query fails at run time on the first value that is not a number:

```text
ORA-41986: Cannot execute graph algorithm
ORA-00604: Error occurred at recursive SQL level 1. Check subsequent errors.
ORA-01722: unable to convert string value containing 't' to a number:
ORA-03302: (ORA-01722 details) invalid string value: transfer
```

`ORA-41986` is a general error, so read the errors below it for the cause. The value in the message comes from the table data, not from the query text.

```sql
-- WRONG: description is VARCHAR2 and holds text such as 'transfer'
PROPERTY(EDGE INPUT description DEFAULT ON NULL 0)

-- RIGHT: use a numeric property as the edge weight
PROPERTY(EDGE INPUT amount DEFAULT ON NULL 0)
```

`DEFAULT ON NULL` replaces only `NULL` values, so it does not prevent this error. Types that cannot be converted implicitly to `BINARY_DOUBLE` are rejected at compile time instead. For `BELLMAN_FORD`, the property must also not contain negative values. See [DBMS_OGA](https://docs.oracle.com/en/database/oracle/oracle-database/26/arpls/dbms_oga1.html) for the conversion rules.

---

## Oracle Version Notes (19c vs 26ai)

- **Oracle 19c:** SQL property graphs (`CREATE PROPERTY GRAPH`, `GRAPH_TABLE`) are **not available**. For hierarchies and simple traversals, use recursive `WITH` or `CONNECT BY`.
- **Oracle 23ai and 26ai:** SQL property graphs are native to the database. Features by Release Update (RU):

| RU | Added |
|----|-------|
| 23.4 | SQL property graph DDL, `GRAPH_TABLE` queries, aggregates, `.*` in `COLUMNS`, `IS SOURCE OF` / `IS DESTINATION OF` |
| 23.6 | `binding_count` |
| 23.7 | `ONE ROW PER MATCH`, `ONE ROW PER VERTEX`, `ONE ROW PER STEP` |
| 23.8 | `MATCHNUM`, `ELEMENT_NUMBER` |
| 23.9 | Path variables, `IN` path clause, `PATH_NAME`, `IS LABELED`, `PROPERTY_EXISTS` |
| 23.26.0 | `COMMENT ON PROPERTY GRAPH` |
| 23.26.1 | Graphs over database views |
| 23.26.2 | `DBMS_OGA` graph algorithms inside `GRAPH_TABLE` |

- **`ENFORCED MODE` with views:** Not supported as of the 26.4 guide. Use `TRUSTED MODE`.
- **`TIMESTAMP WITH TIME ZONE` keys:** Not supported as of the 26.4 guide.

---

## Sources

- [Oracle Property Graph Developer's Guide, Release 26.4 — SQL Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/sql-property-graph.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Creating a SQL Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/creating-sql-property-graph.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — SQL Graph Queries](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/sql-graph-queries.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Examples for SQL Graph Queries](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/examples-sql-property-graph-queries.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Using ONE ROW PER Clause in a SQL Graph Query](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/using-one-row-clause-sql-graph-query.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Supported Features and Limitations When Querying a SQL Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/supported-feature-and-limitations-when-querying-sql-property-graph.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Running Graph Algorithm Functions in SQL Graph Queries](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/running-graph-algorithm-functions-sql-graph-queries.html)
- [Oracle Property Graph Developer's Guide, Release 26.4 — Key Property Graph Features in Oracle AI Database 26ai](https://docs.oracle.com/en/database/oracle/property-graph/26.4/spgdg/key-property-graph-features-oracle-ai-database-26ai.html)
- [Oracle AI Database SQL Language Reference 26ai — CREATE PROPERTY GRAPH](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/create-property-graph.html)
- [Oracle AI Database SQL Language Reference 26ai — ALTER PROPERTY GRAPH](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/alter-property-graph.html)
- [Oracle AI Database SQL Language Reference 26ai — DROP PROPERTY GRAPH](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/drop-property-graph.html)
- [Oracle AI Database SQL Language Quick Reference 26ai — SQL Statements](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlqr/SQL-Statements.html)
- [Oracle AI Database SQL Language Reference 26ai — Value Expressions for GRAPH_TABLE](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/value-expressions-graph_table.html)
- [Oracle AI Database PL/SQL Packages and Types Reference 26ai — DBMS_OGA](https://docs.oracle.com/en/database/oracle/oracle-database/26/arpls/dbms_oga1.html)
