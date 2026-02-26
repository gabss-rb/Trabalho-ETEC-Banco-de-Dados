create database clinica_medica;
use clinica_medica;

create table tb_especialidade (
cd_especialidade int not null,
nm_especialidade varchar (45) not null,
constraint pk_especialidade
	primary key (cd_especialidade));

create table tb_exame (
cd_exame int not null,
ds_exame text,
constraint pk_exame
	primary key (cd_exame));
    
create table tb_convenio (
cd_convenio int not null,
nm_convenio varchar (45) not null,
constraint pk_convenio
	primary key (cd_convenio));

create table tb_pessoa (
cd_pessoa int not null,
nm_pessoa varchar (45) not null,
constraint pk_pessoa
	primary key (cd_pessoa));
    
create table tb_paciente (
cd_paciente int not null,
cd_cpf char (11) not null,
cd_rg char (10) not null,
ic_sexo char (1),
cd_pessoa int, 
constraint cd_pessoa
	primary key (cd_pessoa),
constraint fk_paciente_pessoa
	foreign key (cd_pessoa)
		references tb_pessoa (cd_pessoa));
        
create table tb_contato (
cd_contato int not null,
cd_telefone char (15) not null,
cd_pessoa int,
constraint pk_contato
	primary key (cd_contato),
constraint fk_contato_pessoa
	foreign key (cd_pessoa)
		references tb_pessoa (cd_pessoa));

create table tb_medico (
cd_crm int not null,
nm_medico varchar (50) not null,
cd_especialidade int,
cd_pessoa int,
constraint pk_crm
	primary key (cd_crm),
constraint fk_medico_especialidade
	foreign key (cd_especialidade)
		references tb_especialidade (cd_especialidade),
constraint fk_medico_pessoa
	foreign key (cd_pessoa)
		references tb_pessoa (cd_pessoa));
        
create table tb_consulta (
cd_consulta int not null,
dt_consulta date not null,
ds_diagnostico text,
cd_convenio int,
cd_pessoa int,
constraint pk_consulta
	primary key (cd_consulta),
constraint fk_consulta_convenio
	foreign key (cd_convenio)
		references tb_convenio (cd_convenio),
constraint fk_pessoa_consulta
	foreign key (cd_pessoa)  
		references tb_paciente (cd_pessoa));
        
create table tb_consulta_exame (
cd_consulta int,
cd_exame int,
constraint fk_consulta_exame
	foreign key (cd_consulta)		
		references tb_consulta (cd_consulta),
constraint fk_exame_consulta
	foreign key (cd_exame)
		references tb_exame (cd_exame));



