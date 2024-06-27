package com.sellpurchase.bikeDekho.Service;

import org.springframework.stereotype.Service;

@Service
public class EMICalculationService {

    public EMIResult computeFlatEMI(double principal, double annualRate, int termMonths, double downPayment) {
        double loanAmount = principal - downPayment;
        double monthlyRate = (annualRate / 100) / 12;
        double emi = (loanAmount * monthlyRate * Math.pow(1 + monthlyRate, termMonths)) / (Math.pow(1 + monthlyRate, termMonths) - 1);
        double totalPayment = emi * termMonths;
        double totalInterest = totalPayment - loanAmount;

        EMIResult result = new EMIResult();
        result.setEmi(emi);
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