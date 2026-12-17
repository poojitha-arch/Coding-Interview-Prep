
class Solution {
    public int myAtoi(String s) {

        int i = 0;
        long num = 0;

        while(i < s.length() && s.charAt(i) == ' ') {
            i++;
        }

        int sign = 1;

        if(i < s.length() && s.charAt(i) == '-') {
            sign = -1;
            i++;
        }
        else if(i < s.length() && s.charAt(i) == '+') {
            i++;
        }

        while(i < s.length() && Character.isDigit(s.charAt(i))) {

            int digit = s.charAt(i) - '0';

            num = num * 10 + digit;

            if(num * sign > Integer.MAX_VALUE) {
                return Integer.MAX_VALUE;
            }

            if(num * sign < Integer.MIN_VALUE) {
                return Integer.MIN_VALUE;
            }

            i++;
        }

        return (int)(num * sign);
    }
}
