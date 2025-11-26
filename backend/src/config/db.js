const mongoose = require('mongoose');

const connectDB = async () => {
    try {
        // Conexión local a MongoDB. Si usas Atlas, cambia esta URL.
        await mongoose.connect('mongodb://127.0.0.1:27017/proyecto_usuarios');
        console.log('Base de Datos MongoDB Conectada Exitosamente');
    } catch (error) {
        console.error('Error de conexión:', error);
        process.exit(1); // Detiene la app si no hay base de datos
    }
};

module.exports = connectDB;