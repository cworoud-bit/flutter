package com.isett.etudiant;

import com.isett.etudiant.entities.Etudiant;
import com.isett.etudiant.repositories.EtudiantRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.time.LocalDate;

import java.util.concurrent.atomic.AtomicReference;

@Component
public class DataLoader implements CommandLineRunner {

    @Autowired
    private EtudiantRepository etudiantRepository;

    @Override
    public void run(String... args) throws Exception {
        if (etudiantRepository.count() == 0) {
            // Ajout des 5 étudiants requis par le sujet [cite: 113]
            etudiantRepository.save(new Etudiant(null, "01234567", "Dupont Jean", LocalDate.of(2000, 5, 15)));
            etudiantRepository.save(new Etudiant(null, "08765432", "Martin Marie", LocalDate.of(1999, 10, 20)));
            etudiantRepository.save(new Etudiant(null, "09988776", "Ben Ali Ahmed", LocalDate.of(2001, 2, 10)));
            etudiantRepository.save(new Etudiant(null, "11223344", "Trabelsi Selima", LocalDate.of(2000, 12, 30)));
            etudiantRepository.save(new Etudiant(null, "55667788", "Gharbi Yassine", LocalDate.of(1998, 7, 5)));

            System.out.println("Données initiales chargées : 5 étudiants ajoutés.");
        }
    }
}