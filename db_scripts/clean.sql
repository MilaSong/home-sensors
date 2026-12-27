-- DELETES ALL READINGS AND TABLES. There is no undo.
-- Run init.sql afterwards to start again with empty tables.
--
-- Without "-v confirm=yes" nothing is deleted.
 
\set ON_ERROR_STOP on
SET client_min_messages = warning;
 
\if :{?confirm}
\else
  \set confirm no
\endif
 
SELECT :'confirm' = 'yes' AS confirmed \gset
 
\if :confirmed
  DROP TABLE IF EXISTS readings, boards CASCADE;
  \echo 'All readings and tables are deleted. Run init.sql to create them again.'
\else
  \echo 'Nothing was deleted. Add "-v confirm=yes" if you are sure.'
\endif
