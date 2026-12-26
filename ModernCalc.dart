import 'dart:io';

class zerodevisionException implements  Exception{
    String message;
    zerodevisionException(this.message);
}
List<String> ch=[];

double  adds(double a,double b){
  return a+b;
    
}

double sub(double a, double b){
  return a-b;
}

double  mul(double a,double b){
  return a*b;
}

double div(double a, double b){
  if(b==0)
  {
    throw zerodevisionException("error");
  }
  return a/b;
}

double  calculate_percentage(int value,int percentage){
  return value*percentage/100;
}

int powercal(int value , int power){
  int result=1;
  for(int i=0;i<power;i++){
    result*=value;
  }
  return result;
}



void main(){

  bool con=true;
  while(con){
    try{ 
        print("1.Addtion");
        print("2.Subraction");
        print("3.Multiplication");
        print("4.Division");
        print("5.Calculate Percentage");
        print("6.Power Calculation");
        print("7.Calculation History");
        print("8.Exit");

        stdout.write("Enter the Operation:");
        int operation=int.parse(stdin.readLineSync()!);

        var result ;

        switch(operation){
          case 1:
            stdout.write("Enter the Numbe A:");
            double a=double.parse(stdin.readLineSync()!);

            stdout.write("Enter the Number b:");
            double b=double.parse(stdin.readLineSync()!);

            result = adds(a,b);
            ch.add("$a+$b=$result");
            print("Result:$result");
            print("===============");
            break;

          case 2:
            stdout.write("Enter the Numbe A:");
            double a=double.parse(stdin.readLineSync()!);

            stdout.write("Enter the Number b:");
            double b=double.parse(stdin.readLineSync()!);

            result = sub(a,b);
            ch.add("$a-$b=$result");
            print("Result:$result");
            print("===============");
            break;
          
          case 3:
            stdout.write("Enter the Numbe A:");
            double a=double.parse(stdin.readLineSync()!);

            stdout.write("Enter the Number b:");
            double b=double.parse(stdin.readLineSync()!);

            result = mul(a,b);
            ch.add("$a*$b=$result");
            print("Result:$result");
            print("===============");
            break;

          case 4:
            stdout.write("Enter the Numbe A:");
            double a=double.parse(stdin.readLineSync()!);

            stdout.write("Enter the Number b:");
            double b=double.parse(stdin.readLineSync()!);

            result = div(a,b);
            ch.add("$a/$b=$result");
            print("Result:$result");
            print("===============");
            break;
              
          case 5:
            stdout.write("Enter the Value:");
            var value=int.parse(stdin.readLineSync()!);

            stdout.write("Enter the Percentage:");
            var percentage=int.parse(stdin.readLineSync()!);

            result=calculate_percentage(value, percentage);
            ch.add("$value*$percentage/100=$result");
            print("Result:$result");
            print("===============");
            break;

          case 6:
            stdout.write("Enter the Value:");
            int value=int.parse(stdin.readLineSync()!);

            stdout.write("Enter the Power Value:");
            int power=int.parse(stdin.readLineSync()!);

            result = powercal(value,power);
            ch.add("$value^$power=$result");
            print("Result:$result");
            print("===============");
            break;

          case 7:
            print("Calculation History");
            int j=1;
            if(ch.isEmpty){
              print("History Not Found");
            }else{
              for(int i=0;i<ch.length;i++){
                result=ch[i];
                print("$j.$result");
                j++;
              }
              print("===============");
            }
            break;

          case 8:
            con=false;
            break;

          default:
            print("Invalid Operator");
        }
    }catch(e){
      print("Error:$e");
    }
  }
}



