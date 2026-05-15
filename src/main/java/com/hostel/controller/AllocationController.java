package com.hostel.controller;

import com.hostel.model.Room;
import com.hostel.model.Student;
import com.hostel.service.AllocationService;
import com.hostel.service.RoomService;
import com.hostel.service.StudentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/allocations")
public class AllocationController {

    private final AllocationService allocationService;
    private final RoomService roomService;
    private final StudentService studentService;

    public AllocationController(AllocationService allocationService, RoomService roomService,
                                StudentService studentService) {
        this.allocationService = allocationService;
        this.roomService = roomService;
        this.studentService = studentService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("allocations", allocationService.getAllAllocations());
        return "allocations/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("students", studentService.getAllStudents());
        model.addAttribute("availableRooms", roomService.getAvailableRooms());
        return "allocations/form";
    }

    @PostMapping("/add")
    public String allocate(@RequestParam Long studentId, @RequestParam Long roomId,
                           RedirectAttributes ra) {
        Student student = studentService.getStudentById(studentId).orElseThrow();
        Room room = roomService.getRoomById(roomId).orElseThrow();

        String error = allocationService.allocate(student, room);
        if (error != null) {
            ra.addFlashAttribute("error", error);
            return "redirect:/allocations/add";
        }
        ra.addFlashAttribute("success", "Room allocated successfully.");
        return "redirect:/allocations";
    }

    @GetMapping("/vacate/{id}")
    public String vacate(@PathVariable Long id, RedirectAttributes ra) {
        allocationService.vacate(id);
        ra.addFlashAttribute("success", "Room vacated successfully.");
        return "redirect:/allocations";
    }
}
