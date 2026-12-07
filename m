Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618686;
	b=h0GuPeZapIOCzmLZh30g5Rk2ToqfB2cjJAZgepyIbQJxB1v4+RT7qIDvxAU/YZaLN3b1
	 F3FmxVPBdcJNcNeSAsgz9bXUKKuklgHPI1VXs6d9qzcDVLWOCIjKY3y1qjUrX5KFu/+jn
	 CvtaE8RcjYMxJxBtT8SuNA35Lh0QR8G7lAjFN6j4mJ+67C67NWVPvLXyQzzNSnAb8TCrC
	 C9p21FKI8505vOt/MY+rAIN0FVofvmlOgK+Vtqnyg36mXu9qaLPfVdmy3jdeMn8qaO1K2
	 9+5i1Uvryzq9kb46jdKZy9Rk1I67UwT7vle2HKKbSG1Ud6uPUCVyAHWiTm3W24+AB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8pUNuFeu1BTZCqT5NuDjcsbQlJV3b+/Qb7ew2P2EP90=;
	b=erDUTY1Pj3Tc8vDuyw8dBIp6NUXvqB48maDnIhRtuA19KxfnSOeGA0VTMMyWsOXIXr/Z
	 +0DCZjgo/4Sje9fT8QECAABtKQJz82oW3hQvC1aPy9cI8Mg4T2tFVIDV9dbk79szfzMUE
	 uprmrCJLnd59EcsNJ4R2qqf9BeYQPGI76b5Mghqhh6LfwnB2kUtA1is/Ape/V0bfnuASa
	 rEURXc14URui80nvSrAFwDz/oJKmKL0Dg7W8IVx6dIuw7O3aT9QEPA5CE1RUidQ0RjDTM
	 pKebhU/nhUbBTOpwterY/DTM5BpGL0NDo1hENemHEijedZSKrepPJHHWI82/eGhpwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRG1HrSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA75B606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRG1HrSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3457D1F00A12;
	Mon,  7 Dec 2026 04:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618685;
	bh=8pUNuFeu1BTZCqT5NuDjcsbQlJV3b+/Qb7ew2P2EP90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nRG1HrSa3cCxpkAXNARcSS1mycJezm9alLAZzXvnWw5EP8KD0QayPWEA3KkMJx14A
	 pywlai12hXaHtt7tPzsvy1Tu1ActssQmcfdaqjVT6ME6qmhNhH51KyyzZeKgS4h+In
	 1Fp9/bUxZ4DOuUTIsTUujBsrpAXtgMffVT7R8evAb9qQMbYyFI34kXw48nhW/cMHFZ
	 9xkajZqfr0mVYNQN6hlPgIMqnv1ZWGt3N+zPhdhUxViksNbPhlp/mbtwb9bSXMpPOM
	 mLATjVMTyZNxn/KrnETgx4kATxxLayt6JCLN2w7osu7ECPjEmZnrKFNqvI2Ao8BXun
	 8cPZsC9DVyIYw==
Message-ID: <sashiko-outbox-253281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:44:44 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk: per-console loglevel ignores CONSOLE_LOGLEVEL_SILENT
  in vkdb_printf()
--

commit a70ec11691b92ea40d85248615569342909c82ec
Author: Chris Down <chris@chrisdown.name>

printk: Introduce per-console loglevel support

This commit introduces console_effective_loglevel_source() and
console_effective_loglevel() to resolve each console's effective loglevel
between ignore_loglevel, a per-console loglevel, and the global
console_loglevel, and wires them into console_emit_next_record() and
nbcon_emit_next_record().

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 87c1962ae8ba1..98d1a0e366060 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1285,6 +1285,90 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IW=
USR);
>  MODULE_PARM_DESC(ignore_loglevel,
>  		 "ignore loglevel setting (prints all kernel messages to the console)"=
);
> =20
[ ... ]
> +enum loglevel_source
> +console_effective_loglevel_source(int con_level)
> +{
> +	if (ignore_loglevel)
> +		return LLS_IGNORE_LOGLEVEL;
> +
> +	if (is_valid_per_console_loglevel(con_level))
> +		return LLS_LOCAL;
> +
> +	return LLS_GLOBAL;
> +}

[Severity: Medium]
Does returning LLS_LOCAL whenever con_level > 0 break callers that set
console_loglevel to CONSOLE_LOGLEVEL_SILENT to suppress console output?

When kdb logging is enabled, vkdb_printf() writes the message via
kdb_msg_write() and then calls printk() with console_loglevel set to
CONSOLE_LOGLEVEL_SILENT to record it only in the ring buffer:

kernel/debug/kdb/kdb_io.c:vkdb_printf() {
	...
	if (logging) {
		saved_loglevel =3D console_loglevel;
		console_loglevel =3D CONSOLE_LOGLEVEL_SILENT;
		if (printk_get_level(kdb_buffer) || src =3D=3D KDB_MSGSRC_PRINTK)
			printk("%s", kdb_buffer);
		else
			pr_info("%s", kdb_buffer);
	}
	...
}

With a per-console loglevel configured, console_effective_loglevel()
ignores CONSOLE_LOGLEVEL_SILENT, so console_emit_next_record() and
nbcon_emit_next_record() emit the message to the console a second time.

On legacy consoles, this also invokes con->write() synchronously from
inside kdb without oops_in_progress incremented while other CPUs are
stopped in kgdb_cpu_enter(), which can deadlock if a stopped CPU holds
the console driver lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D6
