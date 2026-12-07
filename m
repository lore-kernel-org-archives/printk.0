Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617540;
	b=lKokHt+q868YTUtewtaXx7VUvFt7TyuXL0arPtFmytuhUviH0pudo/i2n1yo+nt1jZHn
	 rVqMVCLwi8veCWwZEU7zx3rImVLSy0yWbUVqsy1lNexZUV3jUTqe6zyjGn6YwnkStYLQr
	 h1vT3tsA3kDdBzTNufBz4ojV0AgnGWw7mWja3zsV+HF09VGSnI2OKBhTl0jPjyoc6iMKo
	 ipo6YsqKT2IgGZwMHS5iXbRwNB+NSwPCDvY0lDeFO+2lG6yXZHOwI943puIxc8whkco0x
	 LfTFP1CSVMQzAzZftNiawRo/aYi2D+pQ7JhJgXH6ZjRG/RvtVbeMYYbF90GXSODKuSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=4AUMqzE5c8srKc9/xJG8byiPQZiu5BNIaIU6Y8uFCSg=;
	b=PEs5jQPzGXNPIIccOQh+Ew7aGF/m/EeVHDNT1Bn4mqTlhUI7T4Eu/8Ho73I7c4kGL97u
	 EVFPfetrW3BJUtqtM+8KbJn2RTe1EqYcxkZ7d2GobtEuDCIeZOyAdAH+DvqbhMIti+bKT
	 Yz4usGk7/6umiHR4z4apyIvZ1ebjqpJ91NtWkWn+MWjDahDvNDJGTVaA69/9WHBM5FFww
	 qqFR9PHN55tAcmfP9Bq1T0meDEkIQ36fqzeBD0wUozTbo5SVMyO4In4ZtTqxxX4VAlk2R
	 UZljyMfOCxLiRuqZj/oTmTWDUxX5bn6+skpiqntwdlPpXz0NL0fmD4RiZJ/XPeWTvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KbvnFNjz;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31004606A6A6
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31004606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KbvnFNjz
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b343763c6eso4463997b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617539; x=1797222339; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4AUMqzE5c8srKc9/xJG8byiPQZiu5BNIaIU6Y8uFCSg=;
        b=KbvnFNjzpQViRjdlDMXlayhP958od/R7VIc0dSEe0+s6BEM5YORyUGoPV8zgXNLFvE
         L3zJVeWhTueQxOGscuLZy5nVI6rQLjg8DivbieHPbv0lp54nmS5QE0/gBmxJO7QZVC32
         ARJCmcgbVuYPoZZ1c0n1/wauB36K+/gojo0u0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617539; x=1797222339;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4AUMqzE5c8srKc9/xJG8byiPQZiu5BNIaIU6Y8uFCSg=;
        b=Hw5Q8an28TXT5v4v9INcJ9cvYqGLMWcrja7Dnz0GQxqSf3zKaF3zenGO36G/J0RRLv
         ZkLXQ8ZCbdukMqz1KbuECamiMPwizeT3HuKDAfmCu3SkY5NZM6F5CnIZ7Y5i2dia7DAx
         K6IoWQg5XwuMoDyWKDdEVMeYIUEVd7Ap7h2zaP54I9QP1uVh1W0nNpjzE6SLfaLNTa92
         QUDJjqcsHs3l97w6LkOsv4lgjO20uDxZCJmnGoMy9l8RH6bZgw+n/R5w3OC+/ay/zm2T
         J/fATscPvxvmNm0KwlNL5ydwMAweWu52rfn72p/ALvhF1YuyJynvCs8/L7/lLzwalb9r
         H/cQ==
X-Forwarded-Encrypted: i=1; AL+hErFKOO6HHU41QMPc9aiVI6sxXjLBhB6GPT7JGV8KppMtSE+rWUc0ri9V4EWfBmF28hsVNdWiFvE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLdPOjqSDZcTGwX8x863qzfe1hJGgQ8MQE5ubSf6HFlT11QLku
	U2bjMUVIuoYjEWniJEPL+LNGxKQrYQewIQcfCc3OOXZi1vkYRsYOeuRCWnmB/JiZIPc=
