import Fastify from 'fastify';
import cors from '@fastify/cors';
import pg from 'pg';

const fastify = Fastify();
const { Pool } = pg;

await fastify.register(cors, { origin: '*' });

const pool = new Pool({
    user: 'postgres',
    password: 'senai',
    host: 'localhost',
    port: 5432,
    database: 'join_att1'
});

fastify.get('/compras', async (request, reply) => {
    const query = `
        SELECT 
            c.nome as pessoa,
            p.item,
            p.valor as preco
        FROM 
            cliente c
        INNER JOIN 
            pedido p ON c.id = p.id_cliente
    `;
    
    const result = await pool.query(query);
    return result.rows;
});

fastify.listen({ port: 3000 });