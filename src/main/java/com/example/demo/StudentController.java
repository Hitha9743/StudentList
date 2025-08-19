package com.example.demo;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class StudentController {
    private List<Student> students = new ArrayList<>();

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("students", students);
        return "index";
    }

    @GetMapping("/add")
    public String showAddForm() {
        return "addStudent";
    }

    @PostMapping("/add")
    public String addStudent(@RequestParam String name, @RequestParam String email) {
        students.add(new Student(name, email));
        return "redirect:/";
    }
}
