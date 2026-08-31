package org.mypackage.hello;

import java.time.LocalDate;
import java.time.Period;
import java.time.format.DateTimeFormatter;

public class NameHandler {

    private String name;
    private String fechaNacimiento; // formato yyyy-MM-dd (lo que entrega <input type="date">)

    public NameHandler() {
        name = null;
        fechaNacimiento = null;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getFechaNacimiento() {
        return fechaNacimiento;
    }

    public void setFechaNacimiento(String fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }

    public int getEdad() {
        if (fechaNacimiento == null || fechaNacimiento.isEmpty()) {
            return 0;
        }
        try {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
            LocalDate nacimiento = LocalDate.parse(fechaNacimiento, formatter);
            LocalDate hoy = LocalDate.now();
            return Period.between(nacimiento, hoy).getYears();
        } catch (Exception e) {
            return 0;
        }
    }
}