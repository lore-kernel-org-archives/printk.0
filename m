Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414517;
	b=bGFxZgTh6lkndGEXLxCniL0BVUiPzG5gz7zZg2V/0aqPyWzIolDhsviqwBRN80yGQB38
	 +ZEaR9iUOgcAGd/b7IUJ1Mjomprf5huyqKnE/WdywezoIik+RblP0XOuSxxdxgaA+o1By
	 XX65hpwZPogz1I2SPOI0d++G+Q2wThyUL5HSP3U916bx7bvC0FOwCqJ46FWxo40HW3nVy
	 94cdX+VnoP7sAU6y0SJaDKbOdcxTywLDdokgb1GTVpz69T1tfdz8TM0ynaPW5MeH2U5kn
	 pV8zcSEugagHxIgMiLL/iN5E/gS/tdUwrSCXOmgkoxlWQpnalWERXRMa1utlnR5ywvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=mzxBILCKjIprXFAGKJEeb3/FjGY6q7qUC6M4zGjKw5DwNoRhDLFVPfQAqddUIjSOfVLL
	 6BHeN58c++8bI9AXXHojR6zEubLPBlMPitGaiKeSb+GuZTnDPKrVYcBEuPsABykcc5ZY1
	 VLaH5Y8dUWGENOkMsgW5wDSrIlR8ubzhqvPf3IjgDLG0YKRDs5Z7fTYaMDElZsDLVnFNV
	 s8Tr6HKKeHzPQOvktJ9LpsIsPDRriKHMsF4lVw63x67V+VYl3gXV+gh8CwsgoNF7sI8T+
	 coKNB5cgXMt4VYC6dZA9E6vekaYTV+LwmVnbFLGfy+ceXEO0vy2iV0simeLAhA9iZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WD2yO5f1;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98F3606A695
	for <printk@lists.linux.dev>; Fri,  4 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98F3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WD2yO5f1
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d86f5328so10129147b3.0
        for <printk@lists.linux.dev>; Fri, 04 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796414516; x=1797019316; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=WD2yO5f18yOZB91gXz1T2hUy/zifZNDAtztJ2BeeaM1Zj7rQZFEJpu05oXLgFPgSFk
         lLa2e7SaKfPij8SZ5C7i2mGgShMzikMMbl/rz8GF5U9cL7h6UGV/YuG2SqTi2fChZMb9
         ZhNI2SmW9Hz3d6tI4uUXgvKmNgUD55csmMEvA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414516; x=1797019316;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=FWVrT6FR/7JKf8wfPgOUAXYWvOZ0seBpGKJAq8Pv1pbi4TldrvztLPTRPj0cTtgDxR
         9LpFjpcVlls0gsB4IksJElFIbe61tj99x2h8zz29yfPwGUZjoVpev93kVrrnaFe+nmPO
         0XChG3mxSC5phuLBqP8aHugDO6P3enjf9Nufr993+uWQrVjM3raJCKyJli+5i4uSonjx
         tqbbnmKd8k8YHISj33LdiT662viCQsnlIYF3SZLEQ85Ne4UiJIOrdXQL5sGlta81z9aM
         JXsTLBRVRvhOc8rhYxcWu7O18AHXT62wP8K9JYNOhXLQ4xyvqXjjwNs2X/qEc0H3rnRY
         jqVQ==
X-Forwarded-Encrypted: i=1; AL+hErHMAcPPuYFpFRIVSPG+18QKVsp74d159xuBVRdKXlDZAJToGahF5keXXndQxjjDzA7vhqG237E=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ+dgkEClBPeWje/p/qTXTKb+cXIl8jS5q5qypCJtOp3EMLdeg
	J8HAqyHULpkKdg+sb1B9f8LkFrNPt5eWFIxRUt4ljDv229COIGRxEF5VXdc5Gq2ps2c=
X-Gm-Gg: AZFdTZdwxiAhOZMa2TfS29XvQXBzuKk+C5MWv6hc7wbTHN7P9JaWyNkr1FI6QuvzsOq
	lBoWd0YzPHyRWY6FHWW4lHlVlg8MmIyrth3MULVkK1xt8139RlVqwctwc1D3pd56183h3hgtcP/
	UtbNU4v6SfNXuTupDvMEAtHnqdmiGfQgB0jym6kTSlBT6qZSDn2wcI66umEuslkaoDx2JQv1JnZ
	mwrOtHwXjA5DpCT6aqKzP+E7fYiOVjfVqTcDgiWCTmspuWVInkc9oJCIJVTjNJbCI+6i4hI02Z7
	SK2a2EG+PSbY85WwI9QFYNlyToSp38UdsTLvoK9KGe7Za9vlTIVUnds4p/aJzc7aJIRr/ftWzDN
	abQ9ZBRpRHzq0V67U9el/TY8qXrIfdAKzOqlwTi2u+lWEFxSlRewbvAbtkJhH8YwoyYGy7PNn4M
	s6y/1jNaP0k5ClrAFD6MX5LlKkmFj5eyj/Rd+115lQ5k++j1hhGCTD4XMT9WMkUFXALOaza9RRv
	uxDEivTVRPQcyTzUCMwri+4S+TxxOz6hB4ppCzs8dzAebp4ufHXqCoOyg1OOjUl1pQiEPTLV3it
	E131W2jy6pN3ea0PynjtOq3U2jZ4FbPf+kQX2BZcu6puVxhrYe1BxlLOVga3LEu5fe9y0QAU+xc
	IJWvAWy04zIzVwRjpbCVYkSGdCQaBOJ7C7PnP55QeUedkg/1ZkaCJ6JKx05b41sjkePUHHnm6gA
	5K7VJHqUwZnUc7YnzWvNDLZmofn68FhMJbsyek+2hvQRACfWyYlw6OiTHxgk1YUtkt7J6qjpLbZ
	CeclJeAeCrS/9xQ0EG86w0=
