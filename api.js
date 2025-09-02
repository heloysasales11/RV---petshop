const express = require('express');
const app = express();
app.use(express.json());


app.post('/login', (req, res) => {
    res.send('Login realizado');
});


app.post('/clientes', (req, res) => {
    res.send('Cliente cadastrado');
});


app.post('/pets', (req, res) => {
    res.send('Pet cadastrado');
});

app.post('/agendamentos', (req, res) => {
    res.send('Serviço agendado');
});


app.put('/agendamentos/:id', (req, res) => {
    res.send('Agendamento atualizado');
});

app.listen(3000, () => console.log('Servidor rodando na porta 3000'));
