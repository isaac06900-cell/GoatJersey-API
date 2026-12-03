/* Goat Jersey - Semana 4
   Crea la cuenta de administrador. El rol NO se puede elegir al registrarse:
   la API siempre registra Coleccionista, y el Admin se asigna directo en la base.

   ANTES: registra un usuario (POST /api/auth/registro) y escribe su correo abajo.
   DESPUES: cierra sesion y vuelve a iniciar sesion (el rol viaja dentro del token). */
USE GoatJerseyDB;
GO

UPDATE dbo.Usuarios
SET Rol = 'Admin'
WHERE Correo = 'admin@correo.com';   -- CAMBIAR por el correo que registraste
GO

SELECT IdUsuario, Nombre, Correo, Rol FROM dbo.Usuarios;
GO
