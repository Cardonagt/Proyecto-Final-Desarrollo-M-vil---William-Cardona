const User = require('../models/User');

// 1. Registrar Usuario
exports.registerUser = async (req, res) => {
    try {
        const { name, age, email, password } = req.body;
        
        // Verificar si ya existe
        const existingUser = await User.findOne({ email });
        if (existingUser) return res.status(400).json({ msg: "El correo ya está registrado" });

        const newUser = new User({ name, age, email, password });
        await newUser.save();

        res.status(201).json({ msg: "Usuario registrado con éxito", user: newUser });
    } catch (error) {
        res.status(500).json({ msg: "Error en el servidor", error });
    }
};

// 2. Login de Usuario
exports.loginUser = async (req, res) => {
    try {
        const { email, password } = req.body;
        
        const user = await User.findOne({ email });
        if (!user) return res.status(404).json({ msg: "Usuario no encontrado" });

        if (user.password !== password) return res.status(401).json({ msg: "Contraseña incorrecta" });

        // Devolvemos el usuario completo para mostrarlo en el Perfil
        res.json({ msg: "Login exitoso", user });
    } catch (error) {
        res.status(500).json({ msg: "Error al iniciar sesión", error });
    }
};

// 3. Actualizar Foto de Perfil (El requisito clave)
exports.updatePhoto = async (req, res) => {
    try {
        const { id, photoBase64 } = req.body; // Recibimos ID y la foto en texto
        
        const user = await User.findByIdAndUpdate(
            id, 
            { photo: photoBase64 }, 
            { new: true } // Esto hace que nos devuelva el usuario ya actualizado
        );

        if (!user) return res.status(404).json({ msg: "Usuario no encontrado" });

        res.json({ msg: "Foto actualizada correctamente", user });
    } catch (error) {
        res.status(500).json({ msg: "Error al guardar imagen", error: error.message });
    }
};