X-Gm-Gg: AZFdTZffuX7LBsvDLP0cLdo0WmLeAEoaJ9S0JnYQBUM6Gzwr4/YEJT2wHPSmDDejAfq
	KTRvekYZUP3spjczY0aLR8M5sc+NIgCvcOKURPaZoZTCFImCLBjurVivmjANBRrpdc6uIAR1ohK
	eKFphmJ1ICg7D5LodFDOhoBBveAAzbI2YXiACuObggI1jzY4PeBW7aDgENEAfGq7UYki9b507i5
	ZYEoZiEtDyI6D9O5Lu/ZLTAbokK0tcaPY2LwplFgY2QUBdCELLYd+ih9vpjvNIoC8ZfWpHn3j6g
	APg0LE1dzDFQ8CyOv8CrvwkGeRjPn9DU04qSFAwU8mjLnrGOqtmITQA7c5MPxGTfZyFeBM0tAKs
	/DzLxDp0lKuNGJJBQN9oA4luy4WdkF8LqwJNWagNUesbWKUDa17TLfOkuyArxKrb/fidAgqsLVU
	D6S/H0VyBDZ15fiJyPbuXY5QGAGPA8aXBlhIVWunqv9Cp6nskZtO08JBmVqrnU7Xr/xBArYrfJV
	LYzdr7dqy2K9zGvQJFd4SvnSx9yiCgFDCv4HfkmoxOumlDfiDBsvSyuNGshVdVw0kpvVWZX9c1d
	LZbkfiFYBIbLCB+mnzSx0FduOz8UkTxL5eQpJguUJsKY02rEEHTOkZtFW39vnPCRs7xZJT5mc8P
	ktGRmREy+rj1QXyAZbItyPnCrAeZj7xzi4xNOZUFD5ukAWcN7D5oUenx/f5rilfguwQPlEPJNlN
	v7vzZhPKrNWq2Xm6jh1aHdYsxgd9w3U+lNZDDC7KuMmxxXGXQLpyEtHogSc+dOvexodBm7RR5PX
	a6AD/T8G2FZVPHpdh1HP8219Aqrs3/93audlRBR6zuwtQ==
X-Received: by 2002:a05:690c:693:b0:8b3:7621:f695 with SMTP id 00721157ae682-8b660d9712fmr50823497b3.34.1796617539186;
        Sun, 06 Dec 2026 20:25:39 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm41013117b3.43.2026.12.06.20.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:38 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:36 -0800
Message-ID: <3a6cc772dcc5d5fbcc876849a54595c730c41571.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 16/18] printk: docs: Add comprehensive guidance for
 per-console loglevels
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

Add Documentation/admin-guide/per-console-loglevel.rst, the admin guide
for per-console loglevels, which the earlier patches in this series
already refer to. Besides the motivation, the tunables and the sysfs
attributes, it has:

- Examples section covering runtime configuration, effective loglevel
  checking, and boot-time configuration
- Common use case demonstrating high-performance netconsole with quiet
  serial console fallback
- Performance impact section explaining how per-console loglevels reduce
  latency by filtering messages before slow console writes
- Troubleshooting section for messages which don't appear on a console
  and for loglevels which can't be set
- Edge cases section documenting what happens when all consoles have
  low loglevels, on console unregistration and global loglevel changes,
  and for oops and sysrq output

The guidance interleaves advice about many parts of this patchset, so
let's have it in a distinct commit.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/index.rst           |   1 +
 .../admin-guide/per-console-loglevel.rst      | 254 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 3 files changed, 256 insertions(+)
 create mode 100644 Documentation/admin-guide/per-console-loglevel.rst

diff --git a/Documentation/admin-guide/index.rst b/Documentation/admin-guide/index.rst
index cd28dfe91b06..928d8c8ea90f 100644
--- a/Documentation/admin-guide/index.rst
+++ b/Documentation/admin-guide/index.rst
@@ -156,6 +156,7 @@ How to configure your hardware within your Linux system.
    media/index
    nvme-multipath
    parport
+   per-console-loglevel
    pnp
    rapidio
    rtc
