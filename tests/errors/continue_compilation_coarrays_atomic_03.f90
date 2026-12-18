program continue_compilation_coarrays_atomic_03
    use iso_fortran_env, only: atomic_int_kind
    implicit none
    integer(atomic_int_kind) :: x
    integer(atomic_int_kind) :: arr(2)[*]
    ! atom is not a coarray
    call atomic_define(x, 1)
    ! atom is an array element
    call atomic_add(arr(1), 1)
end program continue_compilation_coarrays_atomic_03
