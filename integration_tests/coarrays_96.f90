program coarrays_96
    use iso_fortran_env, only: atomic_int_kind
    implicit none
    integer(atomic_int_kind) :: a[*], b[*], v, old, expected
    integer :: me, np, dest, st

    me = this_image()
    np = num_images()
    dest = mod(me, np) + 1

    ! An atom without a coindex is on this image.
    call atomic_define(a, 5)
    call atomic_define(b, 0, stat=st)
    if (st /= 0) error stop 1
    call atomic_add(a, me)
    call atomic_or(a, 8)
    call atomic_xor(a, 1)
    expected = ieor(ior(int(5 + me, 8), 8_8), 1_8)
    call atomic_ref(v, a)
    if (v /= expected) error stop 2

    call atomic_fetch_add(b, 2, old)
    if (old /= 0) error stop 3
    call atomic_fetch_and(a, 12, old, st)
    if (st /= 0) error stop 4
    if (old /= expected) error stop 5
    call atomic_ref(v, a, st)
    if (v /= iand(expected, 12_8)) error stop 6
    call atomic_ref(v, b)
    if (v /= 2) error stop 7
    sync all

    ! The same variable on another image, with a coindex.
    expected = iand(ieor(ior(int(5 + dest, 8), 8_8), 1_8), 12_8)
    call atomic_ref(v, a[dest])
    if (v /= expected) error stop 8
    if (me == 1) print *, "ok"
end program coarrays_96
