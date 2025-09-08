package fit.iuh.se.bai04.beans;

public class CartItemBean {
    private String strPartNumber;
    private String strModelDescription;
    private double dblUnitCost;
    private int iQuantity;
    private double dblTotalCost;

    public void setStrPartNumber(String strPartNumber) {
        this.strPartNumber = strPartNumber;
    }

    public void setStrModelDescription(String strModelDescription) {
        this.strModelDescription = strModelDescription;
    }

    public void setDblUnitCost(double dblUnitCost) {
        this.dblUnitCost = dblUnitCost;
    }

    public void setiQuantity(int iQuantity) {
        this.iQuantity = iQuantity;
    }

    public void setDblTotalCost(double dblTotalCost) {
        this.dblTotalCost = dblTotalCost;
    }

    public String getStrPartNumber() {
        return strPartNumber;
    }

    public String getStrModelDescription() {
        return strModelDescription;
    }

    public double getDblUnitCost() {
        return dblUnitCost;
    }

    public int getiQuantity() {
        return iQuantity;
    }

    public double getDblTotalCost() {
        return dblTotalCost;
    }
}
