def remove_duplicates(input_string):
    """
    Remove duplicate characters from string using loop
    Example: "hello" -> "helo"
    """
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    
    return result

# Test cases
print(remove_duplicates("hello"))           # "helo"
print(remove_duplicates("programming"))     # "progamin"
print(remove_duplicates("aabbccdd"))        # "abcd"
print(remove_duplicates("PlatinumRx"))      # "PlatinumRx" (no duplicates)
print(remove_duplicates("Mississippi"))     # "Misp"