package org.example.repository;

import org.example.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {

    //Metodo para buscar a uin usuario por su nombnre e el proceso de autenticacion
    Optional<User> findByUsername(String username);
    //Metodo para buscar a uin usuario por su email e el proceso de autenticacion
    Optional<User> findByEmail(String email);
}