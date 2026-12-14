(*Slides Review*)
fun gcd(m,n):int =
  if m=n then n
  else if m>n then gcd(m-n,n)
  else gcd(m,n-m);

gcd(70,140);
gcd(20,43);
gcd(60,16);

fun double_all([]) = []
  | double_all(h::t) = (2 * h) :: double_all(t);

double_all([1, 2, 3, 4]);

(*double all*)

(* filter_even - fucnction that keeps only the even numbers in a list*)
(* fun gcd(L) = if  then else if then else ; *)
fun filter_even(L) =
  if L = [] then []
  else if hd(L) mod 2 = 0 then hd(L)::filter_even(tl(L))
  else filter_even(tl(L));

filter_even([1, 2, 3, 4, 5, 6]);

fun sum_list([]) = 0
  | sum_list(h::t) = h + sum_list(t);

sum_list([1, 2, 3, 4]);
sum_list([]);

(* Pattern Matching *)
fun fact(0) = 1
  | fact(n) = n * fact(n-1);

fact(3);
fact(6);
fact(0);

fun length(nil) = 0
  | length(h::t) = 1 + length(t);

length([5,4,3,2,1]);
length([]);
length([9, 9]);

fun concat([], L) = L
  | concat(h::t, L) = h :: concat(t, L);

concat([5,4,3],[2,1]);
concat([],[625]);
concat([625],[]);

fun f(x,y) = if x = 0 then nil else [y]::[y]::nil;
f(2,5);
f(6,3);
f(0,0);

fun sum(a:int, b:int):int = a + b;
sum(3, 4);

datatype 'a BinaryTree = btempty | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val T1 = bt(1, btempty, btempty);

val T2 = bt(2, bt(3, btempty, btempty), bt(4, btempty, btempty));

(*Additional Material*)
fun max(x,y) = if (x>y) then x else y;
max(5,8);

fun fact(n) = if n = 0 then 1 else n*fact(n-1);
fact(3);

fun fib(n) = if n = 0 orelse n = 1 then 1 else fib(n-1) + fib(n-2);
fib(6);

val t = (1, true, (1,2));
#1(t);
#2(t);
#3(t);


fun length(L) = if L = [] then 0 else 1 + length(tl(L));
length([1,7,5]);

(* Slides Review *)
fun is_empty([]) = true
  | is_empty(_::_) = false;

is_empty([]);
is_empty([1, 2, 3]);
