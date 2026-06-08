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
	nEmpleadoID int primary key identity(1,1),
	cNIF int constraint nif unique,
	cNombre varchar(50) not null,
	cApellido varchar(50) not null,
	nDepartamentoID int not null,
	nCargoID int not null,
	dFechaContratacion date not null,
	nSalario int check(nSalario > 300) not null,
	)
	go


