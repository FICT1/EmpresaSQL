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

	create table Tproyecto(
	ProyectoID int primary key identity(1,1),
	cNombreProyecto varchar(50) not null constraint nombre_proyecto unique,
	fechaInicio date not null default getdate(),
	fechaFin date not null default getdate()
	)

	go

	create table TEmpleadoProyecto(





