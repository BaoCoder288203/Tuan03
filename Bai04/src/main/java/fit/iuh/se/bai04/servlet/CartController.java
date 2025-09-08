package fit.iuh.se.bai04.servlet;

import fit.iuh.se.bai04.beans.CartBean;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class CartController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String strAction = req.getParameter("action");

        if(strAction != null && !strAction.equals("")){
            if(strAction.equals("add")){
                adddToCart(req);    
            } else if (strAction.equals("Update")) {
                updateCart(req);
            } else if (strAction.equals("Delete")) {
                deleteCart(req);
            }
        }
        resp.sendRedirect("ShoppingCart.jsp");
    }

    protected void adddToCart(HttpServletRequest req) {
        HttpSession session = req.getSession();
        String strModelNo = req.getParameter("modelNo");
        String strDescription = req.getParameter("description");
        String strPrice = req.getParameter("price");
        String strQuantity = req.getParameter("quantity");

        CartBean cartBean = null;

        Object objCartBean = session.getAttribute("cart");

        if(objCartBean != null){
            cartBean = (CartBean)objCartBean;
        }else {
            cartBean = new CartBean();
            session.setAttribute("cart", cartBean);
        }

        cartBean.addCartItem(strModelNo, strDescription, strPrice, strQuantity);
    }
    protected void updateCart(HttpServletRequest req) {
        HttpSession session = req.getSession();
        String strQuantity = req.getParameter("quantity");
        String strItemIndex = req.getParameter("ItemIndex");

        CartBean cartBean = null;

        Object objCartBean = session.getAttribute("cart");
        if(objCartBean != null){
            cartBean = (CartBean)objCartBean;
        } else {
            cartBean = new CartBean();
            session.setAttribute("cart", cartBean);
        }
        cartBean.updateCartItem(strItemIndex, strQuantity);
    }

    protected void deleteCart(HttpServletRequest req) {
        HttpSession session = req.getSession();
        String strItemIndex = req.getParameter("ItemIndex");
        CartBean cartBean = null;
        Object objCartBean = session.getAttribute("cart");
        if(objCartBean != null){
            cartBean = (CartBean)objCartBean;
        }  else {
            cartBean = new CartBean();
        }
        cartBean.deleteCartItem(strItemIndex);
    }
}
