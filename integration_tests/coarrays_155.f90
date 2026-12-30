program coarrays_155
    ! NOTIFY= with an array and with a strided section as the variable.
    use iso_fortran_env, only: notify_type
    implicit none
    integer :: a(4)[*], b(6)[*]
    type(notify_type) :: na[*], nb[*]
    if (num_images() < 2) stop
    a = 0
    b = 0
    sync all
    if (this_image() == 1) then
        a(:)[2, notify=na] = [1, 2, 3, 4]
        b(1:6:2)[2, notify=nb] = [7, 8, 9]
    end if
    if (this_image() == 2) then
        notify wait(na)
        notify wait(nb)
        if (any(a /= [1, 2, 3, 4])) error stop
        if (any(b /= [7, 0, 8, 0, 9, 0])) error stop
    end if
    sync all
    if (this_image() == 1) print *, "ok"
end program coarrays_155
