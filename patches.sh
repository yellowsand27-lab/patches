#!/bin/bash
#-p0 是不去掉patch文件中的目录
#-p1 是去掉1层patch文件中的目录
#--forward	补丁未打过:正常应用;补丁已打过:自动跳过，不报错，不回滚;文件不匹配:报错
#--batch	禁止任何交互
#--reject-file=-	拒绝写 .rej 文件（丢弃到 stdout）
cd ..
patch --forward --batch --reject-file=- -p0 < patches/paradoxlabs/paradoxlabs-tokenbase-php82-nullable.patch
#patch -p0 < patches/paypal/braintree_adminhtml_systemjs_fix.patch
