Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617535;
	b=DpUW4lklVP6B9EPJHVwLjZgwZy1yKe2MMxUE6BTt7O1F5ZCYDmhTFv11yK0VYkaFB77w
	 yqQwHt7C7pGU4hKQmIQ8kfvIW4pARhHYNRoK95RSp2g853+8L64EDIuOwcanFqiu6AX5A
	 6NbIJlZfWbVUUzzfsdoHZV/o43Se/V7OisrgdNpKxZMyoW5dU6nh7rOF0OOBCE6xYu9/7
	 bWxATg9RRGFj0ZuMAnu6OAdzWqf7nEE7wa9j59mgxa8hdwTxIVNWx4SgDG2fFiWaQEqwY
	 H7p/e8mPN9mNP/PVqD2OJI+hStiGAoWm4mpWoae3LfScexOqn/yr1WWPZkogigHUJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
	b=givo7zReLsN9ewAz0oAnJvpUBO5TnNzOnI3a/n6MCiYKizKEwjehXaHJjL8k5ZifYrGs
	 hoCgMPnUkUMAIvW8ip82IcIFEWrwWLaDqsGb6Rqn8bbh4B6HvnYNEJvrVFF8033VU5BCi
	 QkPirb+9mNswbdfw/AWrCSLbNXqpgi+17KPFgJ7zqV2nXjR9kcSFS3O3eZ750H4fgEovS
	 RX8VMUnKUUCxK9/t5JHhx4kZHUHxarzFpoH9rr3QS+o6fSy1rrWpoP2FsjLdhxI4VF3Qk
	 bBc/PWqvPpG+Mb6qJwZXesrJ6Z0Cgq7faPTraLrLRTJgiTrGC0VcAWsdj123CGsnBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=b7HOY47C;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A3C606A68E
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A3C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=b7HOY47C
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso2919461d50.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617533; x=1797222333; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
        b=b7HOY47Cc62xy5ylLuDHhJj5vYsUD+WUG4UyS4FDPK+wNKHp8zi5BzYu0lDsDdsxln
         SbHv3yychxHJNjXn06QglO4M7ETiqK3xmRRgkG1MUBlbt/nHX5bjETTscO0tMZk3Skjh
         46AVr3UWm9eCgvpTBqT3bsKlmSyjqpY8u906s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617533; x=1797222333;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
        b=f/IJEEVyLQcGW77ijyHE59h8+UkJ9J6Vw5XZXo4FZ53w9T4NohKaCEh3oR8s5eEvOl
         B3fFdevCIKjOory/jMC7bqxS/hljTI1G+UI+k+UIZ7Q3Pcxw7VdJsj2Z/Pk5+VH1CZe0
         SOFMRpOpE82P0PpVvlo/PcAjVADHlrDijo+F7APnta3cxXKvuNzcWYyHStbHP+Ib27Mp
         +i/+FRxl7irshcS3TMFKLAOXqL0x36QLbMmNxT3xV07h3uhydph0DnKP5CPXkjcYOO7j
         Qqi9cX1OdD8FVAIMvTLpiyeNSx9MTCfnZSGWQRvlR7WNhJaVOz3Z4qKTDlEyIkBzoWAQ
         S6OQ==
X-Forwarded-Encrypted: i=1; AL+hErGvKFUMOpes3arDnEhx7MSUWjli6xWwVgZ4sGXHmzfaKf0RETbWQDniaploudqHcbE/4sXtD5c=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsHDXTItTKqUJDtz6OwmxyWM7QhouOnITsh7YG1RCg0HAotFty
	N+ENoalM6sAv8rj+5cCq6eEZSvA/g2Dh9uDBtWoi0CngsqOHP4hZ5RSZ8kikJU/nOuY=
