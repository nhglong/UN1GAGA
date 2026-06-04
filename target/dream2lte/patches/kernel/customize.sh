for i in "dt" "dtbo" "init_boot" "vendor_boot"; do
    LOG "- Removing $i.img"

    if [[ -f "$WORK_DIR/kernel/$i.img" ]]; then
        EVAL "rm -f \"$WORK_DIR/kernel/$i.img\""
    fi
done

LOG "- Adding custom kernel image"
EVAL "cp \"$MODPATH/kernel_20261014-dream2lte.img\" \"$WORK_DIR/kernel/boot.img\""
