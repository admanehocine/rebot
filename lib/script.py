a=5
b=5
c=a+b
print("The sum of a and b is:", c)

def somme (x, y):
    print("somme x+y=",x + y)

def parle (x:str):
    print(x.upper())
    print(x.lower())
    print(x.capitalize())
    print(len(x))

parle("yKd")

list=[1,2,3,4,5]
for i in list:
    print("indice i =>",i)

age=input("donnn")

try:
    print(10/0)
except ZeroDivisionError:
    print("Error: Division by zero is not allowed.")