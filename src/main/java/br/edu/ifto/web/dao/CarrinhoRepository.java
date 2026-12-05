package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.ItemCarrinho;
import br.edu.ifto.web.model.Produto;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CarrinhoRepository {
    public List<ItemCarrinho> listarItens(String sessionId) throws SQLException {
        String sql = "SELECT p.id, p.name, p.description, p.price, ci.quantity "
                + "FROM cart_items ci JOIN products p ON p.id = ci.product_id "
                + "WHERE ci.session_id = ? ORDER BY p.id";
        List<ItemCarrinho> itens = new ArrayList<>();

        try (Connection connection = ConnectionFactory.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, sessionId);
            try (ResultSet result = statement.executeQuery()) {
                while (result.next()) {
                    Produto produto = new Produto(
                            result.getInt("id"),
                            result.getString("name"),
                            result.getString("description"),
                            result.getBigDecimal("price"));
                    itens.add(new ItemCarrinho(
                            produto, result.getInt("quantity")));
                }
            }
        }
        return itens;
    }

    public boolean adicionar(String sessionId, int productId)
            throws SQLException {
        String updateSql = "UPDATE cart_items SET quantity = quantity + 1 "
                + "WHERE session_id = ? AND product_id = ?";
        String insertSql = "INSERT INTO cart_items "
                + "(session_id, product_id, quantity) "
                + "SELECT ?, id, 1 FROM products WHERE id = ?";

        try (Connection connection = ConnectionFactory.getConnection()) {
            connection.setAutoCommit(false);
            try {
                int updated;
                try (PreparedStatement update = connection.prepareStatement(updateSql)) {
                    update.setString(1, sessionId);
                    update.setInt(2, productId);
                    updated = update.executeUpdate();
                }

                if (updated == 0) {
                    try (PreparedStatement insert = connection.prepareStatement(insertSql)) {
                        insert.setString(1, sessionId);
                        insert.setInt(2, productId);
                        updated = insert.executeUpdate();
                    }
                }

                connection.commit();
                return updated > 0;
            } catch (SQLException e) {
                connection.rollback();
                throw e;
            }
        }
    }

    public void remover(String sessionId, int productId) throws SQLException {
        String sql = "DELETE FROM cart_items "
                + "WHERE session_id = ? AND product_id = ?";
        try (Connection connection = ConnectionFactory.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, sessionId);
            statement.setInt(2, productId);
            statement.executeUpdate();
        }
    }

    public void limpar(String sessionId) throws SQLException {
        try (Connection connection = ConnectionFactory.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "DELETE FROM cart_items WHERE session_id = ?")) {
            statement.setString(1, sessionId);
            statement.executeUpdate();
        }
    }
}
