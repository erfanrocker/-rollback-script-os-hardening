###############################################################################
# BEGIN fix (165 / 357) for 'xccdf_org.ssgproject.content_rule_restrict_serial_port_logins'
###############################################################################
(>&2 echo "Remediating rule 165/357: 'xccdf_org.ssgproject.content_rule_restrict_serial_port_logins'")
sed -i '/ttyS/d' /etc/securetty

# Load function arguments into local variables

#Tambahan Rollback Securetty
function rollback_securetty {

local tool="$1"
}

if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Remediating rule 165/357: 'xccdf_org.ssgproject.content_rule_restrict_serial_port_logins'")
	echo 'ttyS0'>> /etc/securetty
else
	(>&2 echo "Remediating rule 165/357: 'xccdf_org.ssgproject.content_rule_restrict_serial_port_logins'")
	sed -i '/ttyS/d' /etc/securetty
fi

# END fix for 'xccdf_org.ssgproject.content_rule_restrict_serial_port_logins'