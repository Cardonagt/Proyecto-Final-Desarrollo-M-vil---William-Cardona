const mongoose = require('mongoose');

const UserSchema = new mongoose.Schema({
    name: { type: String, required: true },
    age: { type: Number, required: true },
    email: { type: String, required: true, unique: true },
    password: { type: String, required: true }, // En vida real se encripta, para este proyecto académico lo dejaremos plano para facilitar lectura
    photo: { 
        type: String, 
        default: "" // Aquí guardaremos la cadena base64 gigante de la imagen
    }
}, { timestamps: true }); // timestamps agrega automáticamente fecha de creación

module.exports = mongoose.model('User', UserSchema);