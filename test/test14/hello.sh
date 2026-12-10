#! /bin/sh
## Copyright (C) 2026 Yiyu Zhou <yiyu@yiyuzhou.io>
## This file is part of mescc-tools.
##
## mescc-tools is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.
##
## mescc-tools is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with mescc-tools.  If not, see <http://www.gnu.org/licenses/>.

set -x
./bin/M1 --little-endian --architecture aarch64 -f test/test14/hello.M1 -o test/test14/hello.hex2 || exit 1
./bin/hex2 --little-endian --architecture aarch64 --base-address 0x600000 -f M2libc/aarch64/ELF-aarch64.hex2 -f test/test14/hello.hex2 -o test/results/test14-binary || exit 2

if [ "$(./bin/get_machine ${GET_MACHINE_FLAGS})" = "aarch64" ] && [ "$(./bin/get_machine ${GET_MACHINE_OS_FLAGS} --os)" = "Linux" ]
then
	./test/results/test14-binary
	[ $? = 42 ] || exit 3
fi
exit 0
