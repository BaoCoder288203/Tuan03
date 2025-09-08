package fit.iuh.se.bai04.beans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductList {
    
    public static List<Product> queryProducts() {
        List<Product> products = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        
        try {
            connection = DatabaseConnection.getConnection();
            String sql = "SELECT id, model, description, quantity, price, img_url FROM products";
            statement = connection.prepareStatement(sql);
            resultSet = statement.executeQuery();
            
            while (resultSet.next()) {
                Product product = new Product();
                product.setId(resultSet.getString("id"));
                product.setModel(resultSet.getString("model"));
                product.setDescription(resultSet.getString("description"));
                product.setQuantity(resultSet.getInt("quantity"));
                product.setPrice(resultSet.getDouble("price"));
                product.setImgURL(resultSet.getString("img_url"));
                products.add(product);
            }
            
        } catch (SQLException e) {
            System.err.println("Error querying products: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (resultSet != null) resultSet.close();
                if (statement != null) statement.close();
                DatabaseConnection.closeConnection(connection);
            } catch (SQLException e) {
                System.err.println("Error closing resources: " + e.getMessage());
            }
        }
        
        return products;
    }
    
    public static Product getProductById(String productId) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;
        Product product = null;
        
        try {
            connection = DatabaseConnection.getConnection();
            String sql = "SELECT id, model, description, quantity, price, img_url FROM products WHERE id = ?";
            statement = connection.prepareStatement(sql);
            statement.setString(1, productId);
            resultSet = statement.executeQuery();
            
            if (resultSet.next()) {
                product = new Product();
                product.setId(resultSet.getString("id"));
                product.setModel(resultSet.getString("model"));
                product.setDescription(resultSet.getString("description"));
                product.setQuantity(resultSet.getInt("quantity"));
                product.setPrice(resultSet.getDouble("price"));
                product.setImgURL(resultSet.getString("img_url"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting product by ID: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (resultSet != null) resultSet.close();
                if (statement != null) statement.close();
                DatabaseConnection.closeConnection(connection);
            } catch (SQLException e) {
                System.err.println("Error closing resources: " + e.getMessage());
            }
        }
        
        return product;
    }
}
