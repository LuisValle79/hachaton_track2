package pe.edu.vallegrande.hackatontrack2.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Entity
@Table(name = "students")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Student {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(unique = true, nullable = false)
    @NotBlank(message = "DNI is required")
    private String dni;
    
    @Column(nullable = false)
    @NotBlank(message = "First name is required")
    private String firstName;
    
    @Column(nullable = false)
    @NotBlank(message = "Last name is required")
    private String lastName;
    
    @Column(nullable = false)
    @NotBlank(message = "Promotion is required")
    private String promotion;
    
    @Column(nullable = false)
    @NotNull(message = "Date is required")
    private LocalDate date;
}