$(function(){
  $('#registrationForm').on('submit', function(e){
    let valid = true;
    $('.error').text('');
    const name = $('#name').val().trim();
    const usn = $('#usn').val().trim();
    const email = $('#email').val().trim();
    const phone = $('#phone').val().trim();
    const address = $('#address').val().trim();
    if(name.length < 3){ $('#nameError').text('Enter at least 3 characters.'); valid=false; }
    if(!/^[A-Za-z0-9-]{5,30}$/.test(usn)){ $('#usnError').text('Enter a valid USN.'); valid=false; }
    if(!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)){ $('#emailError').text('Enter a valid email address.'); valid=false; }
    if(!/^[0-9+\-\s]{10,15}$/.test(phone)){ $('#phoneError').text('Enter a valid phone number (10–15 digits).'); valid=false; }
    if(!address || address.length < 8){ $('#addressError').text('Enter your complete address.'); valid=false; }
    if(!$('#department').val()){ $('#departmentError').text('Select your department.'); valid=false; }
    if(!$('#semester').val()){ $('#semesterError').text('Select your semester.'); valid=false; }
    if(!valid) e.preventDefault();
  });
  $('#userSearch').on('input', function(){
    const q = $(this).val().toLowerCase();
    $('#usersTable tbody tr').each(function(){ $(this).toggle($(this).text().toLowerCase().indexOf(q) !== -1); });
  });
  $('.seat').not('.booked').on('click', function(){
    $(this).toggleClass('selected');
    const chosen = $('.seat.selected').map(function(){return this.dataset.seat;}).get();
    $('#selectedSeats').val(chosen.join(','));
    $('#seatCount').text(chosen.length);
    $('#totalPrice').text((chosen.length * Number($('#price').val())).toFixed(2));
  });
});
