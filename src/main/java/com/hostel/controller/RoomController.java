package com.hostel.controller;

import com.hostel.model.Room;
import com.hostel.service.RoomService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.util.List;

@Controller
@RequestMapping("/rooms")
public class RoomController {

    private final RoomService roomService;

    public RoomController(RoomService roomService) {
        this.roomService = roomService;
    }

    @GetMapping
    public String list(Model model) {
        List<Room> rooms = roomService.getAllRooms();
        model.addAttribute("rooms", rooms);
        // Pass occupancy per room
        java.util.Map<Long, Long> occupancy = new java.util.HashMap<>();
        for (Room r : rooms) {
            occupancy.put(r.getId(), roomService.getOccupiedCount(r));
        }
        model.addAttribute("occupancy", occupancy);
        return "rooms/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("room", new Room());
        model.addAttribute("roomTypes", Room.RoomType.values());
        model.addAttribute("roomStatuses", Room.RoomStatus.values());
        return "rooms/form";
    }

    @PostMapping("/add")
    public String addRoom(@ModelAttribute Room room, RedirectAttributes ra) {
        roomService.saveRoom(room);
        ra.addFlashAttribute("success", "Room added successfully.");
        return "redirect:/rooms";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Room room = roomService.getRoomById(id).orElseThrow();
        model.addAttribute("room", room);
        model.addAttribute("roomTypes", Room.RoomType.values());
        model.addAttribute("roomStatuses", Room.RoomStatus.values());
        return "rooms/form";
    }

    @PostMapping("/edit/{id}")
    public String editRoom(@PathVariable Long id, @ModelAttribute Room room, RedirectAttributes ra) {
        room.setId(id);
        roomService.saveRoom(room);
        ra.addFlashAttribute("success", "Room updated successfully.");
        return "redirect:/rooms";
    }

    @GetMapping("/delete/{id}")
    public String deleteRoom(@PathVariable Long id, RedirectAttributes ra) {
        roomService.deleteRoom(id);
        ra.addFlashAttribute("success", "Room deleted.");
        return "redirect:/rooms";
    }
}
