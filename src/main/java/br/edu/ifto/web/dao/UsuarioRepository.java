package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Usuario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class UsuarioRepository {
    public Usuario autenticar(String email, String senha) throws SQLException {
        String sql = "SELECT id, name, email, password FROM customers "
                + "WHERE LOWER(email) = LOWER(?)";
        try (Connection connection = ConnectionFactory.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            try (ResultSet result = statement.executeQuery()) {
                if (!result.next()) {
                    return null;
                }
                if (!PasswordHasher.matches(senha, result.getString("password"))) {
                    return null;
                }
                return new Usuario(
                        result.getInt("id"),
                        result.getString("name"),
                        result.getString("email"));
            }
        }
    }

    public Usuario cadastrar(String nome, String email, String senha)
            throws SQLException {
        String sql = "INSERT INTO customers (id, name, email, password) "
                + "VALUES (DEFAULT, ?, ?, ?)";
        try (Connection connection = ConnectionFactory.getConnection()) {
            connection.setAutoCommit(false);
            try {
                try (PreparedStatement statement = connection.prepareStatement(
                        "SELECT 1 FROM customers WHERE LOWER(email) = LOWER(?)")) {
                    statement.setString(1, email);
                    try (ResultSet result = statement.executeQuery()) {
                        if (result.next()) {
                            throw new SQLException(
                                    "Já existe uma conta cadastrada com esse e-mail.",
                                    "23505");
                        }
                    }
                }

                int id;
                try (PreparedStatement statement = connection.prepareStatement(
                        sql, Statement.RETURN_GENERATED_KEYS)) {
                    statement.setString(1, nome);
                    statement.setString(2, email.toLowerCase(java.util.Locale.ROOT));
                    statement.setString(3, PasswordHasher.hash(senha));
                    statement.executeUpdate();
                    try (ResultSet keys = statement.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException(
                                    "O banco não retornou o ID da conta criada.");
                        }
                        id = keys.getInt(1);
                    }
                }

                connection.commit();
                return new Usuario(id, nome, email.toLowerCase(java.util.Locale.ROOT));
            } catch (SQLException | RuntimeException e) {
                connection.rollback();
                throw e;
            }
        }
    }
}
