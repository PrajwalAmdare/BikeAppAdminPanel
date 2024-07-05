package com.sellpurchase.bikeDekho.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;

import org.springframework.stereotype.Service;

@Service
public class EMICalculationService {

    public EMIResult computeFlatEMI(double principal, double annualRate, int termMonths, double downPayment) {
        
        double loanAmount = principal - downPayment;
        double monthlyRate = (annualRate / 100) / 12;
        double totalInterest = loanAmount * monthlyRate * termMonths;
        double totalPayment = loanAmount + totalInterest;
        
        // Calculate EMI
        double emi = totalPayment / termMonths;
        BigDecimal bd = new BigDecimal(emi).setScale(2, RoundingMode.HALF_UP);
        double formattedEmiBigDecimal = bd.doubleValue();

        EMIResult result = new EMIResult();
        result.setEmi(formattedEmiBigDecimal);
        result.setTaxableAmount(loanAmount);
        result.setFinalAmount(totalPayment);
        result.setTotalInterest(totalInterest);

        return result;
    }

    public static class EMIResult {
        private double emi;
        private double taxableAmount;
        private double finalAmount;
        private double totalInterest;

        // Getters and Setters
        public double getEmi() {
            return emi;
        }

        public void setEmi(double emi) {
            this.emi = emi;
        }

        public double getTaxableAmount() {
            return taxableAmount;
        }

        public void setTaxableAmount(double taxableAmount) {
            this.taxableAmount = taxableAmount;
        }

        public double getFinalAmount() {
            return finalAmount;
        }

        public void setFinalAmount(double finalAmount) {
            this.finalAmount = finalAmount;
        }

        public double getTotalInterest() {
            return totalInterest;
        }

        public void setTotalInterest(double totalInterest) {
            this.totalInterest = totalInterest;
        }
    }
}