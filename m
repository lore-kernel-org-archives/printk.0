Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617501;
	b=fNkfmdws0cN+NJy+QMaN1kOckaEzwAHQyhlkih93f5cNhNdcQ2sBVE4A1bJC+GgmcjqW
	 H6cHG4QVt8eOgLnhFsAn+NoEc2Hves4pDuvDx5UBS+MoHmsH2XJEMnwu+iPWRCxO2AJWg
	 SRyr7qC8FCKmNP1NrXBmcm9r3GeMapK7ZWuBjXyQd3mnsENru8J2Xx60Y6wjb1fWIO2Jn
	 RvPNTPN6l/PpodLR/DxTrgYqfMoNHUgjHVJ28MBxevQbQUYBl4D0Z5rMSryxwL9PVxMqD
	 tzuWoc6O3GDOTq/p4+OcJlrrPxo7v276lSq7T8sI5XoqUszpJQSfnydidpzBjj0RTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=cRVLsaNHpmQXDjKT+54oWA15GtyGCZzuduSI32fQobc=;
	b=x0oPkSdFUcPyrL9KShjPByFCz+I6IlURmgoGhNVJs0QVjm2SOX2mBBtAFnHl5pUF/RUw
	 kWVOfAirtRjozpwEQdkD/TP1nZVtObRkow2nRgo8RIbfkL7+5Rf/Y/u7Dw5a2wNOm2BWL
	 SDjqlGzYyUi1sEjO9OhB1PaF8nu/w+ob4ncClSJ1AgeBhV30/aYC6Rct1PMt/Y1o2YTya
	 P3VX0bFq1E0R1+ScZlTOfSWLNbP8z+iqFvVQgKe49JPc71vQNNfWmokyoCsKObatrv5S9
	 AnMwjHVvHSSzVd2fAhg90MwbdeRV69TbqAGlXAm5r7r5Ih705vXEXZFolao22vZ2VFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jtGDrmYC;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B01606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jtGDrmYC
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b50788d48eso7516047b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617500; x=1797222300; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cRVLsaNHpmQXDjKT+54oWA15GtyGCZzuduSI32fQobc=;
        b=jtGDrmYCuB5hgck43bD1gmOA5DC26/BWr2WEIiABIfCHK/4PVQrbVzlU5vSrP+hL5h
         lZ2mMsEpbY+GvolqA1NxhXmKVhm+g/B+NhioAKtaUCWP5jOmPLYf5dBT9MOYcS4kHk3T
         uJdAEyWgvO0L+Vtl/9TOpnoTjfnkXio9vMhBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617500; x=1797222300;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cRVLsaNHpmQXDjKT+54oWA15GtyGCZzuduSI32fQobc=;
        b=UAAOjC7WU9kNha9T3oVsqx8XgOV6E+Hh/HFuVDDGB/KidmpmRQffcuDLHH4zSJIeUn
         B/gxJzXyWzWgbemztDFHM5E8PNHNmbIkfS189M426BrVBpfP6SWfNH55fI4g17ZFGPKV
         RdqWUMNHYlqMvb+xCcTumP/cMLBJxskQ0Bn4URK+/VFgOfgxpXysxKIsgf2sOo/Dvy8Q
         lLXQjV3tjVPZr9Ir+qihCNELp4/AFAaIYvc0LngsvJYh2gWUsPfryosnzQB/wWn8fUxL
         F2KBanazlzt+lJCDFHW2F5Bt1MU+Qn5biUE/DxGwDO+9aYohBIHIpRdhtKxftQ6hz5nq
         i5OA==
X-Forwarded-Encrypted: i=1; AL+hErEdlHTqTQOWF++7VU52f9vZ8xmYPX8Zu10qRdKyNGfZdtp3FYZ19CDTulb3TxS39/bUQILyxuY=@lists.linux.dev
X-Gm-Message-State: AB4q+uExbseHYcsIwH75+hUctGgXAoDE0GRcoAiuWvOtGohMh1UESGIW
	z9ZgPDEsahyfJSElO5TTH3IpjzYymJb2Vx2FR3JBybKJ15YdBMZL5TKMsHsrKr8x87A=
