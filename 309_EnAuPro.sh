###############################################################################
# BEGIN fix (309 / 357) for 'xccdf_org.ssgproject.content_rule_grub2_audit_argument'
###############################################################################
(>&2 echo "Remediating rule 309/357: 'xccdf_org.ssgproject.content_rule_grub2_audit_argument'")

# Correct the form of default kernel command line in GRUB
if grep -q '^GRUB_CMDLINE_LINUX=.*audit=.*"'  '/etc/default/grub' ; then
	# modify the GRUB command-line if an audit= arg already exists
	sed -i 's/\(^GRUB_CMDLINE_LINUX=".*\)audit=[^[:space:]]*\(.*"\)/\1 audit=1 \2/'  '/etc/default/grub'
else
	# no audit=arg is present, append it
	sed -i 's/\(^GRUB_CMDLINE_LINUX=".*\)"/\1 audit=1"/'  '/etc/default/grub'
fi

# Correct the form of kernel command line for each installed kernel in the bootloader
grubby --update-kernel=ALL --args="audit=1"
# END fix for 'xccdf_org.ssgproject.content_rule_grub2_audit_argument'

function audit {

# Load function arguments into local variables
local tool="$1"
}

if  [[ $1 = "--rollback" ]]; then

	(>&2 echo "Rollback Remediating rule 309/357: 'xccdf_org.ssgproject.content_rule_grub2_audit_argument'")
	sed -i 's/\<audit=1\>//[\b]g' /etc/default/grub
fi