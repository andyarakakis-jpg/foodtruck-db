
-- Tipos de Datos:
/*
 * varchar, char, text
 * int, decimal, bigint,
 * datetime/timestamp 
 * date
 * bool
 */

-- Restricciones: 
/*
Reglas que los datos deben cumplir para poder alojarse en las columnas.
* Not null : Mandatorio
* Check: El motor valida si el dato a ingresar cumple con ciertas condiciones.
* Default: Por defecto en caso que el registro a ingresar no tengo un valor para ciertas columnas, ingresa uno por defecto
* primary key y foreign key.
* unique: admite solo valores unicos pero no necesariamente es clave primaria.
*/

-- SUBLENGUAGE DDL: DATA DEFINITION LENGUAGE
/* CREAR, ALTERAR O ELIMINAR OBJETOS DENTRO DE UNA BASE DE DATOS */

create table pacientes(
	PacienteId serial primary key,
	Nombre varchar(100) not null,
	contacto varchar(50) default 'usuario@soyhenry.com',
	fecha_nacimiento date,
	genero varchar(1) check(genero in('m','f','x')));

alter table pacientes add telefono bigint; -- Agregamos un campo a la tabla de pacientes

drop table pacientes; -- Eliminamos la tabla de pacientes
 
select * from pacientes; -- realizamos una consulta a la tabla pacientes

create table medicos(
	MedicoId serial primary key, -- int + auto_increment
	Nombre varchar(100) not null,
	Matricula bigint unique not null,
	FechaContratacion date);

select * from medicos; -- consultamos la tabla de medicos. 

/*
 * datetime/timestamp: yyyy-mm-dd hh:mm:ss
 * date: yyyy-mm-dd
 * time: hh:mm:ss (zona horario gtm 0003)
 */

create table turnos(
	TurnoId serial primary key,
	Fecha timestamp not null,
	observaciones text,
	Medico int, -- clave foranea
	Paciente int, -- clave foranea
)

select * from turnos; 

-------------------------------------- RELACIONES  -------------------------------------

alter table turnos 
add constraint fk_turnos_medicos
foreign key(medico) references Medicos(MedicoId);

alter table turnos 
add constraint fk_turnos_pacientes
foreign key(paciente) references Pacientes(PacienteId);

-- Crear la tabla de especialidades 
-- id_especialidad y el nombre

-- crear la tabla intermedia que conecte a especialidades con medicos
-- medico id y la especialidad id. 


