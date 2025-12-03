def convert_minutes_to_readable(minutes):
    """
    Convert minutes to human readable format

    """
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    # for hours
    if hours == 1:
        hour_str = "1 hr"
    else:
        hour_str = f"{hours} hrs"
    
    # for minutes
    if remaining_minutes == 1:
        minute_str = "1 minute"
    else:
        minute_str = f"{remaining_minutes} minutes"

    if hours > 0 and remaining_minutes > 0:
        return f"{hour_str} {minute_str}"
    elif hours > 0:
        return hour_str
    else:
        return minute_str

# Test cases
print(convert_minutes_to_readable(130))  # "2 hrs 10 minutes"
print(convert_minutes_to_readable(110))  # "1 hr 50 minutes"
print(convert_minutes_to_readable(60))   # "1 hr"
print(convert_minutes_to_readable(45))   # "45 minutes"
print(convert_minutes_to_readable(0))    # "0 minutes"