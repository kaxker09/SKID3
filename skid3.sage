import hashlib
import hmac
import binascii

def genRand():
    rand = randint(0,1000000)
    print(rand)
    return rand
    
def krok2(randA, usernameB, key): 
    randB = genRand()
    message = str(randA) + str(randB) + usernameB
    print(key)
    hhmac = hmac.new(key.encode(), message.encode(), hashlib.sha3_512)
    hhmacout = hhmac.hexdigest()
    print(hhmacout)
    return hhmac, randB
    
def krok3(hhmacB,randA,randB,usernameA,usernameB,key):
    message = str(randA) + str(randB) + usernameB
    hhmacA = hmac.new(key.encode(), message.encode(), hashlib.sha3_512)
    
    hhmacoutA = hhmacA.hexdigest()
    hhmacoutB = hhmacB.hexdigest()
    
    if hmac.compare_digest(hhmacoutA, hhmacoutB):
        print("wartosic funkcji sie zgadzaja")
    else:
        sys.exit("wartosci funkcji sa rozne")
        
    message2 = str(randB) + usernameA
    hhmac2 = hmac.new(key.encode(), message2.encode(), hashlib.sha3_512)
    
    return hhmac2

def krok4(hhmac2A, randB, usernameA, key):
    message2 = str(randB) + usernameA
    hhmac2B = hmac.new(key.encode(), message2.encode(), hashlib.sha3_512)
    
    hhmacout2A = hhmac2A.hexdigest()
    hhmacout2B = hhmac2B.hexdigest()
    
    if hmac.compare_digest(hhmacout2A, hhmacout2B):
        print("wartosic funkcji sie zgadzaja")
    else:
        sys.exit("wartosci funkcji sa rozne")
    
def main():
    key = "123456789OABCDEF"
    usernameA = "Alice"
    usernameB = "Bob"
    randA = genRand()
    hhmacB, randB =  krok2(randA, usernameB, key)
    hhmac2A = krok3(hhmacB,randA,randB,usernameA,usernameB, key)
    krok4(hhmac2A, randB, usernameA, key)
    
    

if __name__=="__main__":
    main()
    
