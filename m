Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619150;
	b=TnrbWbgG3ecRlVVon564c40Qw//D1zZShm/g5SbAiuI59fjm4muPIEyUjNxZtWAm8iyZ
	 B4bzJb70Z8HV3QRh8WizcMcxHmJwbdSBiuVi77oHH6sm8rqP8pSHVQ5yPlYQahYRJ36rp
	 pqUPILklKfOb0/IUrmlMTsJ/mBd7P+N9PtgcwDBcLytvbAyzasdyGAe66vP4wz8U8uk5o
	 2/ScgxpmUzGJEZzi5QuEGX2yJOn6BzGZkWXM7zjqmj8hUHPqRULBo3Qq0WqQXUkOMfLIK
	 liTZ5jqdtL8GIKNbekem4ffissCC9XmZGdEWmiNRAWyJcds9v1i9K6jjDcMxGKzzK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HpCqCa/IMFhvtXrPUJInz/kc6CC021t1XnSSHp6moR4=;
	b=m0R8AAsCNA7IiIlr3iow9n6LamJcaMSaxMBpYPDstwRAm4ZfAVNpDiImILqh3vI7gv29
	 ov/sYGRqw9MZsLa/FhqCh7RdFvbJ7u1qylLRVPGEk0n2qoALg6PK02Q43HnDGug4kaGtO
	 /+o9Ze2w1blowsjY9YOvoOduECURTlnGBjyyKXsi1EKQK3PwOTYoh5HS5Vrl1J9OLDNsf
	 O/XhTll1Nh1W3OZ8LADGdVCbwk3I3+TZTLTV7Ajtv3ekCKk4chQtFL1FpUToGJeHQraZS
	 dOhXbFPqL03KTcPzlb2/jtTGsAeqsRj0zR4beLXPoHyggzIsJv53kNqKVuBozyWtebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsW1mhvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E64606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsW1mhvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1B371F00936;
	Mon,  7 Dec 2026 04:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619150;
	bh=HpCqCa/IMFhvtXrPUJInz/kc6CC021t1XnSSHp6moR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsW1mhvHMzEnmK5YUfBOk7eApsamJ7GxPuHnnMVqPqSI+Prgb6K9YRztk3RqQ857y
	 UAbT6wCWb1op5xxkbtW15BBYQ6OvyRsCZgee1NgqlrgL7wNzPp95jX5oxRrjQpVZ3Z
	 PAWGIBdtquSWFbibUeyhb3+0xzgq05YN/uyB4hiyHasMMcg9MidbWRoHPJ9WEP+HBr
	 rQcz3iBFIcZXNeZ1hJVW3/Og4ALNtdh8q0RH3i1WNh0/QsPi5lyLRVuQWtU4Cs2ILo
	 L7FnY2xQXuI+/P3vlkSuMC6A6JpzhVbKu8bxPO35EGPLKgo1W4+pivIr26LMDDKkdY
	 lvpu28ZG9RzLA==
Message-ID: <sashiko-outbox-253307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:52:29 +0000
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
- [Medium] printk: proc_dointvec_printk_deprecated() warns on sysctl
  read accesses
- [Low] printk: docs: Deprecated heading nested under Troubleshooting
  section
--

commit 306be9ab9ba73b2803f284f840d71711d93f214d
Author: Chris Down <chris@chrisdown.name>

printk: Deprecate the kernel.printk sysctl interface

This commit deprecates the kernel.printk sysctl in favour of
kernel.console_loglevel and kernel.default_message_loglevel, adding a
one-time warning to its proc handler and updating the documentation.

Link: https://lore.kernel.org/r/YtarBVizQ0ImCKeP@alley

> diff --git a/Documentation/admin-guide/per-console-loglevel.rst b/Documen=
tation/admin-guide/per-console-loglevel.rst
> index 03ed232c4661c..733d72e42b552 100644
> --- a/Documentation/admin-guide/per-console-loglevel.rst
> +++ b/Documentation/admin-guide/per-console-loglevel.rst
> @@ -251,4 +251,13 @@ the task dump from ``sysrq-t``, are not filtered by =
a per-console loglevel
>  below the global loglevel. A console with a quiet loglevel of its own st=
ill
>  gets them, and a console with a higher loglevel uses that level for them.
> =20
> +Deprecated
> +~~~~~~~~~~

[Severity: Low]
Should Deprecated use a dashed underline instead of tildes, or be moved
under Tunables?  In this document tilde underlines denote level-3
subsections, so Sphinx nests Deprecated under the preceding
Troubleshooting section.

[ ... ]

> diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
> index 7eee3715d75df..fddbb8187c720 100644
> --- a/kernel/printk/sysctl.c
> +++ b/kernel/printk/sysctl.c
> @@ -73,13 +73,21 @@ static int proc_dointvec_console_loglevel(const struc=
t ctl_table *table,
>  				  do_proc_int_conv_console_loglevel);
>  }
> =20
> +static int proc_dointvec_printk_deprecated(const struct ctl_table *table=
, int dir,
> +					   void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	pr_warn_once("printk: The kernel.printk sysctl is deprecated. Consider =
using kernel.console_loglevel or kernel.default_message_loglevel instead.\n=
");
> +
> +	return proc_dointvec(table, dir, buffer, lenp, ppos);
> +}
> +
>  static const struct ctl_table printk_sysctls[] =3D {
>  	{
>  		.procname	=3D "printk",
>  		.data		=3D &console_loglevel,
>  		.maxlen		=3D 4*sizeof(int),
>  		.mode		=3D 0644,
> -		.proc_handler	=3D proc_dointvec,
> +		.proc_handler	=3D proc_dointvec_printk_deprecated,
>  	},

[Severity: Medium]
Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
fires on writes?

Because kernel.printk is world-readable, running sysctl -a emits a
spurious warning on systems that never configure it and consumes the
one-shot warning before any write occurs.  Other deprecated sysctls such
as sysctl_panic_print_handler() only warn on writes (see commit
90f3c123247e ("panic: only warn about deprecated panic_print on write
access")).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D17
