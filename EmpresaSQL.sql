if not exists(
select name from sys.databases where name = 'EmpresaSQL')
)
begin 

CREATE DATABASE EmpresaSQL
END

use EmpresaSQL
go

drop table if exists TDepartamento;
drop table if exists TCargo;
drop table if exists TEmpleadoProyecto;
drop table if exists TProyecto;
drop table if exists TEmpleado;
drop table if exists TCargo;
drop table if exists TDepartamento;


create table TDepartamento(
	nDepartamentoID int primary key identity(1,1),
	cNombreDepartamento varchar(50) not null constraint nombre_departamento unique
)
go 

create table TCargo(
	nCargoID int primary key identity(1,1),
	cNombreCargo varchar(50) not null constraint nombre_cargo unique
)

create table TEmpleado(
	nEmpleadoID int primary key identity(1,1),
	cNIF int constraint nif unique,
	cNombre varchar(50) not null,
	cApellido varchar(50) not null,
	nDepartamentoID int not null,
	nCargoID int not null,
	dFechaContratacion date not null default getdate(),
	nSalario int check(nSalario > 300) not null,
	constraint fk_empleado_departamento foreign key(nDepartamentoID) references TDepartamento(nDepartamentoID),
	constraint fk_empleado_cargo foreign key(nCargoID) references TCargo(nCargoID)
		
	)
	go

	create table TProyecto(
	ProyectoID int primary key identity(1,1),
	cNombreProyecto varchar(50) not null constraint nombre_proyecto unique,
	fechaInicio date not null default getdate(),
	fechaFin date not null default getdate()
	)

	go

	create table TEmpleadoProyecto(
	nEmpleadoID int not null,
	nProyectoID int not null,
	constraint pk_empleado_proyecto primary key(nEmpleadoID, nProyectoID),
	constraint fk_empleado_proyecto_empleado foreign key(nEmpleadoID) references TEmpleado(nEmpleadoID),
	constraint fk_empleado_proyecto_proyecto foreign key(nProyectoID) references TProyecto(ProyectoID)

	)
	go

	alter table TEmpleado
	add cEmail varchar(100);

	alter table TEmpleado
	add cTelefono varchar(15);

	alter table TEmpleado
	alter column cNombre varchar(100) not null;

	alter table TEmpleado
	alter column cApellido varchar(100) not null;

	alter table TEmpleado
	add cDireccion varchar(200);

	alter table TEmpleado
	add nEdad int;

	alter table TEmpleado
	add constraint chk_edad
	check(nEdad between 18 and 65);

	alter table TEmpleado
	add constraint uq_email
	unique(cEmail);

	alter table TEmpleado
	add bActivo bit
	constraint df_activo default 1;

	alter table TEmpleado
	drop column cDireccion;

	alter table TEmpleado
	alter column cTelefono varchar(20);

	alter table TEmpleado
	add cGenero char(1);

	alter table TEmpleado
	add constraint chk_genero
	check(cGenero in ('M','F'));

	alter table TEmpleado
	add dFechaNacimiento date;

	create table TSucursal(
		nSucursalID int primary key identity(1,1),
		cNombreSucursal varchar(100) not null,
		cDireccion varchar(200),
		cTelefono varchar(20)
	)

	go

insert into TDepartamento(cNombreDepartamento)
values ('Managua'),
       ('Masaya'),
       ('Granada'),
       ('Leon'),
       ('Chontales');
go

insert into TCargo(cNombreCargo)
values ('Gerente'),
       ('Analista'),
       ('Desarrollador'),
       ('Soporte'),
       ('Recursos Humanos');
go

	insert into TEmpleado(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario) values
(1001, 'Gabriela', 'Perez', 1, 1, 1500),
(1002, 'Richard', 'Diaz', 2, 2, 1200),
(1003, 'Caleb', 'Amaya', 3, 3, 1000),
(1004, 'Elvis', 'Gonzalez', 4, 4, 900),
(1005, 'Luis', 'Aburto', 5, 5, 1100),
(1006, 'Genesis', 'Salazar', 1, 2, 1300),
(1007, 'Giselle', 'Abigail', 2, 3, 950),
(1008, 'Diego', 'Artola', 3, 4, 850),
(1009, 'Linfeng', 'Ke', 4, 5, 1050),
(1010, 'Gabriela', 'Macfield', 5, 1, 1600);
go

	insert into TProyecto(cNombreProyecto, fechaInicio, fechaFin) values
('Proyecto Alpha', '2024-01-01', '2024-06-30'),
('Proyecto Beta', '2024-02-01', '2024-07-31'),
('Proyecto Gamma', '2024-03-01', '2024-08-31');

go

insert into TEmpleadoProyecto(nEmpleadoID, nProyectoID) values
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 1),
(8, 2),
(9, 3),
(10, 1);

go 

insert into TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario)
values
(1011, 'Franklin', 'Callejas', 1, 3, 1200);
go


insert into TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario, cEmail)
values
(1012, 'Andrea', 'Correa', 2, 2, 1300, 'andrea@empresa.com');
go

insert into TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario)
values
(1013, 'Claudio', 'Lanzas', 3, 4, 1000);
go

insert into TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario)
values
(1014, 'Maria', 'Rojas', 1, 1, 1500),
(1015, 'Gadiel', 'Cabrera', 2, 3, 1200),
(1016, 'Antonio', 'Vargas', 4, 2, 1100);
go


-- 41
update TEmpleado
set nSalario = nSalario * 1.10;

-- 42
update TEmpleado
set nSalario = nSalario * 1.20
where nDepartamentoID = 1;

-- 43
update TEmpleado
set cEmail = 'gabriela.perez@empresa.com'
where nEmpleadoID = 1;

-- 44
update TEmpleado
set nCargoID = 2
where nEmpleadoID = 1;

-- 45
update TEmpleado
set nDepartamentoID = 2
where nEmpleadoID = 1;

update TEmpleado
set nDepartamentoID = 3
where nEmpleadoID = 2;

-- 46
update TEmpleado
set bActivo = 0
where nSalario < 500;

-- 47
update TProyecto
set fechaFin = '2025-12-31'
where ProyectoID = 1;


