package pe.edu.vallegrande.hackatontrack2.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pe.edu.vallegrande.hackatontrack2.dto.StudentDto;
import pe.edu.vallegrande.hackatontrack2.entity.Student;
import pe.edu.vallegrande.hackatontrack2.repository.StudentRepository;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class StudentService {
    
    private final StudentRepository studentRepository;
    
    public List<StudentDto> getAllStudents() {
        return studentRepository.findAll()
                .stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }
    
    public StudentDto createStudent(StudentDto studentDto) {
        if (studentRepository.existsByDni(studentDto.getDni())) {
            throw new RuntimeException("Student with DNI " + studentDto.getDni() + " already exists");
        }
        
        Student student = convertToEntity(studentDto);
        Student savedStudent = studentRepository.save(student);
        return convertToDto(savedStudent);
    }
    
    private StudentDto convertToDto(Student student) {
        return new StudentDto(
                student.getId(),
                student.getDni(),
                student.getFirstName(),
                student.getLastName(),
                student.getPromotion(),
                student.getDate()
        );
    }
    
    private Student convertToEntity(StudentDto studentDto) {
        return new Student(
                null,
                studentDto.getDni(),
                studentDto.getFirstName(),
                studentDto.getLastName(),
                studentDto.getPromotion(),
                studentDto.getDate()
        );
    }
}