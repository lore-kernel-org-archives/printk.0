Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817834;
	b=hFehJKN7jdKqIPwGiP0UL6c5kgMlOv1/CVwrAGqfUOBXjaRYXjGKv8SJ2q6+TAp1lrVA
	 qWm4DXa127P8waPe/9RgpUd33oUoSb8AFe6fbQQYHEtw4AaElR3wNF/H/GSslpnECtjGU
	 UgcrjsGJKu7ldScK7fVPXACDGeWR8UnBwHi0kPrjidtiQ0QJ6W16CKIscDNvgAlOR21ox
	 I08a6615bO7YixyCLMQnHVZnHHP51RZiKe4e6o4gpaeMn1HUsNQjFgg+evyaZjqsp1CgZ
	 nOhMioA4jSWDG810CC/LExuaZgTFoq9WTwCq7VwBMz6fSuYbUwSKPnSG9GNZHJZmEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=da2/alOw2asS5hOW7ccbKqyD9SK4aVHMiLMh00XSkn8=;
	b=BKHiQcK5eW122ryNtFECi3uZ1xHe2vV15WHVsRuYA6Nr44RKOdcTk9x4hMM3SX4Ux0nU
	 5Exuvxm8FNRbWGcNHGYJU48CI4DyBSTdB1ilpjE40t18a1ubuhKEtgJpD4ZuIyUKhIT8B
	 /vTHK5/TjzHgSBRZtieNgTnjCsFpAsqOVlBM7M21iaaafsAYjE2EUkgI6WxW3IUZazDUA
	 mZAQw1LmY3MID0BoKAYPzXl3oORh4ITwW1bwVTySg3Q7EOwBDLr1l7zPR8rQ/h4I9k0gP
	 orHdPCx4fRGu1XtqZ+/drvZ33uMY4tR7d8kJRDDa6lJ3GhM/hayDJpFAVYnmKdMebzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcZakZTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7232606A31D
	for <printk@lists.linux.dev>; Wed,  9 Dec 2026 12:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcZakZTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321CA1F0092B;
	Wed,  9 Dec 2026 12:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817834;
	bh=da2/alOw2asS5hOW7ccbKqyD9SK4aVHMiLMh00XSkn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HcZakZTMMchShjfI8z9IeFl039aUABR5ZVd2mUIfODOf+jR6j9QgBAHqKV4wfK49O
	 WT7ob85L4Z/0bNvo3RWR6egndscGw/T4s3PV0lONTwLX4c/vzLpJbKqurnyYxxSAJ4
	 vn/34s3C7JR+GvHNiNscIoRzOpXyFBxPNQiuLdTteutIlgXU/8JkiOZGwVAqKN5I1U
	 DOpKLnw2QBZwTrIHMIgT3lzN1tySzZIwn+vSwvLbslL1xsddoloPesnoJk6AwpnprP
	 6UBJLC/Evnv2fa15na8SwFvP+PL00K2x/xhkoAcdDDXZulSOcoHCwL8baCOkgsF9O5
	 lSiVvIHq2frRQ==
Message-ID: <sashiko-outbox-258664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: proc_dointvec: was: Re: [PATCH v1] printk: clear
 saved_console_loglevel on /proc/sys/kernel/printk writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Mladek" <pmladek@suse.com>, "Xuanqiang Luo" <xuanqiang.luo@linux.dev>, "Joel
 Granados" <joel.granados@kernel.org>
Cc: printk@lists.linux.dev, "John Ogness" <john.ogness@linutronix.de>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Xuanqiang
 Luo" <luoxuanqiang@kylinos.cn>
In-Reply-To: <axlAOu2qgckvwWHi@pathway>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev> <axlAOu2qgckvwWHi@pathway>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:03:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] sysctl: returning -EINVAL on non-zero ppos in proc_vec()
  breaks userspace ABI
- [High] sysctl: missing Signed-off-by trailer and unformatted
  mailing-list commit msg
- [Medium] sysctl: proc_vec() advances *ppos by *lenp when returning
  -EINVAL via goto out
- [Medium] sysctl: zero-length writes still return 0 in proc_vec()
  without updating data
--

commit 7456b486ce68a733bc036876dab3e1d4709ab196
Author: Petr Mladek <pmladek@suse.com>

> proc_dointvec: was: Re: [PATCH v1] printk: clear saved_console_loglevel o=
n /proc/sys/kernel/printk writes
>
> Adding Joel into Cc for the proc_dointvec() error handling.

[ ... ]

> A better solution might be to change proc_vec() so that it returns
> -EINVAL when it skipps the read because of
> proc_first_pos_non_zero_ignore(). I mean this:

[Severity: High]
This commit is missing a Signed-off-by trailer, and the subject and body
are an unformatted mailing-list reply rather than a commit message.

The description also says proc_vec() skips the read on
proc_first_pos_non_zero_ignore(), whereas this branch is on the write
path (SYSCTL_USER_TO_KERN(dir)), and it does not note that changing
proc_vec() alters write(2) return values for all numeric sysctls.

> diff --git a/kernel/sysctl.c b/kernel/sysctl.c
> index efec2e304b4ac..a63ca5291f226 100644
> --- a/kernel/sysctl.c
> +++ b/kernel/sysctl.c
> @@ -774,8 +774,10 @@ static int proc_vec(const struct ctl_table *table, i=
nt dir, void *buffer,
>  	}
> =20
>  	if (SYSCTL_USER_TO_KERN(dir)) {
> -		if (proc_first_pos_non_zero_ignore(ppos, table))
> +		if (proc_first_pos_non_zero_ignore(ppos, table)) {
> +			err =3D -EINVAL;
>  			goto out;
> +		}
>  	}
> =20
>  	err =3D apply_conv_on_vec(conv, table, type, data_size, dir, *lenp, buf=
fer,

[Severity: Critical]
Does returning -EINVAL here break userspace ABI for numeric sysctls under
the default SYSCTL_WRITES_STRICT mode?

Previously, proc_vec() returned 0 when ignoring writes at *ppos !=3D 0, so
proc_sys_call_handler() reported success without modifying table->data.
Propagating -EINVAL directly to write(2) breaks existing callers across
all proc_vec()-backed sysctls.

For example, if userspace writes extra non-whitespace bytes beyond
table->maxlen / data_size (such as "1 2\n" to a single-int sysctl),
apply_conv_on_vec() updates table->data and leaves the remainder,
producing a short write with *ppos > 0.

A standard write-all retry loop then issues a second write(2) at the
non-zero offset, which previously succeeded and now fails with -EINVAL
even though the first write already modified the sysctl.

This also leaves numeric sysctls inconsistent with _proc_do_string(),
which still returns 0 when ignoring writes past the end of the buffer.

[Severity: Medium]
Should this path return -EINVAL directly instead of jumping to out?

At the out: label, proc_vec() unconditionally executes *ppos +=3D *lenp
before returning err, advancing *ppos by the unconsumed buffer length
even though zero bytes were written.

Because do_iter_readv_writev() copies kiocb.ki_pos back to *ppos
regardless of return value, vfs_iter_write() and direct proc_do*vec()
callers see a corrupted file position on error.

[Severity: Medium]
Does a zero-length write still return 0 from proc_vec() without updating
table->data?

Just above this hunk, proc_vec() checks !*lenp and returns 0 early, and
vfs_write() passes zero-byte writes through to proc_sys_call_handler().
Callers that drop their *lenp check and assume !err means a write
occurred will still treat write(fd, "", 0) as a valid update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/axlAOu2qgckvwWHi@pa=
thway?part=3D1
