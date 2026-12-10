Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922778;
	b=0h09UJuNQdNssEAK8RJphYhfk4cCHeKwSWLabwmTm8Thq9Jwb2pnSqgf6oMzz19C16zl
	 dHDnNZElmuKarahwZnthoGCqav0iThWvBZpHoaxesx2QUMIvERCb8ylasyBjQrr10AR7u
	 xr/C/Sh8FM4BX4v2IxPM6+fbIxdaQXmTQCn/Sab6c48C1SDm4Ml0GFZFb5HuNYMhnTCRL
	 rEA2f5TWOgIdt3cbc96qbUcTBZfCCZxDpz0g0ZDNTBLv2E4fJ3Chcd41tinog1GkNqW9x
	 Wn+CpTFBvY0hNbzug4DLv3Zh0q7LH2hHlVJZa5KgK5miZMYD8vOXptGSwlCxTEzOR9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
	b=J+zT6pfyMM4mQf/cMVjCoxjXISiQy0Lr4mZY8P3opEsObNp8yKpxEqxDQ5vZ8a6M4Kj5
	 W8XDMXtuI1fG43O1RwmtSnRBaGTNzOxNnbNxiSo4VVS2lw1RmGeDl57VrpJ56piEEkJFO
	 DPMJmqX2l7ziGYrcIHM98LZhZOznDHau/cevrURYiYqdzUS714QB2vGoZmGfPDAgM7C0D
	 sr3VTR9sg7m5sgsrKc+ghGl64suWmSkKuEoSdNTmRnTA9OvArsao/nOQZ+jbUsUwGnSuG
	 fp1pDEDvdAZqsAuOr/iaT++ZnLncuhwpcnFfYrrg+ADreRv5ZVwcypodV6sL93yF/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AxO8LkxC;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB0F606A31A
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 17:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AxO8LkxC
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so1686202f8f.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922777; x=1797527577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
        b=AxO8LkxC9Gpnfu56TcenqpnQUCc+UixKhj8oSGnNVvvfLLrH9aRoMylBND5psXsh0y
         kWI26jbZdQHLboX1jxZZKyA3jr5TrolSlSfFgnWrafzsIp12C/8N50IrC6PpqyPi3iva
         F1cTqjn2Q3HJeNebbsTj7JjNTjey3AHjnc+vAuTr4fh3AhwTLrss3eCQvnp5deSh17uH
         +4qk90VxwZjGDemKvpAC4GgCD698VB1GADKJNKi47Pf49fszRWGltcO5gZEtv5XAPcnV
         iH+l8afyQIWEKT5d1KR4uwCpymCiAIJjbMJ0KoWoBY5gb5ogogZHv6rPdqjMhHh1CsRe
         NgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922777; x=1797527577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
        b=utwv6aYuSHG2/sQJb5sXe32j0YYRze8bhpfbx5wmIrjEBvQP16271jsC3BwaHs4Z1F
         jUKC6+Urf6O1bVD0YO/ByWO8eBSHHHOqv/MfZkcvfz5WJrBt9L9/lfs7ndS99L+qjj5+
         Tx5Fom8Hooo5UTo35OqHAV8MKrCwxW8nF3LfZCaOZCxPwZ8XyvrXP1kZrfUqrsP5FD75
         wzSEn4ZOMSwrZeUE2G/uyf8WwwaNCO+UHxjKlyB/tuoDjHNbbF1Ie5cCoGeSCK4upWz2
         3uYvv9h/GGaG12q7Hz1kVUfZF8AzWnsHNrDq42CjjJ84DFEa7hg6FKfBCjyPDxydT3Ir
         CelQ==
X-Forwarded-Encrypted: i=1; AL+hErG16tgqjMlcvVHFZOewPbEsCr43FuHCEfDuY9xWvyD7d+Z8pcUMr/g3dObRpqwH/PJ/+hDD+b8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGITQMO0q5WAGTx24mwiru26Q6rCoPwcatcxe02BoZ83kpdMQeT
	whuQY+VaucRh7z7bHpme9xXGEzPB357fVsj//O1lSc6/+P1zoul2O7c2JYFBsuEJRuY=
