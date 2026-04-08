package com.safelog.validator;

import java.util.*;
public class PasswordValidator 
{

	public static void main(String[] args) 
	{
		// TODO Auto-generated method stub
		Scanner sc = new Scanner(System.in);

        while (true) 
        {
            System.out.print("Enter password: ");
            String userPassword = sc.nextLine();

            boolean hasUpper = false;
            boolean hasDigit = false;

            if (userPassword.length() < 8) 
            {
            	System.out.println("Password should be at least 8 characters");
                continue;
            }

            for (int i = 0; i < userPassword.length(); i++) 
            {
                char ch = userPassword.charAt(i);

                if (Character.isUpperCase(ch)) 
                {
                    hasUpper = true;
                }

                if (Character.isDigit(ch)) 
                {
                    hasDigit = true;
                }
            }

            if (!hasUpper) 
            {
                System.out.println("Add at least one uppercase letter");
            } 
            else if (!hasDigit) 
            {
                System.out.println("Add at least one number");
            } 
            else 
            {
                System.out.println("Valid Password ");
                break;
            }
        }

        sc.close();
    
	}

}
