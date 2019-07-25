###############################################################################
# BEGIN fix (168 / 357) for 'xccdf_org.ssgproject.content_rule_accounts_no_uid_except_zero'
###############################################################################
(>&2 echo "Remediating rule 168/357: 'xccdf_org.ssgproject.content_rule_accounts_no_uid_except_zero'")
awk -F: '$3 == 0 && $1 != "root" { print $1 }' /etc/passwd | xargs passwd -l
# END fix for 'xccdf_org.ssgproject.content_rule_accounts_no_uid_except_zero'

function except {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Rollback Remediating rule 168/357: 'xccdf_org.ssgproject.content_rule_accounts_no_uid_except_zero'")
	    sed -i "/1000:1000::\/home/d" /etc/passwd
		sed -i "/999:997::\/var/d" /etc/passwd
		sed -i "/998:996:User/d" /etc/passwd
fi