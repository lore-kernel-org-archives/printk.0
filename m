Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617504;
	b=0Yl6bOFJW7yoMwVarxMDj6vzoHgh5e4YX6k83jSfA75Vv4c3xgEg+lsuVqEbITbDXCN9
	 BX+qjuM7PXH2RBUXNi8lIecNz0OS3BKdwvuDLEVzOQlifXQ6aQOifeEmaZmQndMhFvQdS
	 IcbqTZmDEgM8Aq+tCox84Q1H04FE3ohXh6cbtN/V83+LmouP5Y5DHedAa1vGePHrtfTWP
	 Eq3tLFz0kzOgzBO4i3xDP60xqg+59OFplQzZ4i6RleC4A6IA7hnDh1rEY9K0cCpmu8wjG
	 9q/iaq4SsyMibr+FMgj7JkYpa5jR1TuSQGb5FxT/OXCtkgh2ERMopOSg40vFLNJOAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
	b=hBLMeNzAcfP3gDs79Bfu9G/4w905y2LsEfU6rbMCaL8m/gBSX7qNODXnxTVx8+b7wm1L
	 RAQpCB6NoAPYwI3EY1tw2BApfeoXOMJhTBQCR0I6vcEv+mVbICk9kDiCYxWOqA+30yx5i
	 U1YGp0wz9uD1KbO9XBjujjMg2z57hv9qzU5RHOvEtKOSsJFPHzGuRyZxqwmS6koF/7s8h
	 7RPdnpvLYEDpRh/jedL1feehHnmw1gggN75ckaotIq9ZJSjtY4mRrStQ0/AvvC6Xsvka+
	 5lQD1rVzX0/6HKuxr0vRWvcesbGyO458Gduk/lS6RhepqU3V/1qn6DvypFOtjlAt/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=agwbBA1j;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2362606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2362606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=agwbBA1j
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a51292ce3so719693d50.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617503; x=1797222303; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
        b=agwbBA1jri1QZbsNd2qF/9492wsd5kdxUj41fGfipYbDVv4lTe+DyZQSd3NWXtejd0
         ujetiupDd3jEtdzYfroVXYP1ieRgbaKCysoXi/FmsFE8LyV8GPAIRthL/F/Vq6C52cH2
         RiDyya+tciB60rSuYSsayztt7l/gtVGLmG8To=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617503; x=1797222303;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
        b=IfQ9pRwSwJzv8q4o0WY5ztG2gI9DaBub2IaqG8+8k+Nb9RPZLUqsrwlTDIXUW6OQzh
         uTjOa7ZbUgXsmwnKFO4OnZ7yWu4CqsKELmDPY/qOcIKQ2jm9GscE8sSFKdD2X/MI38g5
         vZZaMUADP2zrs4pIEfzwW1lOhzKGr6oHce9uJRHo2fwXupHawe4nYyC/G04GGJT193hV
         7pkYV9tFSeE0xhkmNjFd5cLJ2Dq9+vyfOUs87F5ZKATFPhdwwyTbsPAJRwchXLh4f83M
         MjYCykEJMyQ5GliyRXRABeFf1zbDr2AfgbvT9TD5BWudtR1ATR3XvP5shPec2YcVXAuO
         7vBA==
X-Forwarded-Encrypted: i=1; AL+hErEPXbC17G5z3IAripU0a3GVzi2VrGp3PfpqeLCL2Uxn4IOf+aHy0j63rkt+qbmBtvXXW5G7vxg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtx/ULdF76I3LVQXjP4v4IojmoWDvDHIS/A32rDc604s9jobSU
	IrbpKeAGvdRw8yQFZ+XfWbTfg0Ebxbq6eS4rTkvx8DuQXPn6GJ38XKiY0Ch7VAOIXao=
