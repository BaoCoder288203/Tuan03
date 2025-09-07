package fit.iuh.se.tuan03.entity;

import java.util.List;

public class Student {
    // Personal Information
    private String firstName;
    private String lastName;
    private String birthDate;
    private String email;
    private String mobileNumber;
    private String gender;
    private String address;
    private String city;
    private String pinCode;
    private String state;
    private String country;
    
    // Hobbies
    private List<String> hobbies;
    private String otherHobby;
    
    // Qualifications
    private String classXBoard;
    private double classXPercentage;
    private int classXYear;
    
    private String classXIIBoard;
    private double classXIIPercentage;
    private int classXIIYear;
    
    private String graduationBoard;
    private double graduationPercentage;
    private int graduationYear;
    
    private String mastersBoard;
    private double mastersPercentage;
    private int mastersYear;
    
    // Course
    private String courseApplied;
    
    // Constructors
    public Student() {}
    
    public Student(String firstName, String lastName, String birthDate,
                   String email, String mobileNumber, String gender, String address, 
                   String city, String pinCode, String state, String country, 
                   List<String> hobbies, String otherHobby, String classXBoard, 
                   double classXPercentage, int classXYear, String classXIIBoard, 
                   double classXIIPercentage, int classXIIYear, String graduationBoard, 
                   double graduationPercentage, int graduationYear, String mastersBoard, 
                   double mastersPercentage, int mastersYear, String courseApplied) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.birthDate = birthDate;
        this.email = email;
        this.mobileNumber = mobileNumber;
        this.gender = gender;
        this.address = address;
        this.city = city;
        this.pinCode = pinCode;
        this.state = state;
        this.country = country;
        this.hobbies = hobbies;
        this.otherHobby = otherHobby;
        this.classXBoard = classXBoard;
        this.classXPercentage = classXPercentage;
        this.classXYear = classXYear;
        this.classXIIBoard = classXIIBoard;
        this.classXIIPercentage = classXIIPercentage;
        this.classXIIYear = classXIIYear;
        this.graduationBoard = graduationBoard;
        this.graduationPercentage = graduationPercentage;
        this.graduationYear = graduationYear;
        this.mastersBoard = mastersBoard;
        this.mastersPercentage = mastersPercentage;
        this.mastersYear = mastersYear;
        this.courseApplied = courseApplied;
    }
    
    // Getters and Setters
    public String getFirstName() {
        return firstName;
    }
    
    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }
    
    public String getLastName() {
        return lastName;
    }
    
    public void setLastName(String lastName) {
        this.lastName = lastName;
    }
    
    public String getBirthDate() {
        return birthDate;
    }
    
    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }

    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getMobileNumber() {
        return mobileNumber;
    }
    
    public void setMobileNumber(String mobileNumber) {
        this.mobileNumber = mobileNumber;
    }
    
    public String getGender() {
        return gender;
    }
    
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public String getAddress() {
        return address;
    }
    
    public void setAddress(String address) {
        this.address = address;
    }
    
    public String getCity() {
        return city;
    }
    
    public void setCity(String city) {
        this.city = city;
    }
    
    public String getPinCode() {
        return pinCode;
    }
    
    public void setPinCode(String pinCode) {
        this.pinCode = pinCode;
    }
    
    public String getState() {
        return state;
    }
    
    public void setState(String state) {
        this.state = state;
    }
    
    public String getCountry() {
        return country;
    }
    
    public void setCountry(String country) {
        this.country = country;
    }
    
    public List<String> getHobbies() {
        return hobbies;
    }
    
    public void setHobbies(List<String> hobbies) {
        this.hobbies = hobbies;
    }
    
    public String getOtherHobby() {
        return otherHobby;
    }
    
    public void setOtherHobby(String otherHobby) {
        this.otherHobby = otherHobby;
    }
    
    public String getClassXBoard() {
        return classXBoard;
    }
    
    public void setClassXBoard(String classXBoard) {
        this.classXBoard = classXBoard;
    }
    
    public double getClassXPercentage() {
        return classXPercentage;
    }
    
    public void setClassXPercentage(double classXPercentage) {
        this.classXPercentage = classXPercentage;
    }
    
    public int getClassXYear() {
        return classXYear;
    }
    
    public void setClassXYear(int classXYear) {
        this.classXYear = classXYear;
    }
    
    public String getClassXIIBoard() {
        return classXIIBoard;
    }
    
    public void setClassXIIBoard(String classXIIBoard) {
        this.classXIIBoard = classXIIBoard;
    }
    
    public double getClassXIIPercentage() {
        return classXIIPercentage;
    }
    
    public void setClassXIIPercentage(double classXIIPercentage) {
        this.classXIIPercentage = classXIIPercentage;
    }
    
    public int getClassXIIYear() {
        return classXIIYear;
    }
    
    public void setClassXIIYear(int classXIIYear) {
        this.classXIIYear = classXIIYear;
    }
    
    public String getGraduationBoard() {
        return graduationBoard;
    }
    
    public void setGraduationBoard(String graduationBoard) {
        this.graduationBoard = graduationBoard;
    }
    
    public double getGraduationPercentage() {
        return graduationPercentage;
    }
    
    public void setGraduationPercentage(double graduationPercentage) {
        this.graduationPercentage = graduationPercentage;
    }
    
    public int getGraduationYear() {
        return graduationYear;
    }
    
    public void setGraduationYear(int graduationYear) {
        this.graduationYear = graduationYear;
    }
    
    public String getMastersBoard() {
        return mastersBoard;
    }
    
    public void setMastersBoard(String mastersBoard) {
        this.mastersBoard = mastersBoard;
    }
    
    public double getMastersPercentage() {
        return mastersPercentage;
    }
    
    public void setMastersPercentage(double mastersPercentage) {
        this.mastersPercentage = mastersPercentage;
    }
    
    public int getMastersYear() {
        return mastersYear;
    }
    
    public void setMastersYear(int mastersYear) {
        this.mastersYear = mastersYear;
    }
    
    public String getCourseApplied() {
        return courseApplied;
    }
    
    public void setCourseApplied(String courseApplied) {
        this.courseApplied = courseApplied;
    }
}
