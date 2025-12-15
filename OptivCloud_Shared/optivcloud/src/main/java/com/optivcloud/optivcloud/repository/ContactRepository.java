package com.optivcloud.optivcloud.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.optivcloud.optivcloud.model.Contact;

public interface ContactRepository extends JpaRepository<Contact, Long> {
}
