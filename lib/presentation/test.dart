import 'dart:io';

void main() {
String s = 'abcaaf';
Map strings={};
int maxLength=0;
int left=0;
int currentLength=0;

for(int i=0;i<s.length;i++){
  String currentChar=s[i];
  if(strings.containsKey(currentChar) ){
    if( i - strings[currentChar]<= currentLength){
      left+=1;
    }else{
    left=strings[currentChar]+1;
    }
  }
  strings[currentChar]=i;
   currentLength=i-left+1;
   if (currentLength > maxLength){
     maxLength=currentLength;
   }
  print(maxLength);

}
}

