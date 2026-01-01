#!/bin/bash

# ------------ Checking User -------------

read -p "Insert your user id : " current_user
user=$( grep "$current_user" usersInformation )

  if [[ -z $user ]]; then
	 echo "User Not Found"
	 exit 1 
  fi

# -------------- Checking Password -------------------

passwd=$( grep "$current_user" usersInformation | awk -F[:] '{print $3}' ) 
read -sp "Enter Your Password : " password
echo
while [[ $passwd != $password ]]; do
	read -sp "Wrong Password Try again " password
	echo
done

# --------------- Taking Option From user --------------------

read -p "Option 1 (balance enquiry) Option 2 (withdrwal) Option 3 (Deposit) " value
while [[ $value != 1 ]] && [[ $value != 2 ]] &&  [[ $value != 3 ]]; do
       echo "Please select correct Option"
       read -p "Option 1 (balance enquiry) Option 2 (withdrwal) Option 3 (Deposit) " value
done

# ------------------ checking option ( Current Balance ) ----------------------

userBalance=$( grep "$current_user" usersInformation | awk -F[:] '{print $NF}' )
id=$( grep "$current_user" usersInformation | awk -F[:] '{print $2}' )

    if [[ $value == 1 ]]; then
	    echo "Your current balance is : $userBalance "
    fi
# ------------------ Withdrawl  ----------------------

    if [[ $value == 2 ]]; then
	while true; do

            read -p "enter Amount " withdrawlAmount

          if ! [[ $withdrawlAmount =~ ^[0-9]+$ ]]; then
               echo "Numbers only."
          elif (( $withdrawlAmount <= 0 )); then
               echo "Amount must be greater than 0."
          elif [[ $withdrawlAmount -gt $userBalance ]]; then
	      echo "Insfficient Balance. Try again "  	  
          else
	      afterWithdrawl=$(( userBalance - withdrawlAmount ))
              echo "$withdrawlAmount withdraw successfully "
              sed -i "/^[^:]*:$id:/ s/:[^:]*$/:$afterWithdrawl/" usersInformation      
              echo "Your new Balance is $afterWithdrawl"
	  break
	  fi
        done
    fi

# ------------------- Deposit ------------------------

    if [[ $value == 3 ]]; then
	    while true; do
                 read -p "Enter amount: " depositAmount

                  if ! [[ $depositAmount =~ ^[0-9]+$ ]]; then
                       echo "Numbers only."
                  elif (( $depositAmount <= 0 )); then
                      echo "Amount must be greater than 0."
                  else
                      afterDeposit=$(( userBalance + depositAmount ))
                      sed -i "/^[^:]*:$id:/ s/:[^:]*$/:$afterDeposit/" usersInformation
                      echo "Your New Balance is $afterDeposit"
	    break
                  fi	    
            done
    fi













  
