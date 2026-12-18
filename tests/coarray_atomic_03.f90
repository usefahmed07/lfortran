program coarray_atomic_03
    use iso_fortran_env, only: atomic_int_kind
    implicit none
    integer(atomic_int_kind) :: a[*] = 0, old
    integer :: stat
    call atomic_define(a, 1)
    call atomic_ref(old, a)
    call atomic_add(a, 2, stat)
    call atomic_fetch_or(a, 4, old, stat=stat)
end program coarray_atomic_03
