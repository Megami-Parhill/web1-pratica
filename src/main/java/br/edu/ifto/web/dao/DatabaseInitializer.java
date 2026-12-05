package br.edu.ifto.web.dao;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.SQLException;

@WebListener
public class DatabaseInitializer implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent event) {
        try {
            ConnectionFactory.initialize();
            event.getServletContext().log("Banco de dados PostgreSQL inicializado.");
        } catch (SQLException e) {
            event.getServletContext().log(
                    "Falha ao inicializar o banco de dados PostgreSQL.", e);
            throw new IllegalStateException(
                    "Não foi possível inicializar o banco de dados.", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {
    }
}
