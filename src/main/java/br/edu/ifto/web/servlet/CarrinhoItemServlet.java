package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.CarrinhoRepository;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/carrinho/itens")
public class CarrinhoItemServlet extends HttpServlet {
    private final CarrinhoRepository repository = new CarrinhoRepository();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idTexto = request.getParameter("id");
        try {
            int id = Integer.parseInt(idTexto);
            if (id <= 0) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID inválido.");
                return;
            }
            if (!repository.adicionar(request.getSession().getId(), id)) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Produto não encontrado.");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/carrinho");
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID inválido.");
        } catch (SQLException e) {
            throw new ServletException("Não foi possível adicionar o produto ao carrinho.", e);
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idTexto = request.getParameter("id");
        if (idTexto == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Informe o id na query string.");
            return;
        }
        try {
            int id = Integer.parseInt(idTexto);
            if (id <= 0) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID inválido.");
                return;
            }
            if (request.getSession(false) != null) {
                repository.remover(request.getSession(false).getId(), id);
            }
            response.setStatus(HttpServletResponse.SC_NO_CONTENT);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID inválido.");
        } catch (SQLException e) {
            throw new ServletException("Não foi possível remover o produto do carrinho.", e);
        }
    }
}
