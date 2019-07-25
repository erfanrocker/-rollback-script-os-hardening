###############################################################################
# BEGIN fix (167 / 357) for 'xccdf_org.ssgproject.content_rule_securetty_root_login_console_only'
###############################################################################
(>&2 echo "Remediating rule 167/357: 'xccdf_org.ssgproject.content_rule_securetty_root_login_console_only'")
sed -i '/^vc\//d' /etc/securetty
# END fix for 'xccdf_org.ssgproject.content_rule_securetty_root_login_console_only'

# Rollback Script

function log_def {

local tool="$1"

}

if  [[ $1 = "--rollback" ]]; then
    (>&2 echo "Rollback Remediating rule 167/357: 'xccdf_org.ssgproject.content_rule_securetty_root_login_console_only'")

    for i in $(seq 1 11); do
    
        echo 'vc/'$i >> /etc/securetty
    
    done

fi