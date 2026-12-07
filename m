Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618931;
	b=T5DrZWN7jvYHrUc3souNQ2Bpb9YSP6zPhNxIUk2h1FFqLGFzZl0eqD4/B9cwe8l10KkB
	 FJUpNnJBq+vrNHNN5c7VBfFR0WOyeXSDLw+P22BIBMt9ZCv3LDvjeoYLYYX1yuwQWj/No
	 f8gVkJRUYl710LkMtfmWJRyMgLQR5QfdxhfCbMJC4l+c+EQj05Ljj71ZnTKV6OYoHf59j
	 lw8HgMi2S558yCI0hAy7am9h8XuTepaxRKD/8UI1mQQasrDXTB0aYESBhNvA/6czuwAWp
	 R52iWJpZapNurWXKm/OOpTh12PGRTu9AA1Limns4kG/ooBqihel0WKqY5Bh2TSbu5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zPSb8LcI0v8db6gESiKoITNzYMNq25J0z2yFAdpKPfc=;
	b=jURzBKYzziMMfzoo+QqV/G6BsJHsVNgiI7xpQvI1E5q/jV29VOw0bxuGq7AKrGcFrh4u
	 5GSlM4GyF2APe3xORbiV9xPiCE1Q1UmYiBrolgxccYUU/RT9voWDGd52cvdZAGLc+MV2Z
	 thPINVbXe2EKVcTjNwbsCDgTFW5V3+OkB6h3H9whMR7ftsN8yvFjoxdZPqSRU/OiaPdXs
	 73B0/uNpYLkVpTz4UFn5IAXWea3EpywSTSMTDeDpPT6vKJSeowG2vMeyd0Q9ixDRy2E44
	 Avc5MtMOgiymjG7itJv29NbCl29cUlrLcanGJR4uiuz+Q0RrXkDrXf8KCM82/I3qS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8g7oi1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A09606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8g7oi1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9341F00936;
	Mon,  7 Dec 2026 04:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618931;
	bh=zPSb8LcI0v8db6gESiKoITNzYMNq25J0z2yFAdpKPfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8g7oi1zaD/d0tHsg/TUpP8ehOf+Xy8vkjhNeWNMMg83F4nHeFVsSPXX+1WeB8nop
	 Ig9XDSRl449DTFRqtvibMsnGdVJNZftUyWUms7c3qM4dbBNpozGRvG2kk67p/kEuZI
	 /Q2MsaLZIYwD9JHWYZH1hFE76XOXbpxvaO+9jobStSPYbY0MckUtecEezJDLLoM9W/
	 rLMAuoFACQR9MFoskle5Ra/xf8N75O64U00sXOao6dDfAAw1UsMhUndGBVtRu0C3Rt
	 yWa3vDzQ8yCN/j0H5hSwR04F9Z4a/oO19CXsXfXbhxIM8uDfwlF50SgAZ7y4kBeGrI
	 q7PEaVEk2802Q==
Message-ID: <sashiko-outbox-253293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/18] printk: docs: Add comprehensive guidance for
 per-console loglevels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <3a6cc772dcc5d5fbcc876849a54595c730c41571.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3a6cc772dcc5d5fbcc876849a54595c730c41571.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:48:50 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] printk: docs: netconsole examples use nonexistent netcons_foo0
  sysfs path
- [Low] printk: docs: inverted ignore_loglevel troubleshooting advice
  for missing logs
--

commit be4781ce88af13cca35d7368b6ef8281cc31c73e
Author: Chris Down <chris@chrisdown.name>

printk: docs: Add comprehensive guidance for per-console loglevels

This commit adds Documentation/admin-guide/per-console-loglevel.rst to
document per-console loglevel tunables, examples, performance impact,
troubleshooting, and edge cases, and links it from the admin guide index
and MAINTAINERS.

> diff --git a/Documentation/admin-guide/per-console-loglevel.rst b/Documen=
tation/admin-guide/per-console-loglevel.rst
> new file mode 100644
> index 0000000000000..03ed232c4661c
> --- /dev/null
> +++ b/Documentation/admin-guide/per-console-loglevel.rst

[ ... ]

> +Set a netconsole target called foo to show info and above (level 7)::
> +
> +    echo 7 > /sys/class/console/netcons_foo0/loglevel

[Severity: Low]
Does /sys/class/console/netcons_foo0/loglevel actually exist?

drivers/net/netconsole.c only registers two shared consoles (netcon and
netcon_ext, both at index 0), not one per target.  Since
console_register_device() names the sysfs directory from con->name and
con->index, the paths are netcon0 and netcon_ext0 under /sys/class/console/.

Copying this example (and the same netcons_foo0 path under "Common use
case - high performance with serial fallback") fails because the path
does not exist, and implies netconsole supports per-target loglevels.

[ ... ]

> +Messages not appearing on console despite setting loglevel
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +1. Check effective loglevel source::
> +
> +       cat /sys/class/console/<name>/effective_loglevel_source
> +
> +   If it shows ``ignore_loglevel``, you have the ``printk.ignore_logleve=
l``
> +   kernel parameter set, which overrides all level controls. Remove it f=
rom
> +   your kernel command line or set it to N in sysfs::
> +
> +       echo N > /sys/module/printk/parameters/ignore_loglevel

[Severity: Low]
Is this troubleshooting step inverted?

When ignore_loglevel is enabled, suppress_message_printing() never
suppresses messages, so ignore_loglevel cannot cause messages to be
missing from a console.  Disabling it re-enables loglevel filtering,
which addresses the opposite symptom of too many messages appearing.

When messages fail to appear despite setting a per-console loglevel,
effective_loglevel_source would show global instead (for instance, when
ignore_per_console_loglevel is enabled).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D16
