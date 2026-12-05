package br.edu.ifto.web.servlet;

import br.edu.ifto.web.dao.CarrinhoRepository;
import br.edu.ifto.web.model.ItemCarrinho;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import java.sql.SQLException;

@WebServlet("/carrinho")
public class CarrinhoServlet extends HttpServlet {
    private final CarrinhoRepository repository = new CarrinhoRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<ItemCarrinho> carrinho;
        try {
            carrinho = repository.listarItens(request.getSession().getId());
        } catch (SQLException e) {
            throw new ServletException("Não foi possível carregar o carrinho.", e);
        }
        int quantidadeTotal = 0;
        BigDecimal valorTotal = BigDecimal.ZERO;
        for (ItemCarrinho item : carrinho) {
            quantidadeTotal += item.getQuantidade();
            valorTotal = valorTotal.add(item.getSubtotal());
        }
        request.setAttribute("itensCarrinho", carrinho);
        request.setAttribute("quantidadeTotal", quantidadeTotal);
        request.setAttribute("valorTotal", valorTotal);
        request.getRequestDispatcher("/WEB-INF/views/carrinho.jsp").forward(request, response);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            if (request.getSession(false) != null) {
                repository.limpar(request.getSession(false).getId());
            }
        } catch (SQLException e) {
            throw new ServletException("Não foi possível limpar o carrinho.", e);
        }
        response.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}
