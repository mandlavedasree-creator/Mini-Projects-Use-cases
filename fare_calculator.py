def calculate_fare(km, vehicle_type, hour):

    # rate per km
    rates = {
        "Economy": 10,
        "Premium": 18,
        "SUV": 25
    }

    # check vehicle availability
    if vehicle_type not in rates:
        return None

    # calculate base fare
    fare = km * rates[vehicle_type]

    # apply surge pricing (5 PM to 8 PM)
    if 17 <= hour <= 20:
        fare = fare * 1.5

    return fare



try:
    print("CityCab Fare Calculator")

    distance = float(input("Enter distance (km): "))
    vehicle = input("Enter vehicle type (Economy/Premium/SUV): ")
    time = int(input("Enter hour (0-23): "))

    total_fare = calculate_fare(distance, vehicle, time)

    if total_fare is None:
        print("Service Not Available for selected vehicle")
    else:
        print("\n PRICE RECEIPT")
        print("Distance Travelled:", distance, "km")
        print("Vehicle Type:", vehicle)
        print("Time of Travel:", time, "hour")
        print("Total Fare: ₹", total_fare)

except ValueError:
    print("Invalid input! Please enter correct values.")