X-Gm-Gg: AZFdTZcwp3zhXanPeDpGJ5CJGVsLZ39UpOxsv6IOnhRu2tiaZf0UtbaM8DjzbklsDMt
	FRxGC2Bf0nEWQ1j/P2kKfevpL5t2Gw1rn3eNV4hn5TY2PcdktGtUQmjp4JjLdBP3e/FiFHzTOMC
	Sbm72kcuOXmRkp0N4c7bgRC+MgoxIBlCcL47rM/SR6Jy4d5bmxvyrfWj3D/RDaJQkjnMMp07n3u
	QejBlVlVIx9JqF/V7zf53R7lrtbATcXLhjgThOux2sGaytHrvnptMuLqtkfDOXWSusf0TeVnOuX
	O6M/2nTzrUe4J78J8s3f60HQBNL3W7vRxXvA+7T+8+mlgHs30dPXKb5LdPxR6URc0828yrM6ehZ
	WfgReobRbtLvCMPUTmqJdpQiaeF4PCBJcyQ78o3rT2/2UXMYwRWWLHCDdoSo6QIEFobWT+Sp5Iu
	LnxHaIQUNmHRdCkJtzIoOpthJdIYJA7/18cRKq0RfrAudnaQLvecMzH/RvNcTQKXuHSN1csHUby
	z4g6dGird+4ZaQ4vGjYu6oomglikQyZXfQqX/yKky698GH5NA5gO8AZsO/hos8W4n0Ixln0uMm9
	u+z2MLo6RWdLqZGWBbNvs6W5Qz/5hFwxJW7VNmV2x0fyifaU1cg/DUlOuG9V7XsWYyvnMtDWbTy
	wHN7yriz+CZSPar4P0PJWuqdoYTb1U9WX5XAbgMao6DzKF5y4K3x6y5HwOjWdhnRxu46J8mmzbu
	5IGje2Or8xbvQE4aEzZA+Etz5Vg8cewqphG7hQE4RnlcYMMvue0KTMVzd+M2pz/shH0ekF5mnBD
	tMI/n3vYQFQqtsqaBogMNJkbVIvq0dTAv8uFC7Gsqyt
X-Received: by 2002:a05:690e:1487:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-67f6a39a895mr4686120d50.6.1796617502883;
        Sun, 06 Dec 2026 20:25:02 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4030444d50.2.2026.12.06.20.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:01 -0800 (PST)
Date: Sun, 06 Dec 2026 20:24:58 -0800
Message-ID: <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 01/18] printk: console: Add a sysfs class device for each
 console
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

There is currently nowhere in sysfs to put attributes that belong to a
single console. The per-console loglevels later in this series need
somewhere like that, and so do other per-console controls that have
been proposed since, like replaying the log on a single console [0].

So, let's add a console class, and register a device in it for each
console at /sys/class/console/<name><index>/. There are no attributes
of our own in there yet, because those come with the patches that need
them.

In terms of technical implementation, we embed a device pointer in the
console struct, and register each console using it so we can expose
attributes in sysfs. Consoles which are registered before the class
exists get their device from printk_late_init().

console_list_lock is what makes that hand-off safe. register_console()
adds the console to the list and then tests console_class_registered
while it still holds the lock, and console_setup_class() sets the flag
and walks the list under the same lock. A console is thus either on the
list when it is walked, or it sees the flag set, so it gets exactly one
device. If the flag were set outside the lock, a console could be
missed, or get a device from both paths and trip WARN_ON(con->classdev).

The lifecycle of this classdev looks like this on registration:

    register_console(con)/printk_late_init()
      console_register_device(con)
        device_initialize(con->classdev) # kref_init: refcount = 1
        device_add(con->classdev)
          get_device(con->classdev)      # temporary: refcount++ (to 2)
          ...
          put_device(con->classdev)      # drop temporary refcount-- (to 1)

At steady state the class device holds a single persistent reference.

Unregistration:

    unregister_console_locked(con)
      struct device *dev = console->classdev;
      console->classdev = NULL;
      device_unregister(dev)
        device_del(dev)
          device_remove_class_symlinks(dev)
          device_remove_file(dev, &dev_attr_uevent)
            sysfs_remove_file_ns()
              kernfs_remove_by_name_ns()
                __kernfs_remove()
                  kernfs_drain() # waits for running show()/store()
          device_remove_attrs(dev) # same for the class's attributes
          ...
          kobject_del(&dev->kobj) # removes the directory from sysfs
        put_device(dev)           # final kref_put: refcount-- (1 -> 0)
          kobject_release()
            kobject_cleanup()
              device_release()
                console_classdev_release(dev)
                  kfree(dev)

