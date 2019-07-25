###############################################################################
# BEGIN fix (182 / 357) for 'xccdf_org.ssgproject.content_rule_accounts_password_pam_unix_remember'
###############################################################################
(>&2 echo "Remediating rule 182/357: 'xccdf_org.ssgproject.content_rule_accounts_password_pam_maxclassrepeat'")
var_password_pam_unix_remember="5"

AUTH_FILES[0]="/etc/pam.d/system-auth"
AUTH_FILES[1]="/etc/pam.d/password-auth"

for pamFile in "${AUTH_FILES[@]}"
do
	if grep -q "remember=" $pamFile; then
		sed -i --follow-symlinks "s/\(^password.*sufficient.*pam_unix.so.*\)\(\(remember *= *\)[^ $]*\)/\1remember=$var_password_pam_unix_remember/" $pamFile
	else
		sed -i --follow-symlinks "/^password[[:space:]]\+sufficient[[:space:]]\+pam_unix.so/ s/$/ remember=$var_password_pam_unix_remember/" $pamFile
	fi
done
###############################################################################
# BEGIN fix (182 / 357) for 'xccdf_org.ssgproject.content_rule_accounts_password_pam_unix_remember'
###############################################################################
################ Rollback ########################
var_password_pam_unix_remember="5"
function pam_unix_remem {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then
(>&2 echo "Rollback Remediating rule 182/357: 'xccdf_org.ssgproject.content_rule_accounts_password_pam_maxclassrepeat'")
        for pamFile in "${AUTH_FILES[@]}"
        do
                sed -i 's/\<remember=5\>//g' $pamFile
        done
fi