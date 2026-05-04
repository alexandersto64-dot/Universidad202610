/* CREAR EL PROCEDURE DE DOCENTE*/
CREATE OR ALTER PROCEDURE sp_BuscarDocente
(
  @TextoBusqueda VARCHAR(100) = NULL
)
AS
BEGIN
  SELECT *
  FROM vw_Docentes
  WHERE 
    (@TextoBusqueda IS NULL OR @TextoBusqueda = '')
    OR (Apellidos + ' ' + Nombres) LIKE '%' + @TextoBusqueda + '%'
    OR Nombres LIKE '%' + @TextoBusqueda + '%'
    OR Apellidos LIKE '%' + @TextoBusqueda + '%';
END
GO

/*LLAMAR A LA PROCEDURE BUSCAR*/
EXEC sp_BuscarDocente 'Ricardo';

/*PROCEDIMIENTO PARA INSERTAR EN DOCENTE*/

CREATE OR ALTER PROCEDURE sp_InsertarDocente
(
  @Dni CHAR(8),
  @Apellidos VARCHAR(80),
  @Nombres VARCHAR(80),
  @FechaNacimiento DATE,
  @LugarProcedencia VARCHAR(80),
  @Telefono1 VARCHAR(15),
  @Telefono2 VARCHAR(15) = NULL,
  @Correo VARCHAR(80),
  @CodigoProfesion INT
)
AS
BEGIN
  BEGIN TRY
    IF LEN(@Dni) <> 8
    BEGIN
      SELECT 'DNI inválido';
      RETURN;
    END
    IF EXISTS (SELECT 1 FROM Docente WHERE Dni = @Dni)
    BEGIN
      SELECT 'DNI ya registrado';
      RETURN;
    END
    IF EXISTS (SELECT 1 FROM Docente WHERE Correo = @Correo)
    BEGIN
      SELECT 'Correo ya registrado';
      RETURN;
    END
    IF EXISTS (SELECT 1 FROM Docente WHERE Telefono1 = @Telefono1)
    BEGIN
      SELECT 'Teléfono ya registrado';
      RETURN;
    END
    INSERT INTO Docente
    (
      Dni, Apellidos, Nombres, FechaNacimiento,
      LugarProcedencia, Telefono1, Telefono2,
      Correo, EstadoDocente, CodigoProfesion
    )
    VALUES
    (
      @Dni, @Apellidos, @Nombres, @FechaNacimiento,
      @LugarProcedencia, @Telefono1, @Telefono2,
      @Correo, 1, @CodigoProfesion

    );
    SELECT 'Docente registrado correctamente';
  END TRY
  BEGIN CATCH
    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/* PROCEDURE INSERTAR*/
EXEC sp_InsertarDocente
  @Dni = '44556622',
  @Apellidos = 'Paredes Huaman',
  @Nombres = 'Ricardo Luis',
  @FechaNacimiento = '1986-09-14',
  @LugarProcedencia = 'Lima',
  @Telefono1 = '901234567',
  @Telefono2 = NULL,
  @Correo = 'ricardo.paredes@gmail.com',
  @CodigoProfesion = 1;

/* PROCEDURE MODIFICAR*/
CREATE OR ALTER PROCEDURE sp_ModificarDocente
(
  @CodigoDocente INT,
  @Dni CHAR(8),
  @Apellidos VARCHAR(80),
  @Nombres VARCHAR(80),
  @FechaNacimiento DATE,
  @LugarProcedencia VARCHAR(80),
  @Telefono1 VARCHAR(15),
  @Telefono2 VARCHAR(15),
  @Correo VARCHAR(80),
  @CodigoProfesion INT
)
AS
BEGIN
  BEGIN TRY
    IF NOT EXISTS (SELECT 1 FROM Docente WHERE CodigoDocente = @CodigoDocente)
    BEGIN
      SELECT 'No existe el docente';
      RETURN;
    END
    IF EXISTS (SELECT 1 FROM Docente WHERE Dni = @Dni AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'DNI ya registrado en otro docente';
      RETURN;
    END

    IF EXISTS (SELECT 1 FROM Docente WHERE Correo = @Correo AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'Correo ya registrado en otro docente';
      RETURN;
   END
    IF EXISTS (SELECT 1 FROM Docente WHERE Telefono1 = @Telefono1 AND CodigoDocente <> @CodigoDocente)
    BEGIN
      SELECT 'Teléfono ya registrado en otro docente';
      RETURN;
   END

    UPDATE Docente SET
      Dni = @Dni,
      Apellidos = @Apellidos,
      Nombres = @Nombres,
      FechaNacimiento = @FechaNacimiento,
      LugarProcedencia = @LugarProcedencia,
      Telefono1 = @Telefono1,
      Telefono2 = @Telefono2,
      Correo = @Correo,
      CodigoProfesion = @CodigoProfesion
    WHERE CodigoDocente = @CodigoDocente;
    SELECT 'Docente actualizado correctamente';

  END TRY
  BEGIN CATCH

    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/*PROCEDURE MODIFICAR*/
EXEC sp_ModificarDocente
  @CodigoDocente = 1,
  @Dni = '44556622',
  @Apellidos = 'Paredes Huaman Modificado',
  @Nombres = 'Ricardo Luis',
  @FechaNacimiento = '1986-09-14',
  @LugarProcedencia = 'Arequipa',
  @Telefono1 = '901234567',
  @Telefono2 = '998877665',
  @Correo = 'ricardo.paredes.mod@gmail.com',
  @CodigoProfesion = 1;

/*PROCEDURE PARA ELIMINAR*/

CREATE OR ALTER PROCEDURE sp_EliminarDocente

(
  @CodigoDocente INT

)
AS
BEGIN
  BEGIN TRY
    -- Validar existencia
    IF NOT EXISTS (SELECT 1 FROM Docente WHERE CodigoDocente = @CodigoDocente)
    BEGIN
      SELECT 'El docente no existe';
      RETURN;
    END
    -- Eliminación lógica
    UPDATE Docente
    SET EstadoDocente = 0
    WHERE CodigoDocente = @CodigoDocente;
    SELECT 'Docente desactivado correctamente';
  END TRY
  BEGIN CATCH
    SELECT ERROR_MESSAGE();
  END CATCH
END
GO

/*ELIMINACION DE DOCENTE*/
EXEC sp_EliminarDocente @CodigoDocente = 11; 

/*VERIFICAMOS CON LA VISTA*/
SELECT * FROM vw_Docentes;