create DATABASE if not exists nombre;
use nombre;

Create Table nombre_Tabla(
    id int auto_increment Primary Key,
    nombre varchar(100),
    Estado Enum('pendiente', 'en progreso', 'completado')
    not null default 'pendiente'
);

insert into nombre_Tabla(nombre, estado)
values
('DAVID', 'pendiente'),
('Hansel', 'completado');
