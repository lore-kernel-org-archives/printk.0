Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618893;
	b=UHh0bxJBMWlHtfnVFPZKg3teYgaAc5Vq/FXKJ6e87JOr6PRAM/0GWoOrcPi8K2Q5Ir4+
	 x8L++c1MbdPrFnVuH1GTXcIqIIH9ayJHDIjz09TdSjTpWD0OALI9u8kgewL83ze+jSFsL
	 K/wBf3vfVT2Y5+c0XZ7nd3soK2895YFSh5Xw1zWk4jNxB4cEqdfW9WWXFuDVPBgci3+uJ
	 h+bH5yn9m2RwWJ21wu7NB3tigZJqdMIkkx0N7+6B7ll4ipfpScefWrgLeGGYWJhShrZAQ
	 ij5yWNTgSTSOuQmHDHrTP3JBne5WLiMrgRXUDsL70wH7KL13cy2fsM03Yqz76vdwYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v2LoRQ6DUe5/rUo9waGdqyKLg7YOPbnAUmKNdzH5OfE=;
	b=msaQTFvrlWe6p+a/+qi+Do/MJBol4Na16AIzEwy7/rSN3wFu9fzrVE86frCE2I2xSp6y
	 pWcHuD7Bdvd9KoszVIcfDzsoSrZ2qOtqkRFk3pXN46Mtxg+pn+ev8saQjJIeZbHx9Oq0C
	 8Cr1yAK/SkfrwbLlcNqUD1+OIl5LVjbRA+yVahqUVRgm+t5EoN6QnK74vlXt1+xj4aKpW
	 dro1kbaTVZRZz8GZaMAa7VgyaoqRqwqHupCoFieoEAOBx4ocfOLdkO+5MvQKTr3HOW5CX
	 sMORwfTRJwt2eu2DtxvWd0qdZNkRyQaqBUO/+/g0BiReq4SiG2wvbHmva1fHxUiC+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmDcI4xV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D1D606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmDcI4xV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6835B1F00936;
	Mon,  7 Dec 2026 04:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618893;
	bh=v2LoRQ6DUe5/rUo9waGdqyKLg7YOPbnAUmKNdzH5OfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TmDcI4xVB8V+f3q/LWM1B4q7dgI6XGPhqjhVRQLWK5srXXeQzZ9zvUVK8R/QzFr4z
	 aKGDzlQAnORr1TSDfad7w6vJPT9lRxYJnGPF9+FTm4IIhdAMs8Bc/bkWiXLw1uucmj
	 vYJFnEwgJ1QwuTojJmTT+V6k+WR51KoTMxggfzXAm6WYwcwGhlO453yb/sIrOWRZXa
	 Cpl2f8sJ821FiKcTFCT3IGSxZyEOiYRgPogk+mJ15ZYKXNDKTocLZ/alkVKY1PUQe3
	 7eVevZyXDzWXR5GHB18X9wpvcd1DVaYTesJFe72iLOz0hApcwrWLfzWUcW0Sg1xle/
	 IHgfGctJyjymA==
Message-ID: <sashiko-outbox-253291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:48:12 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] printk: register_console() creates classdev before removing
  bootconsoles
- [Medium] printk: sysfs device name collision for duplicate console
  name and index
- [Low] printk: unnecessary device.h include in console.h and open-coded
  teardown
- [Low] printk: missing lockdep assert and locking doc in
  console_register_device()
- [Low] printk: redundant console_srcu_read_lock() in
  console_setup_class()
--

commit 3fcd59497701d20f6277eb51b847aecf6b7116ce
Author: Chris Down <chris@chrisdown.name>

printk: console: Add a sysfs class device for each console

This commit adds a "console" sysfs class and registers a class device at
/sys/class/console/<name><index>/ for each registered console, creating
devices for early consoles during printk_late_init().

Link: https://lore.kernel.org/r/87fqxskdpl.fsf@jogness.linutronix.de

> diff --git a/include/linux/console.h b/include/linux/console.h
> index df23148987eeb..20b431e66cdd7 100644
> --- a/include/linux/console.h
> +++ b/include/linux/console.h
> @@ -16,6 +16,7 @@
> =20
>  #include <linux/atomic.h>
>  #include <linux/bits.h>
> +#include <linux/device.h>
>  #include <linux/irq_work.h>
>  #include <linux/rculist.h>
>  #include <linux/rcuwait.h>