diff --git a/Documentation/admin-guide/per-console-loglevel.rst b/Documentation/admin-guide/per-console-loglevel.rst
new file mode 100644
index 000000000000..03ed232c4661
--- /dev/null
+++ b/Documentation/admin-guide/per-console-loglevel.rst
@@ -0,0 +1,254 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _per_console_loglevel:
+
+Per-console loglevel support
+============================
+
+Motivation
+----------
+
+Consoles can have vastly different latencies and throughputs. For example,
+writing a message to the serial console can take on the order of tens of
+milliseconds to get the UART to successfully write a message. While this might
+be fine for a single, one-off message, this can cause significant
+application-level stalls in situations where the kernel writes large amounts of
+information to the console.
+
+This means that while you might want to send at least INFO level messages to
+(for example) netconsole, which is relatively fast, you may only want to send at
+least WARN level messages to the serial console. This permits debugging
+using the serial console in cases that netconsole doesn't receive messages
+during particularly bad system issues, while still keeping the noise low enough
+to avoid inducing latency in userspace applications.
+
+Loglevel
+--------
+
+Kernel loglevels are defined thus:
+
++---+--------------+-----------------------------------+
+| 0 | KERN_EMERG   | system is unusable                |
++---+--------------+-----------------------------------+
+| 1 | KERN_ALERT   | action must be taken immediately  |
++---+--------------+-----------------------------------+
+| 2 | KERN_CRIT    | critical conditions               |
++---+--------------+-----------------------------------+
+| 3 | KERN_ERR     | error conditions                  |
++---+--------------+-----------------------------------+
+| 4 | KERN_WARNING | warning conditions                |
++---+--------------+-----------------------------------+
+| 5 | KERN_NOTICE  | normal but significant condition  |
++---+--------------+-----------------------------------+
+| 6 | KERN_INFO    | informational                     |
++---+--------------+-----------------------------------+
+| 7 | KERN_DEBUG   | debug-level messages              |
++---+--------------+-----------------------------------+
+
+Tunables
+--------
+
+In order to allow tuning per-console loglevels, the following controls exist:
+
+Global
+~~~~~~
+
+The global loglevel is set by the ``kernel.console_loglevel`` sysctl, which can
+also be set as ``loglevel=`` on the kernel command line.
+
+The printk module also takes two parameters which modify this behaviour
+further:
+
+* ``ignore_loglevel`` on the kernel command line or set in printk parameters:
+  Emit all messages. All other controls are ignored if this is present.
+
+* ``ignore_per_console_loglevel`` on the kernel command line or set in printk
+  parameters: Ignore all per-console loglevels and use the global loglevel.
+
+The default value for ``kernel.console_loglevel`` comes from
+``CONFIG_CONSOLE_LOGLEVEL_DEFAULT``, or ``CONFIG_CONSOLE_LOGLEVEL_QUIET`` if
+``quiet`` is passed on the kernel command line.
+
+Console attributes
+~~~~~~~~~~~~~~~~~~
+
+Registered consoles are exposed at ``/sys/class/console``, where each console's
+directory has the same name as the console in ``/proc/consoles``. For example,
+if you are using ``ttyS0``, the console backing it can be viewed at
+``/sys/class/console/ttyS0/``. The following files are available:
+
+* ``effective_loglevel`` (r): The effective loglevel after considering all
+  loglevel authorities. For example, it shows the value of the console-specific
+  loglevel when a console-specific loglevel is defined, and shows the global
+  console loglevel value when the console-specific one is not defined.
+
+* ``effective_loglevel_source`` (r): The loglevel authority which resulted in
+  the effective loglevel being set. The following values can be present:
+
+    * ``local``: The console-specific loglevel is in effect.
+
+    * ``global``: The global loglevel (``kernel.console_loglevel``) is in
+      effect. Set a console-specific loglevel to override it.
+
+    * ``ignore_loglevel``: ``ignore_loglevel`` was specified on the kernel
+      command line or at ``/sys/module/printk/parameters/ignore_loglevel``.
+      Disable it to use level controls.
+
+* ``loglevel`` (rw): The local, console-specific loglevel for this console.
+  This will be in effect if no other global control overrides it. Look at
+  ``effective_loglevel`` and ``effective_loglevel_source`` to verify that.
+
+Examples
+--------
+
+Setting per-console loglevel at runtime
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Set serial console to only show warnings and above (level 5)::
+
+    echo 5 > /sys/class/console/ttyS0/loglevel
+
+Set a netconsole target called foo to show info and above (level 7)::
+
+    echo 7 > /sys/class/console/netcons_foo0/loglevel
+
+Reset a console to use the global loglevel::
+
+    echo -1 > /sys/class/console/ttyS0/loglevel
+
+Checking effective loglevel
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Check what loglevel is actually in effect for a console::
+
+    $ cat /sys/class/console/ttyS0/effective_loglevel
+    5
+    $ cat /sys/class/console/ttyS0/effective_loglevel_source
+    local
+
+If the source shows ``global``, the console is using the global loglevel.
+If it shows ``local``, the console is using its per-console loglevel.
+If it shows ``ignore_loglevel``, all loglevel controls are being ignored.
+
+Boot-time configuration
+~~~~~~~~~~~~~~~~~~~~~~~~
+
+Set different loglevels for different consoles at boot::
+
+    console=ttyS0,115200n8,loglevel:3 console=tty0,loglevel:5
+
+This sets the serial console (ttyS0) to level 3, so that it gets CRIT and
+above, and the VGA console (tty0) to level 5, so that it gets WARN and above.
+
+Common use case - high performance with serial fallback
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+A common configuration is to set netconsole to a verbose level for normal
+debugging, while keeping the serial console quiet to avoid performance impact,
+but still showing warnings and above::
+
+    # Netconsole gets INFO and above (verbose)
+    echo 7 > /sys/class/console/netcons_foo0/loglevel
+
+    # Serial console gets only WARN and above (quiet)
+    echo 5 > /sys/class/console/ttyS0/loglevel
+
+This allows you to see informational messages on the fast netconsole without
+the latency impact of writing them to the slow serial port.
+
+Performance Impact
+------------------
+
+Kernel messages used to be flushed to the consoles immediately even from a
+context where scheduling is not possible. This increases the chance of seeing
+the messages even when the system is in a bad state. But it might cause
+significant application-level stalls (e.g., during network debugging or block
+I/O tracing). Note that serial console writes can take tens of milliseconds per
+message.
+
+The console drivers are being converted to the nbcon API (the letter 'N'
+in /proc/consoles output). These drivers write the messages in dedicated
+kthreads when the system is working properly. This reduces the risk of stalls.
+But the messages are still flushed immediately when the system detects an
+emergency situation, for example an Oops, a stall, or a warning. Also the
+messages can get lost when the ring buffer is full and the console driver is
+far behind with flushing.
+
+For example, setting a serial console to 5, so that it gets WARN and above,
+while keeping netconsole at 7, so that it gets INFO and above, prevents NOTICE
+and INFO messages from being written to the slow serial port. It reduces the
+risk of application stalls or message loss during verbose logging periods.
+
+Troubleshooting
+---------------
+
+Messages not appearing on console despite setting loglevel
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+1. Check effective loglevel source::
+
+       cat /sys/class/console/<name>/effective_loglevel_source
+
+   If it shows ``ignore_loglevel``, you have the ``printk.ignore_loglevel``
+   kernel parameter set, which overrides all level controls. Remove it from
+   your kernel command line or set it to N in sysfs::
+
+       echo N > /sys/module/printk/parameters/ignore_loglevel
+
+2. Check if per-console loglevels are being ignored::
+
+       cat /sys/module/printk/parameters/ignore_per_console_loglevel
+
+   If it shows ``Y``, per-console settings are disabled. Set it to N::
+
+       echo N > /sys/module/printk/parameters/ignore_per_console_loglevel
+
+3. Verify the message priority is high enough::
+
+       cat /sys/class/console/<name>/effective_loglevel
+
+   Messages must have priority less than this value to appear. For example,
+   if effective_loglevel is 4, only messages with priority 0-3 (EMERG, ALERT,
+   CRIT, ERR) will be printed. If you want to see WARN messages (priority 4),
+   you need to increase the effective_loglevel to at least 5.
+
+Cannot set loglevel to 0
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Per-console loglevels cannot be set to 0 (KERN_EMERG). This is by design, as
+level 0 is reserved for the most critical system messages that should always
+go to all consoles. To use the global loglevel, set the per-console loglevel
+to -1::
+
+    echo -1 > /sys/class/console/<name>/loglevel
+
+Edge cases
+~~~~~~~~~~
+
+**Setting all consoles to low loglevels**: If you set all consoles to
+very low loglevels (e.g., 1 or 2), most messages won't appear on any
+console. They remain accessible to userspace via ``dmesg`` or ``syslogd``,
+but keep at least one console at a reasonable level for monitoring.
+
+**Console unregistration while sysfs file is open**: If a console is
+unregistered (e.g., module unloaded) while you have its sysfs files open,
+reads and writes on those files fail with ``ENODEV`` from then on. The
+console's directory is removed as well, so the files can only be opened
+again once the console is registered again.
+
+**Global loglevel changes**: If you change the global console_loglevel
+via sysctl, consoles set to -1 (use global) will immediately reflect the
+new level. Consoles with explicit per-console levels are unaffected.
+
+**Oops, panic and similar events**: These raise only the global loglevel.
+A console with its own loglevel keeps filtering against that level, so it
+can miss output that ``dmesg`` shows, such as parts of an oops. To see that
+output on a console, leave its loglevel unset (-1), or set it above the
+level the output is printed at.
+
+**SysRq output**: Messages stored while a magic SysRq handler runs, such as
+the task dump from ``sysrq-t``, are not filtered by a per-console loglevel
+below the global loglevel. A console with a quiet loglevel of its own still
+gets them, and a console with a higher loglevel uses that level for them.
+
+Chris Down <chris@chrisdown.name>, 30-November-2026
diff --git a/MAINTAINERS b/MAINTAINERS
index 724e4406c9aa..b8313c28dd86 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21968,6 +21968,7 @@ L:	printk@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git
 F:	Documentation/ABI/testing/sysfs-class-console
+F:	Documentation/admin-guide/per-console-loglevel.rst
 F:	Documentation/core-api/printk-basics.rst
 F:	include/linux/printk.h
 F:	kernel/printk/
-- 
2.56.1

