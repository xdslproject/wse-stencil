#!/bin/sh
# preproc.sh HALO XDIM YDIM ZDIM ITER_COUNT < IN.mlir: substitute #*_dim placeholders
hh=$(($1 / 2))
sed "
s/#x_dim_pad/$(($2 - hh))/g;
s/#x_dim/$(($2 - $1))/g;
s/#y_dim_pad/$(($3 - hh))/g;
s/#y_dim/$(($3 - $1))/g;
s/#z_dim_pad/$(($4 - hh))/g;
s/#z_dim/$(($4 - $1))/g;
s/#iter_count/$5/g;
"
