const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser'); // Importante para imágenes pesadas
const connectDB = require('./src/config/db');
const userRoutes = require('./src/routes/userRoutes');

const app = express();
const PORT = 3000;

// Conectar DB
connectDB();

// Middlewares
app.use(cors());
// AUMENTAMOS el límite a 50mb para que no falle al subir fotos
app.use(bodyParser.json({ limit: '50mb' })); 
app.use(bodyParser.urlencoded({ limit: '50mb', extended: true }));

// Rutas
app.use('/api/users', userRoutes);

app.listen(PORT, () => {
    console.log(`Servidor backend corriendo en http://localhost:${PORT}`);
    // OJO: Para el emulador de Android, usaremos tu IP local más tarde.
});