kernfs_drain() waits for show() and store() calls which are already
running, and not for open files to be closed. So once
device_unregister() returns, none of the device's attribute callbacks is
running and none can start, while an open file doesn't hold up
unregister_console().

No attribute callback added to this class may ever take
console_list_lock, because unregister_console_locked() calls
device_unregister() with that lock held and waits there for running
callbacks, so one which took the lock would deadlock.

Link: https://lore.kernel.org/r/87fqxskdpl.fsf@jogness.linutronix.de [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-console |   6 +
 MAINTAINERS                                   |   1 +
 include/linux/console.h                       |   5 +
 kernel/printk/Makefile                        |   2 +-
 kernel/printk/internal.h                      |   6 +
 kernel/printk/printk.c                        |  11 ++
 kernel/printk/sysfs.c                         | 124 ++++++++++++++++++
 7 files changed, 154 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-console
 create mode 100644 kernel/printk/sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-class-console b/Documentation/ABI/testing/sysfs-class-console
new file mode 100644
index 000000000000..81595a2152dd
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-console
@@ -0,0 +1,6 @@
+What:		/sys/class/console/
+Date:		November 2026
+Contact:	Chris Down <chris@chrisdown.name>
+Description:	Interface for viewing and setting per-console attributes. Each
+		registered console has a directory here, named after the
+		console and its index (for example, ttyS0).
diff --git a/MAINTAINERS b/MAINTAINERS
index 72372c52e804..724e4406c9aa 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21967,6 +21967,7 @@ R:	Sergey Senozhatsky <senozhatsky@chromium.org>
 L:	printk@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git
+F:	Documentation/ABI/testing/sysfs-class-console
 F:	Documentation/core-api/printk-basics.rst
 F:	include/linux/printk.h
 F:	kernel/printk/
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..20b431e66cdd 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -16,6 +16,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bits.h>
+#include <linux/device.h>
 #include <linux/irq_work.h>
 #include <linux/rculist.h>
 #include <linux/rcuwait.h>
@@ -325,6 +326,9 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @classdev:		sysfs class device for this console, used to expose
+ *			per-console controls in
+ *			/sys/class/console/<name><index>/
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +357,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	struct device		*classdev;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/Makefile b/kernel/printk/Makefile
index f8004ac3983d..19e4919a13a7 100644
--- a/kernel/printk/Makefile
+++ b/kernel/printk/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-y	= printk.o
-obj-$(CONFIG_PRINTK)	+= printk_safe.o nbcon.o
+obj-$(CONFIG_PRINTK)	+= sysfs.o printk_safe.o nbcon.o
 obj-$(CONFIG_A11Y_BRAILLE_CONSOLE)	+= braille.o
 obj-$(CONFIG_PRINTK_INDEX)	+= index.o
 
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe..183f237212e6 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -35,6 +35,9 @@ int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
 
 #ifdef CONFIG_PRINTK
 
+void console_register_device(struct console *new);
+void console_setup_class(void);
+
 #ifdef CONFIG_PRINTK_CALLER
 #define PRINTK_PREFIX_MAX	48
 #else
