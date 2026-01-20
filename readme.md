make sure u have NASM , QEMU for testing 
run sudo dd if=/dev/sda of=disk    bs=512 count=1 before running make

!!!!WARNING!!!
before running the build
the project will require access to the first sector of your hard drive for testing or partition table extraction 
BE CAREFUL:
this command is safe as written because it reads the disk into a file

never replace /dev/sda with of= unless you know exactly what you are doing 
doing so will destroy your hard drive

if you want to test safely use a virtual disk or a dummy file instead.