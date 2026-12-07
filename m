Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617527;
	b=PQbNZg1F8HftcL+zV1SeGoNS3Of05EGpQ85fzeEnaWFzW2tbm/FRCzMxIBoDPC5zF0xL
	 PF8rCa63YG3Ad4HjN3wuK6mD8BsKv/mL+aRt53CFCWtmYgzPlIQKM7MQAWSqJ2/nMX8/L
	 qTQP6BccnpUhASIORcE9TJ99W8bbw+qqhjqOYqLnsA8NWY4lEClv9EvdZFiYvLjZDm21g
	 KeEb0qyWZYUEdtvizyVdTYcIa7jb2qOBb5ZSlzLOTLZJ5Hb6t42XGwaPGKRZ8hSFpUhbZ
	 S+Vih9Z31lLb9ejQFp0HPDY1v1Jjwznf8uk8zN2OAgm89qgmmxTyp2B0ziMiHrjfoTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
	b=Jo+RmQ5KSEg50SiYNoPT1pVEHtzqwNjuNOprso8bhJ+o+14uVUfK33X+Bful8otT1Poz
	 d43rV2WyPC1jK0pn7K5RdC0q8mk0TgKd6kMcwyW3sovqL/RLjIkk+BpCk4qmm1sDk94rO
	 FQP5rvacKdQnRmNK3SV0tilu6xejBmoPNnptmJeVxCeJ8wvn3dO1Q2cH9vir5088S7OSa
	 qNDWifp0uIlA8mY7ADZD+36tLr49MirTI+BEpDvN9B5KNYVG8mnjTeVeFIYscYAQEWP2h
	 0Kpx/W5/XU5ncxZSI2TX696vRGH7Vpnjoo8uiD1HNEeL4uoy3fboeIAnx8t2ujSNhhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iPHPtIey;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC13606A33B
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC13606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iPHPtIey
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da69e7c31so2878465d50.3
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617525; x=1797222325; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
        b=iPHPtIeyxiF+sLsF647+6CbL37fqsmHcBkUo8MDlOdWduJPBx8xKM2OeG+CBK1Z0tr
         J3ekGIcHIOjkBq9Z9l/f65PUn2nm2cbBq74Nw04zdpom0QOha30mxam4ytEgmNJP/hI6
         X0+xOsppiWIMzbuPqAmRJe79Qar8jg78zwIz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617525; x=1797222325;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
        b=CGw+HUPJ4/iw1vZoLOAMhGT5wXmo/FJ7RRRHwUywlysvxPjI6xK0pAz4TUfS4BgMtO
         og8xubFjVN6RcCwRdkpwB153XFds90IOqafNtzwccFv4yahOHdatccj2BmCWNC0OSj/Z
         Cxxrar+sWrQnKawWtyL6dCSOZUh/eetIN8Vl97yFcOB/HlvJEI8cfg0zzAW6xJgGo4k5
         szwRPEXVA9VzrgjUp4t/8efcGXjt9H6isheWRxpbq9YlQBOe2khRrnhayXSnEl3bpbhp
         r2m5xARRgiFwL7PJDK4s7M68zkFmsg9AUQ19Xflyl2IKIF+G16DkrWB9De3tlrD7nICK
         Qeow==
X-Forwarded-Encrypted: i=1; AL+hErFifX6XMveo624OwBRzp+6oK2idJpMaPw/uEFfBu6kN+ApzncMRz2qS1AyI8eFsk9KxT5MF8Y4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEbLYy0uDuPSwIISho2n48RO31THZtyTBrWL0YfVl3yldPeQQV6
	RSKAAbhJ94mF8gU0pIaWBU++Q8jikqsXkvTWNKIMOOihwdJmW2F8cXEFhvfuKjmaNvk=
