package com.hostel.controller;

import com.hostel.model.Student;
import com.hostel.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/students")
public class StudentController {

    private final StudentService studentService;

    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("students", studentService.getAllStudents());
        return "students/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("student", new Student());
        model.addAttribute("genders", Student.Gender.values());
        return "students/form";
    }

    @PostMapping("/add")
    public String addStudent(@ModelAttribute Student student, RedirectAttributes ra) {
        studentService.saveStudent(student);
        ra.addFlashAttribute("success", "Student registered successfully.");
        return "redirect:/students";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("student", studentService.getStudentById(id).orElseThrow());
        model.addAttribute("genders", Student.Gender.values());
        return "students/form";
    }

    @PostMapping("/edit/{id}")
    public String editStudent(@PathVariable Long id, @ModelAttribute Student student, RedirectAttributes ra) {
        student.setId(id);
        studentService.saveStudent(student);
        ra.addFlashAttribute("success", "Student updated successfully.");
        return "redirect:/students";
    }

    @GetMapping("/delete/{id}")
    public String deleteStudent(@PathVariable Long id, RedirectAttributes ra) {
        studentService.deleteStudent(id);
        ra.addFlashAttribute("success", "Student removed.");
        return "redirect:/students";
    }
}
