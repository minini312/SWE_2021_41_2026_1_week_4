FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  s = set()\n\
  while n != 1 and n not in s:\n\
       s.add(n)\n\
       current_sum = 0\n\
\n\
       while n > 0:\n\
           digit = n % 10\n\          
           current_sum += digit * digit\n\ 
           n = n // 10\n\            
            
       n = current_sum\n\
\n\
  return n == 1\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]