@@ -162,6 +165,9 @@ static inline bool nbcon_legacy_emit_next_record(struct console *con, bool *hand
 static inline void nbcon_kthread_wake(struct console *con) { }
 static inline void nbcon_kthreads_wake(void) { }
 
+static inline void console_register_device(struct console *new) { }
+static inline void console_setup_class(void) { }
+
 #endif /* CONFIG_PRINTK */
 
 extern bool have_boot_console;
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..284c1824db22 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -4209,6 +4209,7 @@ void register_console(struct console *newcon)
 	if (use_device_lock)
 		newcon->device_unlock(newcon, flags);
 
+	console_register_device(newcon);
 	console_sysfs_notify();
 
 	/*
@@ -4337,6 +4338,13 @@ static int unregister_console_locked(struct console *console)
 	if (console->flags & CON_NBCON)
 		nbcon_free(console);
 
+	if (console->classdev) {
+		struct device *dev = console->classdev;
+
+		console->classdev = NULL;
+		device_unregister(dev);
+	}
+
 	console_sysfs_notify();
 
 	if (console->exit)
@@ -4507,6 +4515,9 @@ static int __init printk_late_init(void)
 					console_cpu_notify, NULL);
 	WARN_ON(ret < 0);
 	printk_sysctl_init();
+
+	console_setup_class();
+
 	return 0;
 }
 late_initcall(printk_late_init);
diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
new file mode 100644
index 000000000000..f593b9eee830
--- /dev/null
+++ b/kernel/printk/sysfs.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/kernel.h>
+#include <linux/console.h>
+#include <linux/device.h>
+#include <linux/printk.h>
+#include <linux/slab.h>
+#include "internal.h"
+
+static const struct class console_class = {
+	.name = "console",
+};
+
+static bool console_class_registered;
+
+/**
+ * console_classdev_release - Release callback for console class devices
+ *
+ * @dev:	The device being released
+ *
+ * Called when the last reference to a console class device is dropped.
+ * Frees the memory allocated for the device structure.
+ */
+static void console_classdev_release(struct device *dev)
+{
+	kfree(dev);
+}
+
+/**
+ * console_register_device - Register a console's sysfs class device
+ *
+ * @con:	The console to register
+ *
+ * Creates a sysfs class device for the given console under /sys/class/console/.
+ * This enables userspace access to per-console attributes.
+ *
+ * If called before the console class is registered (during early boot),
+ * this function returns early and the device will be registered later
+ * by console_setup_class().
+ */
+void console_register_device(struct console *con)
+{
+	/*
+	 * We might be called from register_console() before the class is
+	 * registered. If that happens, we'll take care of it in
+	 * printk_late_init.
+	 */
+	if (!console_class_registered)
+		return;
+
+	if (WARN_ON(con->classdev))
+		return;
+
+	con->classdev = kzalloc_obj(*con->classdev);
+	if (!con->classdev)
+		return;
+
+	device_initialize(con->classdev);
+	con->classdev->release = console_classdev_release;
+	con->classdev->class = &console_class;
+	dev_set_drvdata(con->classdev, con);
+	if (dev_set_name(con->classdev, "%s%d", con->name, con->index)) {
+		put_device(con->classdev);
+		con->classdev = NULL;
+		return;
+	}
+
+	/*
+	 * This class device exists solely to expose attributes and does not
+	 * control physical power states. Power is managed by the
+	 * underlying hardware device. Disable PM entirely to prevent the
+	 * creation of confusing and unused power sysfs attributes.
+	 */
+	device_set_pm_not_required(con->classdev);
+
+	if (device_add(con->classdev)) {
+		put_device(con->classdev);
+		con->classdev = NULL;
+	}
+}
+
+/**
+ * console_setup_class - Initialize the console sysfs class
+ *
+ * Registers the console class with sysfs and creates class devices for all
+ * currently registered consoles. Called during late init after sysfs is
+ * available.
+ *
+ * Consoles registered before this function is called will have their class
+ * devices created here. Consoles registered afterwards will have their
+ * devices created by console_register_device() during register_console().
+ */
+void console_setup_class(void)
+{
+	struct console *con;
+	int cookie;
+	int err;
+
+	/*
+	 * printk exists for the lifetime of the kernel, it cannot be unloaded,
+	 * so we should never end up back in here.
+	 */
+	if (WARN_ON(console_class_registered))
+		return;
+
+	err = class_register(&console_class);
+	if (err) {
+		pr_err("console: failed to register class: %pe\n", ERR_PTR(err));
+		return;
+	}
+
+	/*
+	 * Set the flag and walk the list under console_list_lock().
+	 * register_console() adds a console to the list and tests the flag
+	 * under the same lock, so each console gets its device either from the
+	 * walk below or from register_console().
+	 */
+	console_list_lock();
+	console_class_registered = true;
+	cookie = console_srcu_read_lock();
+	for_each_console_srcu(con)
+		console_register_device(con);
+	console_srcu_read_unlock(cookie);
+	console_list_unlock();
+}
-- 
2.56.1