X-Gm-Gg: AZFdTZexz9VXM83DDxN+/bi/IVyFUPvEOhOfDfZBPrOMtkVw0+qWLcIbU9bpRAad2Qj
	3wMD1XXZzhq0n7PI6hMQhSTzMJZko/88z8yYhHByqPXjH418zmT+oVgUa347jwBPu1qI37Fi+AY
	W1V6mq1i6wkvwUECE8rpNaLm1HhSuF3CuPRMZP1BVb/d7HWe5pB8jj/VtAXJijqgUiTn7mQtWat
	ab29MFKZth9LamxS8Zg72e7nVWicPQaryZcWAuLtLHOS1dBwWd5BJJGmnGIneZxgwGZsqq1rcfc
	jTT8i4W5tjO9eyyaowHQQdFZ/+quIptqRYGLZ3GqPWdBzpMwPZV9w5Jh136IuWfupSP9dkuQp1y
	PBlUJmmWlkXvryb7vWjUMIoghwrrSOEwYH0bgUsoVEKgObjVvfpeNJjTSHDcT5ytNN97brJGnaU
	9GoDgz+mliioeLQIwTKfy7/pgf4olS5LeHPQBEoA5QRsdGF8YohOku/E+xaX2SjpGDk+9EHsZQ5
	vqiQrtZpV1sOtOEy/cJT5uD4KsBLPSfrD8/vMPWPnogez89/ighjMzUNFEnK0FrLllVyvF6hVco
	7fvmMUnqiHQbGMZeP55R
X-Received: by 2002:a05:6000:290a:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4e04c9b4a28mr12652767f8f.36.1796922776782;
        Thu, 10 Dec 2026 09:12:56 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1c18ddc47sm7243108f8f.11.2026.12.10.09.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:55 -0800 (PST)
Date: Thu, 10 Dec 2026 18:12:53 +0100
From: Petr Mladek <pmladek@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Message-ID: <axrdlRWteFEe_aDw@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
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
In-Reply-To: <sashiko-outbox-253291@kernel.org>

On Mon 2026-12-07 04:48:12, sashiko-bot@kernel.org wrote:
> This commit adds a "console" sysfs class and registers a class device at
> /sys/class/console/<name><index>/ for each registered console, creating
> devices for early consoles during printk_late_init().
> 
> Link: https://lore.kernel.org/r/87fqxskdpl.fsf@jogness.linutronix.de
> > --- a/include/linux/console.h
> > +++ b/include/linux/console.h
> > @@ -16,6 +16,7 @@
> >  
> >  #include <linux/atomic.h>
> >  #include <linux/bits.h>
> > +#include <linux/device.h>
> >  #include <linux/irq_work.h>
> >  #include <linux/rculist.h>
> >  #include <linux/rcuwait.h>
> 
> [Severity: Low]
> Can this use a forward declaration of struct device instead of pulling
> linux/device.h into every user of linux/console.h?
> 
> struct console only adds a struct device *classdev pointer, and
> console.h already forward-declares other pointer-only types.

I do not have strong opinion about it but it looks like a good idea.
There are people working on reducing includes to speed the build.

> Moving the
> device_unregister() teardown in unregister_console_locked() into a
> console_unregister_device() helper in kernel/printk/sysfs.c (with a
> !CONFIG_PRINTK stub in internal.h) would also avoid compiling that
> unreachable teardown path into printk.c when CONFIG_PRINTK is disabled.

This would make sense as well. It would make it symmetric with
console_register_device(). But I could like without it.

