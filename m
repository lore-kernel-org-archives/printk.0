Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619466;
	b=LmIvbhqCZP1qCdSmXc2evOkVx4JbgP1Btx6ISsgWAw+2FVowMXfYW2jaqVOejfDflWQq
	 k10fMkukJKSr37IQPXuCeI1HUysJX5qYqih5TkTMHkGc9b3/iwqa8BVvauLdo+WIJn+/z
	 YX27RbUcck44mURXfYMYfoZTnZe+6SVhsXuoMhAp6xIwBKZf3nE7R+Avg/ROX2gOQBof7
	 Z8+QXjkIjXKuurjwTW4lseS1vD3uycMDH20tfAPqIRoR+xIYm5AW6JDfX7NKL8y2SczIj
	 SAnw6FDmx5HyGMAlfmAJfR8bgvEb5LQ8p60O/5Sd5MaL5Twr5Jbp2VIxM/m95e+ME0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DMmlWge0xvWUM51wQ5AYr8S0A4smoMu41gtPOTgCgxc=;
	b=2UzwJdfL9lE9KoL8T/F+nUf1ITeBC/J/fTYi1snDjifW+dhIyGyX8eu5OodAgPFOdpIv
	 1y+vXbkjXZHSK1YBySleChf/zBOoX+I+OGX96P+kwZDvuOhhWTV0WvdIK9oMG9Ue9/zwl
	 61rZtrlHhQMHczyXmbI66i3gLYIgcl1BI2Qcnx6/MOz2GVcwVpzS7siZdZoCLbzWIQpFo
	 fs2zFI2HIqka0NUxL4opBq6lyawGDHIgteLesHOEO0CPDnw2IQHETsWA4Y+w/aJPb0dmH
	 /zsYsLvJw3jtfQIei+aYklAG+fqMF59Pj5fajq+pJMFnQ4tEkG91383QukIHGPBVs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=het3+Ye6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1D6606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=het3+Ye6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7391F00936;
	Mon,  7 Dec 2026 04:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619465;
	bh=DMmlWge0xvWUM51wQ5AYr8S0A4smoMu41gtPOTgCgxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=het3+Ye6aBYi8JnrV3Rk0P6arywyONjWUahp/Cxn6ScWJMLqiLpNQgfzpWZM3noJJ
	 fA9Fivsm/GT4vx7sTU4Bwz2z26LC8Kz8gvfma/RvB2K/wA96bvsUS00aqpB+TBHUSZ
	 uAjEC1vFV9q1WlsBBmMu5bekt887/vKN7KW1sgEcPWUvsqAjsFCsNjXNBOchr+3Sbf
	 xocqpBn6LDvcAkNaWgTlM+2SZpe4ENrwQerqFmzUwO+IqtmtrgP3MTd1O4bOryaNK1
	 j3xIRU0++N0aGjo6nivOHA8qFyH/hEMWNfoN1rPID3UdU1c7ZSX8RbOAbqp6hTmhYR
	 d0E72qkeh0HhQ==
Message-ID: <sashiko-outbox-253313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console
 loglevel via console= on cmdline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:57:44 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] printk: duplicate loglevel options left unstripped in console
  options
- [Medium] serial: earlycon console=3D alias fails to strip or apply
  loglevel option
- [Low] printk: overlong loglevel option left unstripped in console
  options
--

commit 2de761c47f094ae8a25d761d896c731aa297f0c2
Author: Chris Down <chris@chrisdown.name>

printk: Support setting initial console loglevel via console=3D on cmdline

