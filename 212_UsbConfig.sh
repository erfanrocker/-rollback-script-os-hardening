###############################################################################
# BEGIN fix (212 / 357) for 'xccdf_org.ssgproject.content_rule_kernel_module_usb-storage_disabled'
###############################################################################
(>&2 echo "Remediating rule 212/357: 'xccdf_org.ssgproject.content_rule_kernel_module_usb-storage_disabled'")
if LC_ALL=C grep -q -m 1 "^install usb-storage" /etc/modprobe.d/usb-storage.conf ; then
	sed -i '/^install usb-storage.*/install usb-storage /bin/true/g' /etc/modprobe.d/usb-storage.conf
else
	echo -e "\n# Disable per security requirements" >> /etc/modprobe.d/usb-storage.conf
	echo "install usb-storage /bin/true" >> /etc/modprobe.d/usb-storage.conf
fi
# END fix for 'xccdf_org.ssgproject.content_rule_kernel_module_usb-storage_disabled'
########################################
########### Tambahan Rollback ##########
########################################
function usb_storage {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then

	(>&2 echo "Rollback Remediating rule 212/357: 'xccdf_org.ssgproject.content_rule_kernel_module_usb-storage_disabled'")
	sed -i '/^Disable/d' /etc/modprobe.d/usb-storage.conf
	sed -i '/^install/d' /etc/modprobe.d/usb-storage.conf
	sed -i '/^nstall/d' /etc/modprobe.d/usb-storage.conf
	sed -n '/Disable\s*per\s*security/p' /etc/modprobe.d/usb-storage.conf
fi