X-Gm-Gg: AZFdTZcY8hGf+0NNmVJaNYcr2BFLuPFu0NmVNcVNpdEFFszk1VdIdDY/Q2hjI9bgqWo
	RLrGF5pFB4TJbGNijds6wAgdHOVTvreHXIDQ/dIENq6hno9o5DniVEsbkLqTW2wpdWj4sAoxZit
	lPv5oQ4N99bCUU6OK3+i2FlGFS/3eceB7U5BkEWZlpyBjIGOsIGNJAuNL3B2X2cnpIHnLxOkI5h
	D8QDQ6n+Pa9DQq+6zpNh45o2SOdd5U5F8LzQW1dCic2ZvWYUp3hnwZBTIEMQlHNfVgjuCu1Fgsa
	K7PugYBXcqWE/mWEtc3bF+R9OM3rU7uFQHExPfLS+6UId0JiPmzYxPV+w7ut2glmzLlxAKMkoGx
	JPe5Izcmb/qDjUoQ+qaRrfTjjdaYY12APliFoU5rRraifCvukREDK4MZyaGwXTwA/eSByhMuZlk
	wac2c1jzl5+EjXvHYynmR3LPC/oQo8TtnMW+Sjivp5rxsTBzVwQ/69toWJybvUIV8RxdXI+aZOl
	q57j1wXt7hg7I0iZILjyr5rl5HpKsH09vslZPPb5+bCjTNDsSL3MQtUJ4suQ28StKtEgdZoR2J9
	CyPdj4EtzBnNWW8ImqPgtdmWscXenEuUsSzpZZjtHmogrgsGBPEV+rOEaCcBoLIXi+UJpnTtqSL
	njSW8moItmIk2loPCrE/LAcVSLb5z4Iq8Zu+U5fa/G+dy4dyd3Hbi8k+Qon0bhDY/43d1UEdqKb
	Yl3wzeIE3nCMFAKzTyZjbBXYTXXFjr4PVsE7cdPBrZnlRT0rZ/pxvcKu6Z3qxjs59CGdROMDlYg
	mvgjxBMRqpApn1RqhsV3RE=
X-Received: by 2002:a05:690e:b89:b0:67d:b898:4b27 with SMTP id 956f58d0204a3-67f6a41b323mr4429141d50.9.1796617525227;
        Sun, 06 Dec 2026 20:25:25 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm4057672d50.3.2026.12.06.20.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:23 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:21 -0800
Message-ID: <f65bb05b09785bd7afcdd8106b40751271f40184.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 09/18] printk: Add ignore_per_console_loglevel module
 parameter
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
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

Once consoles can be given their own loglevels by the controls added
later in this series, there are scenarios where administrators need to
quickly disable them and revert to the global console_loglevel for all
consoles. This is useful for debugging message emission issues or when
needing to break glass in emergencies.

This commit introduces the ignore_per_console_loglevel parameter which
can be set via the kernel command line or at runtime through
/sys/module/printk/parameters/ignore_per_console_loglevel. When set,
per-console loglevels are bypassed and the global console_loglevel is
used for all consoles.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 kernel/printk/printk.c                          | 16 +++++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 1b2ae71def21..553bc9f476e0 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2307,6 +2307,13 @@ Kernel parameters
 			could change it dynamically, usually by
 			/sys/module/printk/parameters/ignore_loglevel.
 
+	ignore_per_console_loglevel [KNL,EARLY]
+			Ignore all per-console loglevel settings
+			and use only the global console_loglevel for all
+			consoles. This can also be set at runtime via
+			/sys/module/printk/parameters/ignore_per_console_loglevel.
+			See Documentation/admin-guide/per-console-loglevel.rst.
+
 	ignore_rlimit_data
 			Ignore RLIMIT_DATA setting for data mappings,
 			print warning at first misuse.  Can be changed via
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index df51a4fbf9c4..0fd263eeb860 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1285,6 +1285,20 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
+static bool __read_mostly ignore_per_console_loglevel;
+
+static int __init ignore_per_console_loglevel_setup(char *str)
+{
+	ignore_per_console_loglevel = true;
+	return 0;
+}
+
+early_param("ignore_per_console_loglevel", ignore_per_console_loglevel_setup);
+module_param(ignore_per_console_loglevel, bool, 0644);
+MODULE_PARM_DESC(
+	ignore_per_console_loglevel,
+	"ignore per-console loglevel setting (only respect global console loglevel)");
+
 /**
  * is_valid_per_console_loglevel - Check if a loglevel is valid for per-console
  *
@@ -1322,7 +1336,7 @@ console_effective_loglevel_source(int con_level)
 	if (ignore_loglevel)
 		return LLS_IGNORE_LOGLEVEL;
 
-	if (is_valid_per_console_loglevel(con_level))
+	if (!ignore_per_console_loglevel && is_valid_per_console_loglevel(con_level))
 		return LLS_LOCAL;
 
 	return LLS_GLOBAL;
-- 
2.56.1