This commit extends the console=3D kernel command line parameter to accept
a loglevel:<N> option, stripping it in place before passing the remaining
options to console drivers.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 553bc9f476e0e..65412cf715c3b 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -907,13 +907,18 @@ Kernel parameters
>  		ttyS<n>[,options]
>  		ttyUSB0[,options]
>  			Use the specified serial port.  The options are of
> -			the form "bbbbpnf", where "bbbb" is the baud rate,
> -			"p" is parity ("n", "o", or "e"), "n" is number of
> -			bits, and "f" is flow control ("r" for RTS or
> -			omit it).  Default is "9600n8".
> +			the form "bbbbpnf,extra", where "bbbb" is the baud
> +			rate, "p" is parity ("n", "o", or "e"), "n" is
> +			number of bits, and "f" is flow control ("r" for RTS
> +			or omit it). Default is "9600n8".
> =20
> -			See Documentation/admin-guide/serial-console.rst for more
> -			information.  See
> +			At present the only extra option is "loglevel" to
> +			set the per-console loglevel. For example:
> +
> +				console=3DttyS0,9600n8,loglevel:3
> +
> +			See Documentation/admin-guide/serial-console.rst for
> +			more information.  See
>  			Documentation/networking/netconsole.rst for an
>  			alternative.

[Severity: Medium]
Does adding loglevel:<N> to the ttyS console=3D options format break the
earlycon console=3Duart[8250] alias?

kernel-parameters.txt documents that console=3Duart[8250],<iotype>,<addr>,
options uses the same format as ttyS, but drivers/tty/serial/earlycon.c
registers early_param("console", param_setup_earlycon_console_alias),
which runs during parse_early_param() before console_setup() strips
loglevel:<N> or populates console_cmdline[].

drivers/tty/serial/earlycon.c:parse_options() {
    ...
	if (options) {
		char *uartclk;

		device->baud =3D simple_strtoul(options, NULL, 0);
		uartclk =3D strchr(options, ',');
		if (uartclk && kstrtouint(uartclk + 1, 0, &port->uartclk) < 0)
			pr_warn("[%s] unsupported earlycon uart clkrate option\n",
				options);
    ...
}

With console=3Duart8250,io,0x3f8,115200n8,loglevel:3 (or with an explicit
uartclk before loglevel:3), parse_options() treats the unstripped
",loglevel:3" as a UART clock rate, emitting a spurious clkrate warning
or falling back to BASE_BAUD * 16 instead of parsing uartclk.  Because
earlycon registers before console_setup(), the early bootconsole also
ignores the requested loglevel.

[ ... ]

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 697d89e057b2e..9c554ad16cca3 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> +static bool find_and_remove_console_option(char *options, const char *ke=
y,
> +					   char *val_buf, size_t val_buf_size)
> +{
> +	bool found =3D false, first =3D true;
> +	char *option, *next =3D options;
> +
> +	if (!val_buf_size)
> +		return false;
> +
> +	while ((option =3D strsep(&next, ","))) {
> +		char *value;
> +
> +		value =3D strchr(option, ':');
> +		if (value)
> +			*(value++) =3D '\0';
> +
> +		if (strcmp(option, key) =3D=3D 0) {
> +			found =3D true;
> +			if (value) {
> +				if (strlen(value) >=3D val_buf_size) {
> +					pr_warn("Can't copy console option value for %s:%s: not enough spac=
e (%zu)\n",
> +						option, value, val_buf_size);
> +					found =3D false;
> +				} else {
> +					strscpy(val_buf, value, val_buf_size);
> +				}
> +			} else {
> +				val_buf[0] =3D '\0';
> +			}
> +		}

[Severity: Low]
Can resetting found =3D false here leave an overlong loglevel option
unstripped in options?

find_and_remove_loglevel_option() passes a 16-byte val buffer, so a value
of 16 or more characters clears found, restores the ',' and ':'
separators, and skips removing the token.  The unstripped "loglevel:..."
string then stays in c->options and is passed to the console driver's
setup() callback, where uart_parse_options() parses baud as 0 and reads
garbage parity, bits, and flow control from it.

> +
> +		if (found)
> +			break;

[Severity: Medium]
What happens if a single console=3D stanza specifies loglevel more than
once, such as console=3DttyS0,9600,loglevel:3,loglevel:5?

Because find_and_remove_console_option() breaks on the first match and
find_and_remove_loglevel_option() only calls it once, the second
"loglevel:5" remains in options and is forwarded to the console driver's
setup() callback.  In uart_parse_options(), the trailing ",loglevel:5"
corrupts parity, bits, and flow control (or sets baud to 0 if no baud
precedes it), and first-wins semantics are applied instead of last-wins.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D14
