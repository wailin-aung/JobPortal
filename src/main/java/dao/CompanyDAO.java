package dao;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import databasesetup.DBConnection;
import entities.Company;
import entities.Job;

public class CompanyDAO {
    private Connection connection;
    
    public CompanyDAO(Connection connection) {
        this.connection = connection;
    }
    
    // Get company by ID
    public Company getCompanyById(Long companyId) throws SQLException {
        String sql = "SELECT * FROM companies WHERE companyId = ?";
        Company company = null;
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, companyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                company = extractCompanyFromResultSet(rs);
            }
        }
        return company;
    }
    
    public List<Company> getAllCompany() throws SQLException {
    	List<Company> companyList = new ArrayList<>();
		Connection connection = DBConnection.getConnection();
        String sql = "SELECT * FROM companies";
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            while (rs.next()) {
                companyList.add(extractCompanyFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return companyList;
    }
    
    // Get company by user ID
    public Company getCompanyByUserId(Long userId) throws SQLException {
        String sql = "SELECT * FROM companies WHERE userId = ?";
        Company company = null;
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                company = extractCompanyFromResultSet(rs);
            }
        }
        return company;
    }
    
    // Create new company
    public int createCompany(Company company) throws SQLException {
        String sql = "INSERT INTO companies (userId, companyName, address, contact, industry) " +
                     "VALUES (?, ?, ?, ?, ?)";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setLong(1, company.getUserId());
            stmt.setString(2, company.getCompanyName());
            stmt.setString(3, company.getAddress());
            stmt.setString(4, company.getContact());
            stmt.setString(5, company.getIndustry());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1); // Return generated companyId
                }
            }
            return -1;
        }
    }
    
    // Update company
    public boolean updateCompany(Company company) throws SQLException {
        String sql = "UPDATE companies SET companyName = ?, address = ?, contact = ?, industry = ? " +
                     "WHERE companyId = ?";
        
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, company.getCompanyName());
            stmt.setString(2, company.getAddress());
            stmt.setString(3, company.getContact());
            stmt.setString(4, company.getIndustry());
            stmt.setLong(5, company.getCompanyId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    // Get all companies (optional)
    public List<Company> getAllCompanies() throws SQLException {
        List<Company> companies = new ArrayList<>();
        String sql = "SELECT * FROM companies";
        
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                companies.add(extractCompanyFromResultSet(rs));
            }
        }
        return companies;
    }
    
    // Helper method to extract Company from ResultSet
    private Company extractCompanyFromResultSet(ResultSet rs) throws SQLException {
        return new Company(
            rs.getLong("companyId"),
            rs.getLong("userId"),
            rs.getString("companyName"),
            rs.getString("address"),
            rs.getString("contact"),
            rs.getString("industry")
        );
    }
}