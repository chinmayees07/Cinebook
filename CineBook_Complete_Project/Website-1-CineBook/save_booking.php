<?php
require_once 'config.php'; verify_csrf();
$pending=$_SESSION['pending_booking']??null;
$name=trim($_POST['name']??'');$usn=strtoupper(trim($_POST['usn']??''));$email=strtolower(trim($_POST['email']??''));$phone=trim($_POST['phone']??'');$dept=trim($_POST['department']??'');$sem=trim($_POST['semester']??'');$address=trim($_POST['address']??'');
$errors=[];
if(mb_strlen($name)<3)$errors[]='Name must contain at least 3 characters.';
if(!preg_match('/^[A-Za-z0-9-]{5,30}$/',$usn))$errors[]='Invalid USN.';
if(!filter_var($email,FILTER_VALIDATE_EMAIL))$errors[]='Invalid email.';
if(!preg_match('/^[0-9+\-\s]{10,15}$/',$phone))$errors[]='Invalid phone number.';
if(!$dept||!$sem||mb_strlen($address)<8)$errors[]='Complete all registration fields.';
if(!$pending)$errors[]='Your booking session expired. Please select seats again.';
if($errors){http_response_code(422);echo '<h2>Please correct the following:</h2><ul>';foreach($errors as $er)echo '<li>'.e($er).'</li>';echo '</ul><a href="index.php">Return home</a>';exit;}
try{
 $pdo=db();$pdo->beginTransaction();
 $q=$pdo->prepare("SELECT id FROM registrations WHERE email=? OR usn=?");$q->execute([$email,$usn]);$reg=$q->fetch();
 if($reg){$rid=(int)$reg['id'];$u=$pdo->prepare("UPDATE registrations SET name=?,phone=?,department=?,semester=?,address=? WHERE id=?");$u->execute([$name,$phone,$dept,$sem,$address,$rid]);}
 else{$i=$pdo->prepare("INSERT INTO registrations(name,usn,email,phone,department,semester,address) VALUES(?,?,?,?,?,?,?)");$i->execute([$name,$usn,$email,$phone,$dept,$sem,$address]);$rid=(int)$pdo->lastInsertId();}
 $ins=$pdo->prepare("INSERT INTO bookings(registration_id,movie_id,theatre,show_date,show_time,seat_no,ticket_price) VALUES(?,?,?,?,?,?,180)");
 foreach($pending['seats'] as $seat){$ins->execute([$rid,$pending['movie_id'],$pending['theatre'],$pending['date'],$pending['time'],$seat]);}
 $bookingId=(int)$pdo->lastInsertId();$pdo->commit();unset($_SESSION['pending_booking']);
 $_SESSION['last_booking']=['booking_id'=>$bookingId,'name'=>$name,'movie_id'=>$pending['movie_id'],'theatre'=>$pending['theatre'],'date'=>$pending['date'],'time'=>$pending['time'],'seats'=>$pending['seats'],'total'=>count($pending['seats'])*180];
 redirect('confirmation.php');
}catch(Throwable $ex){if(db()->inTransaction())db()->rollBack();http_response_code(409);echo '<h2>Booking could not be completed</h2><p>One or more selected seats may have just been booked. Please return and choose different seats.</p><a href="index.php">Back to CineBook</a>';}