X-Gm-Gg: AZFdTZeBQ+J9MUNFc2k8dIh3nw9JNHTqZ7fQTpfNS8psYCJS8GjSq44MPxJP4QHUXRe
	KbV/dfH5nZuxWcBO2ksK6xgs9UTBwzxmw6jmrr/iWdlvMpkOdSWGSF/x2ZFYpGbZ7qRhhMv7/FV
	GSiG3E4qWlIb3spkiE93PUMAPJtrf//6t3aX3GAbs1hBnOt26KoDX3oawW0G8dyeGvKChLC8AoR
	Wpgb/jGm6bX51v6O0HeaJRwDLBf7la/e87JybFni6BU7avX3gFVQk78m/bv8oW+IyD6TysWrHpp
	AF3OWz3njG+MCBAjyUhQKdQqgSyR7q+P4DdBGAepPQpTDa9tcHuG0jnmzIVUGbTV6zZ9BWaPiUq
	m9X1BGt8JqWKXOte7sfQnRw2Qvyu8WF7LdXz5y3oG2M03ca6N9H27PvGX9QlR9vtp8ZlkvOT+Py
	wsy8e1WLXzjOQCewFr76qMiYBMEsqahYQqDHzzBx+uXDuCGE/7Hat1OwGjpVfFLAxleLlvj/1Kv
	BuSaYKVJTh6GfasoHjafo4O9nRIbBCPYzsKmzeRaHHXu1985az+nHlU1vGHM3tFAWWwqr0ShalS
	p6btiOuMO8HbriwbA9zTPhrqqY16f3CXdE+BwsOEhVntG9EJPsh0j5MC/ItY/HuEjKQ53xw9Qmr
	Y8R6UJ/OVVJf6oNOEp/yT8PFmfdARyOOhxnPoRQSIH4JkV0FJfi+82ld2qkNMRVTnzJjvNLwVce
	G4+WPG5r7GUZGTVLMLIYIlSHmXQ0Q7ExwWoMCP2TsFJC/tUKOsnOjP74zyQB1NAa1ewK5TGolaG
	P0CT/Ycqb+za9svGqZ/HZU=
X-Received: by 2002:a05:690c:450b:b0:8a9:e801:231c with SMTP id 00721157ae682-8b66063c54emr33391147b3.20.1796617500036;
        Sun, 06 Dec 2026 20:25:00 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d93133sm41381817b3.28.2026.12.06.20.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:24:59 -0800 (PST)
Date: Sun, 06 Dec 2026 20:24:56 -0800
Message-ID: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 00/18] printk: console: Per-console loglevels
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

Consoles can have vastly different latencies and throughputs. For
example, writing a message to the serial console can take on the order
of tens of milliseconds to get the UART to successfully write a message.
While this might be fine for a single, one-off message, this can cause
significant application-level stalls in situations where the kernel
writes large amounts of information to the console.

This means that while you might want to send at least INFO level
messages to (for example) netconsole, which is relatively fast, you may
only want to send at least WARN level messages to the serial console.
This permits debugging using the serial console in cases that netconsole
doesn't receive messages during particularly bad system issues, while
still keeping the noise low enough to avoid inducing latency in
userspace applications.

This series makes that possible by giving each console its own
loglevel, which can be set at boot with console=ttyS0,loglevel:3 or at
runtime in /sys/class/console/ttyS0/loglevel. Consoles without one keep
using the global loglevel, which now has its own sysctl in
kernel.console_loglevel, and kernel.printk is deprecated in favour of
it.

This is based on printk/for-next, without the preferred console cleanup
[0]. Patches 3, 5 and 14 conflict with it in __add_preferred_console()
and try_enable_preferred_console(), and I'll rebase them once the cleanup
is queued.

There are currently two other pending changes touching the same code.
Xuanqiang's fix for kernel.printk writes made while console logging is
off [1] changes the same do_syslog() cases as patches 8, 11 and 15 with
a lock of its own, and I'll rebase onto it if it goes in first. John's
sync mode series [2] has its own find_and_remove_console_option(), which
also takes options without a value, so patch 14 can switch to it.

Petr, John, there's one thing I'd like your view on. An oops or panic
only raises the global loglevel through console_verbose(), so a console
with a quiet loglevel of its own, such as 4, still filters most of an
oops, which is printed at the default message loglevel. This series only
documents that. Would you rather these paths also override per-console
loglevels, as sysrq output does? I'd prefer to do that as a follow-up.

