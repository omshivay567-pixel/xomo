const { Pool } = require('pg');

module.exports = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'xomo_db',
  password: '7838130419',
  port: 5432,
});
