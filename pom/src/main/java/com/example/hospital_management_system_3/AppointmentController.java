package com.example.hospital_management_system_3;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

@Controller
public class AppointmentController {

    @Autowired
    JdbcTemplate jdbc;
    

    @PostMapping("/makeAppointment")
    public String makeAppointment(Model m, @RequestParam("spl") String spl, @RequestParam("doctor") String dr_name,@RequestParam("name") String pt_name, @RequestParam("phone_no") String phone_no,@RequestParam("email") String email, @RequestParam("date") String date) {

        String checkEmailSql = "SELECT COUNT(*) FROM user_master WHERE email=?";
        int count = jdbc.queryForObject(checkEmailSql, Integer.class, email);

        if (count > 0) {
            String sql = "INSERT INTO Appointment(dr_name, specialist, pt_name, pt_phone, pt_email, apt_date) VALUES (?, ?, ?, ?, ?, ?)";
            jdbc.update(sql, dr_name, spl, pt_name, phone_no, email, date);
            m.addAttribute("sms", "Appointment made successfully");
        } else {
            m.addAttribute("sms", "Email does not exist Please Register");
        }
        return "redirect:/appointment";
    }

    @GetMapping("/appointment")
    public String appointment(HttpSession session, Model model) {
        String username = (String) session.getAttribute("name");
        String email = (String) session.getAttribute("email");
    
        if (username != null) {
            model.addAttribute("showWelcome", true);
            model.addAttribute("username", username);
        }
    
        // Fetch last appointment of the user
        String sql = "SELECT * FROM appointment WHERE pt_email = ? ORDER BY apt_date DESC LIMIT 1";
        List<Map<String, Object>> lastAppointment = jdbc.queryForList(sql, email);
    
        if (!lastAppointment.isEmpty()) {
            Map<String, Object> apt = lastAppointment.get(0);
            model.addAttribute("lastAptDate", apt.get("apt_date"));
            model.addAttribute("lastAptStatus", apt.get("status"));
        }
    
        return "appointment";
    }

    @GetMapping("/View_Appointment")
    public String View_Appointment(Model model,HttpSession session) {
    String email = (String) session.getAttribute("email");
    String sql = "select * from appointment where pt_email='"+email+"' ";
    List<Map<String, Object>> li = jdbc.queryForList(sql);
    model.addAttribute("appointmentd", li);
    return "View_Appointment";
}

@PostMapping("/cancelAppointment/{sl_no}")
public String cancelAppointment(@PathVariable("sl_no") int sl_no, RedirectAttributes redirectAttributes) {
    String sql = "DELETE FROM appointment WHERE sl_no = ?";
    int rowsAffected = jdbc.update(sql, sl_no);

    if (rowsAffected > 0) {
        redirectAttributes.addFlashAttribute("msg", "Appointment cancelled successfully.");
    } else {
        redirectAttributes.addFlashAttribute("msg", "Failed to cancel appointment.");
    }

    return "redirect:/View_Appointment";
}

@GetMapping("/View_Bill")
public String View_Bill(Model model, HttpSession session) {
    String email = (String) session.getAttribute("email");
    String sql = "SELECT * FROM bill WHERE pt_email = ?";
    List<Map<String, Object>> bills = jdbc.queryForList(sql, email);
    model.addAttribute("billd", bills);
    return "View_Bill";
}
 
    
  
}