Breno, the console names from 0d97bae9abbe ("netconsole: register one
console per target") can collide, and the second such target then gets
no directory in /sys/class/console/, so it has no loglevel file. That is
fixed on the netconsole side in [3].

v9:

- Rebase onto printk/for-next
- Drop "Fully resolve loglevel before deciding printk delay suppression"
  and "Optimise printk_delay() to avoid walking consoles under SRCU" (Petr)
- Drop "nbcon: Synchronise console unregistration against atomic
  flushers" (Petr)
- Drop "Constrain hardware-addressed console checks to name position",
  as b80fc54890d4 ("printk: Remove console options before decoding the
  name") now strips the options before the name is checked for a colon
- Split the bare /sys/class/console/ support into its own patch at the
  start of the series, so other per-console attributes can build on it
  (John, Breno). Breno may carry an abridged copy of it, and whichever
  lands first can be taken. Petr's Reviewed-by carries over from v8, where
  it was given on the combined patch.
- Only let the command line override the options of a console which was
  already added (Petr). Petr plans to send that change separately, so it
  can be dropped from this series when his lands.
- Strip loglevel from console= options in place instead of copying them
  first, because kstrdup() can't be used that early
- Also apply the console= loglevel to consoles which are matched by
  their match() callback
- Remove duplicate level == 0 check in loglevel_store() (Petr)
- Remove redundant console_clamp_loglevel() declaration (Petr)
- Port kernel.console_loglevel to the new sysctl converter API, so we no
  longer need to export anything from kernel/sysctl.c (Petr, Joel)
- Rename write to dir in the sysctl handlers (Petr)
- Warn on reads of kernel.printk as well as writes (Joel)
- Don't apply braille options to a console which is given again on the
  command line. Doing so left only the early console when console=brl,ttyS0
  followed console=ttyS0.
- Make the sysrq bypass apply per record, so that it also covers nbcon
  consoles which print after the sysrq handler returns. The global
  loglevel is now the minimum for this output on each console, where in v8
  these consoles all used the global loglevel. The patch is now "printk:
  Don't filter sysrq output below the global loglevel", and Petr's
  Reviewed-by is dropped from it, as the mechanism changed.
- Make a write to kernel.console_loglevel re-enable console logging as
  SYSLOG_ACTION_CONSOLE_LEVEL does, so that SYSLOG_ACTION_CONSOLE_ON no
  longer puts the saved loglevel back over it. The two now share
  syslog_set_console_loglevel(). Petr's tags on that patch are kept.
- Fix the remaining off-by-one and inverted loglevel examples in the admin
  guide (John)
- Use the netcons_<target name> console names from 0d97bae9abbe in the
  netconsole examples, and drop the boot-time netconsole example
- Rename "printk: Use effective loglevel for suppression and extended
  console state" to "printk: Pass the effective loglevel to
  printk_get_next_message()", since is_extended is unchanged
- Say in the printk_delay() changelogs that printk() and pr_*() are still
  delayed whatever the consoles print, because they pass LOGLEVEL_DEFAULT.
  That is left to the move of printk_delay() into the console flush paths
  (Petr).

v8:

- Fully resolve loglevel before printk_delay to aid LOGLEVEL_DEFAULT
- Prioritise user-specified console options over SPCR/DT
- Synchronise console unregistration against atomic flushers in nbcon
- Optimise printk_delay to avoid SRCU walk when no delay set
- Restored accidentally deleted comment in console_srcu_read_flags
- Removed extra put_device() in console unregistration
- Changed open coded console_srcu_read_lock usage to functions
- Removed redundant newcon->classdev = NULL initialisation
- Fixed off-by-one errors in loglevel examples in docs (4 vs >4)
- In docs clarified "messages won't appear" edge case
- In docs, rewrote performance impact section per Petr
- In docs, removed obsolete minimum_console_loglevel section
- Removed redundant newcon->level init in try_enable_preferred_console
- Split up commits some more where reasonable (with tags kept)
- Make SYSLOG_ACTION_CONSOLE_{ON,OFF} only restore IPCL when they did it
- Drop sysrq loglevel overrides, just use ignore_per_console_loglevel
- Set options to NULL if empty so drivers keep baud
- Copy console= option strings before stripping loglevel for mips/jazz
- Initialise consoles with LOGLEVEL_DEFAULT so sysfs never exposes 0
- Clamp sysrq loglevels

v7:

- Disallow writing -1 to the global console_loglevel sysctl
- Change printk_get_next_message() to take effective loglevel
- Update suppress_message_printing() to take effective loglevel
- Use CONSOLE_LOGLEVEL_MOTORMOUTH for devkmsg_read()
- Fix documentation per Petr's review comments
- Add console_srcu_read_loglevel() for lockless reading
- Rename per_console_loglevel_is_set() to has_per_console_loglevel()
- Refactor API to take int con_level for better lockdep checking
- Update callers to read con_level using console_srcu_read_loglevel()
- Remove hierarchy comment since it's obvious from the code
- Use LOGLEVEL_DEFAULT as base level instead of hardcoded -1
- Use pr_warn_once() in sysrq handling instead of manual warned variable
- Split sysrq handling into separate commit
- Update code/ABI documentation to change loglevel bounds from 0 to 1
- Remove 'enabled' attribute from sysfs interface
- Move #ifdefs out of sysfs.c
- Fix console_clamp_loglevel() to use documented bounds
- Initialise classdev and level in try_enable_default_console()
- Fix race condition, use console_list_lock() in console_setup_class()
- Remove NULL check before device_unregister()
- Add data_race() annotations to READ_ONCE/WRITE_ONCE for KCSAN
- Remove pr_warn() for unknown loglevel source
- Add error handling for kzalloc() failure
- Make console_class constant via class_register() per Greg
- Export do_proc_dointvec() and do_proc_dointvec_conv()
- Refactor to use @conv callback approach
- Rename printk_console_loglevel() to proc_dointvec_console_loglevel()
- Simplify level assignment to `newcon->level = c->level;` per Petr
- Add missing loglevel= parameter documentation
- Change printk_sysctl_deprecated to proc_dointvec_printk_deprecated
- Add missing kernel parameter documentation for ignore_loglevel
- Reject KERN_EMERG (0) consistently
- Add comprehensive usage examples to per-console-loglevel.rst
- Add troubleshooting section with common issues and solutions
- Update ABI documentation with error conditions and permissions
- Document new struct console fields (level and classdev)
- Rename clamp_loglevel() to console_clamp_loglevel() for clarity
- Add kernel doc comments for internal API functions where it helps
- Initialise classdev in try_enable_default_console() explicitly
- Mark console devices with device_set_pm_not_required()
- Add syslog_lock around SYSLOG_ACTION_CONSOLE_{OFF,ON}

v6:

- Add .rst suffix to documentation in do_syslog
- Add loglevel table to per-console-loglevel.rst and serial-console.rst
- Add newlines between multiline bullets in per-console-loglevel.rst
- Make effective_loglevel doc more clear
- Remove ignore_per_console_loglevel doc, it's not shown in sysfs now
- Use READ_ONCE/WRITE_ONCE for con->level
- Ignore/restore per console loglevel in sysrq
- Add new fields to comment above struct console
- Remove now unused flags field on console_cmdline
- Remove WARN_ON_ONCE(!con) in effective loglevel checks
- Avoid underflow in find_and_remove_console_option if val_buf_size == 0
- Better error message on oversize in find_and_remove_loglevel_option
- Reject if clamped in find_and_remove_loglevel_option
- Clarify level setting logic in __add_preferred_console
- Move console emission check to printk_delay itself
- Use console_src_read_flags in enabled_show
- Infer if extended from con in printk_get_next_message, don't pass args
- Remove misleading comment about early consoles in console_init
- Use a goto in loglevel_store to avoid setting level in multiple places
- Mention only @flags and @level are valid in printk_get_next_message
- Use LOGLEVEL_DEBUG for max clamp in sysctls
- Update for class_create interface changes
- Move sysctl functionality out to sysfs.c
- Purge default_console_loglevel
- Update sysctl docs for kernel.printk deprecation

v5:

- Fix syntax in boot_delay

v4:

- Change base to Linus' master
- Use SRCU iterators for console walks
- Override per-console loglevels on magic sysrq
- Fix htmldocs
- Fix mistaken __user annotation in sysctl callbacks
- Consistently use indexed names (eg. ttyS0 instead of ttyS)
- Remove "The loglevel for a console can be set in many places" comment
- Remove CON_LOGLEVEL flag and infer based on >0
- Open code our dev_get_drvdata console stashing
- Split out console_effective_loglevel functions per Petr's suggestion
- Make boot_delay_msec/printk_delay check if it would be emitted
- Simplify warning on SYSLOG_ACTION_CONSOLE_LEVEL
- Save/restore ignore_per_console_loglevel on syslog console actions
- Unify min/max level checks across sysfs/proc/syslog
- Add find_and_remove_console_option to avoid affecting io/mmio options

v3:

- Update to work with John's kthread patches
- Remove force_console_loglevel, now we only have global and local levels
- Remove minimum_console_loglevel control and document how to change it
- The minimum loglevel is now only honoured on setting global/local level
- Add ignore_per_console_loglevel
- Return -EINVAL if trying to set below minimum console level
- Add parser for named console= options
- Fix docs around ignore_loglevel: it can be changed at runtime
- Fix ordering in "in order of authority" docs
- Remove duplicated default_console_loglevel doc
- Only warn once on syslog() use

v2:

- Dynamically allocate struct device*
- Document sysfs attributes in Documentation/ABI/
- Use sysfs_emit() instead of sprintf() in dev sysfs files
- Remove WARN_ON() for device_add/IS_ERR(console_class)
- Remove "soon" comment for kernel.printk
- Fix !CONFIG_PRINTK build
- Fix device_unregister() NULL dereference if called before class setup
- Add new documentation to MAINTAINERS

v8: https://lore.kernel.org/r/cover.1764272407.git.chris@chrisdown.name
v7: https://lore.kernel.org/r/cover.1763492585.git.chris@chrisdown.name
v6: https://lore.kernel.org/r/cover.1730133890.git.chris@chrisdown.name
v5: https://lore.kernel.org/r/cover.1682427812.git.chris@chrisdown.name
v4: https://lore.kernel.org/r/cover.1681994220.git.chris@chrisdown.name
v3: https://lore.kernel.org/r/cover.1658339046.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/YoeQLxhDeIk4VSmx@chrisdown.name
v1: https://lore.kernel.org/r/YoUBh5BSsURDO71Z@chrisdown.name

[0]: https://lore.kernel.org/r/20261111154816.71103-1-pmladek@suse.com
[1]: https://lore.kernel.org/r/20261127071548.333115-1-xuanqiang.luo@linux.dev
[2]: https://lore.kernel.org/r/20260710144609.194487-1-john.ogness@linutronix.de
[3]: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name

Chris Down (18):
  printk: console: Add a sysfs class device for each console
  printk: Avoid spuriously delaying messages not solicited by any
    console
  printk: Prioritise user-specified configuration over platform defaults
  printk: Pass the effective loglevel to printk_get_next_message()
  printk: console: Add per-console loglevel support to struct console
  printk: Introduce per-console loglevel support
  printk: Iterate registered consoles for delay suppression decisions
  printk: Add synchronisation for concurrent console state changes
  printk: Add ignore_per_console_loglevel module parameter
  printk: Don't filter sysrq output below the global loglevel
  printk: Toggle ignore_per_console_loglevel via syslog
  printk: console: Introduce sysfs interface for per-console loglevels
  printk: sysrq: Clamp console loglevel to valid range
  printk: Support setting initial console loglevel via console= on
    cmdline
  printk: Deconstruct kernel.printk into discrete sysctl controls
  printk: docs: Add comprehensive guidance for per-console loglevels
  printk: Deprecate the kernel.printk sysctl interface
  printk: Purge default_console_loglevel

 Documentation/ABI/testing/sysfs-class-console |  58 +++
 Documentation/admin-guide/index.rst           |   1 +
 .../admin-guide/kernel-parameters.txt         |  31 +-
 .../admin-guide/per-console-loglevel.rst      | 263 ++++++++++
 Documentation/admin-guide/serial-console.rst  |  37 +-
 Documentation/admin-guide/sysctl/kernel.rst   |  29 +-
 Documentation/core-api/printk-basics.rst      |  35 +-
 Documentation/networking/netconsole.rst       |  15 +
 MAINTAINERS                                   |   2 +
 drivers/tty/sysrq.c                           |   8 +-
 include/linux/console.h                       |  42 ++
 include/linux/printk.h                        |  12 +-
 kernel/printk/Makefile                        |   2 +-
 kernel/printk/console_cmdline.h               |   1 +
 kernel/printk/internal.h                      |  22 +-
 kernel/printk/nbcon.c                         |   4 +-
 kernel/printk/printk.c                        | 458 +++++++++++++++++-
 kernel/printk/printk_safe.c                   |  18 +
 kernel/printk/sysctl.c                        |  80 ++-
 kernel/printk/sysfs.c                         | 292 +++++++++++
 20 files changed, 1345 insertions(+), 65 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-console
 create mode 100644 Documentation/admin-guide/per-console-loglevel.rst
 create mode 100644 kernel/printk/sysfs.c


base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

