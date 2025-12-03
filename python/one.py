minutes = int(input("Enter minutes: "))

hours = minutes // 60
mins = minutes % 60

if hours > 0 and mins > 0:
    print(f"{hours} hrs {mins} minutes")
elif hours > 0 and mins == 0:
    print(f"{hours} hrs")
else:
    print(f"{mins} minutes")