X-Gm-Gg: AZFdTZdDjaFvhjtIUx74p5vn0NjquEZCXk4G3wzC0B8Fpx+sUAMpf9pxlYq6RBztE3a
	F/xzGyzyyKxwlWF5LhHNuZXk8hVpNsqa0mhutYln9dVIbgilqpamPfG++FaVLDPYseZIC6rqZvG
	DUKdcBXg5JwB8T7RpRjHyR8e6DcySL5CKAW4EobjH509FjhlnQN3AAvrrARMhOcoZESkF1XQFri
	I27V/aWzzWRoxsSUo4mGaq3OzGa9skM9R46Cbx75JkhF2t57p7CX2/w5ezfk6Rz2IgJpFU9BIW8
	x/bStLQ+dDnovcStWzna2rig19DJpfVxJXrdDlHFGLk6+SdqVxh6DqXBMsNbbZDNh5nohLV/We4
	iBotiN0lrTggK0ALtrQYSfy13QldC3yoBSFD/b9ql0zd2q5k9K1oWU7HB/WsL01gNIn6YezEs5m
	00EgqYJZHcy6mFA9DofxVMm80UBduRlAQxTd048rJg7qXiepbE186YxCL+KzDKzKXq0eSSsJ8eP
	KI9CejKyrnceIIep5hBNKyPT8bzwIwzYlaaDNB2HhUA/tMylz+siMrrtg/l38af4myJdwtqoTWD
	B5qBf7AKxTnHAjkF8L5ZX1lVuQFW7KI7wwdjhsZ3PSVghvhzv914C65rJoKsw82962PkassRWBi
	3kUg5VAeQMusQoDunAeBKNH/ku+PzezL8r+ha/EdCa4PFeOhF9WT5B29J7+izA1W+dXHiqDY8S6
	hKn9fBv8CaG9/rxf8HnAI9dA7tbtD2J7nZaNIx+kXIF0qH5v0zEegwroNOObEuSYzA17q/InPIF
	WkvUuEsuoBfu15X3qDXURQ=
X-Received: by 2002:a05:690e:1918:b0:67d:b1bf:c427 with SMTP id 956f58d0204a3-67f6ec63cffmr3827152d50.35.1796617533584;
        Sun, 06 Dec 2026 20:25:33 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm4057779d50.3.2026.12.06.20.25.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:32 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:29 -0800
Message-ID: <541d0d5c4418c860bd3ad009c44bb536dedd509c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 13/18] printk: sysrq: Clamp console loglevel to valid range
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

The sysrq loglevel handler (keys 0-9) directly assigns the numeric key
value to console_loglevel without any validation. This creates an
inconsistency with other interfaces: the per-console sysfs loglevel
interface and the SYSLOG_ACTION_CONSOLE_LEVEL syslog command both clamp
or reject values outside the valid range.

Users may see a different in behaviour for sysrq 0. That sets
console_loglevel to 0, so not even KERN_EMERG messages reach the
console. With this patch sysrq 0 is clamped to 1, and KERN_EMERG still
prints.

Use console_clamp_loglevel() to clamp the requested loglevel to the
valid range [1, 8]. This makes sysrq consistent with syslog() and the
per-console sysfs file. The loglevel= boot parameter and kernel.printk
still accept any value.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/tty/sysrq.c      | 2 +-
 include/linux/printk.h   | 1 +
 kernel/printk/internal.h | 2 --
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index 2632617bc3af..2bfedaa755c1 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -101,7 +101,7 @@ __setup("sysrq_always_enabled", sysrq_always_enabled_setup);
 
 static void sysrq_handle_loglevel(u8 key)
 {
-	u8 loglevel = key - '0';
+	u8 loglevel = console_clamp_loglevel(key - '0');
 
 	console_loglevel = CONSOLE_LOGLEVEL_DEFAULT;
 	pr_info("Loglevel set to %u\n", loglevel);
diff --git a/include/linux/printk.h b/include/linux/printk.h
index d345d3a34acf..7a84815974e8 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -65,6 +65,7 @@ static inline const char *printk_skip_headers(const char *buffer)
 int match_devname_and_update_preferred_console(const char *match,
 					       const char *name,
 					       const short idx);
+int console_clamp_loglevel(int level);
 
 extern int console_printk[];
 
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 0828aa67c604..aa840e2521c0 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -20,8 +20,6 @@ enum loglevel_source {
 	LLS_IGNORE_LOGLEVEL,
 };
 
-int console_clamp_loglevel(int level);
-
 enum loglevel_source
 console_effective_loglevel_source(int con_level);
 int console_effective_loglevel(int con_level);
-- 
2.56.1

