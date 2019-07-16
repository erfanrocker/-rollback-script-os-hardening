###############################################################################
# BEGIN fix (174 / 357) for 'xccdf_org.ssgproject.content_rule_no_empty_passwords'
###############################################################################
(>&2 echo "Remediating rule 174/357: 'xccdf_org.ssgproject.content_rule_no_empty_passwords'")
sed --follow-symlinks -i 's/\<nullok\>//g' /etc/pam.d/system-auth
sed --follow-symlinks -i 's/\<nullok\>//g' /etc/pam.d/password-auth
# END fix for 'xccdf_org.ssgproject.content_rule_no_empty_passwords'

# Rollback Script

var_accounts_minimum_age_login_defs_ori="0"

function nullock {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Rollback Remediating rule 174/357: 'xccdf_org.ssgproject.content_rule_accounts_minimum_age_login_defs'")
	sed -i 's/\(^auth\s*sufficient\s*pam_unix\.so\s*try_first_pass\)/\1 nullok/g' /etc/pam.d/system-auth /etc/pam.d/password-auth
    sed -i 's/\(^password\s*sufficient\s*pam_unix\.so\stry_first_pass\s*use_authtok\)/\1 nullok/g' /etc/pam.d/system-auth /etc/pam.d/password-auth
fi