X-Received: by 2002:a05:690c:3008:b0:8b2:edd2:453c with SMTP id 00721157ae682-8b660d6bde1mr17147787b3.32.1796414515830;
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm14346517b3.20.2026.12.04.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:01:55 -0800 (PST)
Date: Fri, 04 Dec 2026 12:01:53 -0800
Message-ID: <7fd87b4bfe8ce69ba01365405ab9fec80753ad11.1796410817.git.chris@chrisdown.name>
In-Reply-To: <cover.1796410817.git.chris@chrisdown.name>
References: <cover.1796410817.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests: netconsole: check that targets get distinct
 console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Add a test which creates two targets whose names start with the same
seven characters, so that netcons_<target name> is cut to the same
console name for both, and checks that /proc/consoles lists a
different console for each of them.

It fails without the previous patch:

    # ./netcons_console_name.sh
    FAIL: targets 9gqXFYF_alpha 9gqXFYF_beta share a console name in /proc/consoles:
    netcons_9gqXFYF0
    netcons_9gqXFYF0

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh

diff --git a/tools/testing/selftests/drivers/net/netconsole/Makefile b/tools/testing/selftests/drivers/net/netconsole/Makefile
index c7972a40babf..0a689d75aed4 100644
--- a/tools/testing/selftests/drivers/net/netconsole/Makefile
+++ b/tools/testing/selftests/drivers/net/netconsole/Makefile
@@ -9,6 +9,7 @@ TEST_INCLUDES := \
 TEST_PROGS := \
 	netcons_basic.sh \
 	netcons_cmdline.sh \
+	netcons_console_name.sh \
 	netcons_fragmented_msg.sh \
 	netcons_overflow.sh \
 	netcons_resume.sh \
diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
new file mode 100755
index 000000000000..28a3f17f560d
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,70 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# This test creates two netconsole targets whose names start with the same
+# seven characters. The console of a target is called netcons_<target name>,
+# cut to the 15 characters that fit in the name of a console, so the consoles
+# of these two targets get the same name and only the index that follows it
+# can tell them apart.
+#
+# The test checks that /proc/consoles lists a different console for each of
+# the two targets.
+#
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+# The seven characters that both target names start with
+PREFIX=$(mktemp -u XXXXXXX)
+CONSOLE="netcons_${PREFIX}"
+TARGETS=("${PREFIX}_alpha" "${PREFIX}_beta")
+
+function cleanup() {
+	local T
+
+	for T in "${TARGETS[@]}"
+	do
+		cleanup_netcons "${NETCONS_CONFIGFS}/${T}"
+	done
+	do_cleanup
+}
+
+modprobe netdevsim 2> /dev/null || true
+modprobe netconsole 2> /dev/null || true
+
+# Check for basic system dependency and exit if not found
+check_for_dependencies
+# Remove the namespace, interfaces and netconsole targets on exit
+trap cleanup EXIT
+# Create one namespace and two interfaces
+set_network
+
+for T in "${TARGETS[@]}"
+do
+	create_dynamic_target "extended" "${NETCONS_CONFIGFS}/${T}"
+done
+
+# /proc/consoles starts each line with the name and the index of a console
+NAMES=$(awk -v con="${CONSOLE}" 'index($1, con) == 1 { print $1 }' \
+	/proc/consoles)
+NR_CONSOLES=$(echo "${NAMES}" | grep -c . || true)
+NR_NAMES=$(echo "${NAMES}" | sort -u | grep -c . || true)
+
+if [ "${NR_CONSOLES}" -ne "${#TARGETS[@]}" ]
+then
+	echo "FAIL: found ${NR_CONSOLES} consoles called ${CONSOLE}<index>, not ${#TARGETS[@]}" >&2
+	exit "${ksft_fail}"
+fi
+
+if [ "${NR_NAMES}" -ne "${NR_CONSOLES}" ]
+then
+	echo "FAIL: targets ${TARGETS[*]} share a console name in /proc/consoles:" >&2
+	echo "${NAMES}" >&2
+	exit "${ksft_fail}"
+fi
+
+exit "${ksft_pass}"
-- 
2.56.1

