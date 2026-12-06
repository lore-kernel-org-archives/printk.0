Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595462;
	b=yKxy1hOG3Sw/tCsseksxIfdA8wL44KBIZWNUGJD/zzNMGD7/6oG/10/uzEIFb/5YY5yy
	 Xv2hL9QNpKNQ4xL2fBA19YI84EEozXCg4w8YRUo1HaCWFfLgW7F5RE05a5gBSyb2IZaXO
	 bchxPSgYJJl1M9DLczSC5YD9eXe1SmTFBXHYxXQ/t2hDlckRjgO19NWYH0xdw3oPDenuk
	 tjhG4NCaStBElbRuIeD0/yX8z/RYd58dxiK15qfojf1mGFDkXDSdjRZiCDq3A9VCqynYF
	 J8UxXI3S1LR5UtjuHSbzE1XGpG3WnYFoiRPsrpuII4TnjJULhbbCrccm4WqUg9CCRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
	b=hlq7a0rxnR1Pmvqw9r8Jc7WjpYYQRnCJsHMFWrCf51BuC/8iGRZFT05mF08gD/4RPYq5
	 IINaGgKG8pX48kqAQBTrcNj4LtirhMR1dK4X6BSCGXQW21Q6Iot1UwJc2J1fRYkyEzx/N
	 BFnG9Fi3i83VgDd+1/jDS2BX5YcMXi2ZC2pE1qjij/DE5SsGSXMYQZ7txnv4paklrZoGW
	 wYkB+e1EdmBYvDyffOQ05gvpyasNxrOOUFcvfFSbgpu/PAGKH5L2gXHLhzes/6qQaXl/3
	 FIYAZH3aDTgg2QAeiGab/jf+YupUY2gAFMY5bXBmIutbmaFtgpA9It472cumpVX9QiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UTMI77Tu;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04868606A681
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 22:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04868606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UTMI77Tu
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b10d24345dso21395967b3.3
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 14:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595461; x=1797200261; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=UTMI77Tuztg1OSz4y7bcwlG+HkZbA76nvnirbZP56Vr3tgBYLbYiqbvDa5JfTD5MuE
         HChSkfGh4XznBmpB3jK94TFX1HeVPyeWiZazbNAC5cgNqvO2zqUhhpTLPW4OM/sMx/vM
         p1dCHwV+HVfrPt6XZ2rPFt0y6SoF659/Kq0cw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595461; x=1797200261;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L16YMyPRYX9sbsVYPrbJgB9DzHpnOvSQ9jU9Af8dk+g=;
        b=HvarFQ/VYAXkA2onO+hU/8grZevHg/h0aNJmta51ox+EXAUi3gyInmmeGzvIVAFzGD
         UHp3tRJjPeDjeqx4wU6Ox3GSrqajTiEb9JSR91Ld5Yq7hTidjWo53qMDyEtI/TZqQJJC
         JhlC+cpUijLxyhLNaaPne+hhDNwlhh9C4Cx715BQ/pjVfsR4at1tI9/gM8fbZn55HVdO
         fwhpMJE5A4gUuH90+kenPlHp9feMxeimTpdsw1lk6vL3OETYSQKRYOvortMq7dRaAv8U
         NZQ+Uh4Ioj14z0xZTXJdL6eu2KlXHl9eTo516/wXSUKdJ3UX9bhkd7f2nTUf/gO2ctZN
         WuJg==
X-Forwarded-Encrypted: i=1; AL+hErHnNhlpNS352r/CXZgPgftbHRwlY/oJHovZjPUC/QHSWQy91L9Mxt80XV5A+vXv1K0T8G0acyk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHc3a072tIfRc+JnxKKIRF5nbjxF8mvVB/NZNhoooVNjU0wwebc
	/dWPSmqWVlr4pq/6/CX+1JiHo8D6bNdu3EsSD+wG+ICMwkvFknmEGC5Sk/Eo4Lka80o=
X-Gm-Gg: AZFdTZdBB9Kfwv2s4tgI/I5MxFeStkIHDCoWQZoXlVgUl0Rwc1ZqtVL0cGMhfJfxcDf
	FQ9WV15Bb2mmWSRETNgakmyqAA2yl4usgJ5qR+k2j+TI+DdGeungshq/RTYM9AYVty6kCX4Kb4B
	ZjIaunAvkYE6XO5jT5hRl8egflqqBsAyjhlwoOmR/vXD5gJTZLaDNUxrxH+N0aSwobdzYtpivye
	0zxr3t16aBe5TfhBwGEnEwQlDgLIcMBxzkbDIdnaXADLCAxA7eqf5zUfzVrOL5MmjtwOI4dGoGf
	Ygq5qEkeIkeLYcF1pSoNsx7QH5gbamJ3PpylXIO3Es7erb35mGCRRG+UBturcqzlAv1AW01Swr3
	DdxWsiZR/Vb3BuKAuyNSGIEXsLIfm0X5mBIt5dXNH5eylkaM7AjkFAkDwSGVqZMPYVfnJVi7708
	AmrEb73SYEMk6uUYUt8xvIBZF+KShgZ7PxoSn8aTeXSt6mOC2kiGQOdcIzG72aMemfL+7PhI72V
	pUT5PpLqf+Sh5OsMEyYf52g4hI9GZHr9j5T+gAuRjlHiTTloeyIR36ZyqvfZQCf6YOOde4beYcG
	DdiYCCIJlHlW6Dw2yXgKbzvWqtTVad2OCqWV4ZcotgFvAb6+MfuFJyyewLLgyqvXCUrdTRnaBW8
	W5Yo6g3rO+RTcicJNhmvJPhz8/WTAuU1OqwX3ky0D5LJqZMYiZFlIXcpfpsdWjwbQGsfUOys63R
	O18CHi2T1Z9YqcMzFHPhqNzq47aRzKKyS8z47/NEm/2tcxtSRTq26y7NQY6qVANqhUMBECmCdIn
	vt/jSusGIclGjmFnl6V6EW9
X-Received: by 2002:a05:690c:60c6:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b660e0243cmr37841867b3.66.1796595461071;
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm37586217b3.2.2026.12.06.14.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:40 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:38 -0800
Message-ID: <aca9de370a5c969e04b17d89eea5e51dd0cae0ee.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests: netconsole: check that targets get distinct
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
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