> [ ... ]
> 
> > diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> > index 5dbcf8a9909bb..284c1824db228 100644
> > --- a/kernel/printk/printk.c
> > +++ b/kernel/printk/printk.c
> > @@ -4209,6 +4209,7 @@ void register_console(struct console *newcon)
> >  	if (use_device_lock)
> >  		newcon->device_unlock(newcon, flags);
> >  
> > +	console_register_device(newcon);
> >  	console_sysfs_notify();
> >  
> >  	/*
> 
> [Severity: Medium]
> Can calling console_register_device(newcon) before the bootconsole
> unregistration loop leave a real console without a sysfs class device?
> 
> When a real console's probe is deferred past printk_late_init(), a
> non-__init bootconsole such as early_con for liteuart stays registered
> and receives /sys/class/console/liteuart0 in console_setup_class().
> 
> When the real liteuart_console then registers, console_register_device()
> calls device_add() before unregister_console_locked() removes the
> bootconsole.  device_add() fails with -EEXIST and clears
> newcon->classdev right before the bootconsole's class device is deleted.

Good question. I believe that it should not be a real problem because
the boot consoles usually have another name. For example, the uartlite
console:

    + early console is called "uartlite"
    + normal console is called "ttyUL"

If I get it correctly.

> Calling console_register_device(newcon) after the bootconsole
> unregistration loop under console_list_lock() would avoid this collision.

I am not sure if this would help. Some parts of the sysfs removal
are asynchronous. But I might be too pessimistic.

Well, we might solve this when anyone sees the problem in reality.
It should not be a critical failure.


> [ ... ]
> 
> > diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
> > new file mode 100644
> > index 0000000000000..f593b9eee830f
> > --- /dev/null
> > +++ b/kernel/printk/sysfs.c
> 
> [ ... ]
> 
> > +void console_register_device(struct console *con)
> > +{
> > +	/*
> > +	 * We might be called from register_console() before the class is
> > +	 * registered. If that happens, we'll take care of it in
> > +	 * printk_late_init.
> > +	 */
> > +	if (!console_class_registered)
> > +		return;
> 
> [Severity: Low]
> Should console_register_device() assert
> lockdep_assert_console_list_lock_held() and document the
> console_list_lock() requirement in its kernel-doc?
>
> Other console_list_lock()-protected helpers in printk.c and nbcon.c
> assert the lock, and this function relies on it to serialize
> console_class_registered and con->classdev updates.

I agree. It would be great to add the assert.

> [ ... ]
> 
> > +	if (dev_set_name(con->classdev, "%s%d", con->name, con->index)) {
> > +		put_device(con->classdev);
> > +		con->classdev = NULL;
> > +		return;
> > +	}
> > +
> > +	/*
> > +	 * This class device exists solely to expose attributes and does not
> > +	 * control physical power states. Power is managed by the
> > +	 * underlying hardware device. Disable PM entirely to prevent the
> > +	 * creation of confusing and unused power sysfs attributes.
> > +	 */
> > +	device_set_pm_not_required(con->classdev);
> > +
> > +	if (device_add(con->classdev)) {
> > +		put_device(con->classdev);
> > +		con->classdev = NULL;
> > +	}
> 
> [Severity: Medium]
> What happens here when two distinct registered consoles share the same
> name and index?

We should avoid this situation in general because it
would cause confusion.

It should mostly be fine because "name" and "index"
is used to match consoles preferred via the command line,
see try_enable_preferred_console(). So we would have other
problems.

> register_console() only checks for duplicate struct console pointers.
> drm_log_register_console() allocates one struct console per DRM device
> with name "drm_log" and index -1 (resolved to 0), so multi-GPU systems
> register multiple drm_log0 consoles.

We should rather update the drm_log driver to use different names.

There is a similar problem with netconsole. It started to allocate
struct console per-target recently as well. And there already
is a pending patchset to fix it, see
https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name

> On the second console, device_add() -> sysfs_create_dir_ns() hits
> sysfs_warn_dup() and returns -EEXIST, leaving classdev = NULL.  If the
> first console later unregisters, /sys/class/console/drm_log0 disappears
> while the second console remains active.

We should warn about it. It will help to prevent introducing conflicting
names in the future.

> [ ... ]
> 
> > +	console_list_lock();
> > +	console_class_registered = true;
> > +	cookie = console_srcu_read_lock();
> > +	for_each_console_srcu(con)
> > +		console_register_device(con);
> > +	console_srcu_read_unlock(cookie);
> > +	console_list_unlock();
> 
> [Severity: Low]
> Is console_srcu_read_lock() needed here when console_list_lock() is
> already held?
> 
> console_list cannot change under console_list_lock(), and
> for_each_console(con) is used for the other console_list_lock()-protected
> walks.  Using for_each_console(con) drops cookie and avoids holding an
> SRCU read-side critical section across sleeping device_add() calls.

I agree. We could use "for_each_console(con)" under console_list_lock().

Best Regards,
Petr
