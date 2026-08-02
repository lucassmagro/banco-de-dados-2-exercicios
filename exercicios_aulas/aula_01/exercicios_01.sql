-- 1) Buscar o nome, CPF e origem de todos os clientes.
SELECT nome, cpf, origem
FROM clientes;

-- 2) Buscar nome, CPF e o motivo de hospedagem de todos os clientes.
SELECT c.nome, c.cpf, h.motivo
FROM clientes AS c
        LEFT JOIN hospedes AS h
              ON c.cpf = h.cpf;

-- 3) Buscar a descrição e o preço dos itens do cardápio que custam mais de 30 reais.
SELECT descricao, preco
FROM cardapios
WHERE preco > 30;

-- 4) Buscar para todos os quartos as seguintes informações: o numero do quarto, a
-- descrição, o preço e se tem frigobar.

SELECT q.numero, t.descricao, t.preco, q.frigobar
FROM quartos AS q
         JOIN tiposquartos AS t
              ON q.tipo = t.codigo;

-- 5) Buscar o motivo e o número de acompanhantes de todos os hóspedes que
-- vieram de carro.
SELECT motivo, nroacomp
FROM hospedes
WHERE placaveiculo IS NOT NULL;

-- 6) Buscar o nome, CPF e telefone dos clientes de ‘Florianópolis’, ‘Joinville’ e
-- ‘Blumenau’.
SELECT nome, cpf, fone
FROM clientes
WHERE origem IN ('Florianopolis', 'Joinville', 'Blumenau');


-- 7) Buscar o motivo da hospedagem, o número de hóspedes por motivo, a média de
-- acompanhantes e a média de dias que os hóspedes ficaram no hotel.
SELECT motivo,
       COUNT(*)               AS numero_hospedes,
       AVG(nroacomp)          AS media_acompanhantes,
       AVG(datasai - dataent) AS media_dias_estadia
FROM hospedes
GROUP BY motivo;


-- 8) Buscar o número de quartos que não possuem reserva na data de 29/07/2019.
SELECT COUNT(*) AS qtde_quartos_sem_reserva
FROM quartos q
WHERE NOT EXISTS (SELECT 1
                  FROM reservas r
                  WHERE r.quarto = q.numero
                    AND DATE '2019-07-29' BETWEEN r.dataent AND r.datasai);


''