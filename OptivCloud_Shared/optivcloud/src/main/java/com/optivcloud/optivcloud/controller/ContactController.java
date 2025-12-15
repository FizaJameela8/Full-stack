package com.optivcloud.optivcloud.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.optivcloud.optivcloud.model.Contact;
import com.optivcloud.optivcloud.repository.ContactRepository;

@RestController
@CrossOrigin(origins = "*") // allows HTML/JS to call backend
public class ContactController {

    @Autowired
    private ContactRepository contactRepository;

    @PostMapping("/contact")
    public String saveContact(@RequestBody Contact contact) {
        contactRepository.save(contact);
        return "Message Sent Successfully";
    }


}