[Severity: Low]
Can this use a forward declaration of struct device instead of pulling
linux/device.h into every user of linux/console.h?

struct console only adds a struct device *classdev pointer, and
console.h already forward-declares other pointer-only types.  Moving the
device_unregister() teardown in unregister_console_locked() into a
console_unregister_device() helper in kernel/printk/sysfs.c (with a
!CONFIG_PRINTK stub in internal.h) would also avoid compiling that
unreachable teardown path into printk.c when CONFIG_PRINTK is disabled.

[ ... ]

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..284c1824db228 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -4209,6 +4209,7 @@ void register_console(struct console *newcon)
>  	if (use_device_lock)
>  		newcon->device_unlock(newcon, flags);
> =20
> +	console_register_device(newcon);
>  	console_sysfs_notify();
> =20
>  	/*

[Severity: Medium]
Can calling console_register_device(newcon) before the bootconsole
unregistration loop leave a real console without a sysfs class device?

When a real console's probe is deferred past printk_late_init(), a
non-__init bootconsole such as early_con for liteuart stays registered
and receives /sys/class/console/liteuart0 in console_setup_class().

When the real liteuart_console then registers, console_register_device()
calls device_add() before unregister_console_locked() removes the
bootconsole.  device_add() fails with -EEXIST and clears
newcon->classdev right before the bootconsole's class device is deleted.

Calling console_register_device(newcon) after the bootconsole
unregistration loop under console_list_lock() would avoid this collision.

[ ... ]

> diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
> new file mode 100644
> index 0000000000000..f593b9eee830f
> --- /dev/null
> +++ b/kernel/printk/sysfs.c

[ ... ]

> +void console_register_device(struct console *con)
> +{
> +	/*
> +	 * We might be called from register_console() before the class is
> +	 * registered. If that happens, we'll take care of it in
> +	 * printk_late_init.
> +	 */
> +	if (!console_class_registered)
> +		return;

[Severity: Low]
Should console_register_device() assert
lockdep_assert_console_list_lock_held() and document the
console_list_lock() requirement in its kernel-doc?

Other console_list_lock()-protected helpers in printk.c and nbcon.c
assert the lock, and this function relies on it to serialize
console_class_registered and con->classdev updates.

[ ... ]

> +	if (dev_set_name(con->classdev, "%s%d", con->name, con->index)) {
> +		put_device(con->classdev);
> +		con->classdev =3D NULL;
> +		return;
> +	}
> +
> +	/*
> +	 * This class device exists solely to expose attributes and does not
> +	 * control physical power states. Power is managed by the
> +	 * underlying hardware device. Disable PM entirely to prevent the
> +	 * creation of confusing and unused power sysfs attributes.
> +	 */
> +	device_set_pm_not_required(con->classdev);
> +
> +	if (device_add(con->classdev)) {
> +		put_device(con->classdev);
> +		con->classdev =3D NULL;
> +	}

[Severity: Medium]
What happens here when two distinct registered consoles share the same
name and index?

register_console() only checks for duplicate struct console pointers.
drm_log_register_console() allocates one struct console per DRM device
with name "drm_log" and index -1 (resolved to 0), so multi-GPU systems
register multiple drm_log0 consoles.

On the second console, device_add() -> sysfs_create_dir_ns() hits
sysfs_warn_dup() and returns -EEXIST, leaving classdev =3D NULL.  If the
first console later unregisters, /sys/class/console/drm_log0 disappears
while the second console remains active.

[ ... ]

> +	console_list_lock();
> +	console_class_registered =3D true;
> +	cookie =3D console_srcu_read_lock();
> +	for_each_console_srcu(con)
> +		console_register_device(con);
> +	console_srcu_read_unlock(cookie);
> +	console_list_unlock();

[Severity: Low]
Is console_srcu_read_lock() needed here when console_list_lock() is
already held?

console_list cannot change under console_list_lock(), and
for_each_console(con) is used for the other console_list_lock()-protected
walks.  Using for_each_console(con) drops cookie and avoids holding an
SRCU read-side critical section across sleeping device_add() calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D1
