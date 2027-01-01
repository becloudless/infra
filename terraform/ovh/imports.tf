# the records created before this repository managed bcl.tf (id.zone). Remove this file after the first apply
import {
  to = ovh_domain_zone_record.bcl1_bcl_tf_cname
  id = "5454344650.bcl.tf"
}

import {
  to = ovh_domain_zone_record.bcl_tf_a["5.222.99.117"]
  id = "5393974243.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.domain_tld_txt
  id = "5459764807.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.pop3s_domain_tld_srv
  id = "5459764808.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.submission_domain_tld_srv
  id = "5459764809.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.pop3_domain_tld_srv
  id = "5459764810.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.domain_tld_dkim
  id = "5459764811.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.imap_domain_tld_srv
  id = "5459764812.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.report_dmark_domain_tld_txt
  id = "5459764813.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.imaps_domain_tld_srv
  id = "5459764814.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.domain_tld_mx
  id = "5459764815.bcl.tf"
}

import {
  to = module.mail_bcl_tf.ovh_domain_zone_record.dmark_domain_tld_txt
  id = "5459764816.bcl.tf"
}
