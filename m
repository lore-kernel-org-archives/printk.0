Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363871;
	b=1bJojF5KvW00lM8qE3QInhPpmi1WYAN32GWB8osCq/OEHRLz1HP4gVzL4SoTt4X+A0wy
	 JMAKBbHTvZiPrOBSYe3pDkrYaSNKn11n042JMx+srdpeAHSSoL+vX3yHsMqbKVfL22CU/
	 ba5TTQbEqTLh9fP0m3Kvzf7plwpfABIYRaB7rjm7tGGp3W6fHBWHIb4bHxjgl9F/3vdqg
	 JCJHsnfw2DyaTWSCjeOnohVR+QbapPLa8fwUh0ZoQMnNomZYpA7UsGX1u2QESyglTbk5h
	 mJLmGIkwuM/I8JUKoPdJ+h2YCNcE6+9BYZ59TWc4M6LbLAU00FTjkrEe/Twcjj7dtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
	b=q848DybYs+YMczFyLQ/5KINiMAf1TL5+cipBfA6VXoFhZhfPj5ZijafKoVp5I1U941la
	 1pOk8eQRhUCeTzbAdLWIEhRz46OaaNfpBH9YykG4sPVCTEYPklpkbDrA/n07SRd8YoQp2
	 IhVAH2dTJpECwVXi35ZUzhvZn91/Jg5yuyh8IF8ozf2+Qp7IJR7thEbwITJsNM0K5SdHu
	 NlcRwzhNAS1nn4P7+0nBNV6cjr06E3EW/XxV+7qsTlu8Hr35oXdhlWFTJlyMiAlJV/o1C
	 vvnmgGXGt6uqmtQE5sBAws6XKlEuJx1yUDPf2j07Lk1kaizpXyr7tZ5K18IE6Amx4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XFL9UpAX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E247460A261A
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E247460A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XFL9UpAX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so9444195e9.2
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363869; x=1797968669; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=XFL9UpAXSrHpyT/B+wGu+97htuAHxKFffEVyyErsJz/bJ7Gk/UiCnEVx7hokBG8lHG
         TT3odyZ1OLkjIYactTl1fcojNK8+fs8w9WUxQUzKWLuKpcFYiQRamL+XPwxQPgbMv8/5
         JC14+RZEoV8+ddLAUkkD0IgBWqyJY+8YNKMuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363869; x=1797968669;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=M+mCTQMZuyFrtsTOAlUkeJZ2R5aX8v305JO/dYpNC+usMGIAzvkVjYqA3f3z67Dh9D
         qCtMfyZnTqSmkizGQRpaOvqCOjA6kHYKpt2Rh/G2cOKnRQsLEETk4QZRaxIGWuU3PxGq
         8ZlcAhHnIzSY14PRrvLok2k/lOozgJmXvkNfAbNgWjkXuzQhSKm/J5JD+j9tfRw39QNv
         nqRfoLROQP+b+bpTt5kTbRbnDbynjWzr7tQRYaH51P9bpd/+onzI2uEmT/umcfEdnxeP
         PbIZgvOOjrxtWHQI391Bbtuty4xTAwNCNHPruxZCGH2ei5+7ltzmd8tmuWfhnP0DOnSa
         4TWw==
X-Forwarded-Encrypted: i=1; AL+hErEpBdigllfATXvk87if5/0Q4MvYmN6XTYGSCSKZUrqVpSPQ8DnWQMeGObqfsoTGEOt6UJiwGvc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFXmxEx1zf/hU0AxFYsHwpeA2s/PCxfOpw1HuAC+wxUmeoHm3/5
	URKnVZVExdf5+8b5eB2YAryU3xbF1QfZlv+s6wKJ3ovOyBJE00peNQUlMRZwkWe/ZgE=
X-Gm-Gg: AZFdTZeXw8D6NZq6hkCIfdKekObYigWqnUZKx8sTJFV8az98q5cWF0t+YExLHxQktRq
	JtSXI+HVCWmvdhkonGGVMf2VwH4w6UF1QK4lt6gHLl08nGiTSnFEszczpnbmQ72UpJqE4f1PISd
	ykrIjXsqp8YUJCpNkgrjaeXlB5pzWqxBQGPQy2z4KZNfBS1LESoAkXdCgc5xVwSHym+ZfTB+93K
	JRMKFznXI18ewBOXv0VejuODRCLDdN2GNoMRdme9+bzIaj+HuRPBkXrL0UL1vK+7TxZypk0NmQ9
	NB7qad5iGMCEn5iE24pLbLyLQYAOVCfRVMYL9FJ2GsmoChZ9tCZ1fpUegQvIHN/M3MLo7W8Nbm3
	3DUvftoZXzS3RuzMginrV4gnjuw13gJ1n1NkJmsvIarWeJj0hmHeZZSdr7QaSFLHvzHeVrpUHrm
	KiJObJxo7EpEnoCnXhh7Hed41hhosx+77zYVXxFOo/2MyYQcaDvwc0H1V4OX81sfr8yjuUFtKC4
	92IqmWNl82ivrIXTSPTGJxCG+0xYz/+YMp9yDAHNkTc4hgcO4GmLMftZX0HnRoWSNbBvMsDpvVm
	2I7X6g8iOFzyLannGIuNgI8AcCvFddfz+5Gwe8vekiFtyMt411iAazh66ntA5hndG9QRt7dv5GT
	bpJ3jA5022EAPY3CIsXfPZSS2S3HuPyT65SL4nN2lmoWLMKIaV3v1qxLzpic4DBT50OrF+JrcyQ
	Mf9Bm8kGURYrNuIn2PC2VQzFQooZvKKUuVCuhw8t7ev1/6b7RdTDSZTY2SJsdcVWDgvYAdAF5LV
	jsXowPT/jfCGgIN0UTknXWiqfTgAmRt3fqxGabZwaJr
X-Received: by 2002:a05:600c:8b5c:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd92d0cd6bmr4815735e9.7.1797363869253;
        Tue, 15 Dec 2026 11:44:29 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm511358f8f.28.2026.12.15.11.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:28 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:26 +0000
Message-ID: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 4/4] selftests: netconsole: check that targets get
 distinct console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

Add a test which enables two targets whose names start with the same
seven characters, reads the console_name of each and checks that
/proc/consoles lists that console exactly once.

It fails with the first patch of this series reverted, when the
console is still called netcons_<target name>:

    # ./netcons_console_name.sh
    FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B_alpha 2 times

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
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
index 000000000000..ce6bff4d5461
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+PREFIX=$(mktemp -u XXXXXXX)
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
+for T in "${TARGETS[@]}"
+do
+	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")
+	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
+
+	if [ "${NR_CONSOLES}" -ne 1 ]
+	then
+		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
+			"${NR_CONSOLES} times" >&2
+		exit "${ksft_fail}"
+	fi
+done
+
+exit "${EXIT_STATUS}"
-- 
2.56.1

